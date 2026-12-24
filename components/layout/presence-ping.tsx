"use client";

import * as React from "react";

const PING_INTERVAL_MS = 60_000;

/**
 * Mengirim heartbeat kehadiran ringan setiap 60 detik saat tab aktif
 * agar metrik "Sedang Aktif" di landing page mencerminkan user nyata.
 */
export function PresencePing({ enabled }: { enabled: boolean }) {
  React.useEffect(() => {
    if (!enabled) return;

    const ping = () => {
      if (document.visibilityState !== "visible") return;
      void fetch("/api/presence", { method: "POST" }).catch(() => {});
    };

    ping();
    const timer = window.setInterval(ping, PING_INTERVAL_MS);
    document.addEventListener("visibilitychange", ping);

    return () => {
      window.clearInterval(timer);
      document.removeEventListener("visibilitychange", ping);
    };
  }, [enabled]);

  return null;
}
