import Link from "next/link";
import { Archive, ClipboardCheck } from "lucide-react";
import { ExamPackCard } from "@/components/exam/exam-pack-card";
import { Badge } from "@/components/ui/badge";
import { Card, CardContent } from "@/components/ui/card";
import { SKD_DEFAULTS } from "@/lib/constants";
import { getExamsOverview, type ExamWithCount } from "@/lib/queries/exam";

function extractLevelNumber(title: string): number {
  const m = title.match(/Level\s*(\d+)/i);
  return m ? Number(m[1]) : 99;
}

function sortPacksByLevel(list: ExamWithCount[]): ExamWithCount[] {
  return [...list].sort((a, b) => {
    const aFull = a.questionCount >= 110 ? 0 : 1;
    const bFull = b.questionCount >= 110 ? 0 : 1;
    if (aFull !== bFull) return aFull - bFull;
    const lvlDiff = extractLevelNumber(a.title) - extractLevelNumber(b.title);
    if (lvlDiff !== 0) return lvlDiff;
    return a.title.localeCompare(b.title);
  });
}

export default async function ExamListPage() {
  const { exams, attempts, error } = await getExamsOverview();

  const examTitleMap = new Map(exams.map((e) => [e.id, e.title]));
  const inProgressByExam = new Map<string, string>();
  for (const att of attempts) {
    if (att.status === "in_progress" && !inProgressByExam.has(att.exam_id)) {
      inProgressByExam.set(att.exam_id, att.id);
    }
  }

  const fullPacksOnly = exams.filter((e) => e.questionCount >= 110);
  const displayedExams = fullPacksOnly.length > 0 ? fullPacksOnly : exams;

  const latest2026Packs = sortPacksByLevel(
    displayedExams.filter((e) => e.batch_year >= 2026)
  );
  const archivePacks = sortPacksByLevel(
    displayedExams.filter((e) => e.batch_year < 2026)
  );

  return (
    <div className="space-y-7">
      <div className="flex flex-wrap items-end justify-between gap-3">
        <div className="space-y-1.5">
          <h1 className="font-display text-2xl sm:text-3xl font-extrabold tracking-tight">
            Tryout CAT
          </h1>
          <p className="text-[15px] text-[var(--text-muted)] tabular-nums">
            110 soal · 100 menit · PG TWK {SKD_DEFAULTS.passingGrades.TWK}, TIU{" "}
            {SKD_DEFAULTS.passingGrades.TIU}, TKP{" "}
            {SKD_DEFAULTS.passingGrades.TKP} ({SKD_DEFAULTS.regulation})
          </p>
        </div>
        <Link
          href="/practice?limit=30"
          className="inline-flex h-10 items-center rounded-xl bg-[var(--surface-tint)] text-[var(--accent)] px-4 text-sm font-semibold hover:opacity-90 transition-opacity shrink-0"
        >
          Latihan 30 Soal
        </Link>
      </div>

      {error ? (
        <div
          role="alert"
          className="rounded-lg border border-red-600/30 bg-red-600/10 p-4 text-sm text-red-700 dark:text-red-400"
        >
          {error}
        </div>
      ) : null}

      {!error && exams.length === 0 ? (
        <Card>
          <CardContent className="p-6 text-sm text-[var(--text-muted)]">
            Belum ada paket tryout tersedia.
          </CardContent>
        </Card>
      ) : null}

      {/* Paket Kisi-Kisi 2026 */}
      {latest2026Packs.length > 0 ? (
        <section className="rounded-3xl border border-[var(--accent)]/25 bg-[var(--surface)] p-5 sm:p-6 space-y-5 card-elevated">
          <div className="flex items-center justify-between gap-3">
            <div className="flex items-center gap-2.5">
              <ClipboardCheck className="h-5 w-5 text-[var(--accent)]" />
              <h2 className="text-lg font-bold">Paket Kisi-Kisi 674/2026</h2>
            </div>
            <span className="text-sm text-[var(--text-muted)] tabular-nums font-medium">
              {latest2026Packs.length} paket · Level 1-3
            </span>
          </div>

          <div className="grid gap-4 sm:grid-cols-2">
            {latest2026Packs.map((exam) => (
              <ExamPackCard
                key={exam.id}
                exam={exam}
                activeAttemptId={inProgressByExam.get(exam.id)}
              />
            ))}
          </div>
        </section>
      ) : null}

      {/* Paket Arsip 2023-2025 */}
      {archivePacks.length > 0 ? (
        <section className="rounded-3xl border border-[var(--border)] bg-[var(--surface)] p-5 sm:p-6 space-y-5">
          <div className="flex items-center justify-between gap-3">
            <div className="flex items-center gap-2.5">
              <Archive className="h-5 w-5 text-[var(--text-muted)]" />
              <h2 className="text-lg font-bold">Paket Arsip (2023-2025)</h2>
            </div>
            <span className="text-sm text-[var(--text-muted)] tabular-nums font-medium">
              {archivePacks.length} paket
            </span>
          </div>

          <div className="grid gap-4 sm:grid-cols-2">
            {archivePacks.map((exam) => (
              <ExamPackCard
                key={exam.id}
                exam={exam}
                activeAttemptId={inProgressByExam.get(exam.id)}
              />
            ))}
          </div>
        </section>
      ) : null}

      {/* Riwayat */}
      <section className="space-y-3">
        <h2 className="text-sm font-semibold">Riwayat Tryout</h2>
        {attempts.length === 0 ? (
          <Card>
            <CardContent className="p-5 text-sm text-[var(--text-muted)]">
              Belum ada riwayat pengerjaan.
            </CardContent>
          </Card>
        ) : (
          <Card>
            <div className="overflow-x-auto">
              <table className="w-full text-left text-sm border-collapse">
                <thead className="border-b border-[var(--border)] bg-[var(--bg)]">
                  <tr>
                    <th className="px-4 py-2.5 text-xs font-medium text-[var(--text-muted)]">
                      Paket
                    </th>
                    <th className="px-4 py-2.5 text-xs font-medium text-[var(--text-muted)]">
                      Status
                    </th>
                    <th className="px-4 py-2.5 text-xs font-medium text-[var(--text-muted)]">
                      TWK / TIU / TKP
                    </th>
                    <th className="px-4 py-2.5 text-xs font-medium text-[var(--text-muted)] text-right">
                      Aksi
                    </th>
                  </tr>
                </thead>
                <tbody className="divide-y divide-[var(--border)]">
                  {attempts.map((att) => (
                    <tr key={att.id}>
                      <td className="px-4 py-3 font-medium">
                        {examTitleMap.get(att.exam_id) ?? "Paket Tryout"}
                      </td>
                      <td className="px-4 py-3">
                        <Badge
                          variant={
                            att.status === "completed" ? "success" : "warning"
                          }
                        >
                          {att.status === "completed" ? "Selesai" : "Berjalan"}
                        </Badge>
                      </td>
                      <td className="px-4 py-3 tabular-nums text-[var(--text-muted)]">
                        {att.status === "completed"
                          ? `${att.score_twk ?? 0} / ${att.score_tiu ?? 0} / ${att.score_tkp ?? 0}`
                          : "-"}
                      </td>
                      <td className="px-4 py-3 text-right">
                        <Link
                          href={
                            att.status === "completed"
                              ? `/exam/${att.id}/result`
                              : `/exam/${att.id}`
                          }
                          className="text-xs font-medium text-[var(--accent)] hover:underline"
                        >
                          {att.status === "completed"
                            ? "Lihat Hasil"
                            : "Lanjutkan"}
                        </Link>
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          </Card>
        )}
      </section>
    </div>
  );
}
