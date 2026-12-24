"use server";

import { revalidatePath } from "next/cache";
import { getCurrentUser, getServerClient } from "@/lib/supabase/auth";
import type { BookmarkReason } from "@/types/database";

export interface BookmarkActionResult {
  ok: boolean;
  reason: BookmarkReason | null;
  error?: string;
}

export async function toggleQuestionBookmark(
  questionId: string,
  currentlySaved: boolean
): Promise<BookmarkActionResult> {
  if (!questionId) {
    return {
      ok: false,
      reason: null,
      error: "[practice/bookmark] ID soal tidak valid.",
    };
  }

  try {
    const [supabase, user] = await Promise.all([
      getServerClient(),
      getCurrentUser(),
    ]);

    if (!user) {
      return {
        ok: false,
        reason: null,
        error: "[practice/bookmark] Silakan masuk terlebih dahulu.",
      };
    }

    if (currentlySaved) {
      const { error } = await supabase
        .from("user_bookmarks")
        .delete()
        .eq("user_id", user.id)
        .eq("question_id", questionId);

      if (error) {
        return {
          ok: false,
          reason: null,
          error: `[practice/bookmark] Gagal menghapus bookmark: ${error.message}`,
        };
      }

      revalidatePath("/dashboard");
      return { ok: true, reason: null };
    }

    const { error } = await supabase.from("user_bookmarks").upsert(
      {
        user_id: user.id,
        question_id: questionId,
        reason: "bookmark",
      },
      { onConflict: "user_id,question_id" }
    );

    if (error) {
      return {
        ok: false,
        reason: null,
        error: `[practice/bookmark] Gagal menyimpan bookmark: ${error.message}`,
      };
    }

    revalidatePath("/dashboard");
    return { ok: true, reason: "bookmark" };
  } catch (err) {
    const message = err instanceof Error ? err.message : "Unknown error";
    return {
      ok: false,
      reason: null,
      error: `[practice/bookmark] Gagal terhubung ke database: ${message}`,
    };
  }
}

/**
 * Mencatat soal salah ke `user_bookmarks` tanpa menimpa tanda `bookmark` manual.
 */
export async function recordWrongAnswer(
  questionId: string
): Promise<BookmarkActionResult> {
  if (!questionId) {
    return { ok: false, reason: null };
  }

  try {
    const [supabase, user] = await Promise.all([
      getServerClient(),
      getCurrentUser(),
    ]);

    if (!user) {
      return { ok: false, reason: null };
    }

    const { data: existing } = await supabase
      .from("user_bookmarks")
      .select("reason")
      .eq("user_id", user.id)
      .eq("question_id", questionId)
      .maybeSingle();

    if (existing?.reason === "bookmark") {
      return { ok: true, reason: "bookmark" };
    }

    const { error } = await supabase.from("user_bookmarks").upsert(
      {
        user_id: user.id,
        question_id: questionId,
        reason: "wrong_answer",
      },
      { onConflict: "user_id,question_id" }
    );

    if (error) {
      return {
        ok: false,
        reason: null,
        error: `[practice/wrongAnswer] Gagal mencatat soal salah: ${error.message}`,
      };
    }

    return { ok: true, reason: "wrong_answer" };
  } catch {
    return { ok: false, reason: null };
  }
}
