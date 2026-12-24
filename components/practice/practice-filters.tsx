"use client";

import * as React from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { Bookmark, Loader2, RotateCcw, Shuffle } from "lucide-react";
import { ALL_CATEGORIES } from "@/lib/constants";
import type { Category } from "@/types/database";
import { cn } from "@/lib/utils";

const LIMITS = [5, 10, 20, 30] as const;

interface PracticeFiltersProps {
  activeCategory?: Category;
  activeSubTopic?: string;
  activeBatch?: number;
  activeLimit: number;
  bookmarksOnly: boolean;
  subTopics: string[];
  batchYears: number[];
  bookmarkCount: number;
}

function buildHref(params: {
  category?: Category;
  subTopic?: string;
  batch?: number;
  limit: number;
  bookmarksOnly: boolean;
}): string {
  const qs = new URLSearchParams();
  if (params.category) qs.set("category", params.category);
  if (params.subTopic) qs.set("subTopic", params.subTopic);
  if (params.batch) qs.set("batch", String(params.batch));
  if (params.limit !== 10) qs.set("limit", String(params.limit));
  if (params.bookmarksOnly) qs.set("mode", "bookmarks");
  const str = qs.toString();
  return str ? `/practice?${str}` : "/practice";
}

function pillClass(active: boolean): string {
  return cn(
    "inline-flex h-9 items-center gap-1.5 rounded-full border px-4 text-sm font-semibold transition-all duration-150 whitespace-nowrap",
    active
      ? "border-[var(--accent)] bg-[var(--accent)] text-[var(--accent-fg)]"
      : "border-[var(--border)] bg-[var(--bg)] text-[var(--text-muted)] hover:text-[var(--text)] hover:border-[var(--accent)]"
  );
}

const selectClass =
  "h-10 rounded-xl border border-[var(--border)] bg-[var(--bg)] px-3 text-sm font-medium text-[var(--text)] focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[var(--accent)]";

export function PracticeFilters({
  activeCategory,
  activeSubTopic,
  activeBatch,
  activeLimit,
  bookmarksOnly,
  subTopics,
  batchYears,
  bookmarkCount,
}: PracticeFiltersProps) {
  const router = useRouter();
  const [isShuffling, startShuffle] = React.useTransition();
  const shuffleLockRef = React.useRef(false);
  const hasActiveFilter = Boolean(
    activeCategory || activeSubTopic || activeBatch || bookmarksOnly
  );

  function handleShuffle() {
    if (shuffleLockRef.current || isShuffling) return;
    shuffleLockRef.current = true;
    startShuffle(() => {
      router.refresh();
    });
    window.setTimeout(() => {
      shuffleLockRef.current = false;
    }, 600);
  }

  return (
    <div className="rounded-2xl border border-[var(--border)] bg-[var(--surface)] p-4 space-y-3 card-elevated">
      {/* Baris 1: Kategori + Bookmark */}
      <div className="flex flex-wrap items-center justify-between gap-2">
        <div className="flex flex-wrap items-center gap-1.5">
          <Link
            href={buildHref({
              category: undefined,
              subTopic: undefined,
              batch: activeBatch,
              limit: activeLimit,
              bookmarksOnly,
            })}
            className={pillClass(!activeCategory)}
          >
            Semua
          </Link>
          {ALL_CATEGORIES.map((cat) => (
            <Link
              key={cat}
              href={buildHref({
                category: cat,
                subTopic: undefined,
                batch: activeBatch,
                limit: activeLimit,
                bookmarksOnly,
              })}
              className={pillClass(activeCategory === cat)}
            >
              {cat}
            </Link>
          ))}
        </div>

        <Link
          href={buildHref({
            category: activeCategory,
            subTopic: activeSubTopic,
            batch: activeBatch,
            limit: activeLimit,
            bookmarksOnly: !bookmarksOnly,
          })}
          className={pillClass(bookmarksOnly)}
        >
          <Bookmark className="h-3.5 w-3.5" />
          <span>Tersimpan</span>
          <span className="tabular-nums opacity-80">({bookmarkCount})</span>
        </Link>
      </div>

      {/* Baris 2: Dropdown ringkas Sub-topik, Batch, Jumlah */}
      <div className="flex flex-wrap items-center gap-2 pt-2 border-t border-[var(--border)]">
        <select
          aria-label="Filter sub-topik"
          className={cn(selectClass, "flex-1 min-w-[160px] max-w-xs")}
          value={activeSubTopic ?? ""}
          onChange={(e) => {
            router.push(
              buildHref({
                category: activeCategory,
                subTopic: e.target.value || undefined,
                batch: activeBatch,
                limit: activeLimit,
                bookmarksOnly,
              })
            );
          }}
        >
          <option value="">Semua Sub-topik</option>
          {subTopics.map((topic) => (
            <option key={topic} value={topic}>
              {topic}
            </option>
          ))}
        </select>

        {batchYears.length > 0 ? (
          <select
            aria-label="Filter batch tahun"
            className={selectClass}
            value={activeBatch ? String(activeBatch) : ""}
            onChange={(e) => {
              router.push(
                buildHref({
                  category: activeCategory,
                  subTopic: activeSubTopic,
                  batch: e.target.value ? Number(e.target.value) : undefined,
                  limit: activeLimit,
                  bookmarksOnly,
                })
              );
            }}
          >
            <option value="">Semua Batch</option>
            {batchYears.map((year) => (
              <option key={year} value={String(year)}>
                Batch {year}
              </option>
            ))}
          </select>
        ) : null}

        <select
          aria-label="Jumlah soal"
          className={selectClass}
          value={String(activeLimit)}
          onChange={(e) => {
            router.push(
              buildHref({
                category: activeCategory,
                subTopic: activeSubTopic,
                batch: activeBatch,
                limit: Number(e.target.value),
                bookmarksOnly,
              })
            );
          }}
        >
          {LIMITS.map((num) => (
            <option key={num} value={String(num)}>
              {num} soal
            </option>
          ))}
        </select>

        <button
          type="button"
          disabled={isShuffling}
          onClick={handleShuffle}
          className="inline-flex h-10 items-center gap-1.5 rounded-xl border border-[var(--border)] bg-[var(--bg)] px-3.5 text-sm font-semibold text-[var(--text)] hover:border-[var(--accent)] transition-colors disabled:opacity-50 disabled:pointer-events-none"
        >
          {isShuffling ? (
            <Loader2 className="h-4 w-4 animate-spin text-[var(--accent)]" />
          ) : (
            <Shuffle className="h-4 w-4 text-[var(--accent)]" />
          )}
          {isShuffling ? "Mengacak..." : "Acak Soal"}
        </button>

        {hasActiveFilter ? (
          <Link
            href="/practice"
            className="ml-auto inline-flex h-10 items-center gap-1.5 rounded-xl px-3 text-sm font-semibold text-[var(--text-muted)] hover:text-[var(--text)]"
          >
            <RotateCcw className="h-4 w-4" />
            Reset
          </Link>
        ) : null}
      </div>
    </div>
  );
}
