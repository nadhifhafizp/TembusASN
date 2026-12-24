"use client";

import * as React from "react";

function isNextRedirectError(err: unknown): boolean {
  return (
    typeof err === "object" &&
    err !== null &&
    "digest" in err &&
    typeof (err as { digest?: unknown }).digest === "string" &&
    (err as { digest: string }).digest.startsWith("NEXT_REDIRECT")
  );
}

/**
 * Mencegah double-click / double-submit secara sinkron memakai `useRef`.
 * Otomatis menahan kunci tetap aktif saat Next.js sedang melakukan `redirect()`.
 */
export function useActionLock() {
  const lockRef = React.useRef(false);
  const [isLocked, setIsLocked] = React.useState(false);

  const run = React.useCallback(
    async <T,>(fn: () => Promise<T> | T): Promise<T | undefined> => {
      if (lockRef.current) return undefined;
      lockRef.current = true;
      setIsLocked(true);

      let redirecting = false;
      try {
        return await fn();
      } catch (err) {
        if (isNextRedirectError(err)) {
          redirecting = true;
        }
        throw err;
      } finally {
        if (!redirecting) {
          lockRef.current = false;
          setIsLocked(false);
        }
      }
    },
    []
  );

  return { isLocked, run };
}
