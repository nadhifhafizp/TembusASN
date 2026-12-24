"use client";

import * as React from "react";
import Link from "next/link";
import { RotateCcw } from "lucide-react";
import { Button } from "@/components/ui/button";

export default function AppError({
  error,
  reset,
}: {
  error: Error & { digest?: string };
  reset: () => void;
}) {
  return (
    <div className="max-w-lg mx-auto py-16 space-y-4">
      <div className="rounded-2xl border border-red-600/30 bg-red-600/10 p-6 space-y-3">
        <h1 className="font-display text-lg font-bold text-[var(--text)]">
          Halaman gagal dimuat
        </h1>
        <p className="text-sm text-[var(--text-muted)]">
          {error.message || "Terjadi kendala saat mengambil data dari server."}
        </p>
        <div className="flex flex-wrap items-center gap-2.5 pt-2">
          <Button type="button" variant="secondary" size="sm" onClick={reset}>
            <RotateCcw className="h-3.5 w-3.5" />
            Coba Lagi
          </Button>
          <Link
            href="/dashboard"
            className="inline-flex h-8 items-center rounded-md border border-[var(--border)] bg-[var(--bg)] px-3 text-xs font-medium hover:bg-[var(--surface)] transition-colors"
          >
            Ke Dashboard
          </Link>
        </div>
      </div>
    </div>
  );
}
