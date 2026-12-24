"use server";

import { headers } from "next/headers";
import { redirect } from "next/navigation";
import { getFormationByCode, isValidTrackType } from "@/lib/formations";
import { createClient } from "@/lib/supabase/server";

export interface AuthActionResult {
  error?: string;
  message?: string;
}

/**
 * Validasi path redirect agar tidak terjadi open redirect.
 */
function sanitizeNextPath(rawPath: string | null | undefined): string {
  if (!rawPath || !rawPath.startsWith("/") || rawPath.startsWith("//")) {
    return "/dashboard";
  }
  return rawPath;
}

export async function signInWithEmail(
  formData: FormData
): Promise<AuthActionResult> {
  const email = String(formData.get("email") ?? "").trim();
  const password = String(formData.get("password") ?? "");
  const nextPath = sanitizeNextPath(String(formData.get("next") ?? ""));

  if (!email || !password) {
    return { error: "Email dan password wajib diisi." };
  }

  let supabase;
  try {
    supabase = await createClient();
  } catch (err) {
    const message = err instanceof Error ? err.message : "Konfigurasi gagal";
    return { error: `[auth/signIn] ${message}` };
  }

  const { error } = await supabase.auth.signInWithPassword({ email, password });

  if (error) {
    return {
      error:
        error.message === "Invalid login credentials"
          ? "Email atau password tidak sesuai."
          : `[auth/signIn] Gagal masuk: ${error.message}`,
    };
  }

  redirect(nextPath);
}

export async function signUpWithEmail(
  formData: FormData
): Promise<AuthActionResult> {
  const email = String(formData.get("email") ?? "").trim();
  const password = String(formData.get("password") ?? "");
  const trackRaw = String(formData.get("track_type") ?? "umum").trim();
  const formationCode = String(formData.get("formation_code") ?? "").trim();
  const targetAgency = String(formData.get("target_agency") ?? "")
    .trim()
    .slice(0, 120);
  const targetRole = String(formData.get("target_role") ?? "")
    .trim()
    .slice(0, 120);

  if (!email || !password) {
    return { error: "Email dan password wajib diisi." };
  }

  if (password.length < 6) {
    return { error: "Password minimal 6 karakter." };
  }

  const formation = getFormationByCode(formationCode);
  if (!formation) {
    return { error: "Pilih bidang formasi CPNS yang ingin kamu tuju." };
  }

  const trackType = isValidTrackType(trackRaw) ? trackRaw : "umum";

  let supabase;
  try {
    supabase = await createClient();
  } catch (err) {
    const message = err instanceof Error ? err.message : "Konfigurasi gagal";
    return { error: `[auth/signUp] ${message}` };
  }

  const headerList = await headers();
  const origin = headerList.get("origin") ?? "http://localhost:3000";

  const { data, error } = await supabase.auth.signUp({
    email,
    password,
    options: {
      emailRedirectTo: `${origin}/auth/callback`,
      data: {
        track_type: trackType,
        formation_code: formation.code,
        target_agency: targetAgency,
        target_role: targetRole,
      },
    },
  });

  if (error) {
    return { error: `[auth/signUp] Gagal mendaftar: ${error.message}` };
  }

  // Jika konfirmasi email dimatikan di Supabase, sesi langsung aktif.
  if (data.session && data.user) {
    await supabase.from("user_profiles").upsert(
      {
        user_id: data.user.id,
        track_type: trackType,
        formation_code: formation.code,
        target_agency: targetAgency || null,
        target_role: targetRole || null,
        updated_at: new Date().toISOString(),
      },
      { onConflict: "user_id" }
    );
    redirect("/dashboard");
  }

  return {
    message:
      "Pendaftaran berhasil. Periksa inbox email kamu untuk verifikasi akun sebelum masuk.",
  };
}

export async function signOut(): Promise<void> {
  try {
    const supabase = await createClient();
    await supabase.auth.signOut();
  } catch {
    // Tetap arahkan ke halaman login jika sesi sudah tidak valid.
  }

  redirect("/login");
}
