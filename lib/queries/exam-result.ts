import { SKD_DEFAULTS } from "@/lib/constants";
import type { AttemptRow, ExamRow } from "@/lib/queries/exam";
import { resolveExamQuestionIds } from "@/lib/queries/exam-mapping";
import { getCurrentUser, getServerClient } from "@/lib/supabase/auth";
import { getSupabaseEnv } from "@/lib/supabase/env";
import type { Database, OptionLabel } from "@/types/database";

export interface ExamReviewItem {
  id: string;
  orderNumber: number;
  category: Database["public"]["Tables"]["questions"]["Row"]["category"];
  subTopic: string;
  questionText: string;
  explanation: string;
  options: {
    id: string;
    label: OptionLabel;
    optionText: string;
    scoreWeight: number;
  }[];
  selectedOptionId: string | null;
  earnedScore: number;
}

export interface CategoryBreakdown {
  category: "TWK" | "TIU" | "TKP";
  questionCount: number;
  standardCount: number;
  maxScore: number;
  rawScore: number;
  answeredCount: number;
  optimalCount: number;
  wrongCount: number;
  emptyCount: number;
  officialPassingGrade: number;
  effectivePassingGrade: number;
  projectedScore: number;
  isMiniPack: boolean;
  passed: boolean;
}

interface ExamResultData {
  attempt: AttemptRow;
  exam: ExamRow;
  passedTwk: boolean;
  passedTiu: boolean;
  passedTkp: boolean;
  passedAll: boolean;
  statusCode: "L" | "TL";
  isMiniPack: boolean;
  totalScore: number;
  totalMaxScore: number;
  projectedTotal: number;
  durationSeconds: number | null;
  breakdown: CategoryBreakdown[];
  review: ExamReviewItem[];
}

