"use client";

import * as React from "react";
import { Flag, Grid3x3, Loader2, X } from "lucide-react";
import { Badge } from "@/components/ui/badge";
import { Button } from "@/components/ui/button";
import { Card, CardContent } from "@/components/ui/card";
import { ExamTimer } from "@/components/exam/exam-timer";
import {
  QuestionGrid,
  type LocalAnswerState,
} from "@/components/exam/question-grid";
import {
  FormattedInlineText,
  QuestionContent,
} from "@/components/shared/question-content";
import { useActionLock } from "@/hooks/use-action-lock";
import { saveExamAnswer, submitExam } from "@/lib/actions/exam";
import type { AnswerRow, AttemptRow, ExamRow } from "@/lib/queries/exam";
import type { SafeExamQuestion } from "@/types/database";
import { cn } from "@/lib/utils";

interface ExamRoomProps {
  attempt: AttemptRow;
  exam: ExamRow;
  questions: SafeExamQuestion[];
  initialAnswers: AnswerRow[];
}

export function ExamRoom({
  attempt,
  exam,
  questions,
  initialAnswers,
}: ExamRoomProps) {
  const [currentIndex, setCurrentIndex] = React.useState(0);
  const [answers, setAnswers] = React.useState<Record<string, LocalAnswerState>>(
    () => {
      const map: Record<string, LocalAnswerState> = {};
      for (const ans of initialAnswers) {
        map[ans.question_id] = {
          optionId: ans.option_id,
          isFlagged: ans.is_flagged,
        };
      }
      return map;
    }
  );
  const [saveState, setSaveState] = React.useState<"idle" | "saving" | "saved" | "error">("idle");
  const [errorMsg, setErrorMsg] = React.useState<string | null>(null);
  const [drawerOpen, setDrawerOpen] = React.useState(false);
  const [confirmOpen, setConfirmOpen] = React.useState(false);
  const { isLocked: isSubmitting, run: runSubmit } = useActionLock();
  const pendingSavesRef = React.useRef<Set<Promise<void>>>(new Set());

  const current = questions[currentIndex];

  const handleFinish = React.useCallback(() => {
    setErrorMsg(null);
    void runSubmit(async () => {
      if (pendingSavesRef.current.size > 0) {
        await Promise.allSettled(Array.from(pendingSavesRef.current));
      }
      const res = await submitExam(attempt.id);
      if (res && !res.ok && res.error) {
        setErrorMsg(res.error);
        setConfirmOpen(false);
      }
    });
  }, [attempt.id, runSubmit]);

  const persistAnswer = React.useCallback(
    (questionId: string, optionId: string | null, isFlagged: boolean) => {
      setSaveState("saving");
      setErrorMsg(null);

      const task = (async () => {
        const res = await saveExamAnswer(
          attempt.id,
          questionId,
          optionId,
          isFlagged
        );
        if (!res.ok) {
          setSaveState("error");
          setErrorMsg(res.error ?? "Gagal menyimpan jawaban.");
          return;
        }
        setSaveState("saved");
      })();

      pendingSavesRef.current.add(task);
      void task.finally(() => {
        pendingSavesRef.current.delete(task);
      });
    },
    [attempt.id]
  );

  const handleSelectOption = React.useCallback(
    (optionId: string) => {
      if (!current || isSubmitting) return;
      const prev = answers[current.id];
      // Abaikan double-click pada opsi yang sudah terpilih
      if (prev?.optionId === optionId) return;
      const nextState: LocalAnswerState = {
        optionId,
        isFlagged: prev?.isFlagged ?? false,
      };
      setAnswers((map) => ({ ...map, [current.id]: nextState }));
      void persistAnswer(current.id, nextState.optionId, nextState.isFlagged);
    },
    [answers, current, isSubmitting, persistAnswer]
  );

  const handleToggleFlag = React.useCallback(() => {
    if (!current) return;
    const prev = answers[current.id];
    const nextState: LocalAnswerState = {
      optionId: prev?.optionId ?? null,
      isFlagged: !(prev?.isFlagged ?? false),
    };
    setAnswers((map) => ({ ...map, [current.id]: nextState }));
    void persistAnswer(current.id, nextState.optionId, nextState.isFlagged);
  }, [answers, current, persistAnswer]);

  // Keyboard shortcuts ruang ujian CAT: A-E / 1-5 jawab, F ragu-ragu, panah kiri/kanan pindah
  React.useEffect(() => {
    if (confirmOpen || drawerOpen || !current) return;
    function onKeyDown(e: KeyboardEvent) {
      const target = e.target as HTMLElement | null;
      if (
        target &&
        (target.tagName === "INPUT" ||
          target.tagName === "TEXTAREA" ||
          target.isContentEditable)
      ) {
        return;
      }
      const key = e.key.toUpperCase();
      const idxMap: Record<string, number> = {
        A: 0,
        B: 1,
        C: 2,
        D: 3,
        E: 4,
        "1": 0,
        "2": 1,
        "3": 2,
        "4": 3,
        "5": 4,
      };
      if (key in idxMap) {
        const opt = current.options[idxMap[key]];
        if (opt) handleSelectOption(opt.id);
      } else if (key === "F") {
        handleToggleFlag();
      } else if (e.key === "ArrowLeft") {
        setCurrentIndex((i) => Math.max(0, i - 1));
      } else if (e.key === "ArrowRight") {
        setCurrentIndex((i) => Math.min(questions.length - 1, i + 1));
      }
    }
    window.addEventListener("keydown", onKeyDown);
    return () => window.removeEventListener("keydown", onKeyDown);
  }, [
    confirmOpen,
    current,
    drawerOpen,
    handleSelectOption,
    handleToggleFlag,
    questions.length,
  ]);

  const answeredCount = React.useMemo(() => {
    let count = 0;
    for (const q of questions) {
      if (answers[q.id]?.optionId) count += 1;
    }
    return count;
  }, [questions, answers]);

  if (!current) {
    return (
      <div className="min-h-screen bg-[var(--bg)] flex items-center justify-center p-6">
        <Card className="max-w-md w-full">
          <CardContent className="p-6 text-sm text-[var(--text-muted)]">
            Paket tryout ini belum memiliki soal.
          </CardContent>
        </Card>
      </div>
    );
  }

  const currentAnswer = answers[current.id];
  const unansweredCount = questions.length - answeredCount;

  return (
    <div className="min-h-screen bg-[var(--bg)] text-[var(--text)] flex flex-col">
      {/* Top Bar Sticky Minimalis */}
      <header className="sticky top-0 z-30 h-14 border-b border-[var(--border)] bg-[var(--bg)] px-4 sm:px-6 flex items-center justify-between gap-3">
        <div className="min-w-0">
          <p className="text-sm font-semibold truncate">{exam.title}</p>
        </div>

        <div className="flex items-center gap-2 sm:gap-3 shrink-0">
          <ExamTimer
            startedAt={attempt.started_at}
            durationMinutes={exam.duration_minutes}
            onTimeUp={handleFinish}
          />
          <Button
            variant="outline"
            size="sm"
            className="lg:hidden"
            onClick={() => setDrawerOpen(true)}
            aria-label="Buka navigasi soal"
          >
            <Grid3x3 className="h-4 w-4" />
          </Button>
          <Button
            variant="primary"
            size="sm"
            disabled={isSubmitting}
            onClick={() => setConfirmOpen(true)}
          >
            {isSubmitting ? (
              <Loader2 className="h-3.5 w-3.5 animate-spin" />
            ) : null}
            Selesai
          </Button>
        </div>
      </header>

      {/* Split View Desktop: ~75% Soal | ~25% Navigasi Grid */}
      <div className="flex-1 grid lg:grid-cols-[3fr_1fr] gap-6 max-w-7xl w-full mx-auto px-4 sm:px-6 py-6">
        <section className="flex flex-col gap-5 min-w-0">
          <div className="flex flex-wrap items-center justify-between gap-2">
            <div className="flex flex-wrap items-center gap-2">
              <Badge variant="accent">{current.category}</Badge>
              <Badge variant="neutral">{current.sub_topic}</Badge>
              <span className="text-sm font-medium tabular-nums">
                Soal No. {currentIndex + 1}
              </span>
              <span className="hidden sm:inline text-xs text-[var(--text-muted)]">
                ·{" "}
                {current.category === "TKP"
                  ? "Bobot 1–5 · Kosong 0"
                  : "Benar +5 · Salah/Kosong 0"}
              </span>
            </div>
            <span className="text-xs text-[var(--text-muted)]">
              {saveState === "saving"
                ? "Menyimpan..."
                : saveState === "saved"
                  ? "Tersimpan"
                  : saveState === "error"
                    ? "Gagal menyimpan"
                    : "Auto-save aktif"}
            </span>
          </div>

          {errorMsg ? (
            <div
              role="alert"
              className="rounded-md border border-red-600/30 bg-red-600/10 px-3 py-2 text-xs text-red-700 dark:text-red-400"
            >
              {errorMsg}
            </div>
          ) : null}

          <Card className="bg-[var(--bg)]">
            <CardContent className="p-6 sm:p-7 reading-measure text-base sm:text-[17px] text-[var(--text)]">
              <QuestionContent
                text={current.question_text}
                imageUrl={current.image_url}
              />
            </CardContent>
          </Card>

          <div className="flex flex-col gap-3">
            {current.options.map((opt) => {
              const selected = currentAnswer?.optionId === opt.id;
              return (
                <button
                  key={opt.id}
                  type="button"
                  onClick={() => handleSelectOption(opt.id)}
                  className={cn(
                    "min-h-13 w-full rounded-xl border px-4 py-3.5 text-left text-[15px] flex items-start gap-3.5 transition-all",
                    selected
                      ? "border-[var(--accent)] bg-blue-600/10 text-[var(--text)]"
                      : "border-[var(--border)] bg-[var(--surface)] text-[var(--text)] hover:border-[var(--accent)]"
                  )}
                >
                  <span
                    className={cn(
                      "flex h-7 w-7 shrink-0 items-center justify-center rounded-lg border text-xs font-bold",
                      selected
                        ? "border-[var(--accent)] bg-[var(--accent)] text-white"
                        : "border-[var(--border)] bg-[var(--bg)]"
                    )}
                  >
                    {opt.label}
                  </span>
                  <span className="flex-1 leading-relaxed">
                    <FormattedInlineText text={opt.option_text} />
                  </span>
                </button>
              );
            })}
          </div>

          <div className="pt-3 flex flex-wrap items-center justify-between gap-3 border-t border-[var(--border)]">
            <Button
              variant="outline"
              disabled={currentIndex === 0}
              onClick={() => setCurrentIndex((i) => Math.max(0, i - 1))}
            >
              Sebelumnya
            </Button>

            <Button
              variant="outline"
              onClick={handleToggleFlag}
              className={cn(
                currentAnswer?.isFlagged &&
                  "border-[var(--flagged)] bg-amber-600/10 text-amber-700 dark:text-amber-400"
              )}
            >
              <Flag className="h-4 w-4" />
              {currentAnswer?.isFlagged ? "Hapus Ragu-ragu" : "Ragu-ragu"}
            </Button>

            <Button
              variant="secondary"
              disabled={currentIndex >= questions.length - 1}
              onClick={() =>
                setCurrentIndex((i) => Math.min(questions.length - 1, i + 1))
              }
            >
              Selanjutnya
            </Button>
          </div>

          <p className="hidden sm:block text-[11px] text-[var(--text-muted)] text-center">
            Pintasan: <kbd className="rounded border border-[var(--border)] px-1">A–E</kbd> jawab ·{" "}
            <kbd className="rounded border border-[var(--border)] px-1">F</kbd> ragu-ragu ·{" "}
            <kbd className="rounded border border-[var(--border)] px-1">←</kbd> /{" "}
            <kbd className="rounded border border-[var(--border)] px-1">→</kbd> pindah soal
          </p>
        </section>

        {/* Desktop Sidebar Grid */}
        <aside className="hidden lg:block">
          <Card className="sticky top-20">
            <CardContent className="p-4">
              <QuestionGrid
                questions={questions}
                currentIndex={currentIndex}
                answers={answers}
                onSelect={setCurrentIndex}
              />
            </CardContent>
          </Card>
        </aside>
      </div>

      {/* Mobile Bottom Sheet / Drawer */}
      {drawerOpen ? (
        <div className="fixed inset-0 z-50 lg:hidden flex flex-col justify-end">
          <div
            className="fixed inset-0 bg-black/40"
            onClick={() => setDrawerOpen(false)}
            aria-hidden="true"
          />
          <div className="relative z-10 max-h-[75vh] overflow-y-auto rounded-t-xl border-t border-[var(--border)] bg-[var(--surface)] p-4">
            <div className="flex items-center justify-between mb-3">
              <p className="text-sm font-semibold">Pilih Nomor Soal</p>
              <Button
                variant="ghost"
                size="icon"
                onClick={() => setDrawerOpen(false)}
                aria-label="Tutup panel"
              >
                <X className="h-4 w-4" />
              </Button>
            </div>
            <QuestionGrid
              questions={questions}
              currentIndex={currentIndex}
              answers={answers}
              onSelect={(idx) => {
                setCurrentIndex(idx);
                setDrawerOpen(false);
              }}
            />
          </div>
        </div>
      ) : null}

      {/* Konfirmasi Selesai */}
      {confirmOpen ? (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4">
          <div
            className="fixed inset-0 bg-black/40"
            onClick={() => !isSubmitting && setConfirmOpen(false)}
            aria-hidden="true"
          />
          <Card className="relative z-10 w-full max-w-sm bg-[var(--bg)]">
            <CardContent className="p-6 space-y-4">
              <h2 className="text-base font-semibold">Selesaikan ujian?</h2>
              <p className="text-sm text-[var(--text-muted)]">
                Kamu sudah menjawab{" "}
                <strong className="text-[var(--text)] tabular-nums">
                  {answeredCount}
                </strong>{" "}
                dari{" "}
                <strong className="text-[var(--text)] tabular-nums">
                  {questions.length}
                </strong>{" "}
                soal
                {unansweredCount > 0 ? (
                  <>
                    {" "}
                    (<span className="tabular-nums">{unansweredCount}</span>{" "}
                    belum dijawab)
                  </>
                ) : null}
                . Setelah dikirim, jawaban tidak bisa diubah lagi.
              </p>
              <div className="flex justify-end gap-2">
                <Button
                  variant="outline"
                  disabled={isSubmitting}
                  onClick={() => setConfirmOpen(false)}
                >
                  Batal
                </Button>
                <Button
                  variant="secondary"
                  disabled={isSubmitting}
                  onClick={handleFinish}
                >
                  {isSubmitting ? (
                    <Loader2 className="h-4 w-4 animate-spin" />
                  ) : null}
                  Kirim & Lihat Skor
                </Button>
              </div>
            </CardContent>
          </Card>
        </div>
      ) : null}
    </div>
  );
}
