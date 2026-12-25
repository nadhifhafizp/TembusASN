import type { EmailOtpType } from "@supabase/supabase-js";
import { NextResponse } from "next/server";
import { createClient } from "@/lib/supabase/server";

const ALLOWED_OTP_TYPES: ReadonlySet<EmailOtpType> = new Set([
  "signup",
  "invite",
  "magiclink",
  "recovery",
  "email_change",
  "email",
]);

function sanitizeNextPath(rawPath: string | null): string {
  if (!rawPath || !rawPath.startsWith("/") || rawPath.startsWith("//")) {
    return "/dashboard";
  }
  return rawPath;
}

function resolveRedirectOrigin(request: Request): string {
  const url = new URL(request.url);
  const forwardedHost = request.headers.get("x-forwarded-host");
  const isLocalEnv = process.env.NODE_ENV === "development";

  if (!isLocalEnv && forwardedHost) {
    const forwardedProto =
      request.headers.get("x-forwarded-proto")?.split(",")[0]?.trim() || "https";
    return `${forwardedProto}://${forwardedHost}`;
  }

  return url.origin;
}

function formatCallbackError(raw: string): string {
  const lower = raw.toLowerCase();

  if (lower.includes("code verifier") || lower.includes("pkce")) {
    return "Tautan dibuka di browser atau perangkat yang berbeda dari saat mendaftar. Silakan langsung masuk dengan email & password kamu, atau kirim ulang verifikasi dari perangkat ini.";
  }

  if (
    lower.includes("expired") ||
    lower.includes("invalid") ||
    lower.includes("already been used")
  ) {
    return "Tautan verifikasi sudah kedaluwarsa atau sudah pernah digunakan. Coba masuk langsung, atau kirim ulang email verifikasi.";
  }

  return `[auth/callback] ${raw}`;
}

export async function GET(request: Request) {
  const { searchParams } = new URL(request.url);
  const origin = resolveRedirectOrigin(request);
  const nextPath = sanitizeNextPath(searchParams.get("next"));

  const authError =
    searchParams.get("error_description") ?? searchParams.get("error");
  if (authError) {
    return NextResponse.redirect(
      `${origin}/login?error=${encodeURIComponent(formatCallbackError(authError))}`
    );
  }

  const tokenHash = searchParams.get("token_hash");
  const typeParam = searchParams.get("type") as EmailOtpType | null;
  const code = searchParams.get("code");

  try {
    const supabase = await createClient();

    // 1. Alur token_hash (lintas perangkat/browser, direkomendasikan untuk SSR)
    if (tokenHash && typeParam && ALLOWED_OTP_TYPES.has(typeParam)) {
      const { error } = await supabase.auth.verifyOtp({
        type: typeParam,
        token_hash: tokenHash,
      });

      if (error) {
        return NextResponse.redirect(
          `${origin}/login?error=${encodeURIComponent(formatCallbackError(error.message))}`
        );
      }

      return NextResponse.redirect(`${origin}${nextPath}`);
    }

    // 2. Alur PKCE code (bawaan Supabase signUp / OAuth)
    if (code) {
      const { error } = await supabase.auth.exchangeCodeForSession(code);

      if (error) {
        return NextResponse.redirect(
          `${origin}/login?error=${encodeURIComponent(formatCallbackError(error.message))}`
        );
      }

      return NextResponse.redirect(`${origin}${nextPath}`);
    }

    return NextResponse.redirect(
      `${origin}/login?error=${encodeURIComponent("Tautan verifikasi tidak lengkap atau sudah kedaluwarsa.")}`
    );
  } catch (err) {
    const message = err instanceof Error ? err.message : "Unknown error";
    return NextResponse.redirect(
      `${origin}/login?error=${encodeURIComponent(formatCallbackError(message))}`
    );
  }
}
