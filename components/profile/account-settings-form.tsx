"use client";

import * as React from "react";
import { useRouter } from "next/navigation";
import {
  CheckCircle2,
  Eye,
  EyeOff,
  KeyRound,
  Loader2,
  Mail,
  Save,
  User,
} from "lucide-react";
import { Badge } from "@/components/ui/badge";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { useActionLock } from "@/hooks/use-action-lock";
import {
  updateUserPassword,
  updateUserUsername,
} from "@/lib/actions/profile";

interface AccountSettingsFormProps {
  initialUsername: string;
  email: string;
  formationLabel?: string | null;
  trackLabel?: string | null;
}

export function AccountSettingsForm({
  initialUsername,
  email,
  formationLabel,
  trackLabel,
}: AccountSettingsFormProps) {
  const router = useRouter();
  const [username, setUsername] = React.useState(initialUsername);
  const [usernameError, setUsernameError] = React.useState<string | null>(null);
  const [usernameSaved, setUsernameSaved] = React.useState(false);

  const [password, setPassword] = React.useState("");
  const [confirmPassword, setConfirmPassword] = React.useState("");
  const [showPassword, setShowPassword] = React.useState(false);
  const [passwordError, setPasswordError] = React.useState<string | null>(null);
  const [passwordSaved, setPasswordSaved] = React.useState(false);

  const usernameLock = useActionLock();
  const passwordLock = useActionLock();

  const previewName = username.trim() || initialUsername || "Pejuang ASN";

  function handleSaveUsername(e: React.FormEvent) {
    e.preventDefault();
    setUsernameError(null);
    setUsernameSaved(false);

    void usernameLock.run(async () => {
      const res = await updateUserUsername(username);
      if (!res.ok) {
        setUsernameError(res.error ?? "Gagal memperbarui username.");
        return;
      }
      if (res.username) setUsername(res.username);
      setUsernameSaved(true);
      router.refresh();
    });
  }

  function handleSavePassword(e: React.FormEvent) {
    e.preventDefault();
    setPasswordError(null);
    setPasswordSaved(false);

    void passwordLock.run(async () => {
      const res = await updateUserPassword({ password, confirmPassword });
      if (!res.ok) {
        setPasswordError(res.error ?? "Gagal memperbarui password.");
        return;
      }
      setPassword("");
      setConfirmPassword("");
      setPasswordSaved(true);
    });
  }

  return (
    <div className="space-y-5">
      {/* Kartu Ringkas Identitas Akun */}
      <div className="rounded-3xl border border-[var(--border)] bg-[var(--surface)] p-5 sm:p-6 flex flex-wrap items-center justify-between gap-4 card-elevated">
        <div className="flex items-center gap-4 min-w-0">
          <span className="h-14 w-14 shrink-0 rounded-2xl bg-[var(--accent)] text-[var(--accent-fg)] font-display text-xl font-extrabold flex items-center justify-center uppercase">
            {previewName.charAt(0)}
          </span>
          <div className="min-w-0 space-y-1">
            <p className="font-display text-xl font-extrabold tracking-tight truncate">
              {previewName}
            </p>
            <p className="text-sm text-[var(--text-muted)] flex items-center gap-1.5 truncate">
              <Mail className="h-3.5 w-3.5 shrink-0" />
              <span className="truncate">{email || "Belum masuk"}</span>
            </p>
          </div>
        </div>

        {formationLabel || trackLabel ? (
          <div className="flex flex-wrap items-center gap-2">
            {trackLabel ? <Badge variant="accent">Jalur {trackLabel}</Badge> : null}
            {formationLabel ? (
              <Badge variant="neutral">{formationLabel}</Badge>
            ) : null}
          </div>
        ) : null}
      </div>

      {/* Grid Pengaturan Username + Ganti Password */}
      <div className="grid gap-5 lg:grid-cols-2">
        {/* Form Username & Info Akun */}
        <form
          onSubmit={handleSaveUsername}
          className="rounded-3xl border border-[var(--border)] bg-[var(--bg)] p-6 space-y-4 card-elevated flex flex-col justify-between"
        >
          <div className="space-y-4">
            <div className="flex items-center gap-2.5">
              <span className="h-9 w-9 rounded-xl bg-[var(--surface-tint)] text-[var(--accent)] flex items-center justify-center shrink-0">
                <User className="h-4.5 w-4.5" />
              </span>
              <div>
                <h2 className="text-base font-bold">Informasi Akun</h2>
                <p className="text-xs text-[var(--text-muted)]">
                  Username tampil di dashboard, sidebar, dan papan peringkat SKD.
                </p>
              </div>
            </div>

            {usernameError ? (
              <div
                role="alert"
                className="rounded-xl border border-red-600/30 bg-red-600/10 px-3.5 py-2.5 text-sm text-red-700 dark:text-red-400"
              >
                {usernameError}
              </div>
            ) : null}

            {usernameSaved ? (
              <div
                role="status"
                className="rounded-xl border border-green-600/30 bg-green-600/10 px-3.5 py-2.5 text-sm text-green-700 dark:text-green-400 flex items-center gap-2"
              >
                <CheckCircle2 className="h-4 w-4 shrink-0" />
                Username berhasil diperbarui.
              </div>
            ) : null}

            <div className="space-y-1.5">
              <label
                htmlFor="profile-username"
                className="text-sm font-semibold text-[var(--text)]"
              >
                Username
              </label>
              <Input
                id="profile-username"
                type="text"
                value={username}
                onChange={(e) => {
                  setUsername(e.target.value);
                  setUsernameSaved(false);
                }}
                placeholder="Misal: nadhif_asn"
                minLength={3}
                maxLength={24}
                required
                disabled={usernameLock.isLocked}
              />
              <p className="text-xs text-[var(--text-muted)]">
                3-24 karakter: huruf, angka, titik (.), garis bawah (_), atau strip (-).
              </p>
            </div>

            <div className="space-y-1.5">
              <label
                htmlFor="profile-email"
                className="text-sm font-semibold text-[var(--text)]"
              >
                Email Terdaftar
              </label>
              <Input
                id="profile-email"
                type="email"
                value={email}
                readOnly
                disabled
              />
            </div>
          </div>

          <div className="pt-2">
            <Button
              type="submit"
              variant="primary"
              disabled={usernameLock.isLocked}
            >
              {usernameLock.isLocked ? (
                <Loader2 className="h-4 w-4 animate-spin" />
              ) : (
                <Save className="h-4 w-4" />
              )}
              Simpan Username
            </Button>
          </div>
        </form>

        {/* Form Ganti Password */}
        <form
          onSubmit={handleSavePassword}
          className="rounded-3xl border border-[var(--border)] bg-[var(--bg)] p-6 space-y-4 card-elevated flex flex-col justify-between"
        >
          <div className="space-y-4">
            <div className="flex items-center justify-between gap-2">
              <div className="flex items-center gap-2.5">
                <span className="h-9 w-9 rounded-xl bg-[var(--surface-tint)] text-[var(--accent)] flex items-center justify-center shrink-0">
                  <KeyRound className="h-4.5 w-4.5" />
                </span>
                <div>
                  <h2 className="text-base font-bold">Keamanan Akun</h2>
                  <p className="text-xs text-[var(--text-muted)]">
                    Ganti password login akun kamu kapan saja.
                  </p>
                </div>
              </div>
              <button
                type="button"
                onClick={() => setShowPassword((prev) => !prev)}
                className="inline-flex h-8 w-8 items-center justify-center rounded-lg text-[var(--text-muted)] hover:text-[var(--text)] hover:bg-[var(--surface)] transition-colors"
                aria-label={
                  showPassword ? "Sembunyikan password" : "Tampilkan password"
                }
              >
                {showPassword ? (
                  <EyeOff className="h-4 w-4" />
                ) : (
                  <Eye className="h-4 w-4" />
                )}
              </button>
            </div>

            {passwordError ? (
              <div
                role="alert"
                className="rounded-xl border border-red-600/30 bg-red-600/10 px-3.5 py-2.5 text-sm text-red-700 dark:text-red-400"
              >
                {passwordError}
              </div>
            ) : null}

            {passwordSaved ? (
              <div
                role="status"
                className="rounded-xl border border-green-600/30 bg-green-600/10 px-3.5 py-2.5 text-sm text-green-700 dark:text-green-400 flex items-center gap-2"
              >
                <CheckCircle2 className="h-4 w-4 shrink-0" />
                Password berhasil diperbarui.
              </div>
            ) : null}

            <div className="space-y-1.5">
              <label
                htmlFor="new-password"
                className="text-sm font-semibold text-[var(--text)]"
              >
                Password Baru
              </label>
              <Input
                id="new-password"
                type={showPassword ? "text" : "password"}
                autoComplete="new-password"
                value={password}
                onChange={(e) => {
                  setPassword(e.target.value);
                  setPasswordSaved(false);
                }}
                placeholder="Minimal 6 karakter"
                minLength={6}
                required
                disabled={passwordLock.isLocked}
              />
            </div>

            <div className="space-y-1.5">
              <label
                htmlFor="confirm-password"
                className="text-sm font-semibold text-[var(--text)]"
              >
                Konfirmasi Password Baru
              </label>
              <Input
                id="confirm-password"
                type={showPassword ? "text" : "password"}
                autoComplete="new-password"
                value={confirmPassword}
                onChange={(e) => {
                  setConfirmPassword(e.target.value);
                  setPasswordSaved(false);
                }}
                placeholder="Ulangi password baru"
                minLength={6}
                required
                disabled={passwordLock.isLocked}
              />
            </div>
          </div>

          <div className="pt-2">
            <Button
              type="submit"
              variant="secondary"
              disabled={passwordLock.isLocked}
            >
              {passwordLock.isLocked ? (
                <Loader2 className="h-4 w-4 animate-spin" />
              ) : (
                <KeyRound className="h-4 w-4" />
              )}
              Perbarui Password
            </Button>
          </div>
        </form>
      </div>
    </div>
  );
}
