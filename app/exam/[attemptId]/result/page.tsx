import Link from "next/link";
import { notFound, redirect } from "next/navigation";
import { ArrowLeft, Trophy } from "lucide-react";
import { ResultReviewList } from "@/components/exam/result-review-list";
import { ResultSummaryTable } from "@/components/exam/result-summary-table";
import { Badge } from "@/components/ui/badge";
import { getExamResult } from "@/lib/queries/exam-result";
import { getCurrentUserProfile } from "@/lib/queries/profile";

interface ExamResultPageProps {
  params: Promise<{ attemptId: string }>;
}

export default async function ExamResultPage({ params }: ExamResultPageProps) {
  const { attemptId } = await params;
  const [{ data: result, error }, profile] = await Promise.all([
    getExamResult(attemptId),
    getCurrentUserProfile(),
  ]);

  if (error) {
    return (
      <div className="min-h-screen bg-[var(--bg)] p-6">
        <div className="max-w-3xl mx-auto space-y-4">
          <div
            role="alert"
            className="rounded-lg border border-red-600/30 bg-red-600/10 p-4 text-sm text-red-700 dark:text-red-400"
          >
            {error}
          </div>
          <Link
            href="/exam"
            className="inline-flex items-center gap-1.5 text-sm text-[var(--text-muted)] hover:text-[var(--text)]"
          >
            <ArrowLeft className="h-4 w-4" />
            Kembali ke Daftar Tryout
          </Link>
        </div>
      </div>
    );
  }

  if (!result) {
    notFound();
  }

  if (result.attempt.status !== "completed") {
    redirect(`/exam/${attemptId}`);
  }

  // Sesuaikan evaluasi L / TL berdasarkan jalur kebutuhan user (KepmenPANRB No. 674 Tahun 2026)
  let passedAll = result.passedAll;
  let trackNotice: string | null = null;
  const track = profile?.track;
  if (track?.ruleType === "cumulative" && track.minTotal != null) {
    const tiuRow = result.breakdown.find((b) => b.category === "TIU");
    const tiuMax = tiuRow?.maxScore ?? 0;
    const effectiveMinTiu =
      tiuRow && tiuRow.isMiniPack && tiuMax > 0
        ? Math.ceil((track.minTiu / 175) * tiuMax)
        : track.minTiu;
    const effectiveMinTotal =
      result.isMiniPack && result.totalMaxScore > 0
        ? Math.ceil((track.minTotal / 550) * result.totalMaxScore)
        : track.minTotal;
    const tiuPassed = tiuRow ? tiuRow.rawScore >= effectiveMinTiu : true;
    const totalPassed = result.totalScore >= effectiveMinTotal;
    passedAll = tiuPassed && totalPassed;
    trackNotice = `Penilaian disesuaikan untuk ${track.label}: Total minimal ${effectiveMinTotal}${result.isMiniPack ? ` (resmi ${track.minTotal})` : ""} dan TIU minimal ${effectiveMinTiu}${tiuRow?.isMiniPack ? ` (resmi ${track.minTiu})` : ""}.`;
  }
  const statusCode: "L" | "TL" = passedAll ? "L" : "TL";

  return (
    <div className="min-h-screen bg-[var(--bg)] text-[var(--text)]">
      <div className="max-w-5xl mx-auto px-4 sm:px-6 py-8 space-y-8">
        <div className="space-y-3">
          <div className="flex flex-wrap items-center justify-between gap-3">
            <Link
              href="/exam"
              className="inline-flex items-center gap-1.5 text-sm text-[var(--text-muted)] hover:text-[var(--text)]"
            >
              <ArrowLeft className="h-4 w-4" />
              Kembali ke Daftar Tryout
            </Link>
            <Link
              href={`/ranking?examId=${result.exam.id}`}
              className="inline-flex h-8 items-center gap-1.5 rounded-lg border border-[var(--border)] bg-[var(--surface)] px-3 text-xs font-medium hover:border-[var(--accent)] transition-colors"
            >
              <Trophy className="h-3.5 w-3.5 text-[var(--accent)]" />
              Lihat Peringkat SKD
            </Link>
          </div>

          <div className="flex flex-wrap items-center justify-between gap-3 pt-1">
            <div>
              <h1 className="text-2xl font-semibold tracking-tight">
                {result.exam.title}
              </h1>
              <p className="text-xs text-[var(--text-muted)] mt-1">
                KepmenPANRB No. 674 Tahun 2026: TWK &amp; TIU benar +5 / salah
                atau kosong 0 · TKP bobot 1-5 / kosong 0
              </p>
            </div>
            <Badge variant={passedAll ? "success" : "warning"}>
              {passedAll
                ? "Lulus Ambang Batas (L)"
                : "Tidak Lulus Ambang Batas (TL)"}
            </Badge>
          </div>
        </div>

        <ResultSummaryTable
          breakdown={result.breakdown}
          statusCode={statusCode}
          isMiniPack={result.isMiniPack}
          totalScore={result.totalScore}
          totalMaxScore={result.totalMaxScore}
          projectedTotal={result.projectedTotal}
          durationSeconds={result.durationSeconds}
          trackNotice={trackNotice}
        />

        <ResultReviewList review={result.review} />
      </div>
    </div>
  );
}
