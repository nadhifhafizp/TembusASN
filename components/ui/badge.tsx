import * as React from "react";
import { cn } from "@/lib/utils";

type BadgeVariant = "neutral" | "accent" | "success" | "warning";

const badgeStyles: Record<BadgeVariant, string> = {
  neutral:
    "border-[var(--border)] bg-[var(--bg)] text-[var(--text-muted)]",
  accent:
    "border-blue-600/20 bg-blue-600/10 text-blue-700 dark:text-blue-400",
  success:
    "border-green-600/20 bg-green-600/10 text-green-700 dark:text-green-400",
  warning:
    "border-amber-600/20 bg-amber-600/10 text-amber-700 dark:text-amber-400",
};

export interface BadgeProps extends React.HTMLAttributes<HTMLSpanElement> {
  variant?: BadgeVariant;
}

export function Badge({
  className,
  variant = "neutral",
  ...props
}: BadgeProps) {
  return (
    <span
      className={cn(
        "inline-flex items-center rounded-full border px-2.5 py-0.5 text-xs font-semibold",
        badgeStyles[variant],
        className
      )}
      {...props}
    />
  );
}
