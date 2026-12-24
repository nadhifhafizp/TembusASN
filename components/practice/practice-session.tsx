"use client";

import * as React from "react";
import {
  Bookmark,
  BookmarkCheck,
  CheckCircle2,
  RotateCcw,
  XCircle,
} from "lucide-react";
import { AiExplainButton } from "@/components/shared/ai-explain-button";
import {
  FormattedInlineText,
  QuestionContent,
} from "@/components/shared/question-content";
import { Badge } from "@/components/ui/badge";
import { Button } from "@/components/ui/button";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { useActionLock } from "@/hooks/use-action-lock";
import {
  generateSupplementalQuestions,
  remixPracticeQuestions,
  type RemixSeedItem,
} from "@/lib/actions/ai-remix";
import {
  recordWrongAnswer,
  toggleQuestionBookmark,
} from "@/lib/actions/practice";
import type { PracticeQuestion } from "@/lib/queries/practice";
import type { BookmarkReason, Category } from "@/types/database";
import { cn } from "@/lib/utils";

interface PracticeSessionProps {
  questions: PracticeQuestion[];
  targetLimit?: number;
  activeCategory?: Category;
  activeSubTopic?: string;
  enableAutoRemix?: boolean;
  formationContext?: string;
}

function isVirtualQuestionId(id: string): boolean {
  return (
    id.startsWith("tiu-dyn-") ||
    id.startsWith("remix-") ||
    id.startsWith("ai-")
  );
}

function isRemixSafeQuestion(q: PracticeQuestion): boolean {
  if (isVirtualQuestionId(q.id)) return false;
  // Soal hitungan/matriks/logika ketat TIU tidak di-remix LLM agar 100% akurat
  // (variasi TIU numerik & matriks sudah ditangani generator rumus parametrik).
  if (q.category === "TIU") {
    return q.sub_topic.toLowerCase().includes("induktif");
  }
  return true;
}

