import {
  getExamQuestionCounts,
  resolveExamQuestionIds,
} from "@/lib/queries/exam-mapping";
import { getCurrentUser, getServerClient } from "@/lib/supabase/auth";
import { getSupabaseEnv } from "@/lib/supabase/env";
import type { Database, SafeExamQuestion } from "@/types/database";

export type ExamRow = Database["public"]["Tables"]["exams"]["Row"];
export type AttemptRow = Database["public"]["Tables"]["user_attempts"]["Row"];
export type AnswerRow = Database["public"]["Tables"]["user_answers"]["Row"];

export interface ExamWithCount extends ExamRow {
  questionCount: number;
}

interface ExamsOverviewResult {
  exams: ExamWithCount[];
  attempts: AttemptRow[];
  error: string | null;
}

interface ActiveExamSession {
  attempt: AttemptRow;
  exam: ExamRow;
  questions: SafeExamQuestion[];
  answers: AnswerRow[];
}

export async function getExamsOverview(): Promise<ExamsOverviewResult> {
  if (!getSupabaseEnv()) {
    return {
      exams: [],
      attempts: [],
      error: "[exam/overview] Konfigurasi Supabase belum diisi di .env.local.",
    };
  }

  try {
    const [supabase, user] = await Promise.all([
      getServerClient(),
      getCurrentUser(),
    ]);

    const [examsRes, countMap, attemptsRes] = await Promise.all([
      supabase
        .from("exams")
        .select(
          "id, title, description, batch_year, duration_minutes, passing_grade_twk, passing_grade_tiu, passing_grade_tkp, is_published, created_at"
        )
        .eq("is_published", true)
        .order("created_at", { ascending: false }),
      getExamQuestionCounts(supabase),
      user
        ? supabase
            .from("user_attempts")
            .select(
              "id, user_id, exam_id, started_at, finished_at, score_twk, score_tiu, score_tkp, status, created_at"
            )
            .eq("user_id", user.id)
            .order("created_at", { ascending: false })
        : Promise.resolve({ data: [], error: null }),
    ]);

    if (examsRes.error) {
      return {
        exams: [],
        attempts: [],
        error: `[exam/overview] Gagal memuat paket tryout: ${examsRes.error.message}`,
      };
    }

    const exams: ExamWithCount[] = (examsRes.data ?? []).map((exam) => ({
      ...exam,
      questionCount: countMap.get(exam.id) ?? 0,
    }));

    return {
      exams,
      attempts: attemptsRes.data ?? [],
      error: null,
    };
  } catch (err) {
    const message = err instanceof Error ? err.message : "Unknown error";
    return {
      exams: [],
      attempts: [],
      error: `[exam/overview] Gagal terhubung ke database: ${message}`,
    };
  }
}

/**
 * Mengambil sesi ujian CAT aktif.
 * ATURAN KEAMANAN (PRD.md §5):
 * Query `.select()` WAJIB eksplisit TANPA kolom `explanation` dan `score_weight`.
 */
