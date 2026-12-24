"use server";

import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";
import { resolveExamQuestionIds } from "@/lib/queries/exam-mapping";
import { getCurrentUser, getServerClient } from "@/lib/supabase/auth";

export interface ExamActionResult {
  ok: boolean;
  error?: string;
}

export async function startExam(examId: string): Promise<ExamActionResult> {
  if (!examId) {
    return { ok: false, error: "[exam/start] ID paket tryout tidak valid." };
  }

  let attemptId: string;

  try {
    const [supabase, user] = await Promise.all([
      getServerClient(),
      getCurrentUser(),
    ]);

    if (!user) {
      return { ok: false, error: "[exam/start] Silakan masuk terlebih dahulu." };
    }

    // Lanjutkan sesi yang masih berjalan untuk paket yang sama jika ada.
    const { data: existing } = await supabase
      .from("user_attempts")
      .select("id")
      .eq("user_id", user.id)
      .eq("exam_id", examId)
      .eq("status", "in_progress")
      .order("created_at", { ascending: false })
      .limit(1)
      .maybeSingle();

    if (existing) {
      attemptId = existing.id;
    } else {
      const { data: created, error } = await supabase
        .from("user_attempts")
        .insert({
          user_id: user.id,
          exam_id: examId,
          status: "in_progress",
        })
        .select("id")
        .single();

      if (error || !created) {
        return {
          ok: false,
          error: `[exam/start] Gagal memulai tryout: ${error?.message ?? "Unknown"}`,
        };
      }

      attemptId = created.id;
    }
  } catch (err) {
    const message = err instanceof Error ? err.message : "Unknown error";
    return { ok: false, error: `[exam/start] ${message}` };
  }

  redirect(`/exam/${attemptId}`);
}

export async function saveExamAnswer(
  attemptId: string,
  questionId: string,
  optionId: string | null,
  isFlagged: boolean
): Promise<ExamActionResult> {
  if (!attemptId || !questionId) {
    return { ok: false, error: "[exam/save] Parameter jawaban tidak lengkap." };
  }

  try {
    const [supabase, user] = await Promise.all([
      getServerClient(),
      getCurrentUser(),
    ]);

    if (!user) {
      return { ok: false, error: "[exam/save] Sesi login tidak valid." };
    }

    const { data: attempt } = await supabase
      .from("user_attempts")
      .select("id, status")
      .eq("id", attemptId)
      .eq("user_id", user.id)
      .maybeSingle();

    if (!attempt) {
      return { ok: false, error: "[exam/save] Sesi ujian tidak ditemukan." };
    }

    if (attempt.status !== "in_progress") {
      return { ok: false, error: "[exam/save] Ujian sudah selesai." };
    }

    const { error } = await supabase.from("user_answers").upsert(
      {
        attempt_id: attemptId,
        question_id: questionId,
        option_id: optionId,
        is_flagged: isFlagged,
        updated_at: new Date().toISOString(),
      },
      { onConflict: "attempt_id,question_id" }
    );

    if (error) {
      return {
        ok: false,
        error: `[exam/save] Gagal menyimpan jawaban: ${error.message}`,
      };
    }

    return { ok: true };
  } catch (err) {
    const message = err instanceof Error ? err.message : "Unknown error";
    return { ok: false, error: `[exam/save] ${message}` };
  }
}

/**
 * Menghitung skor akhir di sisi server (PRD.md §5) lalu mengubah status menjadi `completed`.
 */
export async function submitExam(attemptId: string): Promise<ExamActionResult> {
  if (!attemptId) {
    return { ok: false, error: "[exam/submit] ID attempt tidak valid." };
  }

  try {
    const [supabase, user] = await Promise.all([
      getServerClient(),
      getCurrentUser(),
    ]);

    if (!user) {
      return {
        ok: false,
        error: "[exam/submit] Silakan masuk terlebih dahulu.",
      };
    }

    const { data: attempt, error: attemptError } = await supabase
      .from("user_attempts")
      .select("id, exam_id, status")
      .eq("id", attemptId)
      .eq("user_id", user.id)
      .maybeSingle();

    if (attemptError || !attempt) {
      return {
        ok: false,
        error: `[exam/submit] Attempt tidak ditemukan: ${attemptError?.message ?? ""}`,
      };
    }

    if (attempt.status !== "completed") {
      const [mappedIds, answersRes] = await Promise.all([
        resolveExamQuestionIds(supabase, attempt.exam_id),
        supabase
          .from("user_answers")
          .select("question_id, option_id")
          .eq("attempt_id", attemptId),
      ]);

      const questionsRes = mappedIds
        ? await supabase
            .from("questions")
            .select("id, category")
            .in(
              "id",
              mappedIds.map((m) => m.questionId)
            )
        : await supabase
            .from("questions")
            .select("id, category")
            .eq("exam_id", attempt.exam_id);

      if (questionsRes.error) {
        return {
          ok: false,
          error: `[exam/submit] Gagal memuat soal: ${questionsRes.error.message}`,
        };
      }

      const categoryByQuestion = new Map<string, string>();
      for (const q of questionsRes.data ?? []) {
        categoryByQuestion.set(q.id, q.category);
      }

      const selectedOptionIds = (answersRes.data ?? [])
        .map((a) => a.option_id)
        .filter((id): id is string => Boolean(id));

      const optionMetaById = new Map<
        string,
        { questionId: string; weight: number }
      >();
      if (selectedOptionIds.length > 0) {
        const { data: optionsData, error: optError } = await supabase
          .from("options")
          .select("id, question_id, score_weight")
          .in("id", selectedOptionIds);

        if (optError) {
          return {
            ok: false,
            error: `[exam/submit] Gagal menghitung bobot: ${optError.message}`,
          };
        }

        for (const opt of optionsData ?? []) {
          optionMetaById.set(opt.id, {
            questionId: opt.question_id,
            weight: opt.score_weight,
          });
        }
      }

      let scoreTwk = 0;
      let scoreTiu = 0;
      let scoreTkp = 0;

      for (const ans of answersRes.data ?? []) {
        if (!ans.option_id) continue;
        const optMeta = optionMetaById.get(ans.option_id);
        if (!optMeta || optMeta.questionId !== ans.question_id) continue;
        const category = categoryByQuestion.get(ans.question_id);

        if (category === "TWK") scoreTwk += optMeta.weight;
        else if (category === "TIU") scoreTiu += optMeta.weight;
        else if (category === "TKP") scoreTkp += optMeta.weight;
      }

      const { error: updateError } = await supabase
        .from("user_attempts")
        .update({
          score_twk: scoreTwk,
          score_tiu: scoreTiu,
          score_tkp: scoreTkp,
          status: "completed",
          finished_at: new Date().toISOString(),
        })
        .eq("id", attemptId)
        .eq("user_id", user.id);

      if (updateError) {
        return {
          ok: false,
          error: `[exam/submit] Gagal menyimpan skor akhir: ${updateError.message}`,
        };
      }

      revalidatePath("/dashboard");
      revalidatePath("/exam");
      revalidatePath("/ranking");
      revalidatePath(`/exam/${attemptId}/result`);
    }
  } catch (err) {
    const message = err instanceof Error ? err.message : "Unknown error";
    return { ok: false, error: `[exam/submit] ${message}` };
  }

  redirect(`/exam/${attemptId}/result`);
}
