"use server";

import { revalidatePath } from "next/cache";
import { getCurrentUser, getServerClient } from "@/lib/supabase/auth";

export interface QuizSubmissionItem {
  questionId: string;
  optionId: string;
}

export interface ProgressActionResult {
  ok: boolean;
  score?: number;
  maxScore?: number;
  error?: string;
}

async function gradeAndSaveQuiz(
  materialId: string,
  kind: "pretest" | "posttest",
  submissions: QuizSubmissionItem[]
): Promise<ProgressActionResult> {
  if (!materialId) {
    return { ok: false, error: "[progress] ID materi tidak valid." };
  }
  if (!Array.isArray(submissions) || submissions.length === 0) {
    return { ok: false, error: "[progress] Jawaban tes tidak boleh kosong." };
  }

  try {
    const [supabase, user] = await Promise.all([
      getServerClient(),
      getCurrentUser(),
    ]);

    if (!user) {
      return { ok: false, error: "[progress] Silakan masuk terlebih dahulu." };
    }

    const questionIds = Array.from(
      new Set(submissions.map((s) => s.questionId).filter(Boolean))
    );

    const { data: optionsData, error: optError } = await supabase
      .from("options")
      .select("id, question_id, score_weight")
      .in("question_id", questionIds);

    if (optError) {
      return {
        ok: false,
        error: `[progress] Gagal memverifikasi kunci jawaban: ${optError.message}`,
      };
    }

    const optionById = new Map<
      string,
      { questionId: string; weight: number }
    >();
    const maxWeightByQuestion = new Map<string, number>();

    for (const opt of optionsData ?? []) {
      optionById.set(opt.id, {
        questionId: opt.question_id,
        weight: opt.score_weight,
      });
      const prevMax = maxWeightByQuestion.get(opt.question_id) ?? 0;
      if (opt.score_weight > prevMax) {
        maxWeightByQuestion.set(opt.question_id, opt.score_weight);
      }
    }

    let score = 0;
    let maxScore = 0;
    const seenQuestions = new Set<string>();

    for (const item of submissions) {
      if (!item.questionId || seenQuestions.has(item.questionId)) continue;
      seenQuestions.add(item.questionId);
      maxScore += maxWeightByQuestion.get(item.questionId) ?? 5;

      const opt = optionById.get(item.optionId);
      if (opt && opt.questionId === item.questionId) {
        score += opt.weight;
      }
    }

    const now = new Date().toISOString();
    const fields =
      kind === "pretest"
        ? {
            pretest_score: score,
            pretest_max: maxScore,
            pretest_completed_at: now,
          }
        : {
            posttest_score: score,
            posttest_max: maxScore,
            posttest_completed_at: now,
          };

    const { error } = await supabase.from("user_module_progress").upsert(
      {
        user_id: user.id,
        material_id: materialId,
        ...fields,
        updated_at: now,
      },
      { onConflict: "user_id,material_id" }
    );

    if (error) {
      return {
        ok: false,
        error: `[progress] Gagal menyimpan skor tes: ${error.message}`,
      };
    }

    // Sengaja tidak me-revalidate `/learn/${slug}` agar soal aktif di layar tidak di-render ulang.
    revalidatePath("/learn");
    revalidatePath("/dashboard");
    return { ok: true, score, maxScore };
  } catch (err) {
    const message = err instanceof Error ? err.message : "Unknown error";
    return { ok: false, error: `[progress] ${message}` };
  }
}

export async function savePretestResult(
  materialId: string,
  submissions: QuizSubmissionItem[]
): Promise<ProgressActionResult> {
  return gradeAndSaveQuiz(materialId, "pretest", submissions);
}

export async function savePosttestResult(
  materialId: string,
  submissions: QuizSubmissionItem[]
): Promise<ProgressActionResult> {
  return gradeAndSaveQuiz(materialId, "posttest", submissions);
}

export async function markMaterialRead(
  materialId: string
): Promise<ProgressActionResult> {
  if (!materialId) {
    return { ok: false, error: "[progress] ID materi tidak valid." };
  }

  try {
    const [supabase, user] = await Promise.all([
      getServerClient(),
      getCurrentUser(),
    ]);

    if (!user) {
      return { ok: false, error: "[progress] Silakan masuk terlebih dahulu." };
    }

    const now = new Date().toISOString();
    const { error } = await supabase.from("user_module_progress").upsert(
      {
        user_id: user.id,
        material_id: materialId,
        material_read_at: now,
        updated_at: now,
      },
      { onConflict: "user_id,material_id" }
    );

    if (error) {
      return {
        ok: false,
        error: `[progress] Gagal menyimpan status baca: ${error.message}`,
      };
    }

    revalidatePath("/learn");
    revalidatePath("/dashboard");
    return { ok: true };
  } catch (err) {
    const message = err instanceof Error ? err.message : "Unknown error";
    return { ok: false, error: `[progress] ${message}` };
  }
}
