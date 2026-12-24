"use client";

import Link from "next/link";
import {
  ArrowRight,
  CheckCircle2,
  ClipboardCheck,
  Loader2,
  RotateCcw,
  XCircle,
} from "lucide-react";
import {
  FormattedInlineText,
  QuestionContent,
} from "@/components/shared/question-content";
import { Badge } from "@/components/ui/badge";
import { Button } from "@/components/ui/button";
import type {
  ModuleProgressRow,
  ModuleQuizQuestion,
} from "@/lib/queries/progress";
import { cn } from "@/lib/utils";

export function getQuestionMaxWeight(q: ModuleQuizQuestion): number {
  let max = 0;
  for (const opt of q.options) {
    if (opt.score_weight > max) max = opt.score_weight;
  }
  return max || 5;
}

interface ModuleQuizPanelProps {
  stage: "pretest" | "posttest";
  questions: ModuleQuizQuestion[];
  answers: Record<string, string>;
  showReview: boolean;
  progress: ModuleProgressRow | null;
  maxScore: number;
  isAllDone: boolean;
  isLocked: boolean;
  onSelectAnswer: (questionId: string, optionId: string) => void;
  onSubmit: () => void;
  onRetry: () => void;
  onGoToRead: () => void;
}

export function ModuleQuizPanel({
  stage,
  questions,
  answers,
  showReview,
  progress,
  maxScore,
  isAllDone,
  isLocked,
  onSelectAnswer,
  onSubmit,
  onRetry,
  onGoToRead,
}: ModuleQuizPanelProps) {
  const answeredCount = questions.filter((q) => Boolean(answers[q.id])).length;

  return (
    <div className="rounded-2xl border border-[var(--border)] bg-[var(--bg)] p-6 space-y-6">
      <div className="flex flex-wrap items-center justify-between gap-3 border-b border-[var(--border)] pb-4">
        <div>
          <h2 className="text-lg font-semibold">
            {stage === "pretest" ? "Pre-Test" : "Post-Test"}
          </h2>
          <p className="text-xs text-[var(--text-muted)] mt-0.5">
            {stage === "pretest"
              ? "5 soal cepat sebelum membaca modul."
              : "5 soal evaluasi setelah membaca modul."}
          </p>
        </div>
        {stage === "pretest" ? (
          <Button variant="outline" size="sm" onClick={onGoToRead}>
            Langsung Baca Modul
          </Button>
        ) : null}
      </div>

      {questions.length === 0 ? (
        <div className="text-sm text-[var(--text-muted)] space-y-3">
          <p>Belum ada soal latihan untuk kategori ini.</p>
          <Button variant="secondary" onClick={onGoToRead}>
            Lanjut Baca Modul
          </Button>
        </div>
      ) : (
        <>
          {showReview ? (
            <div className="rounded-xl border border-[var(--border)] bg-[var(--surface)] p-4 flex flex-wrap items-center justify-between gap-4">
              <div className="space-y-1">
                <div className="flex items-center gap-2">
                  <Badge variant="success">
                    {stage === "pretest"
                      ? "Pre-Test Selesai"
                      : isAllDone
                        ? "Modul Tuntas"
                        : "Post-Test Selesai"}
                  </Badge>
                  <span className="text-sm font-semibold tabular-nums">
                    Skor:{" "}
                    {stage === "pretest"
                      ? `${progress?.pretest_score ?? 0}/${progress?.pretest_max ?? maxScore}`
                      : `${progress?.posttest_score ?? 0}/${progress?.posttest_max ?? maxScore}`}
                  </span>
                </div>
                {stage === "posttest" &&
                progress?.pretest_score != null &&
                progress?.posttest_score != null ? (
                  <p className="text-xs text-[var(--text-muted)] tabular-nums">
                    Perbandingan: Pre-Test {progress.pretest_score} vs Post-Test{" "}
                    {progress.posttest_score}
                  </p>
                ) : null}
              </div>

              <div className="flex flex-wrap items-center gap-2">
                <Button variant="outline" size="sm" onClick={onRetry}>
                  <RotateCcw className="h-3.5 w-3.5" />
                  Ulangi
                </Button>
                {stage === "pretest" ? (
                  <Button variant="secondary" size="sm" onClick={onGoToRead}>
                    Lanjut Baca Modul
                    <ArrowRight className="h-4 w-4" />
                  </Button>
                ) : (
                  <>
                    <Link
                      href="/learn"
                      className="inline-flex h-8 items-center rounded-md border border-[var(--border)] bg-[var(--bg)] px-3 text-xs font-medium hover:bg-[var(--surface)]"
                    >
                      Modul Berikutnya
                    </Link>
                    <Link
                      href="/exam"
                      className="inline-flex h-8 items-center gap-1.5 rounded-md bg-[var(--accent)] px-3 text-xs font-medium text-[var(--accent-fg)] hover:bg-blue-700"
                    >
                      <ClipboardCheck className="h-3.5 w-3.5" />
                      Lanjut Tryout CAT
                    </Link>
                  </>
                )}
              </div>
            </div>
          ) : null}

          <div className="space-y-5">
            {questions.map((q, qIdx) => {
              const chosenId = answers[q.id] ?? null;
              const chosenOpt =
                q.options.find((o) => o.id === chosenId) ?? null;
              const bestWeight = getQuestionMaxWeight(q);
              const isTkp = q.category === "TKP";
              const earned = chosenOpt?.score_weight ?? 0;
              const isOptimal = earned === bestWeight;

              return (
                <div
                  key={q.id}
                  className="rounded-xl border border-[var(--border)] bg-[var(--surface)] p-4 space-y-3"
                >
                  <div className="flex flex-wrap items-start justify-between gap-2">
                    <div className="text-sm font-medium leading-relaxed flex-1 min-w-0 flex items-start gap-2">
                      <span className="tabular-nums font-semibold shrink-0">
                        {qIdx + 1}.
                      </span>
                      <div className="min-w-0 flex-1">
                        <QuestionContent text={q.question_text} />
                      </div>
                    </div>
                    {showReview ? (
                      <span
                        className={cn(
                          "inline-flex items-center gap-1 text-xs font-semibold tabular-nums shrink-0",
                          isOptimal
                            ? "text-green-700 dark:text-green-400"
                            : isTkp
                              ? "text-amber-700 dark:text-amber-400"
                              : "text-red-700 dark:text-red-400"
                        )}
                      >
                        {isOptimal ? (
                          <CheckCircle2 className="h-3.5 w-3.5" />
                        ) : (
                          <XCircle className="h-3.5 w-3.5" />
                        )}
                        {isOptimal
                          ? `Benar (+${earned})`
                          : isTkp
                            ? `Skor +${earned}/${bestWeight}`
                            : `Salah (+${earned})`}
                      </span>
                    ) : null}
                  </div>

                  <div className="grid gap-2">
                    {q.options.map((opt) => {
                      const selected = chosenId === opt.id;
                      const isBest = opt.score_weight === bestWeight;
                      let cls =
                        "border-[var(--border)] bg-[var(--bg)] hover:border-[var(--accent)]";
                      if (showReview) {
                        if (isBest) {
                          cls =
                            "border-green-600/60 bg-green-600/10 text-[var(--text)]";
                        } else if (selected) {
                          cls = isTkp
                            ? "border-amber-600/60 bg-amber-600/10 text-[var(--text)]"
                            : "border-red-600/60 bg-red-600/10 text-[var(--text)]";
                        } else {
                          cls =
                            "border-[var(--border)] bg-[var(--bg)] text-[var(--text-muted)]";
                        }
                      } else if (selected) {
                        cls =
                          "border-[var(--accent)] bg-blue-600/10 text-[var(--text)]";
                      }

                      return (
                        <button
                          key={opt.id}
                          type="button"
                          disabled={showReview || isLocked}
                          onClick={() => onSelectAnswer(q.id, opt.id)}
                          className={cn(
                            "w-full rounded-lg border px-3.5 py-2.5 text-left text-sm flex items-start justify-between gap-3 transition-colors disabled:cursor-default",
                            cls
                          )}
                        >
                          <span>
                            <strong className="mr-2">{opt.label}.</strong>
                            <FormattedInlineText text={opt.option_text} />
                            {showReview && selected ? (
                              <span className="ml-2 text-xs font-semibold text-[var(--text)]">
                                (Jawabanmu)
                              </span>
                            ) : null}
                            {showReview && isBest && !selected ? (
                              <span className="ml-2 text-xs font-semibold text-green-700 dark:text-green-400">
                                (Kunci)
                              </span>
                            ) : null}
                          </span>
                          {showReview ? (
                            <span className="text-xs font-semibold tabular-nums shrink-0">
                              +{opt.score_weight}
                            </span>
                          ) : null}
                        </button>
                      );
                    })}
                  </div>
                  {showReview ? (
                    <p className="text-xs text-[var(--text-muted)] pt-1 leading-relaxed">
                      <strong className="text-[var(--text)]">
                        Pembahasan:{" "}
                      </strong>
                      <FormattedInlineText text={q.explanation} />
                    </p>
                  ) : null}
                </div>
              );
            })}
          </div>

          {!showReview ? (
            <div className="flex flex-wrap items-center justify-between gap-3 pt-2 border-t border-[var(--border)]">
              <span className="text-xs text-[var(--text-muted)] tabular-nums">
                Terjawab {answeredCount} dari {questions.length} soal
              </span>
              <Button
                variant="secondary"
                disabled={isLocked || answeredCount < questions.length}
                onClick={onSubmit}
              >
                {isLocked ? (
                  <Loader2 className="h-4 w-4 animate-spin" />
                ) : null}
                {stage === "pretest" ? "Kirim Pre-Test" : "Kirim Post-Test"}
              </Button>
            </div>
          ) : null}
        </>
      )}
    </div>
  );
}
