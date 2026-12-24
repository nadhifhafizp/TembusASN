import Link from "next/link";
import { Clock, FileText } from "lucide-react";
import { StartExamButton } from "@/components/exam/start-exam-button";
import { Badge } from "@/components/ui/badge";
import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";
import type { ExamWithCount } from "@/lib/queries/exam";

interface ExamPackCardProps {
  exam: ExamWithCount;
  activeAttemptId?: string;
}

function extractLevelBadge(title: string): string | null {
  const match = title.match(/Level\s*(\d+)/i);
  return match ? `Level ${match[1]}` : null;
}

export function ExamPackCard({ exam, activeAttemptId }: ExamPackCardProps) {
  const levelBadge = extractLevelBadge(exam.title);

  return (
    <Card className="flex flex-col justify-between bg-[var(--bg)]">
      <CardHeader className="pb-3">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <Badge variant={exam.batch_year >= 2026 ? "accent" : "neutral"}>
            {levelBadge ?? `Batch ${exam.batch_year}`}
          </Badge>
          <div className="flex items-center gap-3 text-xs text-[var(--text-muted)] tabular-nums">
            <span className="inline-flex items-center gap-1">
              <FileText className="h-3.5 w-3.5" />
              {exam.questionCount} soal
            </span>
            <span className="inline-flex items-center gap-1">
              <Clock className="h-3.5 w-3.5" />
              {exam.duration_minutes} mnt
            </span>
          </div>
        </div>
        <CardTitle className="mt-2">{exam.title}</CardTitle>
        {exam.description ? (
          <CardDescription className="line-clamp-2">
            {exam.description}
          </CardDescription>
        ) : null}
      </CardHeader>
      <CardContent className="pt-0">
        {activeAttemptId ? (
          <div className="flex flex-wrap items-center gap-3">
            <Link
              href={`/exam/${activeAttemptId}`}
              className="inline-flex h-9 items-center rounded-md bg-[var(--accent)] px-4 text-sm font-medium text-[var(--accent-fg)] hover:bg-blue-700 transition-colors"
            >
              Lanjutkan Ujian
            </Link>
            <Badge variant="warning">Sedang Berjalan</Badge>
          </div>
        ) : (
          <StartExamButton examId={exam.id} />
        )}
      </CardContent>
    </Card>
  );
}
