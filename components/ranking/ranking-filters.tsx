"use client";

import * as React from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { Loader2, RefreshCw } from "lucide-react";
import type { RankingExamOption } from "@/lib/queries/ranking";
import { cn } from "@/lib/utils";

interface RankingFiltersProps {
  exams: RankingExamOption[];
  activeExamId?: string;
  scope: "all" | "formation";
  formationLabel?: string | null;
}

function buildHref(params: { examId?: string; scope: "all" | "formation" }) {
  const qs = new URLSearchParams();
  if (params.examId) qs.set("examId", params.examId);
  if (params.scope === "formation") qs.set("scope", "formation");
  const str = qs.toString();
  return str ? `/ranking?${str}` : "/ranking";
}

export function RankingFilters({
  exams,
  activeExamId,
  scope,
  formationLabel,
}: RankingFiltersProps) {
  const router = useRouter();
  const [isPending, startTransition] = React.useTransition();
  const refreshLockRef = React.useRef(false);

  function handleRefresh() {
    if (refreshLockRef.current || isPending) return;
    refreshLockRef.current = true;
    startTransition(() => router.refresh());
    window.setTimeout(() => {
      refreshLockRef.current = false;
    }, 600);
  }

  return (
    <div className="rounded-2xl border border-[var(--border)] bg-[var(--surface)] p-3.5 flex flex-wrap items-center justify-between gap-3 card-elevated">
      <div className="flex flex-wrap items-center gap-2.5 flex-1 min-w-[220px]">
        <select
          aria-label="Filter paket tryout"
          value={activeExamId ?? ""}
          onChange={(e) => {
            router.push(
              buildHref({
                examId: e.target.value || undefined,
                scope,
              })
            );
          }}
          className="h-10 rounded-xl border border-[var(--border)] bg-[var(--bg)] px-3 text-sm font-medium text-[var(--text)] flex-1 min-w-[180px] max-w-sm focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[var(--accent)]"
        >
          <option value="">Semua Paket Tryout</option>
          {exams.map((exam) => (
            <option key={exam.id} value={exam.id}>
              {exam.title}
            </option>
          ))}
        </select>

        <div className="inline-flex rounded-xl border border-[var(--border)] bg-[var(--bg)] p-1">
          <Link
            href={buildHref({ examId: activeExamId, scope: "all" })}
            className={cn(
              "inline-flex h-8 items-center rounded-lg px-3.5 text-sm font-semibold transition-colors",
              scope === "all"
                ? "bg-[var(--accent)] text-[var(--accent-fg)]"
                : "text-[var(--text-muted)] hover:text-[var(--text)]"
            )}
          >
            Nasional
          </Link>
          {formationLabel ? (
            <Link
              href={buildHref({ examId: activeExamId, scope: "formation" })}
              className={cn(
                "inline-flex h-8 items-center rounded-lg px-3.5 text-sm font-semibold transition-colors",
                scope === "formation"
                  ? "bg-[var(--accent)] text-[var(--accent-fg)]"
                  : "text-[var(--text-muted)] hover:text-[var(--text)]"
              )}
            >
              {formationLabel}
            </Link>
          ) : (
            <Link
              href="/profile"
              className="inline-flex h-8 items-center rounded-lg px-3.5 text-sm font-semibold text-[var(--text-muted)] hover:text-[var(--text)]"
            >
              Atur Formasi
            </Link>
          )}
        </div>
      </div>

      <button
        type="button"
        disabled={isPending}
        onClick={handleRefresh}
        className="inline-flex h-10 items-center gap-1.5 rounded-xl border border-[var(--border)] bg-[var(--bg)] px-3.5 text-sm font-semibold text-[var(--text)] hover:border-[var(--accent)] transition-colors disabled:opacity-50"
      >
        {isPending ? (
          <Loader2 className="h-4 w-4 animate-spin text-[var(--accent)]" />
        ) : (
          <RefreshCw className="h-4 w-4 text-[var(--text-muted)]" />
        )}
        Perbarui
      </button>
    </div>
  );
}
