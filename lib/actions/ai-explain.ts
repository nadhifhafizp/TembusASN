"use server";

import { callGeminiText } from "@/lib/gemini";
import { getCurrentUser } from "@/lib/supabase/auth";

export interface ExplainQuestionInput {
  category: string;
  subTopic: string;
  questionText: string;
  options: { label: string; optionText: string; scoreWeight: number }[];
  selectedLabel?: string | null;
  existingExplanation: string;
}

export interface ExplainQuestionResult {
  explanation: string | null;
  modelUsed?: string | null;
  error: string | null;
}

export async function explainQuestionWithAi(
  input: ExplainQuestionInput
): Promise<ExplainQuestionResult> {
  const user = await getCurrentUser();
  if (!user) {
    return {
      explanation: null,
      error: "[ai/explain] Silakan masuk terlebih dahulu untuk memakai tutor AI.",
    };
  }

  const optionsBlock = input.options
    .map((o) => `${o.label}. ${o.optionText} (bobot: ${o.scoreWeight})`)
    .join("\n");

  const prompt = [
    `Kamu adalah tutor persiapan CPNS (KepmenPANRB No. 674 Tahun 2026) yang menjelaskan dengan bahasa Indonesia lugas, ramah, dan mudah dipahami.`,
    `Kategori: ${input.category} (${input.subTopic}).`,
    `Soal: ${input.questionText}`,
    `Pilihan jawaban:\n${optionsBlock}`,
    input.selectedLabel
      ? `Pilihan peserta: ${input.selectedLabel}.`
      : `Peserta belum menjawab soal ini.`,
    `Pembahasan singkat bawaan: ${input.existingExplanation}`,
    `Tugasmu: Jelaskan ulang cara menjawab soal ini secara lebih sederhana dan bertahap (maksimal 4 poin singkat):`,
    `1. Inti yang ditanyakan soal.`,
    `2. Kenapa jawaban dengan bobot 5 paling tepat (jika hitungan, tulis langkah hitungannya satu per satu).`,
    `3. Jika pilihan peserta bukan bobot 5, jelaskan singkat kenapa pilihan peserta kurang tepat.`,
    `4. Tips cepat mengenali pola soal seperti ini saat ujian CAT.`,
    `Jangan gunakan karakter em dash. Tulis teks biasa rapi tanpa heading panjang.`,
  ].join("\n\n");

  const res = await callGeminiText(
    { prompt, temperature: 0.4 },
    "ai/explain"
  );
  if (res.error || !res.text) {
    return {
      explanation: null,
      error: res.error ?? "[ai/explain] AI tidak mengembalikan penjelasan.",
    };
  }

  return { explanation: res.text, modelUsed: res.modelUsed, error: null };
}
