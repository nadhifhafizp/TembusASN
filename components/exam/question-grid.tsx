"use client";

import * as React from "react";
import { cn } from "@/lib/utils";
import type { SafeExamQuestion } from "@/types/database";

export interface LocalAnswerState {
  optionId: string | null;
  isFlagged: boolean;
}

interface QuestionGridProps {
  questions: SafeExamQuestion[];
  currentIndex: number;
  answers: Record<string, LocalAnswerState>;
  onSelect: (index: number) => void;
}

export const QuestionGrid = React.memo(function QuestionGrid({
  questions,
  currentIndex,
  answers,
  onSelect,
}: QuestionGridProps) {
  const { answeredCount, flaggedCount } = React.useMemo(() => {
    let answered = 0;
    let flagged = 0;
    for (const q of questions) {
      const st = answers[q.id];
      if (st?.optionId) answered += 1;
      if (st?.isFlagged) flagged += 1;
    }
    return { answeredCount: answered, flaggedCount: flagged };
  }, [questions, answers]);

  return (
    <div className="space-y-4">
      <div className="flex items-center justify-between text-xs text-[var(--text-muted)]">
        <span className="font-semibold text-[var(--text)]">Navigasi Soal</span>
        <span className="tabular-nums">
          {answeredCount}/{questions.length} terjawab
        </span>
      </div>

      <div className="grid grid-cols-5 gap-2">
        {questions.map((q, idx) => {
          const state = answers[q.id];
          const isActive = idx === currentIndex;
          const isFlagged = Boolean(state?.isFlagged);
          const isAnswered = Boolean(state?.optionId);

          let cellClass =
            "border border-[var(--border)] bg-[var(--bg)] text-[var(--text-muted)] hover:border-[var(--accent)]";
          if (isFlagged) {
            cellClass = "bg-[var(--flagged)] text-white border border-transparent";
          } else if (isAnswered) {
            cellClass = "bg-[var(--answered)] text-white border border-transparent";
          }

          return (
            <button
              key={q.id}
              type="button"
              onClick={() => onSelect(idx)}
              className={cn(
                "h-9 rounded text-xs font-semibold tabular-nums transition-colors",
                cellClass,
                isActive && "ring-2 ring-[var(--accent)] ring-offset-1 ring-offset-[var(--surface)]"
              )}
              aria-current={isActive ? "true" : undefined}
              aria-label={`Soal nomor ${idx + 1}`}
            >
              {idx + 1}
            </button>
          );
        })}
      </div>

      <div className="grid grid-cols-2 gap-2 pt-3 border-t border-[var(--border)] text-xs text-[var(--text-muted)]">
        <span className="flex items-center gap-1.5">
          <span className="h-2.5 w-2.5 rounded-sm bg-[var(--answered)]" />
          Dijawab ({answeredCount})
        </span>
        <span className="flex items-center gap-1.5">
          <span className="h-2.5 w-2.5 rounded-sm bg-[var(--flagged)]" />
          Ragu-ragu ({flaggedCount})
        </span>
        <span className="flex items-center gap-1.5">
          <span className="h-2.5 w-2.5 rounded-sm border border-[var(--border)] bg-[var(--bg)]" />
          Belum
        </span>
        <span className="flex items-center gap-1.5">
          <span className="h-2.5 w-2.5 rounded-sm border-2 border-[var(--accent)]" />
          Aktif
        </span>
      </div>
    </div>
  );
});
