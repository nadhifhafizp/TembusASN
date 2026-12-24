"use client";

import * as React from "react";
import { Loader2, Sparkles } from "lucide-react";
import { Button } from "@/components/ui/button";
import { useActionLock } from "@/hooks/use-action-lock";
import {
  explainQuestionWithAi,
  type ExplainQuestionInput,
} from "@/lib/actions/ai-explain";

interface AiExplainButtonProps {
  payload: ExplainQuestionInput;
}

export function AiExplainButton({ payload }: AiExplainButtonProps) {
  const [aiText, setAiText] = React.useState<string | null>(null);
  const [modelUsed, setModelUsed] = React.useState<string | null>(null);
  const [error, setError] = React.useState<string | null>(null);
  const { isLocked, run } = useActionLock();

  function handleExplain() {
    setError(null);
    void run(async () => {
      const res = await explainQuestionWithAi(payload);
      if (res.error) {
        setError(res.error);
        return;
      }
      setAiText(res.explanation);
      setModelUsed(res.modelUsed ?? null);
    });
  }

  return (
    <div className="pt-2 space-y-2">
      {!aiText ? (
        <Button
          type="button"
          variant="outline"
          size="sm"
          disabled={isLocked}
          onClick={handleExplain}
        >
          {isLocked ? (
            <Loader2 className="h-3.5 w-3.5 animate-spin" />
          ) : (
            <Sparkles className="h-3.5 w-3.5 text-[var(--accent)]" />
          )}
          {isLocked
            ? "Menyusun penjelasan..."
            : "Jelaskan Lebih Sederhana (AI)"}
        </Button>
      ) : null}

      {error ? (
        <p
          role="alert"
          className="text-xs text-red-700 dark:text-red-400 rounded-md border border-red-600/30 bg-red-600/10 px-3 py-2"
        >
          {error}
        </p>
      ) : null}

      {aiText ? (
        <div className="rounded-lg border border-[var(--accent)]/40 bg-[var(--bg)] p-3.5 space-y-1.5 text-xs leading-relaxed">
          <p className="font-semibold text-[var(--accent)] flex items-center gap-1.5">
            <Sparkles className="h-3.5 w-3.5" />
            Penjelasan Tutor AI
            {modelUsed ? (
              <span className="font-normal text-[11px] text-[var(--text-muted)]">
                ({modelUsed})
              </span>
            ) : null}
          </p>
          <div className="whitespace-pre-line text-[var(--text)]">{aiText}</div>
        </div>
      ) : null}
    </div>
  );
}
