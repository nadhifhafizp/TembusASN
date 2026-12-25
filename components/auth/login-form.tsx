"use client";

import * as React from "react";
import {
  ArrowRight,
  Eye,
  EyeOff,
  Loader2,
  LogIn,
  Mail,
  UserPlus,
} from "lucide-react";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { useActionLock } from "@/hooks/use-action-lock";
import {
  resendVerificationEmail,
  signInWithEmail,
  signUpWithEmail,
  type AuthActionResult,
} from "@/lib/actions/auth";
import {
  CPNS_FORMATIONS,
  SELECTION_TRACKS,
  SSCASN_GROUPS,
} from "@/lib/formations";

const selectClass =
  "flex h-11 w-full rounded-xl border border-[var(--border)] bg-[var(--bg)] px-3.5 py-2 text-[15px] text-[var(--text)] focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[var(--accent)] disabled:cursor-not-allowed disabled:opacity-50";

interface LoginFormProps {
  nextPath: string;
  initialError?: string;
}

export function LoginForm({ nextPath, initialError }: LoginFormProps) {
  const [mode, setMode] = React.useState<"login" | "register">("login");
  const [email, setEmail] = React.useState("");
  const [password, setPassword] = React.useState("");
  const [confirmPassword, setConfirmPassword] = React.useState("");
  const [showPassword, setShowPassword] = React.useState(false);
  const [error, setError] = React.useState<string | null>(initialError ?? null);
  const [errorCode, setErrorCode] =
    React.useState<AuthActionResult["code"]>(undefined);
  const [message, setMessage] = React.useState<string | null>(null);
  const { isLocked, run } = useActionLock();

  const passwordMismatch =
    mode === "register" &&
    confirmPassword.length > 0 &&
    password !== confirmPassword;

  function switchMode(nextMode: "login" | "register") {
    setMode(nextMode);
    setConfirmPassword("");
    setError(null);
    setErrorCode(undefined);
    setMessage(null);
  }

  function handleSubmit(e: React.FormEvent<HTMLFormElement>) {
    e.preventDefault();
    setError(null);
    setErrorCode(undefined);
    setMessage(null);

    if (mode === "register" && password !== confirmPassword) {
      setError("Konfirmasi password tidak cocok dengan password.");
      return;
    }

    const formData = new FormData(e.currentTarget);
    formData.set("next", nextPath);

    void run(async () => {
      const action = mode === "login" ? signInWithEmail : signUpWithEmail;
      const result = await action(formData);
      if (result?.error) setError(result.error);
      if (result?.code) setErrorCode(result.code);
      if (result?.message) setMessage(result.message);
    });
  }

  function handleResendVerification() {
    setError(null);
    setMessage(null);

    void run(async () => {
      const result = await resendVerificationEmail(email);
      if (result.error) setError(result.error);
      if (result.code) setErrorCode(result.code);
      if (result.message) {
        setErrorCode(undefined);
        setMessage(result.message);
      }
    });
  }

  return (
    <div className="space-y-5">
      <div
        className="grid grid-cols-2 rounded-2xl border border-[var(--border)] bg-[var(--surface)] p-1"
        role="tablist"
        aria-label="Pilih mode autentikasi"
      >
        <button
          type="button"
          role="tab"
          aria-selected={mode === "login"}
          onClick={() => switchMode("login")}
          className={`h-10 rounded-xl text-sm font-semibold transition-colors ${
            mode === "login"
              ? "bg-[var(--bg)] text-[var(--text)] border border-[var(--border)]"
              : "text-[var(--text-muted)] hover:text-[var(--text)]"
          }`}
        >
          Masuk
        </button>
        <button
          type="button"
          role="tab"
          aria-selected={mode === "register"}
          onClick={() => switchMode("register")}
          className={`h-10 rounded-xl text-sm font-semibold transition-colors ${
            mode === "register"
              ? "bg-[var(--bg)] text-[var(--text)] border border-[var(--border)]"
              : "text-[var(--text-muted)] hover:text-[var(--text)]"
          }`}
        >
          Daftar
        </button>
      </div>

      {error ? (
        <div
          role="alert"
          className="rounded-xl border border-red-600/30 bg-red-600/10 px-3.5 py-3 text-sm text-red-700 dark:text-red-400 space-y-2"
        >
          <p>{error}</p>
          {errorCode === "email_exists" && mode === "register" ? (
            <button
              type="button"
              onClick={() => switchMode("login")}
              className="inline-flex items-center gap-1.5 font-semibold text-[var(--accent)] hover:underline"
            >
              Pindah ke halaman Masuk
              <ArrowRight className="h-3.5 w-3.5" />
            </button>
          ) : null}
          {errorCode === "email_not_confirmed" ? (
            <button
              type="button"
              disabled={isLocked}
              onClick={handleResendVerification}
              className="inline-flex items-center gap-1.5 font-semibold text-[var(--accent)] hover:underline disabled:opacity-50"
            >
              <Mail className="h-3.5 w-3.5" />
              Kirim ulang email verifikasi
            </button>
          ) : null}
        </div>
      ) : null}

      {message ? (
        <div
          role="status"
          className="rounded-xl border border-green-600/30 bg-green-600/10 px-3.5 py-3 text-sm text-green-700 dark:text-green-400"
        >
          {message}
        </div>
      ) : null}

      <form onSubmit={handleSubmit} className="space-y-4">
        {mode === "register" ? (
          <div className="space-y-1.5">
            <label
              htmlFor="username"
              className="text-sm font-semibold text-[var(--text)]"
            >
              Username
            </label>
            <Input
              id="username"
              name="username"
              type="text"
              autoComplete="username"
              placeholder="Misal: nadhif_asn"
              minLength={3}
              maxLength={24}
              required
              disabled={isLocked}
            />
            <p className="text-xs text-[var(--text-muted)]">
              3-24 karakter (huruf, angka, titik, underscore, atau strip).
              Tampil di dashboard dan papan peringkat.
            </p>
          </div>
        ) : null}

        <div className="space-y-1.5">
          <label
            htmlFor="email"
            className="text-sm font-semibold text-[var(--text)]"
          >
            Email
          </label>
          <Input
            id="email"
            name="email"
            type="email"
            autoComplete="email"
            placeholder="nama@email.com"
            value={email}
            onChange={(e) => setEmail(e.target.value)}
            required
            disabled={isLocked}
          />
        </div>

        <div className="space-y-1.5">
          <div className="flex items-center justify-between gap-2">
            <label
              htmlFor="password"
              className="text-sm font-semibold text-[var(--text)]"
            >
              Password
            </label>
            <button
              type="button"
              onClick={() => setShowPassword((prev) => !prev)}
              className="inline-flex items-center gap-1 text-xs font-medium text-[var(--text-muted)] hover:text-[var(--text)] transition-colors"
              tabIndex={-1}
            >
              {showPassword ? (
                <>
                  <EyeOff className="h-3.5 w-3.5" />
                  Sembunyikan
                </>
              ) : (
                <>
                  <Eye className="h-3.5 w-3.5" />
                  Tampilkan
                </>
              )}
            </button>
          </div>
          <Input
            id="password"
            name="password"
            type={showPassword ? "text" : "password"}
            autoComplete={
              mode === "login" ? "current-password" : "new-password"
            }
            placeholder="Minimal 6 karakter"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            minLength={mode === "register" ? 6 : undefined}
            required
            disabled={isLocked}
          />
        </div>

        {mode === "register" ? (
          <div className="space-y-1.5">
            <label
              htmlFor="confirm_password"
              className="text-sm font-semibold text-[var(--text)]"
            >
              Konfirmasi Password
            </label>
            <Input
              id="confirm_password"
              name="confirm_password"
              type={showPassword ? "text" : "password"}
              autoComplete="new-password"
              placeholder="Ulangi password kamu"
              value={confirmPassword}
              onChange={(e) => setConfirmPassword(e.target.value)}
              minLength={6}
              required
              disabled={isLocked}
              aria-invalid={passwordMismatch}
            />
            {passwordMismatch ? (
              <p className="text-xs font-medium text-red-600 dark:text-red-400">
                Konfirmasi password belum cocok.
              </p>
            ) : null}
          </div>
        ) : null}

        {mode === "register" ? (
          <div className="space-y-3.5 pt-3 border-t border-[var(--border)]">
            <p className="text-xs font-medium text-[var(--text-muted)]">
              Target Formasi CPNS (menyesuaikan latihan SKB &amp; ambang batas)
            </p>

            <div className="space-y-1.5">
              <label
                htmlFor="track_type"
                className="text-sm font-semibold text-[var(--text)]"
              >
                Jalur Kebutuhan
              </label>
              <select
                id="track_type"
                name="track_type"
                defaultValue="umum"
                className={selectClass}
                disabled={isLocked}
              >
                {SELECTION_TRACKS.map((t) => (
                  <option key={t.code} value={t.code}>
                    {t.label}
                  </option>
                ))}
              </select>
            </div>

            <div className="space-y-1.5">
              <label
                htmlFor="formation_code"
                className="text-sm font-semibold text-[var(--text)]"
              >
                Jabatan / Formasi Target (Sesuai SSCASN)
              </label>
              <select
                id="formation_code"
                name="formation_code"
                defaultValue="pranata_komputer"
                required
                className={selectClass}
                disabled={isLocked}
              >
                {SSCASN_GROUPS.map((group) => (
                  <optgroup key={group} label={group}>
                    {CPNS_FORMATIONS.filter((f) => f.group === group).map(
                      (f) => (
                        <option key={f.code} value={f.code}>
                          {f.name}
                        </option>
                      )
                    )}
                  </optgroup>
                ))}
              </select>
            </div>

            <div className="space-y-1.5">
              <label
                htmlFor="target_role"
                className="text-sm font-semibold text-[var(--text)]"
              >
                Instansi / Jabatan Target (opsional)
              </label>
              <Input
                id="target_role"
                name="target_role"
                type="text"
                placeholder="Misal: Kemenkumham - Analis Hukum"
                disabled={isLocked}
              />
            </div>
          </div>
        ) : null}

        <Button
          type="submit"
          variant="primary"
          size="lg"
          className="w-full"
          disabled={isLocked}
        >
          {isLocked ? (
            <Loader2 className="h-4.5 w-4.5 animate-spin" />
          ) : mode === "login" ? (
            <LogIn className="h-4.5 w-4.5" />
          ) : (
            <UserPlus className="h-4.5 w-4.5" />
          )}
          {mode === "login" ? "Masuk dengan Email" : "Buat Akun"}
        </Button>
      </form>
    </div>
  );
}
