"use client";

import * as React from "react";
import { ArrowRight, Loader2 } from "lucide-react";
import { Button } from "@/components/ui/button";
import { useActionLock } from "@/hooks/use-action-lock";
import { startExam } from "@/lib/actions/exam";

interface StartExamButtonProps {
  examId: string;
  label?: string;
}

export function StartExamButton({
  examId,
  label = "Mulai Tryout",
}: StartExamButtonProps) {
  const [error, setError] = React.useState<string | null>(null);
  const { isLocked, run } = useActionLock();

  function handleClick() {
    setError(null);
    void run(async () => {
      const res = await startExam(examId);
      if (res && !res.ok && res.error) {
        setError(res.error);
      }
    });
  }

  return (
    <div className="space-y-2">
      <Button variant="secondary" disabled={isLocked} onClick={handleClick}>
        {isLocked ? <Loader2 className="h-4 w-4 animate-spin" /> : null}
        {isLocked ? "Memulai..." : label}
        {!isLocked ? <ArrowRight className="h-4 w-4" /> : null}
      </Button>
      {error ? (
        <p role="alert" className="text-xs text-red-700 dark:text-red-400">
          {error}
        </p>
      ) : null}
    </div>
  );
}
