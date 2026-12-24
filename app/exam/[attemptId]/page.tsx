import Link from "next/link";
import { notFound, redirect } from "next/navigation";
import { ArrowLeft } from "lucide-react";
import { ExamRoom } from "@/components/exam/exam-room";
import { getActiveExamSession } from "@/lib/queries/exam";

interface ExamRoomPageProps {
  params: Promise<{ attemptId: string }>;
}

/**
 * Ruang Ujian CAT fokus (tanpa sidebar).
 * Saat status = 'in_progress', data dimuat melalui `getActiveExamSession`
 * tanpa kolom `explanation` maupun `score_weight` (PRD.md §5).
 */
export default async function ExamRoomPage({ params }: ExamRoomPageProps) {
  const { attemptId } = await params;
  const { data: session, error } = await getActiveExamSession(attemptId);

  if (error) {
    return (
      <div className="min-h-screen bg-[var(--bg)] flex items-center justify-center p-6">
        <div className="max-w-md w-full space-y-4">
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

  if (!session) {
    notFound();
  }

  if (session.attempt.status === "completed") {
    redirect(`/exam/${attemptId}/result`);
  }

  return (
    <ExamRoom
      attempt={session.attempt}
      exam={session.exam}
      questions={session.questions}
      initialAnswers={session.answers}
    />
  );
}
