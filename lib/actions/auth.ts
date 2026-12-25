"use server";

import { headers } from "next/headers";
import { redirect } from "next/navigation";
import { getFormationByCode, isValidTrackType } from "@/lib/formations";
import { createClient } from "@/lib/supabase/server";
import { validateUsername } from "@/lib/username";

export interface AuthActionResult {
  error?: string;
  message?: string;
  code?: "email_exists" | "email_not_confirmed" | "rate_limited";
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

function isDuplicateEmailError(err: {
  code?: string;
  message?: string;
}): boolean {
  const code = (err.code ?? "").toLowerCase();
  const msg = (err.message ?? "").toLowerCase();
  return (
    code === "user_already_exists" ||
    code === "email_exists" ||
    msg.includes("already registered") ||
    msg.includes("already been registered") ||
    msg.includes("already exists")
  );
}

function isRateLimitError(err: {
  code?: string;
  message?: string;
  status?: number;
}): boolean {
  const code = (err.code ?? "").toLowerCase();
  const msg = (err.message ?? "").toLowerCase();
  return (
    err.status === 429 ||
    code.includes("rate_limit") ||
    msg.includes("rate limit")
  );
}

async function resolveOrigin(): Promise<string> {
  const headerList = await headers();
  const origin = headerList.get("origin");
  if (origin) return origin;

  const host = headerList.get("x-forwarded-host") ?? headerList.get("host");
  const proto = headerList.get("x-forwarded-proto") ?? "https";
  if (host) return `${proto}://${host}`;

  return "http://localhost:3000";
}

export async function signInWithEmail(
  formData: FormData
): Promise<AuthActionResult> {
  const email = String(formData.get("email") ?? "")
    .trim()
    .toLowerCase();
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
    const lowerMsg = error.message.toLowerCase();
    if (error.code === "email_not_confirmed" || lowerMsg.includes("email not confirmed")) {
      return {
        code: "email_not_confirmed",
        error:
          "Email kamu belum diverifikasi. Cek inbox atau folder spam lalu klik tautan verifikasi terlebih dahulu.",
      };
    }

    if (isRateLimitError(error)) {
      return {
        code: "rate_limited",
        error: "Terlalu banyak percobaan masuk. Tunggu beberapa saat lalu coba lagi.",
      };
    }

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
  const usernameCheck = validateUsername(String(formData.get("username") ?? ""));
  const email = String(formData.get("email") ?? "")
    .trim()
    .toLowerCase();
  const password = String(formData.get("password") ?? "");
  const confirmPassword = String(formData.get("confirm_password") ?? "");
  const trackRaw = String(formData.get("track_type") ?? "umum").trim();
  const formationCode = String(formData.get("formation_code") ?? "").trim();
  const targetAgency = String(formData.get("target_agency") ?? "")
    .trim()
    .slice(0, 120);
  const targetRole = String(formData.get("target_role") ?? "")
    .trim()
    .slice(0, 120);

  if (!usernameCheck.ok) {
    return { error: usernameCheck.error ?? "Username tidak valid." };
  }

  if (!email || !password) {
    return { error: "Email dan password wajib diisi." };
  }

  if (password.length < 6) {
    return { error: "Password minimal 6 karakter." };
  }

  if (password !== confirmPassword) {
    return { error: "Konfirmasi password tidak cocok dengan password." };
  }

  const formation = getFormationByCode(formationCode);
  if (!formation) {
    return { error: "Pilih bidang formasi CPNS yang ingin kamu tuju." };
  }

  const trackType = isValidTrackType(trackRaw) ? trackRaw : "umum";
  const username = usernameCheck.value;

  let supabase;
  try {
    supabase = await createClient();
  } catch (err) {
    const message = err instanceof Error ? err.message : "Konfigurasi gagal";
    return { error: `[auth/signUp] ${message}` };
  }

  const origin = await resolveOrigin();

  const { data, error } = await supabase.auth.signUp({
    email,
    password,
    options: {
      emailRedirectTo: `${origin}/auth/callback`,
      data: {
        username,
        full_name: username,
        track_type: trackType,
        formation_code: formation.code,
        target_agency: targetAgency,
        target_role: targetRole,
      },
    },
  });

  if (error) {
    if (isDuplicateEmailError(error)) {
      return {
        code: "email_exists",
        error:
          "Email ini sudah terdaftar. Silakan masuk dengan akun yang sudah ada.",
      };
    }

    if (isRateLimitError(error)) {
      return {
        code: "rate_limited",
        error:
          "Terlalu banyak permintaan pendaftaran. Tunggu beberapa menit lalu coba lagi.",
      };
    }

    return { error: `[auth/signUp] Gagal mendaftar: ${error.message}` };
  }

  // Saat Confirm Email aktif di Supabase, email duplikat mengembalikan user
  // dengan identities kosong ([]) dan tanpa mengirim email verifikasi baru.
  if (
    data.user &&
    Array.isArray(data.user.identities) &&
    data.user.identities.length === 0
  ) {
    return {
      code: "email_exists",
      error:
        "Email ini sudah terdaftar. Silakan masuk menggunakan akun kamu yang sudah ada.",
    };
  }

  // Jika konfirmasi email dimatikan di Supabase, sesi langsung aktif.
  if (data.session && data.user) {
    const now = new Date().toISOString();
    const firstUpsert = await supabase.from("user_profiles").upsert(
      {
        user_id: data.user.id,
        display_name: username,
        track_type: trackType,
        formation_code: formation.code,
        target_agency: targetAgency || null,
        target_role: targetRole || null,
        updated_at: now,
      },
      { onConflict: "user_id" }
    );

    if (firstUpsert.error?.message.includes("display_name")) {
      await supabase.from("user_profiles").upsert(
        {
          user_id: data.user.id,
          track_type: trackType,
          formation_code: formation.code,
          target_agency: targetAgency || null,
          target_role: targetRole || null,
          updated_at: now,
        },
        { onConflict: "user_id" }
      );
    }

    redirect("/dashboard");
  }

  return {
    message:
      "Pendaftaran berhasil. Periksa inbox atau folder spam email kamu untuk verifikasi akun sebelum masuk.",
  };
}

export async function resendVerificationEmail(
  rawEmail: string
): Promise<AuthActionResult> {
  const email = rawEmail.trim().toLowerCase();
  if (!email) {
    return { error: "Masukkan email terlebih dahulu untuk kirim ulang verifikasi." };
  }

  let supabase;
  try {
    supabase = await createClient();
  } catch (err) {
    const message = err instanceof Error ? err.message : "Konfigurasi gagal";
    return { error: `[auth/resend] ${message}` };
  }

  const origin = await resolveOrigin();
  const { error } = await supabase.auth.resend({
    type: "signup",
    email,
    options: {
      emailRedirectTo: `${origin}/auth/callback`,
    },
  });

  if (error) {
    if (isRateLimitError(error)) {
      return {
        code: "rate_limited",
        error:
          "Batas kirim email tercapai. Tunggu beberapa menit lalu coba lagi.",
      };
    }

    return {
      error: `[auth/resend] Gagal mengirim ulang verifikasi: ${error.message}`,
    };
  }

  return {
    message:
      "Email verifikasi baru sudah dikirim. Periksa inbox atau folder spam kamu.",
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
