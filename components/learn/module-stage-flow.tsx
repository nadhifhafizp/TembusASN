"use client";

import * as React from "react";
import { BookOpen, CheckCircle2, Loader2 } from "lucide-react";
import {
  getQuestionMaxWeight,
  ModuleQuizPanel,
} from "@/components/learn/module-quiz-panel";
import { Button } from "@/components/ui/button";
import { useActionLock } from "@/hooks/use-action-lock";
import {
  markMaterialRead,
  savePosttestResult,
  savePretestResult,
} from "@/lib/actions/progress";
import type {
  ModuleProgressRow,
  ModuleQuizQuestion,
} from "@/lib/queries/progress";
import { cn } from "@/lib/utils";

type StageKey = "pretest" | "read" | "posttest";
type QuizStageKey = "pretest" | "posttest";

interface ModuleStageFlowProps {
  materialId: string;
  initialProgress: ModuleProgressRow | null;
  pretestQuestions: ModuleQuizQuestion[];
  posttestQuestions: ModuleQuizQuestion[];
  children: React.ReactNode;
}

export function ModuleStageFlow({
  materialId,
  initialProgress,
  pretestQuestions,
  posttestQuestions,
  children,
}: ModuleStageFlowProps) {
  // Bekukan daftar soal per sesi agar tidak pernah berubah saat submit/re-render
  const [frozenQuizzes] = React.useState<{
    pretest: ModuleQuizQuestion[];
    posttest: ModuleQuizQuestion[];
  }>(() => ({
    pretest: pretestQuestions,
    posttest: posttestQuestions,
  }));

  const [progress, setProgress] = React.useState(initialProgress);
  const [stage, setStage] = React.useState<StageKey>(() => {
    if (
      !initialProgress?.pretest_completed_at &&
      frozenQuizzes.pretest.length > 0
    ) {
      return "pretest";
    }
    if (!initialProgress?.material_read_at) {
      return "read";
    }
    return "posttest";
  });

  const [answersByStage, setAnswersByStage] = React.useState<
    Record<QuizStageKey, Record<string, string>>
  >({ pretest: {}, posttest: {} });
  const [reviewByStage, setReviewByStage] = React.useState<
    Record<QuizStageKey, boolean>
  >({ pretest: false, posttest: false });
  const [errorMsg, setErrorMsg] = React.useState<string | null>(null);
  const { isLocked, run } = useActionLock();

  const quizStage: QuizStageKey = stage === "pretest" ? "pretest" : "posttest";
  const activeQuestions = frozenQuizzes[quizStage];
  const maxScore = activeQuestions.reduce(
    (sum, q) => sum + getQuestionMaxWeight(q),
    0
  );

  function switchStage(next: StageKey) {
    setStage(next);
    setErrorMsg(null);
  }

  function handleRetryQuiz(kind: QuizStageKey) {
    setAnswersByStage((prev) => ({ ...prev, [kind]: {} }));
    setReviewByStage((prev) => ({ ...prev, [kind]: false }));
    setErrorMsg(null);
  }

  function handleSubmitQuiz(kind: QuizStageKey) {
    setErrorMsg(null);
    const questions = frozenQuizzes[kind];
    const currentAnswers = answersByStage[kind];
    const submissions = questions.map((q) => ({
      questionId: q.id,
      optionId: currentAnswers[q.id] ?? "",
    }));

    void run(async () => {
      const res =
        kind === "pretest"
          ? await savePretestResult(materialId, submissions)
          : await savePosttestResult(materialId, submissions);

      if (!res.ok) {
        setErrorMsg(res.error ?? "Gagal menyimpan hasil tes.");
        return;
      }

      const verifiedScore = res.score ?? 0;
      const verifiedMax = res.maxScore ?? maxScore;
      const now = new Date().toISOString();

      setProgress((prev) => ({
        id: prev?.id ?? "local",
        user_id: prev?.user_id ?? "",
        material_id: materialId,
        pretest_score:
          kind === "pretest" ? verifiedScore : (prev?.pretest_score ?? null),
        pretest_max:
          kind === "pretest" ? verifiedMax : (prev?.pretest_max ?? null),
        pretest_completed_at:
          kind === "pretest" ? now : (prev?.pretest_completed_at ?? null),
        material_read_at: prev?.material_read_at ?? null,
        posttest_score:
          kind === "posttest" ? verifiedScore : (prev?.posttest_score ?? null),
        posttest_max:
          kind === "posttest" ? verifiedMax : (prev?.posttest_max ?? null),
        posttest_completed_at:
          kind === "posttest" ? now : (prev?.posttest_completed_at ?? null),
        updated_at: now,
      }));
      setReviewByStage((prev) => ({ ...prev, [kind]: true }));
    });
  }

  function handleMarkRead() {
    setErrorMsg(null);
    void run(async () => {
      const res = await markMaterialRead(materialId);
      if (!res.ok) {
        setErrorMsg(res.error ?? "Gagal menyimpan status baca.");
        return;
      }
      const now = new Date().toISOString();
      setProgress((prev) => ({
        id: prev?.id ?? "local",
        user_id: prev?.user_id ?? "",
        material_id: materialId,
        pretest_score: prev?.pretest_score ?? null,
        pretest_max: prev?.pretest_max ?? null,
        pretest_completed_at: prev?.pretest_completed_at ?? null,
        material_read_at: now,
        posttest_score: prev?.posttest_score ?? null,
        posttest_max: prev?.posttest_max ?? null,
        posttest_completed_at: prev?.posttest_completed_at ?? null,
        updated_at: now,
      }));
      switchStage("posttest");
    });
  }

  const steps: {
    key: StageKey;
    num: string;
    label: string;
    done: boolean;
    meta: string;
  }[] = [
    {
      key: "pretest",
      num: "1",
      label: "Pre-Test",
      done: Boolean(progress?.pretest_completed_at),
      meta:
        progress?.pretest_score != null && progress?.pretest_max
          ? `Skor ${progress.pretest_score}/${progress.pretest_max}`
          : "Cek awal (5 soal)",
    },
    {
      key: "read",
      num: "2",
      label: "Baca Modul",
      done: Boolean(progress?.material_read_at),
      meta: progress?.material_read_at ? "Selesai dibaca" : "Pelajari materi",
    },
    {
      key: "posttest",
      num: "3",
      label: "Post-Test",
      done: Boolean(progress?.posttest_completed_at),
      meta:
        progress?.posttest_score != null && progress?.posttest_max
          ? `Skor ${progress.posttest_score}/${progress.posttest_max}`
          : "Uji akhir (5 soal)",
    },
  ];

  const isAllDone = Boolean(
    progress?.material_read_at && progress?.posttest_completed_at
  );

  return (
    <div className="space-y-6">
      {/* Stepper 3 Tahap Belajar */}
      <div className="grid gap-2.5 sm:grid-cols-3">
        {steps.map((s) => {
          const active = stage === s.key;
          return (
            <button
              key={s.key}
              type="button"
              onClick={() => switchStage(s.key)}
              className={cn(
                "rounded-xl border p-3.5 text-left transition-colors flex items-center gap-3",
                active
                  ? "border-[var(--accent)] bg-[var(--surface)]"
                  : "border-[var(--border)] bg-[var(--bg)] hover:bg-[var(--surface)]"
              )}
            >
              <span
                className={cn(
                  "h-7 w-7 shrink-0 rounded-full flex items-center justify-center text-xs font-semibold tabular-nums",
                  s.done
                    ? "bg-[var(--answered)] text-white"
                    : active
                      ? "bg-[var(--accent)] text-white"
                      : "border border-[var(--border)] text-[var(--text-muted)]"
                )}
              >
                {s.done ? <CheckCircle2 className="h-4 w-4" /> : s.num}
              </span>
              <div className="min-w-0">
                <p className="text-sm font-semibold truncate">{s.label}</p>
                <p className="text-xs text-[var(--text-muted)] tabular-nums truncate">
                  {s.meta}
                </p>
              </div>
            </button>
          );
        })}
      </div>

      {errorMsg ? (
        <div
          role="alert"
          className="rounded-lg border border-red-600/30 bg-red-600/10 px-4 py-3 text-xs text-red-700 dark:text-red-400"
        >
          {errorMsg}
        </div>
      ) : null}

      {stage === "read" ? (
        <div className="space-y-6">
          {children}
          <div className="rounded-xl border border-[var(--border)] bg-[var(--surface)] p-5 flex flex-wrap items-center justify-between gap-4">
            <div className="space-y-1">
              <p className="text-sm font-semibold">
                Sudah selesai membaca materi ini?
              </p>
              <p className="text-xs text-[var(--text-muted)]">
                Tandai selesai lalu lanjut ke Post-Test untuk mengecek pemahamanmu.
              </p>
            </div>
            <Button
              variant="secondary"
              disabled={isLocked}
              onClick={handleMarkRead}
            >
              {isLocked ? (
                <Loader2 className="h-4 w-4 animate-spin" />
              ) : (
                <BookOpen className="h-4 w-4" />
              )}
              {progress?.material_read_at
                ? "Lanjut ke Post-Test"
                : "Tandai Selesai & Post-Test"}
            </Button>
          </div>
        </div>
      ) : (
        <ModuleQuizPanel
          stage={quizStage}
          questions={activeQuestions}
          answers={answersByStage[quizStage]}
          showReview={reviewByStage[quizStage]}
          progress={progress}
          maxScore={maxScore}
          isAllDone={isAllDone}
          isLocked={isLocked}
          onSelectAnswer={(qId, optId) =>
            setAnswersByStage((prev) => ({
              ...prev,
              [quizStage]: { ...prev[quizStage], [qId]: optId },
            }))
          }
          onSubmit={() => handleSubmitQuiz(quizStage)}
          onRetry={() => handleRetryQuiz(quizStage)}
          onGoToRead={() => switchStage("read")}
        />
      )}
    </div>
  );
}
