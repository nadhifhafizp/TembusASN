"use server";

import { revalidatePath } from "next/cache";
import { getFormationByCode, isValidTrackType } from "@/lib/formations";
import { getCurrentUser, getServerClient } from "@/lib/supabase/auth";
import { validateUsername } from "@/lib/username";

export interface SaveProfileInput {
  displayName?: string;
  trackType: string;
  formationCode: string;
  targetAgency?: string;
  targetRole?: string;
}

export interface SaveProfileResult {
  ok: boolean;
  error?: string;
  username?: string;
}

export async function updateUserUsername(
  rawUsername: string
): Promise<SaveProfileResult> {
  const check = validateUsername(rawUsername);
  if (!check.ok) {
    return { ok: false, error: check.error ?? "Username tidak valid." };
  }

  const username = check.value;

  try {
    const [supabase, user] = await Promise.all([
      getServerClient(),
      getCurrentUser(),
    ]);

    if (!user) {
      return { ok: false, error: "[profile] Silakan masuk terlebih dahulu." };
    }

    const { error: authError } = await supabase.auth.updateUser({
      data: {
        username,
        full_name: username,
      },
    });

    if (authError) {
      return {
        ok: false,
        error: `[profile/username] Gagal memperbarui username: ${authError.message}`,
      };
    }

    const now = new Date().toISOString();
    const existing = await supabase
      .from("user_profiles")
      .select("user_id")
      .eq("user_id", user.id)
      .maybeSingle();

    if (!existing.error && existing.data) {
      const { error: updateErr } = await supabase
        .from("user_profiles")
        .update({ display_name: username, updated_at: now })
        .eq("user_id", user.id);

      if (
        updateErr &&
        !updateErr.message.includes("display_name") &&
        !updateErr.message.includes("does not exist")
      ) {
        return {
          ok: false,
          error: `[profile/username] Gagal menyinkronkan profil: ${updateErr.message}`,
        };
      }
    } else if (!existing.error) {
      const meta = user.user_metadata as Record<string, unknown> | undefined;
      const metaFormation =
        typeof meta?.formation_code === "string" &&
        getFormationByCode(meta.formation_code)
          ? meta.formation_code
          : "pranata_komputer";
      const metaTrackRaw =
        typeof meta?.track_type === "string" ? meta.track_type : "umum";
      const trackType = isValidTrackType(metaTrackRaw) ? metaTrackRaw : "umum";

      const { error: upsertErr } = await supabase.from("user_profiles").upsert(
        {
          user_id: user.id,
          display_name: username,
          track_type: trackType,
          formation_code: metaFormation,
          updated_at: now,
        },
        { onConflict: "user_id" }
      );

      if (
        upsertErr &&
        !upsertErr.message.includes("display_name") &&
        !upsertErr.message.includes("does not exist")
      ) {
        return {
          ok: false,
          error: `[profile/username] Gagal menyimpan profil: ${upsertErr.message}`,
        };
      }
    }

    revalidatePath("/dashboard");
    revalidatePath("/ranking");
    revalidatePath("/profile");
    return { ok: true, username };
  } catch (err) {
    const message = err instanceof Error ? err.message : "Unknown error";
    return { ok: false, error: `[profile/username] ${message}` };
  }
}

export async function updateUserPassword(input: {
  password: string;
  confirmPassword: string;
}): Promise<SaveProfileResult> {
  const password = input.password ?? "";
  const confirmPassword = input.confirmPassword ?? "";

  if (password.length < 6) {
    return { ok: false, error: "Password baru minimal 6 karakter." };
  }

  if (password !== confirmPassword) {
    return {
      ok: false,
      error: "Konfirmasi password tidak cocok dengan password baru.",
    };
  }

  try {
    const [supabase, user] = await Promise.all([
      getServerClient(),
      getCurrentUser(),
    ]);

    if (!user) {
      return { ok: false, error: "[profile] Silakan masuk terlebih dahulu." };
    }

    const { error } = await supabase.auth.updateUser({ password });

    if (error) {
      const lower = error.message.toLowerCase();
      if (lower.includes("same password") || lower.includes("different from the old")) {
        return {
          ok: false,
          error: "Password baru harus berbeda dari password kamu saat ini.",
        };
      }
      return {
        ok: false,
        error: `[profile/password] Gagal memperbarui password: ${error.message}`,
      };
    }

    return { ok: true };
  } catch (err) {
    const message = err instanceof Error ? err.message : "Unknown error";
    return { ok: false, error: `[profile/password] ${message}` };
  }
}

export async function saveUserFormationProfile(
  input: SaveProfileInput
): Promise<SaveProfileResult> {
  const trackType = isValidTrackType(input.trackType)
    ? input.trackType
    : "umum";
  const formation = getFormationByCode(input.formationCode);

  if (!formation) {
    return {
      ok: false,
      error: "[profile] Pilih bidang formasi CPNS yang valid.",
    };
  }

  const hasDisplayName = input.displayName !== undefined;
  const displayName = (input.displayName ?? "").trim().slice(0, 60);
  const targetAgency = (input.targetAgency ?? "").trim().slice(0, 120);
  const targetRole = (input.targetRole ?? "").trim().slice(0, 120);

  try {
    const [supabase, user] = await Promise.all([
      getServerClient(),
      getCurrentUser(),
    ]);

    if (!user) {
      return {
        ok: false,
        error: "[profile] Silakan masuk terlebih dahulu.",
      };
    }

    const now = new Date().toISOString();
    const basePayload = {
      user_id: user.id,
      track_type: trackType,
      formation_code: formation.code,
      target_agency: targetAgency || null,
      target_role: targetRole || null,
      updated_at: now,
    };

    const fullPayload = hasDisplayName
      ? { ...basePayload, display_name: displayName || null }
      : basePayload;

    let { error } = await supabase
      .from("user_profiles")
      .upsert(fullPayload, { onConflict: "user_id" });

    if (error && error.message.includes("display_name")) {
      const retry = await supabase
        .from("user_profiles")
        .upsert(basePayload, { onConflict: "user_id" });
      error = retry.error;
    }

    // Tetap simpan ke auth user_metadata sebagai cadangan yang selalu sinkron
    const metadataUpdate: Record<string, string> = {
      track_type: trackType,
      formation_code: formation.code,
      target_agency: targetAgency,
      target_role: targetRole,
    };
    if (hasDisplayName) {
      metadataUpdate.username = displayName;
      metadataUpdate.full_name = displayName;
    }

    await supabase.auth.updateUser({ data: metadataUpdate });

    if (error && !error.message.includes("does not exist")) {
      return {
        ok: false,
        error: `[profile] Gagal menyimpan profil formasi: ${error.message}`,
      };
    }

    revalidatePath("/dashboard");
    revalidatePath("/learn");
    revalidatePath("/practice");
    revalidatePath("/exam");
    revalidatePath("/ranking");
    revalidatePath("/profile");
    return { ok: true };
  } catch (err) {
    const message = err instanceof Error ? err.message : "Unknown error";
    return { ok: false, error: `[profile] ${message}` };
  }
}
