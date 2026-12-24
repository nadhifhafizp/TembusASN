"use client";

import * as React from "react";
import { Activity, BookOpen, ClipboardCheck, Users } from "lucide-react";
import type { PublicPlatformStats } from "@/lib/queries/public-stats";

const POLL_MS = 10_000;

function formatNum(value: number | null): string {
  if (value === null) return "-";
  return value.toLocaleString("id-ID");
}

function formatClock(iso: string): string {
  try {
    return new Date(iso).toLocaleTimeString("id-ID", {
      hour: "2-digit",
      minute: "2-digit",
      second: "2-digit",
    });
  } catch {
    return "";
  }
}

export function LiveStatsStrip({
  initialStats,
}: {
  initialStats: PublicPlatformStats;
}) {
  const [stats, setStats] = React.useState<PublicPlatformStats>(initialStats);
  const [mounted, setMounted] = React.useState(false);

  React.useEffect(() => {
    setMounted(true);

    const refresh = async () => {
      if (document.visibilityState !== "visible") return;
      try {
        const res = await fetch("/api/public-stats", { cache: "no-store" });
        if (!res.ok) return;
        const fresh = (await res.json()) as PublicPlatformStats;
        setStats(fresh);
      } catch {
        // Pertahankan data terakhir jika jaringan sedang terganggu
      }
    };

    const timer = window.setInterval(() => void refresh(), POLL_MS);
    const onFocus = () => void refresh();
    window.addEventListener("focus", onFocus);

    return () => {
      window.clearInterval(timer);
      window.removeEventListener("focus", onFocus);
    };
  }, []);

  const items = [
    {
      label: "Peserta Terdaftar",
      value: formatNum(stats.registeredUsers),
      sub:
        stats.activeToday !== null
          ? `${formatNum(stats.activeToday)} aktif 24 jam terakhir`
          : "Akun terdaftar di platform",
      icon: Users,
    },
    {
      label: "Sedang Aktif",
      value: formatNum(stats.onlineNow),
      sub:
        stats.activeExams !== null && stats.activeExams > 0
          ? `${formatNum(stats.activeExams)} sedang mengerjakan CAT`
          : "Pengguna aktif 5 menit terakhir",
      icon: Activity,
      live: true,
    },
    {
      label: "Sesi Tryout",
      value: formatNum(stats.totalAttempts),
      sub: "Total simulasi CAT berjalan & selesai",
      icon: ClipboardCheck,
    },
    {
      label: "Bank Soal & Modul",
      value:
        stats.totalQuestions > 0 ? formatNum(stats.totalQuestions) : "-",
      sub:
        stats.totalMaterials > 0
          ? `${formatNum(stats.totalMaterials)} modul materi terpublikasi`
          : "SKD, SKB, dan PPPK",
      icon: BookOpen,
    },
  ];

  return (
    <section
      id="statistik"
      aria-label="Statistik real-time platform"
      className="rounded-3xl border border-[var(--border)] bg-[var(--surface)] overflow-hidden card-elevated"
    >
      <div className="px-6 py-3.5 border-b border-[var(--border)] flex flex-wrap items-center justify-between gap-2 text-sm">
        <div className="flex items-center gap-2 font-bold text-[var(--text)]">
          <span
            aria-hidden="true"
            className="h-2.5 w-2.5 rounded-full bg-[var(--answered)]"
          />
          <span>Aktivitas Real-Time</span>
        </div>
        <span className="text-xs font-medium text-[var(--text-muted)] tabular-nums">
          {mounted && stats.liveReady
            ? `Sinkron ${formatClock(stats.updatedAt)}`
            : "Data langsung dari database"}
        </span>
      </div>

      <div className="grid grid-cols-2 lg:grid-cols-4 divide-y lg:divide-y-0 divide-x divide-[var(--border)]">
        {items.map((item) => {
          const Icon = item.icon;
          return (
            <div
              key={item.label}
              className="p-5 sm:p-6 bg-[var(--bg)] flex flex-col justify-between gap-3"
            >
              <div className="flex items-center justify-between gap-2">
                <span className="text-sm font-semibold text-[var(--text-muted)]">
                  {item.label}
                </span>
                <Icon
                  className={
                    item.live
                      ? "h-4.5 w-4.5 text-[var(--answered)]"
                      : "h-4.5 w-4.5 text-[var(--text-muted)]"
                  }
                />
              </div>
              <div>
                <p className="font-display text-3xl sm:text-4xl font-extrabold tracking-tight tabular-nums">
                  {item.value}
                </p>
                <p className="text-xs text-[var(--text-muted)] mt-1">
                  {item.sub}
                </p>
              </div>
            </div>
          );
        })}
      </div>
    </section>
  );
}
