"use client";

import * as React from "react";
import { Loader2, LogIn, UserPlus } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { useActionLock } from "@/hooks/use-action-lock";
import {
  signInWithEmail,
  signUpWithEmail,
} from "@/lib/actions/auth";
import {
  CPNS_FORMATIONS,
  SELECTION_TRACKS,
  SSCASN_GROUPS,
} from "@/lib/formations";

const selectClass =
  "flex h-9 w-full rounded-md border border-[var(--border)] bg-[var(--bg)] px-3 py-1 text-sm text-[var(--text)] focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[var(--accent)] disabled:cursor-not-allowed disabled:opacity-50";

interface LoginFormProps {
  nextPath: string;
  initialError?: string;
}

export function LoginForm({ nextPath, initialError }: LoginFormProps) {
  const [mode, setMode] = React.useState<"login" | "register">("login");
  const [error, setError] = React.useState<string | null>(initialError ?? null);
  const [message, setMessage] = React.useState<string | null>(null);
  const { isLocked, run } = useActionLock();

  function handleSubmit(e: React.FormEvent<HTMLFormElement>) {
    e.preventDefault();
    const formData = new FormData(e.currentTarget);
    formData.set("next", nextPath);
    setError(null);
    setMessage(null);

    void run(async () => {
      const action = mode === "login" ? signInWithEmail : signUpWithEmail;
      const result = await action(formData);
      if (result?.error) setError(result.error);
      if (result?.message) setMessage(result.message);
    });
  }

  return (
    <div className="space-y-4">
      <div
        className="grid grid-cols-2 rounded-md border border-[var(--border)] bg-[var(--bg)] p-1"
        role="tablist"
        aria-label="Pilih mode autentikasi"
      >
        <button
          type="button"
          role="tab"
          aria-selected={mode === "login"}
          onClick={() => {
            setMode("login");
            setError(null);
            setMessage(null);
          }}
          className={`h-8 rounded text-xs font-medium transition-colors ${
            mode === "login"
              ? "bg-[var(--surface)] text-[var(--text)] border border-[var(--border)]"
              : "text-[var(--text-muted)] hover:text-[var(--text)]"
          }`}
        >
          Masuk
        </button>
        <button
          type="button"
          role="tab"
          aria-selected={mode === "register"}
          onClick={() => {
            setMode("register");
            setError(null);
            setMessage(null);
          }}
          className={`h-8 rounded text-xs font-medium transition-colors ${
            mode === "register"
              ? "bg-[var(--surface)] text-[var(--text)] border border-[var(--border)]"
              : "text-[var(--text-muted)] hover:text-[var(--text)]"
          }`}
        >
          Daftar
        </button>
      </div>

      {error ? (
        <div
          role="alert"
          className="rounded-md border border-red-600/30 bg-red-600/10 px-3 py-2 text-xs text-red-700 dark:text-red-400"
        >
          {error}
        </div>
      ) : null}

      {message ? (
        <div
          role="status"
          className="rounded-md border border-green-600/30 bg-green-600/10 px-3 py-2 text-xs text-green-700 dark:text-green-400"
        >
          {message}
        </div>
      ) : null}

      <form onSubmit={handleSubmit} className="space-y-3">
        <div className="space-y-1.5">
          <label
            htmlFor="email"
            className="text-xs font-medium text-[var(--text)]"
          >
            Email
          </label>
          <Input
            id="email"
            name="email"
            type="email"
            autoComplete="email"
            placeholder="nama@email.com"
            required
            disabled={isLocked}
          />
        </div>

        <div className="space-y-1.5">
          <label
            htmlFor="password"
            className="text-xs font-medium text-[var(--text)]"
          >
            Password
          </label>
          <Input
            id="password"
            name="password"
            type="password"
            autoComplete={
              mode === "login" ? "current-password" : "new-password"
            }
            placeholder="Minimal 6 karakter"
            minLength={mode === "register" ? 6 : undefined}
            required
            disabled={isLocked}
          />
        </div>

        {mode === "register" ? (
          <div className="space-y-3 pt-2 border-t border-[var(--border)]">
            <p className="text-[11px] font-medium text-[var(--text-muted)]">
              Target Formasi CPNS (untuk menyesuaikan latihan SKB &amp; Passing
              Grade)
            </p>

            <div className="space-y-1.5">
              <label
                htmlFor="track_type"
                className="text-xs font-medium text-[var(--text)]"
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
                className="text-xs font-medium text-[var(--text)]"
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
                className="text-xs font-medium text-[var(--text)]"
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
          variant="secondary"
          className="w-full"
          disabled={isLocked}
        >
          {isLocked ? (
            <Loader2 className="h-4 w-4 animate-spin" />
          ) : mode === "login" ? (
            <LogIn className="h-4 w-4" />
          ) : (
            <UserPlus className="h-4 w-4" />
          )}
          {mode === "login" ? "Masuk dengan Email" : "Buat Akun"}
        </Button>
      </form>
    </div>
  );
}
