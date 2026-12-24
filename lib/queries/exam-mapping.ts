import type { SupabaseClient } from "@supabase/supabase-js";
import type { Database } from "@/types/database";

export interface MappedExamQuestionId {
  questionId: string;
  orderNumber: number;
}

/**
 * Mengambil daftar ID soal milik suatu paket tryout.
 * Cek tabel pemetaan `exam_questions` lebih dulu; bila kosong/belum dimigrasi,
 * fallback ke `questions.exam_id`.
 */
export async function resolveExamQuestionIds(
  supabase: SupabaseClient<Database>,
  examId: string
): Promise<MappedExamQuestionId[] | null> {
  const { data, error } = await supabase
    .from("exam_questions")
    .select("question_id, order_number")
    .eq("exam_id", examId)
    .order("order_number", { ascending: true });

  if (!error && data && data.length > 0) {
    return data.map((row) => ({
      questionId: row.question_id,
      orderNumber: row.order_number,
    }));
  }

  return null;
}

/**
 * Menghitung jumlah soal per paket (menggabungkan `exam_questions` dan `questions.exam_id`).
 */
export async function getExamQuestionCounts(
  supabase: SupabaseClient<Database>
): Promise<Map<string, number>> {
  const [mappedRes, directRes] = await Promise.all([
    supabase.from("exam_questions").select("exam_id"),
    supabase.from("questions").select("exam_id").not("exam_id", "is", null),
  ]);

  const mappedCounts = new Map<string, number>();
  if (!mappedRes.error) {
    for (const row of mappedRes.data ?? []) {
      mappedCounts.set(row.exam_id, (mappedCounts.get(row.exam_id) ?? 0) + 1);
    }
  }

  const directCounts = new Map<string, number>();
  if (!directRes.error) {
    for (const row of directRes.data ?? []) {
      if (row.exam_id) {
        directCounts.set(row.exam_id, (directCounts.get(row.exam_id) ?? 0) + 1);
      }
    }
  }

  const merged = new Map<string, number>(directCounts);
  for (const [examId, count] of mappedCounts.entries()) {
    if (count > 0) merged.set(examId, count);
  }
  return merged;
}