export function PracticeSession({
  questions,
  targetLimit,
  activeCategory,
  activeSubTopic,
  enableAutoRemix = false,
  formationContext,
}: PracticeSessionProps) {
  const [sessionQuestions, setSessionQuestions] =
    React.useState<PracticeQuestion[]>(questions);
  const [isToppingUp, setIsToppingUp] = React.useState(false);
  const [currentIndex, setCurrentIndex] = React.useState(0);
  const currentIndexRef = React.useRef(0);
  const [selectedMap, setSelectedMap] = React.useState<Record<string, string>>(
    {}
  );
  const [bookmarkMap, setBookmarkMap] = React.useState<
    Record<string, BookmarkReason | null>
  >(() => {
    const initial: Record<string, BookmarkReason | null> = {};
    for (const q of questions) {
      initial[q.id] = q.bookmarkReason;
    }
    return initial;
  });
  const [feedbackError, setFeedbackError] = React.useState<string | null>(null);
  const [showSummary, setShowSummary] = React.useState(false);
  const answeredIdsRef = React.useRef<Set<string>>(new Set());
  const { isLocked: isBookmarkLocked, run: runBookmark } = useActionLock();

  React.useEffect(() => {
    currentIndexRef.current = currentIndex;
  }, [currentIndex]);

  // Racik ulang sebagian soal berikutnya secara senyap di latar belakang dengan AI
  // agar variasi soal selalu segar tanpa mengganggu soal yang sedang dikerjakan.
  React.useEffect(() => {
    if (!enableAutoRemix || questions.length < 3) return;
    let cancelled = false;

    const startSlot = questions.length >= 5 ? 2 : 1;
    const seeds: RemixSeedItem[] = [];
    for (let i = startSlot; i < questions.length && seeds.length < 3; i += 1) {
      const q = questions[i];
      if (!q || !isRemixSafeQuestion(q)) continue;
      seeds.push({
        slotIndex: i,
        category: q.category,
        subTopic: q.sub_topic,
        questionText: q.question_text,
        explanation: q.explanation,
      });
    }

    if (seeds.length === 0) return;

    void remixPracticeQuestions(seeds, formationContext).then((remixed) => {
      if (cancelled || remixed.length === 0) return;
      setSessionQuestions((prev) => {
        const next = [...prev];
        let changed = false;
        for (const item of remixed) {
          const target = next[item.slotIndex];
          if (!target) continue;
          // Jangan pernah menimpa soal yang sedang dibaca atau sudah dijawab
          if (
            item.slotIndex === currentIndexRef.current ||
            answeredIdsRef.current.has(target.id)
          ) {
            continue;
          }
          next[item.slotIndex] = item.question;
          changed = true;
        }
        return changed ? next : prev;
      });
    });

    return () => {
      cancelled = true;
    };
  }, [enableAutoRemix, formationContext, questions]);

  // Jika user meminta 10/20/30 soal pada kategori/sub-topik non-numerik yang jumlahnya
  // di database lebih sedikit, lengkapi otomatis di latar belakang dengan AI per batch 5 soal.
  React.useEffect(() => {
    const desired = targetLimit ?? questions.length;
    if (!enableAutoRemix || questions.length >= desired || questions.length === 0) {
      return;
    }
    let cancelled = false;
    const targetCategory: Category = activeCategory ?? questions[0].category;
    const subTopic = activeSubTopic ?? questions[0].sub_topic;

    async function fillRemaining() {
      setIsToppingUp(true);
      let currentTotal = questions.length;
      let rounds = 0;

      while (!cancelled && currentTotal < desired && rounds < 5) {
        rounds += 1;
        const batchNeed = Math.min(5, desired - currentTotal);
        const added = await generateSupplementalQuestions({
          category: targetCategory,
          subTopic,
          count: batchNeed,
          formationContext,
        });
        if (cancelled || added.length === 0) break;
        currentTotal += added.length;
        setSessionQuestions((prev) => {
          const remain = Math.max(0, desired - prev.length);
          if (remain === 0) return prev;
          return [...prev, ...added.slice(0, remain)];
        });
      }

      if (!cancelled) setIsToppingUp(false);
    }

    void fillRemaining();
    return () => {
      cancelled = true;
    };
  }, [activeCategory, activeSubTopic, enableAutoRemix, formationContext, questions, targetLimit]);

  const current = sessionQuestions[currentIndex];
  const isVirtual = current ? isVirtualQuestionId(current.id) : false;

  const selectedOptionId = current ? (selectedMap[current.id] ?? null) : null;
  const selectedOption =
    current && selectedOptionId
      ? current.options.find((opt) => opt.id === selectedOptionId) ?? null
      : null;
  const isAnswered = selectedOption !== null;
  const isTkp = current?.category === "TKP";
  const currentBookmark = current ? (bookmarkMap[current.id] ?? null) : null;
  const isBookmarked = currentBookmark !== null;

  const handleSelectOption = React.useCallback(
    (optionId: string, weight: number) => {
      if (!current || isAnswered || answeredIdsRef.current.has(current.id)) {
        return;
      }
      answeredIdsRef.current.add(current.id);
      setFeedbackError(null);
      setSelectedMap((prev) => ({ ...prev, [current.id]: optionId }));

      const needsReview = isTkp ? weight <= 3 : weight < 5;
      if (needsReview && !isVirtual) {
        void recordWrongAnswer(current.id).then((res) => {
          if (res.ok && res.reason) {
            setBookmarkMap((prev) => ({ ...prev, [current.id]: res.reason }));
          }
        });
      }
    },
    [current, isAnswered, isTkp, isVirtual]
  );

  // Keyboard shortcuts: A-E / 1-5 pilih opsi, panah kiri/kanan navigasi
  React.useEffect(() => {
    if (showSummary || !current) return;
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
      if (key in idxMap && !isAnswered) {
        const opt = current.options[idxMap[key]];
        if (opt) handleSelectOption(opt.id, opt.score_weight);
      } else if (e.key === "ArrowLeft") {
        setCurrentIndex((i) => Math.max(0, i - 1));
      } else if (e.key === "ArrowRight") {
        if (currentIndex < sessionQuestions.length - 1) {
          setCurrentIndex((i) => Math.min(sessionQuestions.length - 1, i + 1));
        } else {
          setShowSummary(true);
        }
      }
    }
    window.addEventListener("keydown", onKeyDown);
    return () => window.removeEventListener("keydown", onKeyDown);
  }, [current, currentIndex, isAnswered, sessionQuestions.length, showSummary, handleSelectOption]);

  if (!current) return null;

  function handleToggleBookmark() {
    if (!current) return;
    setFeedbackError(null);
    const currentlySaved = bookmarkMap[current.id] === "bookmark";
    const questionId = current.id;

    void runBookmark(async () => {
      const res = await toggleQuestionBookmark(questionId, currentlySaved);
      if (!res.ok) {
        setFeedbackError(res.error ?? "Gagal memperbarui bookmark.");
        return;
      }
      setBookmarkMap((prev) => ({ ...prev, [questionId]: res.reason }));
    });
  }

  function handleRestart() {
    answeredIdsRef.current.clear();
    setCurrentIndex(0);
    setSelectedMap({});
    setShowSummary(false);
    setFeedbackError(null);
  }

  // Ringkasan sesi
  if (showSummary) {
    let totalScore = 0;
    let maxScore = 0;
    let answeredCount = 0;

    for (const q of sessionQuestions) {
      maxScore += 5;
      const optId = selectedMap[q.id];
      if (optId) {
        answeredCount += 1;
        const opt = q.options.find((o) => o.id === optId);
        totalScore += opt?.score_weight ?? 0;
      }
    }

    return (
      <Card>
        <CardHeader>
          <CardTitle className="text-xl">Ringkasan Latihan</CardTitle>
        </CardHeader>
        <CardContent className="space-y-6">
          <div className="grid gap-4 sm:grid-cols-3">
            <div className="rounded-lg border border-[var(--border)] bg-[var(--bg)] p-4">
              <p className="text-xs text-[var(--text-muted)]">Soal Dijawab</p>
              <p className="mt-1 text-2xl font-semibold tabular-nums">
                {answeredCount} / {sessionQuestions.length}
              </p>
            </div>
            <div className="rounded-lg border border-[var(--border)] bg-[var(--bg)] p-4">
              <p className="text-xs text-[var(--text-muted)]">Skor Diperoleh</p>
              <p className="mt-1 text-2xl font-semibold tabular-nums text-[var(--accent)]">
                {totalScore} / {maxScore}
              </p>
            </div>
            <div className="rounded-lg border border-[var(--border)] bg-[var(--bg)] p-4">
              <p className="text-xs text-[var(--text-muted)]">Persentase</p>
              <p className="mt-1 text-2xl font-semibold tabular-nums">
                {maxScore > 0 ? Math.round((totalScore / maxScore) * 100) : 0}%
              </p>
            </div>
          </div>

          <div className="flex flex-wrap gap-3">
            <Button variant="secondary" onClick={handleRestart}>
              <RotateCcw className="h-4 w-4" />
              Ulangi Sesi
            </Button>
            <Button variant="outline" onClick={() => setShowSummary(false)}>
              Tinjau Soal Terakhir
            </Button>
          </div>
        </CardContent>
      </Card>
    );
  }

  const progressPct = Math.round(
    ((currentIndex + 1) / sessionQuestions.length) * 100
  );

  return (
    <div className="space-y-5">
      {/* Progress bar datar */}
      <div className="h-1.5 w-full rounded-full bg-[var(--border)] overflow-hidden">
        <div
          className="h-full bg-[var(--accent)] transition-all duration-200"
          style={{ width: `${progressPct}%` }}
        />
      </div>

      {/* Header Soal */}
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div className="flex flex-wrap items-center gap-2">
          <Badge variant="accent">{current.category}</Badge>
          <Badge variant="neutral">{current.sub_topic}</Badge>
          <span className="text-xs font-medium text-[var(--text-muted)] tabular-nums">
            Soal {currentIndex + 1} dari {sessionQuestions.length}
            {isToppingUp && targetLimit && sessionQuestions.length < targetLimit
              ? ` (menyiapkan hingga ${targetLimit}...)`
              : ""}
          </span>
        </div>

        {!isVirtual ? (
          <Button
            variant="outline"
            size="sm"
            onClick={handleToggleBookmark}
            disabled={isBookmarkLocked}
            className={cn(
              isBookmarked && "border-[var(--accent)] text-[var(--accent)]"
            )}
          >
            {isBookmarked ? (
              <BookmarkCheck className="h-4 w-4" />
            ) : (
              <Bookmark className="h-4 w-4" />
            )}
            {currentBookmark === "bookmark"
              ? "Disimpan"
              : currentBookmark === "wrong_answer"
                ? "Perlu Review"
                : "Bookmark"}
          </Button>
        ) : null}
      </div>

      {feedbackError ? (
        <div
          role="alert"
          className="rounded-md border border-red-600/30 bg-red-600/10 px-3 py-2 text-xs text-red-700 dark:text-red-400"
        >
          {feedbackError}
        </div>
      ) : null}

      {/* Teks Soal */}
      <Card className="bg-[var(--bg)]">
        <CardContent className="p-6 sm:p-7 reading-measure text-base sm:text-[17px] text-[var(--text)]">
          <QuestionContent
            text={current.question_text}
            imageUrl={current.image_url}
          />
        </CardContent>
      </Card>

      {/* Pilihan Jawaban A–E */}
      <div className="flex flex-col gap-3">
        {current.options.map((opt) => {
          const isChosen = selectedOptionId === opt.id;
          const isBest = opt.score_weight === 5;

          let stateClass =
            "border-[var(--border)] bg-[var(--surface)] hover:border-[var(--accent)]";
          if (isAnswered) {
            if (isBest) {
              stateClass =
                "border-green-600 bg-green-600/10 text-[var(--text)]";
            } else if (isChosen) {
              stateClass = isTkp
                ? "border-amber-600 bg-amber-600/10 text-[var(--text)]"
                : "border-red-600 bg-red-600/10 text-[var(--text)]";
            } else {
              stateClass = "border-[var(--border)] bg-[var(--bg)] opacity-75";
            }
          }

          return (
            <button
              key={opt.id}
              type="button"
              disabled={isAnswered}
              onClick={() => handleSelectOption(opt.id, opt.score_weight)}
              className={cn(
                "min-h-13 w-full rounded-xl border px-4 py-3.5 text-left text-[15px] flex items-start gap-3.5 transition-all disabled:cursor-default",
                stateClass
              )}
            >
              <span className="flex h-7 w-7 shrink-0 items-center justify-center rounded-lg border border-[var(--border)] bg-[var(--bg)] text-xs font-bold">
                {opt.label}
              </span>
              <span className="flex-1 leading-relaxed">
                <FormattedInlineText text={opt.option_text} />
              </span>
              {isAnswered ? (
                <span className="shrink-0 text-xs font-semibold tabular-nums">
                  {isTkp ? `+${opt.score_weight}` : isBest ? "+5" : "0"}
                </span>
              ) : null}
            </button>
          );
        })}
      </div>

      {/* Feedback Instan & Pembahasan */}
      {isAnswered && selectedOption ? (
        <Card className="border-[var(--border)] bg-[var(--surface)]">
          <CardContent className="p-5 space-y-2.5 reading-measure">
            <div className="flex items-center gap-2 text-sm font-semibold">
              {selectedOption.score_weight === 5 ? (
                <>
                  <CheckCircle2 className="h-4 w-4 text-green-600" />
                  <span className="text-green-700 dark:text-green-400">
                    Jawaban optimal (+5 poin)
                  </span>
                </>
              ) : isTkp ? (
                <>
                  <CheckCircle2 className="h-4 w-4 text-amber-600" />
                  <span className="text-amber-700 dark:text-amber-400">
                    Skor pilihanmu: +{selectedOption.score_weight} dari 5
                  </span>
                </>
              ) : (
                <>
                  <XCircle className="h-4 w-4 text-red-600" />
                  <span className="text-red-700 dark:text-red-400">
                    Kurang tepat (0 poin). Disimpan ke daftar review.
                  </span>
                </>
              )}
            </div>
            <p className="text-sm text-[var(--text-muted)]">
              <strong className="text-[var(--text)]">Pembahasan: </strong>
              <FormattedInlineText text={current.explanation} />
            </p>
            <AiExplainButton
              key={current.id}
              payload={{
                category: current.category,
                subTopic: current.sub_topic,
                questionText: current.question_text,
                options: current.options.map((o) => ({
                  label: o.label,
                  optionText: o.option_text,
                  scoreWeight: o.score_weight,
                })),
                selectedLabel: selectedOption.label,
                existingExplanation: current.explanation,
              }}
            />
          </CardContent>
        </Card>
      ) : null}

      {/* Navigasi Bawah */}
      <div className="pt-2 flex flex-wrap items-center justify-between gap-3 border-t border-[var(--border)]">
        <Button
          variant="outline"
          disabled={currentIndex === 0}
          onClick={() => setCurrentIndex((i) => Math.max(0, i - 1))}
        >
          Sebelumnya
        </Button>

        {currentIndex < sessionQuestions.length - 1 ? (
          <Button
            variant="secondary"
            onClick={() =>
              setCurrentIndex((i) =>
                Math.min(sessionQuestions.length - 1, i + 1)
              )
            }
          >
            Selanjutnya
          </Button>
        ) : (
          <Button variant="primary" onClick={() => setShowSummary(true)}>
            Lihat Ringkasan
          </Button>
        )}
      </div>

      <p className="hidden sm:block text-[11px] text-[var(--text-muted)] text-center">
        Pintasan keyboard: <kbd className="rounded border border-[var(--border)] px-1">A–E</kbd> pilih jawaban ·{" "}
        <kbd className="rounded border border-[var(--border)] px-1">←</kbd> /{" "}
        <kbd className="rounded border border-[var(--border)] px-1">→</kbd> pindah soal
      </p>
    </div>
  );
}
