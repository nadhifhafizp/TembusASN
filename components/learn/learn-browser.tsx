"use client";

import * as React from "react";
import Link from "next/link";
import {
  CheckCircle2,
  ChevronDown,
  ChevronUp,
  Clock,
  Search,
  X,
} from "lucide-react";
import { Badge } from "@/components/ui/badge";
import { Input } from "@/components/ui/input";
import { ALL_CATEGORIES, CATEGORY_META, SKD_DEFAULTS } from "@/lib/constants";
import { getFormationByCode, matchesFormationSkb } from "@/lib/formations";
import type { MaterialSummary } from "@/lib/queries/materials";
import type { ModuleProgressRow } from "@/lib/queries/progress";
import {
  matchMaterialToSkdPillar,
  SKD_SYLLABUS_2026,
  SYLLABUS_CHANGES_2026,
} from "@/lib/syllabus-2026";
import type { Category } from "@/types/database";
import { cn } from "@/lib/utils";

interface LearnBrowserProps {
  materials: MaterialSummary[];
  progressMap: Record<string, ModuleProgressRow>;
  initialCategory?: Category;
  formationCode?: string | null;
}

const TAB_SHORT_LABEL: Record<Category, string> = {
  TWK: "Wawasan Kebangsaan",
  TIU: "Intelegensia Umum",
  TKP: "Karakteristik Pribadi",
  SKB: "Kompetensi Bidang",
  SKT: "Teknis PPPK",
};

function ModuleRow({
  item,
  prog,
  isSkbMatch,
}: {
  item: MaterialSummary;
  prog?: ModuleProgressRow;
  isSkbMatch: boolean;
}) {
  const isDone = Boolean(prog?.material_read_at && prog?.posttest_completed_at);
  const isStarted = Boolean(
    prog?.pretest_completed_at || prog?.material_read_at
  );

  return (
    <Link
      href={`/learn/${item.slug}`}
      className="group flex flex-wrap sm:flex-nowrap items-center justify-between gap-3 rounded-xl border border-[var(--border)] bg-[var(--bg)] px-4 py-3 hover:border-[var(--accent)] hover:-translate-y-0.5 transition-all"
    >
      <div className="min-w-0 flex items-center gap-3">
        <span
          className={cn(
            "h-2.5 w-2.5 shrink-0 rounded-full",
            isDone
              ? "bg-[var(--answered)]"
              : isStarted
                ? "bg-[var(--flagged)]"
                : "bg-[var(--border)]"
          )}
        />
        <span className="text-[15px] font-semibold text-[var(--text)] group-hover:text-[var(--accent)] transition-colors truncate">
          {item.title}
        </span>
      </div>

      <div className="flex items-center gap-2 shrink-0 ml-auto">
        {isSkbMatch ? <Badge variant="accent">Formasimu</Badge> : null}
        {isDone ? (
          <Badge variant="success" className="gap-1">
            <CheckCircle2 className="h-3.5 w-3.5" />
            Tuntas
          </Badge>
        ) : isStarted ? (
          <Badge variant="warning">Berjalan</Badge>
        ) : null}
        <span className="inline-flex items-center gap-1 text-xs font-medium text-[var(--text-muted)] tabular-nums">
          <Clock className="h-3.5 w-3.5" />
          {item.estimated_read_minutes}m
        </span>
      </div>
    </Link>
  );
}

