"use client";

import * as React from "react";
import { cn } from "@/lib/utils";

interface ExamTimerProps {
  startedAt: string;
  durationMinutes: number;
  onTimeUp: () => void;
}

function computeRemainingSeconds(
  startedAt: string,
  durationMinutes: number
): number {
  const endMs = new Date(startedAt).getTime() + durationMinutes * 60 * 1000;
  return Math.max(0, Math.floor((endMs - Date.now()) / 1000));
}

function formatTime(totalSeconds: number): string {
  const hours = Math.floor(totalSeconds / 3600);
  const minutes = Math.floor((totalSeconds % 3600) / 60);
  const seconds = totalSeconds % 60;
  return [hours, minutes, seconds]
    .map((v) => String(v).padStart(2, "0"))
    .join(":");
}

export function ExamTimer({
  startedAt,
  durationMinutes,
  onTimeUp,
}: ExamTimerProps) {
  const [remaining, setRemaining] = React.useState(() =>
    computeRemainingSeconds(startedAt, durationMinutes)
  );
  const firedRef = React.useRef(false);

  React.useEffect(() => {
    const tick = () => {
      const next = computeRemainingSeconds(startedAt, durationMinutes);
      setRemaining(next);
      if (next === 0 && !firedRef.current) {
        firedRef.current = true;
        onTimeUp();
      }
    };

    tick();
    const id = window.setInterval(tick, 1000);
    return () => window.clearInterval(id);
  }, [startedAt, durationMinutes, onTimeUp]);

  const isWarning = remaining <= 300;

  return (
    <span
      className={cn(
        "font-mono text-sm font-semibold tabular-nums px-2.5 py-1 rounded border",
        isWarning
          ? "border-amber-600/40 bg-amber-600/10 text-amber-700 dark:text-amber-400"
          : "border-[var(--border)] bg-[var(--surface)] text-[var(--text)]"
      )}
      aria-label="Sisa waktu ujian"
    >
      {formatTime(remaining)}
    </span>
  );
}
