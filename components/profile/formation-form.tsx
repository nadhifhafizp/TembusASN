"use client";

import * as React from "react";
import { useRouter } from "next/navigation";
import { CheckCircle2, Loader2, Save, Target } from "lucide-react";
import { Badge } from "@/components/ui/badge";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { useActionLock } from "@/hooks/use-action-lock";
import { saveUserFormationProfile } from "@/lib/actions/profile";
import {
  CPNS_FORMATIONS,
  formatFormationQuota,
  getFormationByCode,
  getTrackMeta,
  SELECTION_TRACKS,
  SSCASN_GROUPS,
  type TrackType,
} from "@/lib/formations";
import type { UserFormationProfile } from "@/lib/queries/profile";
import { cn } from "@/lib/utils";

interface FormationFormProps {
  initialProfile: UserFormationProfile | null;
}

export function FormationForm({ initialProfile }: FormationFormProps) {
  const router = useRouter();
  const [trackType, setTrackType] = React.useState<TrackType>(
    initialProfile?.trackType ?? "umum"
  );
  const [formationCode, setFormationCode] = React.useState<string>(
    initialProfile?.formationCode ?? "pranata_komputer"
  );
  const [targetAgency, setTargetAgency] = React.useState<string>(
    initialProfile?.targetAgency ?? ""
  );
  const [targetRole, setTargetRole] = React.useState<string>(
    initialProfile?.targetRole ?? ""
  );
  const [error, setError] = React.useState<string | null>(null);
  const [saved, setSaved] = React.useState(false);
  const [search, setSearch] = React.useState("");
  const { isLocked, run } = useActionLock();

  const selectedTrack = getTrackMeta(trackType);
  const selectedFormation = getFormationByCode(formationCode);
  const filteredFormations = React.useMemo(() => {
    const q = search.trim().toLowerCase();
    if (!q) return CPNS_FORMATIONS;
    return CPNS_FORMATIONS.filter(
      (f) =>
        f.name.toLowerCase().includes(q) ||
        f.skbFocus.toLowerCase().includes(q) ||
        f.exampleAgencies.toLowerCase().includes(q) ||
        f.group.toLowerCase().includes(q)
    );
  }, [search]);

  function handleSubmit(e: React.FormEvent) {
    e.preventDefault();
    setError(null);
    setSaved(false);

    void run(async () => {
      const res = await saveUserFormationProfile({
        trackType,
        formationCode,
        targetAgency,
        targetRole,
      });

      if (!res.ok) {
        setError(res.error ?? "Gagal menyimpan target formasi.");
        return;
      }

      setSaved(true);
      router.refresh();
    });
  }

  return (
    <form
      onSubmit={handleSubmit}
      className="rounded-3xl border border-[var(--border)] bg-[var(--bg)] p-6 sm:p-7 space-y-7 card-elevated"
    >
      <div className="flex items-center gap-3">
        <span className="h-10 w-10 rounded-xl bg-[var(--surface-tint)] text-[var(--accent)] flex items-center justify-center shrink-0">
          <Target className="h-5 w-5" />
        </span>
        <div>
          <h2 className="font-display text-lg sm:text-xl font-extrabold tracking-tight">
            Target Formasi &amp; Passing Grade
          </h2>
          <p className="text-sm text-[var(--text-muted)]">
            Jalur kebutuhan mengatur ambang batas SKD; jabatan menyesuaikan
            materi dan latihan SKB.
          </p>
        </div>
      </div>

      {error ? (
        <div
          role="alert"
          className="rounded-xl border border-red-600/30 bg-red-600/10 p-4 text-sm text-red-700 dark:text-red-400"
        >
          {error}
        </div>
      ) : null}

      {saved ? (
        <div
          role="status"
          className="rounded-xl border border-green-600/30 bg-green-600/10 p-4 text-sm text-green-700 dark:text-green-400 flex items-center gap-2"
        >
          <CheckCircle2 className="h-4 w-4 shrink-0" />
          Target formasi tersimpan. Materi SKB dan ambang batas SKD sudah
          diperbarui.
        </div>
      ) : null}

      {/* 1. Jalur Kebutuhan */}
      <section className="space-y-3">
        <div>
          <h3 className="text-sm font-bold">1. Jalur Kebutuhan</h3>
          <p className="text-xs text-[var(--text-muted)] mt-0.5">
            Menentukan ambang batas kelulusan SKD sesuai KepmenPANRB terbaru.
          </p>
        </div>

        <div className="grid gap-3 sm:grid-cols-2">
          {SELECTION_TRACKS.map((t) => {
            const active = trackType === t.code;
            return (
              <button
                key={t.code}
                type="button"
                disabled={isLocked}
                onClick={() => {
                  setTrackType(t.code);
                  setSaved(false);
                }}
                className={cn(
                  "rounded-2xl border p-4 text-left transition-colors",
                  active
                    ? "border-[var(--accent)] bg-[var(--surface-tint)]"
                    : "border-[var(--border)] bg-[var(--bg)] hover:bg-[var(--surface)]"
                )}
              >
                <p className="text-sm font-bold">{t.label}</p>
                <p className="text-xs text-[var(--text-muted)] mt-1 tabular-nums">
                  {t.passingSummary}
                </p>
              </button>
            );
          })}
        </div>
      </section>

      {/* 2. Jabatan / Formasi Target SSCASN */}
      <section className="space-y-4">
        <div className="flex flex-wrap items-end justify-between gap-3">
          <div>
            <h3 className="text-sm font-bold">
              2. Jabatan / Formasi Target (Sesuai SSCASN)
            </h3>
            <p className="text-xs text-[var(--text-muted)] mt-0.5">
              Dikelompokkan berdasarkan rumpun Tenaga Teknis, Kesehatan, dan
              Pendidik.
            </p>
          </div>
          <Input
            type="search"
            value={search}
            onChange={(e) => setSearch(e.target.value)}
            placeholder="Cari jabatan atau instansi (misal: Pranata Komputer, BPS)..."
            className="w-full sm:w-72"
            aria-label="Cari jabatan atau formasi"
          />
        </div>

        <div className="space-y-5">
          {SSCASN_GROUPS.map((group) => {
            const items = filteredFormations.filter((f) => f.group === group);
            if (items.length === 0) return null;
            return (
              <div key={group} className="space-y-2.5">
                <p className="text-xs font-bold text-[var(--text-muted)] uppercase tracking-wider">
                  {group}
                </p>
                <div className="grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
                  {items.map((f) => {
                    const active = formationCode === f.code;
                    return (
                      <button
                        key={f.code}
                        type="button"
                        disabled={isLocked}
                        onClick={() => {
                          setFormationCode(f.code);
                          setSaved(false);
                        }}
                        className={cn(
                          "rounded-2xl border p-4 text-left transition-colors flex flex-col justify-between gap-2.5",
                          active
                            ? "border-[var(--accent)] bg-[var(--surface-tint)]"
                            : "border-[var(--border)] bg-[var(--bg)] hover:bg-[var(--surface)]"
                        )}
                      >
                        <div className="space-y-1">
                          <span className="text-sm font-bold leading-snug block">
                            {f.name}
                          </span>
                          <p className="text-xs text-[var(--text-muted)]">
                            Instansi: {f.exampleAgencies}
                          </p>
                          <p className="text-xs text-[var(--text-muted)] line-clamp-2">
                            SKB: {f.skbFocus}
                          </p>
                        </div>
                        <div className="flex items-center justify-between gap-2 pt-1">
                          <Badge variant={active ? "accent" : "neutral"}>
                            {formatFormationQuota(f)}
                          </Badge>
                        </div>
                      </button>
                    );
                  })}
                </div>
              </div>
            );
          })}
        </div>
      </section>

      {/* 3. Detail Instansi & Jabatan Target (Opsional) */}
      <section className="rounded-2xl border border-[var(--border)] bg-[var(--surface)] p-4 sm:p-5 space-y-3">
        <p className="text-sm font-bold">
          3. Catatan Instansi &amp; Jabatan Target (Opsional)
        </p>
        <div className="grid gap-3.5 sm:grid-cols-2">
          <div className="space-y-1.5">
            <label
              htmlFor="target-agency"
              className="text-sm font-semibold text-[var(--text)]"
            >
              Instansi Target
            </label>
            <Input
              id="target-agency"
              value={targetAgency}
              onChange={(e) => {
                setTargetAgency(e.target.value);
                setSaved(false);
              }}
              placeholder="Misal: Kemenkumham, BPS, Kemenkes"
              disabled={isLocked}
            />
          </div>
          <div className="space-y-1.5">
            <label
              htmlFor="target-role"
              className="text-sm font-semibold text-[var(--text)]"
            >
              Jabatan Target
            </label>
            <Input
              id="target-role"
              value={targetRole}
              onChange={(e) => {
                setTargetRole(e.target.value);
                setSaved(false);
              }}
              placeholder="Misal: Pranata Komputer, Auditor"
              disabled={isLocked}
            />
          </div>
        </div>
      </section>

      {/* Ringkasan & Tombol Simpan */}
      <div className="rounded-2xl border border-[var(--border)] bg-[var(--surface)] p-4 sm:p-5 flex flex-wrap items-center justify-between gap-4">
        <div className="space-y-0.5 text-sm">
          <p className="font-bold text-[var(--text)]">
            {selectedFormation?.name ?? "Belum dipilih"} (
            {selectedTrack.shortLabel})
          </p>
          <p className="text-xs text-[var(--text-muted)]">
            Target SKD: {selectedTrack.passingSummary}
          </p>
        </div>
        <Button type="submit" variant="primary" disabled={isLocked}>
          {isLocked ? (
            <Loader2 className="h-4 w-4 animate-spin" />
          ) : (
            <Save className="h-4 w-4" />
          )}
          Simpan Target Formasi
        </Button>
      </div>
    </form>
  );
}