export function LearnBrowser({
  materials,
  progressMap,
  initialCategory,
  formationCode,
}: LearnBrowserProps) {
  const formation = getFormationByCode(formationCode);
  const [activeCategory, setActiveCategory] = React.useState<Category>(
    initialCategory ?? "TWK"
  );
  const [query, setQuery] = React.useState("");
  const [showChanges, setShowChanges] = React.useState(false);

  const completedCount = React.useMemo(
    () =>
      materials.filter((m) => {
        const p = progressMap[m.id];
        return Boolean(p?.material_read_at && p?.posttest_completed_at);
      }).length,
    [materials, progressMap]
  );
  const progressPct =
    materials.length > 0
      ? Math.round((completedCount / materials.length) * 100)
      : 0;

  const normalized = query.trim().toLowerCase();

  // Mode pencarian lintas kategori jika user mengetik kata kunci
  const searchResults = React.useMemo(() => {
    if (!normalized) return [];
    return materials.filter(
      (item) =>
        item.title.toLowerCase().includes(normalized) ||
        item.sub_topic.toLowerCase().includes(normalized) ||
        item.category.toLowerCase().includes(normalized)
    );
  }, [materials, normalized]);

  const categoryMaterials = React.useMemo(() => {
    const list = materials.filter((m) => m.category === activeCategory);
    if (activeCategory === "SKB" && formation) {
      return [...list].sort((a, b) => {
        const aHit = matchesFormationSkb(formation, `${a.title} ${a.sub_topic}`)
          ? 0
          : 1;
        const bHit = matchesFormationSkb(formation, `${b.title} ${b.sub_topic}`)
          ? 0
          : 1;
        return aHit - bHit;
      });
    }
    return list;
  }, [materials, activeCategory, formation]);

  // Kelompokkan modul SKB/SKT berdasarkan sub_topic bernomor
  const nonSkdGroups = React.useMemo(() => {
    if (
      activeCategory === "TWK" ||
      activeCategory === "TIU" ||
      activeCategory === "TKP"
    ) {
      return [];
    }
    const map = new Map<string, MaterialSummary[]>();
    for (const item of categoryMaterials) {
      const arr = map.get(item.sub_topic) ?? [];
      arr.push(item);
      map.set(item.sub_topic, arr);
    }
    return Array.from(map.entries()).map(([subTopic, items], idx) => ({
      num: String(idx + 1).padStart(2, "0"),
      subTopic,
      items,
    }));
  }, [activeCategory, categoryMaterials]);

  const isSkdTab =
    activeCategory === "TWK" ||
    activeCategory === "TIU" ||
    activeCategory === "TKP";

  return (
    <div className="space-y-6">
      {/* Header Kisi-Kisi 2026 + Progres Ringkas */}
      <section className="rounded-3xl border border-[var(--accent)]/20 bg-[var(--surface-tint)] p-6 sm:p-7 grid gap-6 lg:grid-cols-12 lg:items-center card-elevated">
        <div className="lg:col-span-7 space-y-3.5">
          <div className="space-y-1.5">
            <p className="text-xs font-bold text-[var(--accent)]">
              {SKD_DEFAULTS.regulation}
            </p>
            <h1 className="font-display text-2xl sm:text-3xl font-extrabold tracking-tight">
              Materi &amp; Kisi-Kisi 2026
            </h1>
            <p className="text-[15px] text-[var(--text-muted)]">
              Pre-Test, ringkasan inti, dan Post-Test di tiap modul.
            </p>
          </div>

          <div className="max-w-md space-y-1.5 pt-1">
            <div className="flex items-center justify-between text-sm tabular-nums">
              <span className="font-semibold text-[var(--text)]">
                Progres ketuntasan
              </span>
              <span className="text-[var(--text-muted)] font-medium">
                {completedCount}/{materials.length} modul ({progressPct}%)
              </span>
            </div>
            <div className="h-2.5 w-full rounded-full bg-[var(--bg)] overflow-hidden border border-[var(--border)]">
              <div
                className="h-full rounded-full bg-[var(--answered)] transition-all duration-300"
                style={{ width: `${progressPct}%` }}
              />
            </div>
          </div>
        </div>

        <div className="lg:col-span-5 space-y-3">
          <div className="grid grid-cols-3 gap-2.5 text-center tabular-nums">
            <div className="rounded-2xl border border-[var(--border)] bg-[var(--bg)] py-3 px-2">
              <p className="font-display text-xl font-extrabold">110</p>
              <p className="text-xs text-[var(--text-muted)] font-medium">Soal SKD</p>
            </div>
            <div className="rounded-2xl border border-[var(--border)] bg-[var(--bg)] py-3 px-2">
              <p className="font-display text-xl font-extrabold">100</p>
              <p className="text-xs text-[var(--text-muted)] font-medium">Menit</p>
            </div>
            <div className="rounded-2xl border border-[var(--border)] bg-[var(--bg)] py-3 px-2">
              <p className="font-display text-xl font-extrabold">550</p>
              <p className="text-xs text-[var(--text-muted)] font-medium">Maksimal</p>
            </div>
          </div>

          <div className="flex flex-wrap items-center justify-between gap-2 rounded-2xl border border-[var(--border)] bg-[var(--bg)] px-4 py-2.5 text-sm tabular-nums">
            <span className="text-[var(--text-muted)]">Ambang batas:</span>
            <span className="font-bold">
              TWK ≥ {SKD_DEFAULTS.passingGrades.TWK} · TIU ≥{" "}
              {SKD_DEFAULTS.passingGrades.TIU} · TKP ≥{" "}
              {SKD_DEFAULTS.passingGrades.TKP}
            </span>
          </div>
        </div>
      </section>

      {/* Panel Lipat Perubahan Kunci 2026 */}
      <div className="rounded-2xl border border-[var(--border)] bg-[var(--bg)] overflow-hidden">
        <button
          type="button"
          onClick={() => setShowChanges((v) => !v)}
          className="w-full px-5 py-3 flex items-center justify-between gap-3 text-left text-sm font-semibold hover:bg-[var(--surface)] transition-colors"
        >
          <span>
            Perbedaan kisi-kisi 2026 dibanding 2024 (Induktif, Matriks, Adaptasi
            TIK)
          </span>
          {showChanges ? (
            <ChevronUp className="h-4.5 w-4.5 text-[var(--text-muted)] shrink-0" />
          ) : (
            <ChevronDown className="h-4.5 w-4.5 text-[var(--text-muted)] shrink-0" />
          )}
        </button>
        {showChanges ? (
          <div className="px-5 pb-4 pt-2.5 border-t border-[var(--border)] grid gap-2.5 sm:grid-cols-2 text-sm">
            {SYLLABUS_CHANGES_2026.map((c) => (
              <div
                key={c.area}
                className="rounded-xl bg-[var(--surface)] px-3.5 py-2.5 border border-[var(--border)]"
              >
                <span className="font-bold text-[var(--accent)]">
                  {c.area}:{" "}
                </span>
                <span className="text-[var(--text-muted)]">{c.note}</span>
              </div>
            ))}
          </div>
        ) : null}
      </div>

      {/* Tab Kategori Besar + Pencarian */}
      <div className="space-y-3.5">
        <div className="grid grid-cols-2 sm:grid-cols-5 gap-2.5">
          {ALL_CATEGORIES.map((cat) => {
            const count = materials.filter((m) => m.category === cat).length;
            const active = !normalized && activeCategory === cat;
            return (
              <button
                key={cat}
                type="button"
                onClick={() => {
                  setQuery("");
                  setActiveCategory(cat);
                }}
                className={cn(
                  "rounded-2xl border p-3.5 text-left transition-all duration-150",
                  active
                    ? "border-[var(--accent)] bg-[var(--accent)] text-[var(--accent-fg)] shadow-sm"
                    : "border-[var(--border)] bg-[var(--bg)] hover:border-[var(--accent)] hover:-translate-y-0.5"
                )}
              >
                <div className="flex items-center justify-between gap-2">
                  <span className="font-display text-base font-extrabold">
                    {cat}
                  </span>
                  <span
                    className={cn(
                      "text-xs font-semibold tabular-nums",
                      active ? "opacity-85" : "text-[var(--text-muted)]"
                    )}
                  >
                    {count}
                  </span>
                </div>
                <p
                  className={cn(
                    "text-xs mt-0.5 truncate",
                    active ? "opacity-90" : "text-[var(--text-muted)]"
                  )}
                >
                  {TAB_SHORT_LABEL[cat]}
                </p>
              </button>
            );
          })}
        </div>

        <div className="relative max-w-md">
          <Search className="h-4 w-4 text-[var(--text-muted)] absolute left-3 top-1/2 -translate-y-1/2 pointer-events-none" />
          <Input
            type="search"
            value={query}
            onChange={(e) => setQuery(e.target.value)}
            placeholder="Cari modul di semua kategori..."
            aria-label="Cari modul materi"
            className="pl-9 pr-9"
          />
          {query ? (
            <button
              type="button"
              onClick={() => setQuery("")}
              aria-label="Hapus pencarian"
              className="absolute right-2.5 top-1/2 -translate-y-1/2 text-[var(--text-muted)] hover:text-[var(--text)]"
            >
              <X className="h-4 w-4" />
            </button>
          ) : null}
        </div>
      </div>

      {/* Mode Hasil Pencarian */}
      {normalized ? (
        <section className="space-y-2.5">
          <p className="text-xs text-[var(--text-muted)] tabular-nums">
            Ditemukan {searchResults.length} modul untuk &quot;{query.trim()}&quot;
          </p>
          {searchResults.length === 0 ? (
            <div className="rounded-xl border border-[var(--border)] bg-[var(--surface)] p-5 text-sm text-[var(--text-muted)]">
              Tidak ada modul yang cocok.
            </div>
          ) : (
            <div className="space-y-2">
              {searchResults.map((item) => (
                <ModuleRow
                  key={item.id}
                  item={item}
                  prog={progressMap[item.id]}
                  isSkbMatch={
                    item.category === "SKB" &&
                    matchesFormationSkb(
                      formation,
                      `${item.title} ${item.sub_topic}`
                    )
                  }
                />
              ))}
            </div>
          )}
        </section>
      ) : isSkdTab ? (
        /* Daftar Kisi-Kisi Bernomor 01..06 (TWK / TIU / TKP) */
        <section className="space-y-4">
          <div className="flex flex-wrap items-center justify-between gap-2">
            <h2 className="font-display text-lg font-bold">
              {CATEGORY_META[activeCategory].fullName}
            </h2>
            <span className="text-xs text-[var(--text-muted)] tabular-nums">
              {SKD_SYLLABUS_2026[activeCategory].length} kelompok materi ·{" "}
              {CATEGORY_META[activeCategory].questionCount} soal CAT
            </span>
          </div>

          <div className="space-y-3">
            {SKD_SYLLABUS_2026[activeCategory].map((pillar) => {
              const pillarModules = categoryMaterials.filter(
                (m) =>
                  matchMaterialToSkdPillar(
                    activeCategory,
                    m.sub_topic,
                    m.title,
                    m.slug
                  ) === pillar.key
              );
              const practiceUrl = pillar.practiceSubTopic
                ? `/practice?category=${activeCategory}&subTopic=${encodeURIComponent(pillar.practiceSubTopic)}`
                : `/practice?category=${activeCategory}`;

              return (
                <article
                  key={pillar.key}
                  className="rounded-3xl border border-[var(--border)] bg-[var(--surface)] p-5 sm:p-6 space-y-4 card-elevated"
                >
                  <div className="flex flex-wrap items-start justify-between gap-3">
                    <div className="flex items-start gap-3.5 min-w-0 flex-1">
                      <span className="font-display text-2xl font-extrabold text-[var(--accent)] tabular-nums leading-none pt-0.5 shrink-0">
                        {pillar.num}
                      </span>
                      <div className="space-y-1.5 min-w-0">
                        <h3 className="text-lg font-bold">{pillar.title}</h3>
                        <p className="text-sm text-[var(--text-muted)] leading-relaxed">
                          {pillar.summary}
                        </p>
                        {pillar.subSkills ? (
                          <div className="flex flex-wrap gap-1.5 pt-1">
                            {pillar.subSkills.map((sk) => (
                              <Badge key={sk} variant="neutral">
                                {sk}
                              </Badge>
                            ))}
                          </div>
                        ) : null}
                      </div>
                    </div>
                    <Link
                      href={practiceUrl}
                      className="inline-flex h-9 shrink-0 items-center rounded-xl bg-[var(--surface-tint)] text-[var(--accent)] px-3.5 text-sm font-semibold hover:opacity-90 transition-opacity"
                    >
                      Latih Soal
                    </Link>
                  </div>

                  {pillarModules.length > 0 ? (
                    <div className="space-y-2 sm:pl-9">
                      {pillarModules.map((item) => (
                        <ModuleRow
                          key={item.id}
                          item={item}
                          prog={progressMap[item.id]}
                          isSkbMatch={false}
                        />
                      ))}
                    </div>
                  ) : null}
                </article>
              );
            })}
          </div>
        </section>
      ) : (
        /* Daftar Modul Bernomor untuk SKB & SKT (PPPK) */
        <section className="space-y-4">
          <div className="flex flex-wrap items-center justify-between gap-2">
            <h2 className="font-display text-lg font-bold">
              {CATEGORY_META[activeCategory].fullName}
            </h2>
            {activeCategory === "SKB" && formation ? (
              <span className="text-xs text-[var(--accent)] font-medium">
                Diprioritaskan untuk {formation.shortName}
              </span>
            ) : null}
          </div>

          <div className="space-y-3">
            {nonSkdGroups.map((grp) => (
              <article
                key={grp.subTopic}
                className="rounded-2xl border border-[var(--border)] bg-[var(--surface)] p-4 sm:p-5 space-y-3"
              >
                <div className="flex items-center justify-between gap-3">
                  <div className="flex items-center gap-3">
                    <span className="font-display text-lg font-bold text-[var(--accent)] tabular-nums">
                      {grp.num}
                    </span>
                    <h3 className="text-sm font-semibold">{grp.subTopic}</h3>
                  </div>
                  <Link
                    href={`/practice?category=${activeCategory}&subTopic=${encodeURIComponent(grp.subTopic)}`}
                    className="inline-flex h-7 items-center rounded-lg border border-[var(--border)] bg-[var(--bg)] px-2.5 text-xs font-medium hover:border-[var(--accent)] transition-colors"
                  >
                    Latih
                  </Link>
                </div>
                <div className="space-y-2 sm:pl-8">
                  {grp.items.map((item) => (
                    <ModuleRow
                      key={item.id}
                      item={item}
                      prog={progressMap[item.id]}
                      isSkbMatch={
                        activeCategory === "SKB" &&
                        matchesFormationSkb(
                          formation,
                          `${item.title} ${item.sub_topic}`
                        )
                      }
                    />
                  ))}
                </div>
              </article>
            ))}
          </div>
        </section>
      )}
    </div>
  );
}