export async function getExamResult(
  attemptId: string
): Promise<{ data: ExamResultData | null; error: string | null }> {
  if (!getSupabaseEnv()) {
    return {
      data: null,
      error: "[exam/result] Konfigurasi Supabase belum diisi di .env.local.",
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
        error: "[exam/result] Silakan masuk terlebih dahulu.",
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
        error: `[exam/result] Gagal memuat attempt: ${attemptError.message}`,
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

    let questionsRes;
    let optionsRes;
    if (mappedIds) {
      const mappedQIds = mappedIds.map((m) => m.questionId);
      [questionsRes, optionsRes] = await Promise.all([
        supabase
          .from("questions")
          .select(
            "id, exam_id, batch_year, category, sub_topic, question_text, image_url, explanation, order_number, created_at"
          )
          .in("id", mappedQIds),
        supabase
          .from("options")
          .select(
            "id, question_id, label, option_text, image_url, score_weight"
          )
          .in("question_id", mappedQIds)
          .order("label", { ascending: true }),
      ]);
    } else {
      questionsRes = await supabase
        .from("questions")
        .select(
          "id, exam_id, batch_year, category, sub_topic, question_text, image_url, explanation, order_number, created_at"
        )
        .eq("exam_id", attempt.exam_id)
        .order("order_number", { ascending: true, nullsFirst: false })
        .order("created_at", { ascending: true });
      const fallbackIds = (questionsRes.data ?? []).map((q) => q.id);
      optionsRes =
        fallbackIds.length > 0
          ? await supabase
              .from("options")
              .select(
                "id, question_id, label, option_text, image_url, score_weight"
              )
              .in("question_id", fallbackIds)
              .order("label", { ascending: true })
          : { data: [], error: null };
    }

    if (examRes.error || !examRes.data) {
      return {
        data: null,
        error: `[exam/result] Paket tryout tidak ditemukan: ${examRes.error?.message ?? ""}`,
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

    const optionsByQuestion = new Map<string, ExamReviewItem["options"]>();
    for (const opt of optionsRes.data ?? []) {
      const list = optionsByQuestion.get(opt.question_id) ?? [];
      list.push({
        id: opt.id,
        label: opt.label,
        optionText: opt.option_text,
        scoreWeight: opt.score_weight,
      });
      optionsByQuestion.set(opt.question_id, list);
    }

    const selectedByQuestion = new Map<string, string | null>();
    for (const ans of answersRes.data ?? []) {
      selectedByQuestion.set(ans.question_id, ans.option_id);
    }

    const review: ExamReviewItem[] = qRows.map((q, idx) => {
      const opts = optionsByQuestion.get(q.id) ?? [];
      const selectedOptionId = selectedByQuestion.get(q.id) ?? null;
      const chosen = opts.find((o) => o.id === selectedOptionId);
      return {
        id: q.id,
        orderNumber: q.order_number ?? idx + 1,
        category: q.category,
        subTopic: q.sub_topic,
        questionText: q.question_text,
        explanation: q.explanation,
        options: opts,
        selectedOptionId,
        earnedScore: chosen?.scoreWeight ?? 0,
      };
    });

    const exam = examRes.data;
    const skdConfigs: {
      category: "TWK" | "TIU" | "TKP";
      standardCount: number;
      officialPg: number;
      storedScore: number;
    }[] = [
      {
        category: "TWK",
        standardCount: SKD_DEFAULTS.questionCounts.TWK,
        officialPg: exam.passing_grade_twk,
        storedScore: attempt.score_twk ?? 0,
      },
      {
        category: "TIU",
        standardCount: SKD_DEFAULTS.questionCounts.TIU,
        officialPg: exam.passing_grade_tiu,
        storedScore: attempt.score_tiu ?? 0,
      },
      {
        category: "TKP",
        standardCount: SKD_DEFAULTS.questionCounts.TKP,
        officialPg: exam.passing_grade_tkp,
        storedScore: attempt.score_tkp ?? 0,
      },
    ];

    const breakdown: CategoryBreakdown[] = skdConfigs.map((cfg) => {
      const catItems = review.filter((r) => r.category === cfg.category);
      const questionCount = catItems.length;
      const maxScore = questionCount * 5;
      const answeredCount = catItems.filter((r) => r.selectedOptionId).length;
      const optimalCount = catItems.filter((r) => r.earnedScore === 5).length;
      const emptyCount = questionCount - answeredCount;
      const wrongCount = answeredCount - optimalCount;
      const isMiniPack =
        questionCount > 0 && questionCount < cfg.standardCount;
      const standardMax = cfg.standardCount * 5;
      const projectedScore =
        questionCount > 0
          ? Math.round((cfg.storedScore / maxScore) * standardMax)
          : 0;
      const effectivePassingGrade = isMiniPack
        ? Math.ceil((cfg.officialPg / standardMax) * maxScore)
        : cfg.officialPg;
      const passed =
        questionCount === 0 ? true : cfg.storedScore >= effectivePassingGrade;

      return {
        category: cfg.category,
        questionCount,
        standardCount: cfg.standardCount,
        maxScore,
        rawScore: cfg.storedScore,
        answeredCount,
        optimalCount,
        wrongCount,
        emptyCount,
        officialPassingGrade: cfg.officialPg,
        effectivePassingGrade,
        projectedScore,
        isMiniPack,
        passed,
      };
    });

    const passedTwk = breakdown[0]?.passed ?? false;
    const passedTiu = breakdown[1]?.passed ?? false;
    const passedTkp = breakdown[2]?.passed ?? false;
    const passedAll = passedTwk && passedTiu && passedTkp;
    const isMiniPack = breakdown.some((b) => b.isMiniPack);
    const totalScore = breakdown.reduce((sum, b) => sum + b.rawScore, 0);
    const totalMaxScore = breakdown.reduce((sum, b) => sum + b.maxScore, 0);
    const projectedTotal = breakdown.reduce(
      (sum, b) => sum + b.projectedScore,
      0
    );

    const durationSeconds =
      attempt.finished_at && attempt.started_at
        ? Math.max(
            0,
            Math.floor(
              (new Date(attempt.finished_at).getTime() -
                new Date(attempt.started_at).getTime()) /
                1000
            )
          )
        : null;

    return {
      data: {
        attempt,
        exam,
        passedTwk,
        passedTiu,
        passedTkp,
        passedAll,
        statusCode: passedAll ? "L" : "TL",
        isMiniPack,
        totalScore,
        totalMaxScore,
        projectedTotal,
        durationSeconds,
        breakdown,
        review,
      },
      error: null,
    };
  } catch (err) {
    const message = err instanceof Error ? err.message : "Unknown error";
    return {
      data: null,
      error: `[exam/result] Gagal terhubung ke database: ${message}`,
    };
  }
}
