import { Badge } from "@/components/ui/badge";
import { Card, CardContent } from "@/components/ui/card";
import type { CategoryBreakdown } from "@/lib/queries/exam-result";
import { cn } from "@/lib/utils";

interface ResultSummaryTableProps {
  breakdown: CategoryBreakdown[];
  statusCode: "L" | "TL";
  isMiniPack: boolean;
  totalScore: number;
  totalMaxScore: number;
  projectedTotal: number;
  durationSeconds: number | null;
  trackNotice?: string | null;
}

function formatDuration(seconds: number): string {
  const hrs = Math.floor(seconds / 3600);
  const mins = Math.floor((seconds % 3600) / 60);
  const secs = seconds % 60;
  if (hrs > 0) return `${hrs}j ${mins}m ${secs}d`;
  return `${mins}m ${secs}d`;
}

export function ResultSummaryTable({
  breakdown,
  statusCode,
  isMiniPack,
  totalScore,
  totalMaxScore,
  projectedTotal,
  durationSeconds,
  trackNotice,
}: ResultSummaryTableProps) {
  return (
    <div className="space-y-4">
      {/* Header Status Resmi */}
      <div className="grid gap-4 sm:grid-cols-3">
        <Card>
          <CardContent className="p-4">
            <p className="text-xs text-[var(--text-muted)]">
              Status Ambang Batas
            </p>
            <div className="mt-1.5 flex items-center gap-2">
              <span className="text-2xl font-semibold tabular-nums">
                {statusCode}
              </span>
              <Badge variant={statusCode === "L" ? "success" : "warning"}>
                {statusCode === "L"
                  ? "Memenuhi PG"
                  : "Tidak Memenuhi PG"}
              </Badge>
            </div>
          </CardContent>
        </Card>

        <Card>
          <CardContent className="p-4">
            <p className="text-xs text-[var(--text-muted)]">
              {isMiniPack ? "Skor Paket (Proyeksi 550)" : "Total Skor SKD"}
            </p>
            <div className="mt-1.5 flex items-baseline gap-2 tabular-nums">
              <span className="text-2xl font-semibold">
                {totalScore} / {totalMaxScore}
              </span>
              {isMiniPack ? (
                <span className="text-xs font-medium text-[var(--accent)]">
                  (~{projectedTotal}/550)
                </span>
              ) : null}
            </div>
          </CardContent>
        </Card>

        <Card>
          <CardContent className="p-4">
            <p className="text-xs text-[var(--text-muted)]">Waktu Pengerjaan</p>
            <p className="mt-1.5 text-2xl font-semibold tabular-nums">
              {durationSeconds !== null ? formatDuration(durationSeconds) : "-"}
            </p>
          </CardContent>
        </Card>
      </div>

      {trackNotice ? (
        <div className="rounded-md border border-[var(--accent)]/40 bg-[var(--surface)] px-4 py-2.5 text-xs text-[var(--text)]">
          {trackNotice}
        </div>
      ) : null}

      {/* Catatan Paket Mini */}
      {isMiniPack ? (
        <div className="rounded-md border border-[var(--border)] bg-[var(--surface)] px-4 py-2.5 text-xs text-[var(--text-muted)]">
          Paket ini berjumlah kurang dari 110 soal standar SKD. Ambang batas
          (PG) dihitung secara <strong className="text-[var(--text)]">proporsional</strong>{" "}
          dan disertai proyeksi skala resmi <strong className="text-[var(--text)]">550</strong>{" "}
          agar penilaian tetap adil.
        </div>
      ) : null}

      {/* Tabel Rekap Resmi CAT */}
      <Card>
        <div className="overflow-x-auto">
          <table className="w-full text-left text-sm border-collapse">
            <thead className="border-b border-[var(--border)] bg-[var(--bg)]">
              <tr>
                <th className="px-4 py-2.5 text-xs font-medium text-[var(--text-muted)]">
                  Kategori
                </th>
                <th className="px-4 py-2.5 text-xs font-medium text-[var(--text-muted)]">
                  Benar / Optimal
                </th>
                <th className="px-4 py-2.5 text-xs font-medium text-[var(--text-muted)]">
                  Salah / &lt;5
                </th>
                <th className="px-4 py-2.5 text-xs font-medium text-[var(--text-muted)]">
                  Kosong
                </th>
                <th className="px-4 py-2.5 text-xs font-medium text-[var(--text-muted)]">
                  Skor
                </th>
                <th className="px-4 py-2.5 text-xs font-medium text-[var(--text-muted)]">
                  Ambang Batas
                </th>
                <th className="px-4 py-2.5 text-xs font-medium text-[var(--text-muted)] text-right">
                  Status
                </th>
              </tr>
            </thead>
            <tbody className="divide-y divide-[var(--border)] tabular-nums">
              {breakdown.map((row) => {
                const ratio =
                  row.maxScore > 0
                    ? Math.min(100, Math.round((row.rawScore / row.maxScore) * 100))
                    : 0;
                return (
                  <tr key={row.category}>
                    <td className="px-4 py-3">
                      <div className="font-semibold">{row.category}</div>
                      <div className="mt-1.5 h-1.5 w-24 rounded-full bg-[var(--border)] overflow-hidden">
                        <div
                          className={cn(
                            "h-full",
                            row.passed
                              ? "bg-[var(--answered)]"
                              : "bg-[var(--flagged)]"
                          )}
                          style={{ width: `${ratio}%` }}
                        />
                      </div>
                    </td>
                    <td className="px-4 py-3 text-green-700 dark:text-green-400 font-medium">
                      {row.optimalCount}
                    </td>
                    <td className="px-4 py-3 text-[var(--text-muted)]">
                      {row.wrongCount}
                    </td>
                    <td className="px-4 py-3 text-[var(--text-muted)]">
                      {row.emptyCount}
                    </td>
                    <td className="px-4 py-3">
                      <span className="font-semibold">{row.rawScore}</span>
                      <span className="text-xs text-[var(--text-muted)]">
                        {" "}
                        / {row.maxScore}
                      </span>
                    </td>
                    <td className="px-4 py-3 text-xs text-[var(--text-muted)]">
                      PG: <strong className="text-[var(--text)]">{row.effectivePassingGrade}</strong>
                      {row.isMiniPack ? ` (resmi ${row.officialPassingGrade})` : ""}
                    </td>
                    <td className="px-4 py-3 text-right">
                      <Badge variant={row.passed ? "success" : "warning"}>
                        {row.passed ? "Lulus" : "Tidak Lulus"}
                      </Badge>
                    </td>
                  </tr>
                );
              })}
            </tbody>
          </table>
        </div>
      </Card>
    </div>
  );
}