export async function getActiveExamSession(
  attemptId: string
): Promise<{ data: ActiveExamSession | null; error: string | null }> {
  if (!getSupabaseEnv()) {
    return {
      data: null,
      error: "[exam/session] Konfigurasi Supabase belum diisi di .env.local.",
    };
  }

  try {
    const [supabase, user] = await Promise.all([
      getServerClient(),
      getCurrentUser(),
    ]);

    if (!user) {
      return {
        data: null,
        error: "[exam/session] Silakan masuk terlebih dahulu.",
      };
    }

    const { data: attempt, error: attemptError } = await supabase
      .from("user_attempts")
      .select(
        "id, user_id, exam_id, started_at, finished_at, score_twk, score_tiu, score_tkp, status, created_at"
      )
      .eq("id", attemptId)
      .eq("user_id", user.id)
      .maybeSingle();

    if (attemptError) {
      return {
        data: null,
        error: `[exam/session] Gagal memuat attempt: ${attemptError.message}`,
      };
    }

    if (!attempt) {
      return { data: null, error: null };
    }

    const [examRes, mappedIds, answersRes] = await Promise.all([
      supabase
        .from("exams")
        .select(
          "id, title, description, batch_year, duration_minutes, passing_grade_twk, passing_grade_tiu, passing_grade_tkp, is_published, created_at"
        )
        .eq("id", attempt.exam_id)
        .single(),
      resolveExamQuestionIds(supabase, attempt.exam_id),
      supabase
        .from("user_answers")
        .select("id, attempt_id, question_id, option_id, is_flagged, updated_at")
        .eq("attempt_id", attempt.id),
    ]);

    // WAJIB: tanpa `explanation` & `score_weight`.
    // Bila `mappedIds` tersedia, tarik soal & opsi secara paralel untuk memangkas 1 round-trip DB.
    let questionsRes;
    let optionsRes;
    if (mappedIds) {
      const mappedQIds = mappedIds.map((m) => m.questionId);
      [questionsRes, optionsRes] = await Promise.all([
        supabase
          .from("questions")
          .select(
            "id, exam_id, batch_year, category, sub_topic, question_text, image_url, order_number, created_at"
          )
          .in("id", mappedQIds),
        supabase
          .from("options")
          .select("id, question_id, label, option_text, image_url")
          .in("question_id", mappedQIds)
          .order("label", { ascending: true }),
      ]);
    } else {
      questionsRes = await supabase
        .from("questions")
        .select(
          "id, exam_id, batch_year, category, sub_topic, question_text, image_url, order_number, created_at"
        )
        .eq("exam_id", attempt.exam_id)
        .order("order_number", { ascending: true, nullsFirst: false })
        .order("created_at", { ascending: true });
      const fallbackIds = (questionsRes.data ?? []).map((q) => q.id);
      optionsRes =
        fallbackIds.length > 0
          ? await supabase
              .from("options")
              .select("id, question_id, label, option_text, image_url")
              .in("question_id", fallbackIds)
              .order("label", { ascending: true })
          : { data: [], error: null };
    }

    if (examRes.error || !examRes.data) {
      return {
        data: null,
        error: `[exam/session] Paket tryout tidak ditemukan: ${examRes.error?.message ?? ""}`,
      };
    }

    if (questionsRes.error) {
      return {
        data: null,
        error: `[exam/session] Gagal memuat soal: ${questionsRes.error.message}`,
      };
    }

    let qRows = questionsRes.data ?? [];
    if (mappedIds) {
      const byId = new Map(qRows.map((q) => [q.id, q]));
      qRows = mappedIds
        .map((m) => {
          const row = byId.get(m.questionId);
          return row ? { ...row, order_number: m.orderNumber } : null;
        })
        .filter((row): row is NonNullable<typeof row> => row !== null);
    }

    if (optionsRes.error) {
      return {
        data: null,
        error: `[exam/session] Gagal memuat pilihan jawaban: ${optionsRes.error.message}`,
      };
    }

    const optionsByQuestion = new Map<string, SafeExamQuestion["options"]>();
    for (const opt of optionsRes.data ?? []) {
      const list = optionsByQuestion.get(opt.question_id) ?? [];
      list.push(opt);
      optionsByQuestion.set(opt.question_id, list);
    }

    const questions: SafeExamQuestion[] = qRows.map((q) => ({
      ...q,
      options: optionsByQuestion.get(q.id) ?? [],
    }));

    return {
      data: {
        attempt,
        exam: examRes.data,
        questions,
        answers: answersRes.data ?? [],
      },
      error: null,
    };
  } catch (err) {
    const message = err instanceof Error ? err.message : "Unknown error";
    return {
      data: null,
      error: `[exam/session] Gagal terhubung ke database: ${message}`,
    };
  }
}
