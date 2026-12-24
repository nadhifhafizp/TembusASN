import Link from "next/link";
import { ArrowRight, BookOpen, ClipboardCheck, ListChecks } from "lucide-react";
import { Badge } from "@/components/ui/badge";
import { SKD_DEFAULTS } from "@/lib/constants";
import { getDashboardStats } from "@/lib/queries/dashboard";
import { getCurrentUserProfile } from "@/lib/queries/profile";
import { getCurrentUser } from "@/lib/supabase/auth";

function resolveUserName(
  displayName?: string | null,
  metaName?: unknown,
  email?: string | null
): string {
  if (displayName?.trim()) return displayName.trim();
  if (typeof metaName === "string" && metaName.trim()) return metaName.trim();
  if (email?.trim()) return email.split("@")[0];
  return "Pejuang ASN";
}

export default async function DashboardPage() {
  const [stats, profile, user] = await Promise.all([
    getDashboardStats(),
    getCurrentUserProfile(),
    getCurrentUser(),
  ]);

  const userName = resolveUserName(
    profile?.displayName,
    user?.user_metadata?.full_name,
    user?.email
  );

  const activeAttempt = stats.recentAttempts.find(
    (a) => a.status === "in_progress"
  );
  const lastCompleted = stats.recentAttempts.find(
    (a) => a.status === "completed"
  );
  const lastScore = lastCompleted
    ? (lastCompleted.score_twk ?? 0) +
      (lastCompleted.score_tiu ?? 0) +
      (lastCompleted.score_tkp ?? 0)
    : null;

  const cta = activeAttempt
    ? {
        href: `/exam/${activeAttempt.id}`,
        label: "Lanjutkan Tryout",
        subtitle: `Ada sesi "${activeAttempt.examTitle}" yang belum selesai.`,
      }
    : {
        href: "/learn",
        label: "Mulai Belajar",
        subtitle: profile?.formation
          ? `Target formasi: ${profile.formation.shortName} · Jalur ${profile.track.shortLabel}`
          : "Pilih materi 2026, latihan HOTS, atau simulasi CAT 110 soal.",
      };

  const hasUnfinishedModules =
    stats.materialCount === 0 || stats.completedModuleCount < stats.materialCount;

  const journeySteps = [
    {
      step: "01",
      label: "Materi 2026",
      meta: `${stats.completedModuleCount}/${stats.materialCount} modul tuntas`,
      href: "/learn",
      icon: BookOpen,
      active: !activeAttempt && hasUnfinishedModules,
    },
    {
      step: "02",
      label: "Latihan HOTS",
      meta:
        stats.bookmarkCount > 0
          ? `${stats.bookmarkCount} soal tersimpan`
          : "Drill per sub-topik",
      href: "/practice",
      icon: ListChecks,
      active: false,
    },
    {
      step: "03",
      label: "Tryout CAT",
      meta:
        lastScore !== null ? `Skor terakhir ${lastScore}` : "110 soal · 100 mnt",
      href: "/exam",
      icon: ClipboardCheck,
      active: Boolean(activeAttempt) || !hasUnfinishedModules,
    },
  ];

  const tracks = [
    {
      code: "SKD",
      title: "TWK, TIU, TKP",
      subtitle: profile
        ? `Jalur ${profile.track.shortLabel} · ${profile.track.passingSummary}`
        : "Ambang batas 65 / 80 / 166",
      learnHref: "/learn?category=TWK",
      practiceHref: "/practice?category=TWK",
    },
    {
      code: "SKB",
      title: profile?.formation
        ? profile.formation.shortName
        : "Kompetensi Bidang",
      subtitle: profile?.formation
        ? "Materi dan latihan sesuai jabatan pilihanmu"
        : "Atur jabatan dulu di Target Formasi",
      learnHref: "/learn?category=SKB",
      practiceHref: "/practice?category=SKB",
    },
    {
      code: "SKT",
      title: "Teknis PPPK",
      subtitle: "Manajerial, sosial kultural, wawancara ASN",
      learnHref: "/learn?category=SKT",
      practiceHref: "/practice?category=SKT",
    },
  ];

  return (
    <div className="space-y-7">
      {stats.error ? (
        <div
          role="alert"
          className="rounded-2xl border border-red-600/30 bg-red-600/10 p-4 text-sm text-red-700 dark:text-red-400"
        >
          {stats.error}
        </div>
      ) : null}

      {/* Sambutan Cerah & Ramah */}
      <section className="rounded-3xl border border-[var(--accent)]/25 bg-[var(--surface-tint)] p-6 sm:p-8 flex flex-col sm:flex-row sm:items-center justify-between gap-5 card-elevated">
        <div className="space-y-1.5 min-w-0">
          <h1 className="font-display text-2xl sm:text-3xl font-extrabold tracking-tight leading-tight truncate">
            Halo, {userName}!
          </h1>
          <p className="text-[15px] text-[var(--text-muted)]">{cta.subtitle}</p>
        </div>
        <Link
          href={cta.href}
          className="inline-flex h-12 shrink-0 items-center justify-center gap-2 rounded-2xl bg-[var(--accent)] px-6 text-[15px] font-bold text-[var(--accent-fg)] hover:opacity-95 active:scale-[0.98] transition-all"
        >
          {cta.label}
          <ArrowRight className="h-4.5 w-4.5" />
        </Link>
      </section>

      {/* Alur 3 Langkah Interaktif */}
      <section aria-label="Alur belajar" className="grid gap-4 sm:grid-cols-3">
        {journeySteps.map((item) => {
          const Icon = item.icon;
          return (
            <Link
              key={item.step}
              href={item.href}
              className={`rounded-2xl border p-5 transition-all duration-150 hover:-translate-y-0.5 card-elevated flex items-center gap-4 ${
                item.active
                  ? "border-[var(--accent)] bg-[var(--surface)]"
                  : "border-[var(--border)] bg-[var(--bg)] hover:border-[var(--accent)]"
              }`}
            >
              <span
                className={`h-11 w-11 shrink-0 rounded-2xl flex items-center justify-center ${
                  item.active
                    ? "bg-[var(--accent)] text-[var(--accent-fg)]"
                    : "bg-[var(--surface-tint)] text-[var(--accent)]"
                }`}
              >
                <Icon className="h-5 w-5" />
              </span>
              <div className="min-w-0">
                <p className="text-base font-bold">{item.label}</p>
                <p className="text-sm text-[var(--text-muted)] tabular-nums truncate">
                  {item.meta}
                </p>
              </div>
            </Link>
          );
        })}
      </section>

      {/* Baris Bawah: Jalur Belajar + Skor Terakhir & Ambang Batas */}
      <section className="grid gap-5 lg:grid-cols-3">
        <div className="lg:col-span-2 rounded-3xl border border-[var(--border)] bg-[var(--bg)] divide-y divide-[var(--border)] card-elevated overflow-hidden">
          <div className="px-6 py-4 bg-[var(--surface)] flex items-center justify-between">
            <h2 className="text-base font-bold">Jalur Belajar</h2>
            <Link
              href="/profile"
              className="text-sm font-semibold text-[var(--accent)] hover:underline"
            >
              {profile?.formation ? profile.formation.shortName : "Atur Formasi"}
            </Link>
          </div>
          {tracks.map((track) => (
            <div
              key={track.code}
              className="px-6 py-4 flex flex-wrap items-center justify-between gap-4"
            >
              <div className="min-w-0">
                <div className="flex items-center gap-2.5">
                  <Badge variant="accent">{track.code}</Badge>
                  <p className="text-base font-bold truncate">{track.title}</p>
                </div>
                <p className="text-sm text-[var(--text-muted)] mt-1 truncate">
                  {track.subtitle}
                </p>
              </div>
              <div className="flex items-center gap-2 shrink-0">
                <Link
                  href={track.learnHref}
                  className="inline-flex h-9 items-center rounded-xl border border-[var(--border)] px-3.5 text-sm font-semibold hover:bg-[var(--surface)] transition-colors"
                >
                  Materi
                </Link>
                <Link
                  href={track.practiceHref}
                  className="inline-flex h-9 items-center rounded-xl bg-[var(--surface-tint)] text-[var(--accent)] px-3.5 text-sm font-semibold hover:opacity-90 transition-opacity"
                >
                  Latihan
                </Link>
              </div>
            </div>
          ))}
        </div>

        {/* Skor Terakhir + Ambang Batas */}
        <div className="rounded-3xl border border-[var(--border)] bg-[var(--bg)] p-6 flex flex-col justify-between gap-6 card-elevated">
          <div className="space-y-2.5">
            <div className="flex items-center justify-between">
              <h2 className="text-base font-bold">Skor Terakhir</h2>
              <Link
                href="/ranking"
                className="text-sm font-semibold text-[var(--accent)] hover:underline"
              >
                Peringkat
              </Link>
            </div>
            {lastCompleted && lastScore !== null ? (
              <div className="space-y-2 pt-1">
                <div className="flex items-baseline gap-2 tabular-nums">
                  <span className="font-display text-4xl font-extrabold">
                    {lastScore}
                  </span>
                  <span className="text-sm text-[var(--text-muted)]">poin</span>
                </div>
                <p className="text-sm text-[var(--text-muted)] tabular-nums">
                  TWK {lastCompleted.score_twk ?? 0} · TIU{" "}
                  {lastCompleted.score_tiu ?? 0} · TKP{" "}
                  {lastCompleted.score_tkp ?? 0}
                </p>
                <Link
                  href={`/exam/${lastCompleted.id}/result`}
                  className="inline-block text-sm font-semibold text-[var(--accent)] hover:underline pt-1"
                >
                  Lihat pembahasan
                </Link>
              </div>
            ) : (
              <p className="text-sm text-[var(--text-muted)] pt-1 leading-relaxed">
                Belum ada skor tryout. Coba 1 paket untuk masuk peringkat SKD.
              </p>
            )}
          </div>

          <div className="pt-5 border-t border-[var(--border)] space-y-3">
            <div className="flex items-center justify-between gap-2">
              <p className="text-sm font-semibold text-[var(--text-muted)]">
                Ambang Batas ({profile?.track.shortLabel ?? "Umum"})
              </p>
              <Link
                href="/profile"
                className="text-sm font-semibold text-[var(--accent)] hover:underline"
              >
                Ubah
              </Link>
            </div>
            {profile?.track.ruleType === "cumulative" ? (
              <div className="grid grid-cols-2 gap-2.5 tabular-nums text-center">
                <div className="rounded-xl bg-[var(--surface)] border border-[var(--border)] py-2.5">
                  <p className="text-xs text-[var(--text-muted)]">Total Min</p>
                  <p className="text-base font-bold">
                    {profile.track.minTotal}
                  </p>
                </div>
                <div className="rounded-xl bg-[var(--surface)] border border-[var(--border)] py-2.5">
                  <p className="text-xs text-[var(--text-muted)]">TIU Min</p>
                  <p className="text-base font-bold">{profile.track.minTiu}</p>
                </div>
              </div>
            ) : (
              <div className="grid grid-cols-3 gap-2.5 tabular-nums text-center">
                <div className="rounded-xl bg-[var(--surface)] border border-[var(--border)] py-2.5">
                  <p className="text-xs text-[var(--text-muted)]">TWK</p>
                  <p className="text-base font-bold">
                    {SKD_DEFAULTS.passingGrades.TWK}
                  </p>
                </div>
                <div className="rounded-xl bg-[var(--surface)] border border-[var(--border)] py-2.5">
                  <p className="text-xs text-[var(--text-muted)]">TIU</p>
                  <p className="text-base font-bold">
                    {SKD_DEFAULTS.passingGrades.TIU}
                  </p>
                </div>
                <div className="rounded-xl bg-[var(--surface)] border border-[var(--border)] py-2.5">
                  <p className="text-xs text-[var(--text-muted)]">TKP</p>
                  <p className="text-base font-bold">
                    {SKD_DEFAULTS.passingGrades.TKP}
                  </p>
                </div>
              </div>
            )}
          </div>
        </div>
      </section>
    </div>
  );
}
