import Link from "next/link";
import { ArrowRight, Trophy } from "lucide-react";
import { RankingFilters } from "@/components/ranking/ranking-filters";
import { Badge } from "@/components/ui/badge";
import { Card, CardContent } from "@/components/ui/card";
import { getFormationByCode } from "@/lib/formations";
import { getCurrentUserProfile } from "@/lib/queries/profile";
import { getSkdLeaderboard } from "@/lib/queries/ranking";
import { cn } from "@/lib/utils";

interface RankingPageProps {
  searchParams: Promise<{
    examId?: string;
    scope?: string;
  }>;
}

const UUID_RE =
  /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

function formatDuration(seconds: number): string {
  const safe = Math.max(0, Math.round(seconds));
  const mins = Math.floor(safe / 60);
  const secs = safe % 60;
  return `${mins}m ${String(secs).padStart(2, "0")}d`;
}

export default async function RankingPage({ searchParams }: RankingPageProps) {
  const params = await searchParams;
  const profile = await getCurrentUserProfile();

  const activeExamId =
    params.examId && UUID_RE.test(params.examId) ? params.examId : undefined;
  const scope: "all" | "formation" =
    params.scope === "formation" && profile?.formationCode
      ? "formation"
      : "all";

  const data = await getSkdLeaderboard({
    examId: activeExamId,
    formationCode: scope === "formation" ? profile?.formationCode : undefined,
    limit: 100,
  });

  const percentile =
    data.myRank && data.totalParticipants > 0
      ? Math.max(
          1,
          Math.ceil((data.myRank.rankNo / data.totalParticipants) * 100)
        )
      : null;

  return (
    <div className="space-y-6">
      <div className="flex flex-wrap items-end justify-between gap-3">
        <div className="space-y-1.5">
          <h1 className="font-display text-2xl sm:text-3xl font-extrabold tracking-tight">
            Peringkat SKD
          </h1>
          <p className="text-[15px] text-[var(--text-muted)]">
            Urutan standar BKN: Lulus PG → Total → TKP → TIU → TWK → Durasi.
          </p>
        </div>
        <Link
          href="/profile"
          className="text-sm font-semibold text-[var(--accent)] hover:underline"
        >
          Ubah nama tampilan
        </Link>
      </div>

      {/* Ringkasan Posisi Kamu */}
      {!data.needsMigration && !data.error ? (
        <section className="rounded-3xl border border-[var(--accent)]/25 bg-[var(--surface-tint)] p-6 sm:p-7 flex flex-col sm:flex-row sm:items-center justify-between gap-5 card-elevated">
          {data.myRank ? (
            <>
              <div className="space-y-2">
                <div className="flex flex-wrap items-center gap-2 text-sm font-semibold text-[var(--accent)]">
                  <Trophy className="h-4 w-4" />
                  <span>
                    Posisi Kamu ({scope === "formation" ? profile?.formation?.shortName : "Nasional"})
                  </span>
                </div>
                <div className="flex flex-wrap items-baseline gap-3 tabular-nums">
                  <span className="font-display text-4xl font-extrabold">
                    #{data.myRank.rankNo}
                  </span>
                  <span className="text-sm text-[var(--text-muted)] font-medium">
                    dari {data.totalParticipants.toLocaleString("id-ID")} peserta
                    {percentile !== null ? ` (Top ${percentile}%)` : ""}
                  </span>
                  <Badge variant={data.myRank.isPassed ? "success" : "warning"}>
                    {data.myRank.isPassed ? "Lulus PG" : "Belum PG"}
                  </Badge>
                </div>
                <p className="text-sm text-[var(--text-muted)] tabular-nums">
                  Total <strong className="text-[var(--text)]">{data.myRank.totalScore}</strong> · TWK {data.myRank.scoreTwk} ·
                  TIU {data.myRank.scoreTiu} · TKP {data.myRank.scoreTkp} ·{" "}
                  {formatDuration(data.myRank.durationSeconds)}
                </p>
              </div>
              <Link
                href="/exam"
                className="inline-flex h-11 shrink-0 items-center justify-center gap-2 rounded-2xl bg-[var(--accent)] px-5 text-sm font-bold text-[var(--accent-fg)] hover:opacity-95 transition-opacity"
              >
                Perbaiki Skor
                <ArrowRight className="h-4 w-4" />
              </Link>
            </>
          ) : (
            <>
              <div className="space-y-1">
                <p className="text-xs font-bold text-[var(--accent)]">
                  Posisi Kamu
                </p>
                <p className="font-display text-xl font-extrabold">
                  Belum masuk papan peringkat
                </p>
                <p className="text-sm text-[var(--text-muted)]">
                  Selesaikan minimal satu paket Tryout CAT agar skormu tercatat.
                </p>
              </div>
              <Link
                href="/exam"
                className="inline-flex h-11 shrink-0 items-center justify-center gap-2 rounded-2xl bg-[var(--accent)] px-5 text-sm font-bold text-[var(--accent-fg)] hover:opacity-95 transition-opacity"
              >
                Mulai Tryout
                <ArrowRight className="h-4 w-4" />
              </Link>
            </>
          )}
        </section>
      ) : null}

      <RankingFilters
        exams={data.exams}
        activeExamId={activeExamId}
        scope={scope}
        formationLabel={profile?.formation?.shortName ?? null}
      />

      {data.needsMigration ? (
        <Card>
          <CardContent className="p-6 text-sm text-[var(--text-muted)] space-y-2">
            <p className="font-medium text-[var(--text)]">
              Tabel peringkat belum diaktifkan di database.
            </p>
            <p>
              Jalankan file{" "}
              <code className="text-xs rounded bg-[var(--surface)] px-1.5 py-0.5 border border-[var(--border)]">
                migrations/005_skd_leaderboard.sql
              </code>{" "}
              di Supabase SQL Editor untuk mengaktifkan peringkat SKD antar user.
            </p>
          </CardContent>
        </Card>
      ) : null}

      {data.error ? (
        <div
          role="alert"
          className="rounded-lg border border-red-600/30 bg-red-600/10 p-4 text-sm text-red-700 dark:text-red-400"
        >
          {data.error}
        </div>
      ) : null}

      {!data.needsMigration && !data.error ? (
        <section className="space-y-3">
          <div className="flex flex-wrap items-center justify-between gap-2 text-xs text-[var(--text-muted)] tabular-nums">
            <span>
              Total peserta: <strong className="text-[var(--text)]">{data.totalParticipants}</strong>
            </span>
            <span>
              Lulus PG: <strong className="text-[var(--answered)]">{data.passedCount}</strong>
            </span>
          </div>

          {data.entries.length === 0 ? (
            <Card>
              <CardContent className="p-6 text-sm text-[var(--text-muted)]">
                Belum ada peserta yang menyelesaikan tryout pada filter ini.
              </CardContent>
            </Card>
          ) : (
            <Card>
              <div className="overflow-x-auto">
                <table className="w-full text-left text-sm border-collapse">
                  <thead className="border-b border-[var(--border)] bg-[var(--surface)]">
                    <tr>
                      <th className="px-4 py-2.5 text-xs font-medium text-[var(--text-muted)] w-16">
                        Rank
                      </th>
                      <th className="px-4 py-2.5 text-xs font-medium text-[var(--text-muted)]">
                        Peserta
                      </th>
                      <th className="px-3 py-2.5 text-xs font-medium text-[var(--text-muted)]">
                        Status
                      </th>
                      <th className="px-3 py-2.5 text-xs font-medium text-[var(--text-muted)] text-right">
                        TWK
                      </th>
                      <th className="px-3 py-2.5 text-xs font-medium text-[var(--text-muted)] text-right">
                        TIU
                      </th>
                      <th className="px-3 py-2.5 text-xs font-medium text-[var(--text-muted)] text-right">
                        TKP
                      </th>
                      <th className="px-4 py-2.5 text-xs font-medium text-[var(--text-muted)] text-right">
                        Total
                      </th>
                      <th className="px-4 py-2.5 text-xs font-medium text-[var(--text-muted)] text-right hidden sm:table-cell">
                        Durasi
                      </th>
                    </tr>
                  </thead>
                  <tbody className="divide-y divide-[var(--border)]">
                    {data.entries.map((row) => {
                      const formation = getFormationByCode(row.formationCode);
                      return (
                        <tr
                          key={`${row.rankNo}-${row.displayName}-${row.finishedAt}`}
                          className={cn(
                            row.isCurrentUser && "bg-blue-600/8"
                          )}
                        >
                          <td className="px-4 py-3 font-semibold tabular-nums">
                            <span
                              className={cn(
                                "inline-flex h-6 min-w-6 items-center justify-center rounded-md px-1.5 text-xs",
                                row.rankNo === 1
                                  ? "bg-[var(--text)] text-[var(--bg)]"
                                  : row.rankNo <= 3
                                    ? "bg-[var(--accent)] text-[var(--accent-fg)]"
                                    : "text-[var(--text-muted)]"
                              )}
                            >
                              #{row.rankNo}
                            </span>
                          </td>
                          <td className="px-4 py-3">
                            <div className="flex flex-wrap items-center gap-1.5">
                              <span className="font-medium">
                                {row.displayName}
                              </span>
                              {row.isCurrentUser ? (
                                <Badge variant="accent">Kamu</Badge>
                              ) : null}
                            </div>
                            <p className="text-[11px] text-[var(--text-muted)] truncate max-w-[220px]">
                              {formation ? formation.shortName : "Umum"}
                              {!activeExamId ? ` · ${row.examTitle}` : ""}
                            </p>
                          </td>
                          <td className="px-3 py-3">
                            <Badge
                              variant={row.isPassed ? "success" : "neutral"}
                            >
                              {row.isPassed ? "P/L" : "TL"}
                            </Badge>
                          </td>
                          <td className="px-3 py-3 text-right tabular-nums text-[var(--text-muted)]">
                            {row.scoreTwk}
                          </td>
                          <td className="px-3 py-3 text-right tabular-nums text-[var(--text-muted)]">
                            {row.scoreTiu}
                          </td>
                          <td className="px-3 py-3 text-right tabular-nums text-[var(--text-muted)]">
                            {row.scoreTkp}
                          </td>
                          <td className="px-4 py-3 text-right font-semibold tabular-nums">
                            {row.totalScore}
                          </td>
                          <td className="px-4 py-3 text-right text-xs tabular-nums text-[var(--text-muted)] hidden sm:table-cell">
                            {formatDuration(row.durationSeconds)}
                          </td>
                        </tr>
                      );
                    })}
                  </tbody>
                </table>
              </div>
            </Card>
          )}
        </section>
      ) : null}
    </div>
  );
}
