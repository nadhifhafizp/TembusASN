"use client";

import * as React from "react";
import { CheckCircle2, XCircle } from "lucide-react";
import { AiExplainButton } from "@/components/shared/ai-explain-button";
import {
  FormattedInlineText,
  QuestionContent,
} from "@/components/shared/question-content";
import { Badge } from "@/components/ui/badge";
import { Card, CardContent, CardHeader } from "@/components/ui/card";
import type { ExamReviewItem } from "@/lib/queries/exam-result";
import { cn } from "@/lib/utils";

type ReviewFilter = "ALL" | "NEEDS_REVIEW" | "EMPTY" | "TWK" | "TIU" | "TKP";

interface ResultReviewListProps {
  review: ExamReviewItem[];
}

export function ResultReviewList({ review }: ResultReviewListProps) {
  const [filter, setFilter] = React.useState<ReviewFilter>("ALL");

  const counts = React.useMemo(() => {
    return {
      ALL: review.length,
      NEEDS_REVIEW: review.filter((r) => r.earnedScore < 5).length,
      EMPTY: review.filter((r) => !r.selectedOptionId).length,
      TWK: review.filter((r) => r.category === "TWK").length,
      TIU: review.filter((r) => r.category === "TIU").length,
      TKP: review.filter((r) => r.category === "TKP").length,
    };
  }, [review]);

  const filtered = React.useMemo(() => {
    switch (filter) {
      case "NEEDS_REVIEW":
        return review.filter((r) => r.earnedScore < 5);
      case "EMPTY":
        return review.filter((r) => !r.selectedOptionId);
      case "TWK":
      case "TIU":
      case "TKP":
        return review.filter((r) => r.category === filter);
      default:
        return review;
    }
  }, [review, filter]);

  const tabs: { key: ReviewFilter; label: string }[] = [
    { key: "ALL", label: "Semua" },
    { key: "NEEDS_REVIEW", label: "Salah / <5" },
    { key: "EMPTY", label: "Kosong" },
    { key: "TWK", label: "TWK" },
    { key: "TIU", label: "TIU" },
    { key: "TKP", label: "TKP" },
  ];

  return (
    <section className="space-y-4">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <h2 className="text-base font-semibold tabular-nums">
          Pembahasan Soal ({filtered.length} dari {review.length})
        </h2>

        <nav
          aria-label="Filter pembahasan soal"
          className="flex flex-wrap gap-1.5"
        >
          {tabs.map((tab) => {
            const count = counts[tab.key];
            if (
              (tab.key === "EMPTY" ||
                tab.key === "TWK" ||
                tab.key === "TIU" ||
                tab.key === "TKP") &&
              count === 0
            ) {
              return null;
            }
            const active = filter === tab.key;
            return (
              <button
                key={tab.key}
                type="button"
                onClick={() => setFilter(tab.key)}
                className={cn(
                  "inline-flex h-8 items-center rounded-lg border px-3 text-xs font-medium tabular-nums transition-colors",
                  active
                    ? "border-[var(--accent)] bg-[var(--accent)] text-[var(--accent-fg)]"
                    : "border-[var(--border)] bg-[var(--bg)] text-[var(--text-muted)] hover:text-[var(--text)] hover:bg-[var(--surface)]"
                )}
              >
                {tab.label} ({count})
              </button>
            );
          })}
        </nav>
      </div>

      {filtered.length === 0 ? (
        <Card>
          <CardContent className="p-6 text-sm text-[var(--text-muted)]">
            Tidak ada soal pada filter ini.
          </CardContent>
        </Card>
      ) : null}

      {filtered.map((item) => {
        const isOptimal = item.earnedScore === 5;
        const isEmpty = !item.selectedOptionId;
        return (
          <Card key={item.id}>
            <CardHeader className="space-y-3">
              <div className="flex flex-wrap items-center justify-between gap-2">
                <div className="flex items-center gap-2">
                  <span className="text-sm font-semibold tabular-nums">
                    No. {item.orderNumber}
                  </span>
                  <Badge variant="accent">{item.category}</Badge>
                  <Badge variant="neutral">{item.subTopic}</Badge>
                </div>
                <span
                  className={cn(
                    "inline-flex items-center gap-1 text-xs font-semibold tabular-nums",
                    isOptimal
                      ? "text-green-700 dark:text-green-400"
                      : isEmpty
                        ? "text-[var(--text-muted)]"
                        : "text-amber-700 dark:text-amber-400"
                  )}
                >
                  {isOptimal ? (
                    <CheckCircle2 className="h-3.5 w-3.5" />
                  ) : (
                    <XCircle className="h-3.5 w-3.5" />
                  )}
                  Skor: +{item.earnedScore}
                </span>
              </div>
              <div className="text-sm text-[var(--text)] reading-measure">
                <QuestionContent text={item.questionText} />
              </div>
            </CardHeader>
            <CardContent className="space-y-3">
              <div className="space-y-1.5">
                {item.options.map((opt) => {
                  const isChosen = opt.id === item.selectedOptionId;
                  const isBest = opt.scoreWeight === 5;
                  return (
                    <div
                      key={opt.id}
                      className={cn(
                        "rounded-md border px-3 py-2 text-xs flex items-start justify-between gap-3",
                        isBest
                          ? "border-green-600/50 bg-green-600/10 text-[var(--text)]"
                          : isChosen
                            ? "border-amber-600/50 bg-amber-600/10 text-[var(--text)]"
                            : "border-[var(--border)] bg-[var(--bg)] text-[var(--text-muted)]"
                      )}
                    >
                      <span>
                        <strong className="mr-1.5">{opt.label}.</strong>
                        <FormattedInlineText text={opt.optionText} />
                        {isChosen ? (
                          <span className="ml-2 font-semibold text-[var(--text)]">
                            (Jawabanmu)
                          </span>
                        ) : null}
                      </span>
                      <span className="shrink-0 font-semibold tabular-nums">
                        +{opt.scoreWeight}
                      </span>
                    </div>
                  );
                })}
              </div>
              <div className="rounded-md border border-[var(--border)] bg-[var(--bg)] p-3 text-xs text-[var(--text-muted)] reading-measure">
                <strong className="text-[var(--text)]">Pembahasan: </strong>
                <FormattedInlineText text={item.explanation} />
              </div>
              <AiExplainButton
                key={item.id}
                payload={{
                  category: item.category,
                  subTopic: item.subTopic,
                  questionText: item.questionText,
                  options: item.options.map((o) => ({
                    label: o.label,
                    optionText: o.optionText,
                    scoreWeight: o.scoreWeight,
                  })),
                  selectedLabel:
                    item.options.find((o) => o.id === item.selectedOptionId)
                      ?.label ?? null,
                  existingExplanation: item.explanation,
                }}
              />
            </CardContent>
          </Card>
        );
      })}
    </section>
  );
}
