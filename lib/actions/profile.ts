"use server";

import { revalidatePath } from "next/cache";
import { getFormationByCode, isValidTrackType } from "@/lib/formations";
import { getCurrentUser, getServerClient } from "@/lib/supabase/auth";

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
    let { error } = await supabase.from("user_profiles").upsert(
      {
        user_id: user.id,
        display_name: displayName || null,
        track_type: trackType,
        formation_code: formation.code,
        target_agency: targetAgency || null,
        target_role: targetRole || null,
        updated_at: now,
      },
      { onConflict: "user_id" }
    );

    if (error && error.message.includes("display_name")) {
      const retry = await supabase.from("user_profiles").upsert(
        {
          user_id: user.id,
          track_type: trackType,
          formation_code: formation.code,
          target_agency: targetAgency || null,
          target_role: targetRole || null,
          updated_at: now,
        },
        { onConflict: "user_id" }
      );
      error = retry.error;
    }

    // Tetap simpan ke auth user_metadata sebagai cadangan yang selalu sinkron
    await supabase.auth.updateUser({
      data: {
        full_name: displayName,
        track_type: trackType,
        formation_code: formation.code,
        target_agency: targetAgency,
        target_role: targetRole,
      },
    });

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
