"use client";

import * as React from "react";
import { useRouter } from "next/navigation";
import { CheckCircle2, Loader2, Save } from "lucide-react";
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
  const [displayName, setDisplayName] = React.useState<string>(
    initialProfile?.displayName ?? ""
  );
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
        displayName,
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
    <form onSubmit={handleSubmit} className="space-y-6">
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

      {/* 1. Jalur Kebutuhan (Memengaruhi Passing Grade SKD) */}
      <section className="space-y-3">
        <div>
          <h2 className="text-sm font-semibold">1. Jalur Kebutuhan</h2>
          <p className="text-xs text-[var(--text-muted)] mt-0.5">
            Menentukan ambang batas kelulusan SKD.
          </p>
        </div>

        <div className="grid gap-2.5 sm:grid-cols-2">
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
                  "rounded-xl border p-3.5 text-left transition-colors",
                  active
                    ? "border-[var(--accent)] bg-[var(--surface)]"
                    : "border-[var(--border)] bg-[var(--bg)] hover:bg-[var(--surface)]"
                )}
              >
                <p className="text-sm font-semibold">{t.label}</p>
                <p className="text-xs text-[var(--text-muted)] mt-1 tabular-nums">
                  {t.passingSummary}
                </p>
              </button>
            );
          })}
        </div>
      </section>

      {/* 2. Rumpun Jabatan & Formasi Sesuai SSCASN (Menentukan Fokus SKB) */}
      <section className="space-y-4">
        <div className="flex flex-wrap items-end justify-between gap-3">
          <div>
            <h2 className="text-sm font-semibold">
              2. Jabatan / Formasi Target Sesuai SSCASN (Menentukan Materi &amp;
              Soal SKB)
            </h2>
            <p className="text-xs text-[var(--text-muted)] mt-0.5">
              Dikelompokkan berdasarkan rumpun jabatan di portal SSCASN
              (Tenaga Teknis, Kesehatan, dan Pendidik).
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
                <p className="text-xs font-semibold text-[var(--text-muted)] uppercase tracking-wider">
                  {group}
                </p>
                <div className="grid gap-2.5 sm:grid-cols-2 lg:grid-cols-3">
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
                          "rounded-xl border p-3.5 text-left transition-colors flex flex-col justify-between gap-2",
                          active
                            ? "border-[var(--accent)] bg-[var(--surface)]"
                            : "border-[var(--border)] bg-[var(--bg)] hover:bg-[var(--surface)]"
                        )}
                      >
                        <div className="space-y-1">
                          <span className="text-xs font-semibold leading-snug block">
                            {f.name}
                          </span>
                          <p className="text-[11px] text-[var(--text-muted)]">
                            Instansi: {f.exampleAgencies}
                          </p>
                          <p className="text-[11px] text-[var(--text-muted)] line-clamp-2">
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

      {/* 3. Nama Peringkat & Detail Target (Opsional) */}
      <section className="rounded-xl border border-[var(--border)] bg-[var(--surface)] p-4 space-y-3">
        <p className="text-sm font-semibold">
          3. Nama Peringkat &amp; Detail Target (Opsional)
        </p>
        <div className="grid gap-3 sm:grid-cols-3">
          <div className="space-y-1">
            <label
              htmlFor="display-name"
              className="text-xs font-medium text-[var(--text)]"
            >
              Nama di Papan Peringkat
            </label>
            <Input
              id="display-name"
              value={displayName}
              onChange={(e) => {
                setDisplayName(e.target.value);
                setSaved(false);
              }}
              placeholder="Nama tampilanmu"
              disabled={isLocked}
            />
          </div>
          <div className="space-y-1">
            <label
              htmlFor="target-agency"
              className="text-xs font-medium text-[var(--text)]"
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
          <div className="space-y-1">
            <label
              htmlFor="target-role"
              className="text-xs font-medium text-[var(--text)]"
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
      <div className="rounded-xl border border-[var(--border)] bg-[var(--bg)] p-4 flex flex-wrap items-center justify-between gap-4">
        <div className="space-y-0.5 text-xs">
          <p className="font-semibold text-[var(--text)]">
            {selectedFormation?.name ?? "Belum dipilih"} ({selectedTrack.shortLabel})
          </p>
          <p className="text-[var(--text-muted)]">
            Target SKD: {selectedTrack.passingSummary}
          </p>
        </div>
        <Button type="submit" variant="secondary" disabled={isLocked}>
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
