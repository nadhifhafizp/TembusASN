"use server";

import { callGeminiText } from "@/lib/gemini";
import type { PracticeQuestion } from "@/lib/queries/practice";
import { getCurrentUser } from "@/lib/supabase/auth";
import type { Category, OptionLabel } from "@/types/database";

export interface RemixSeedItem {
  slotIndex: number;
  category: Category;
  subTopic: string;
  questionText: string;
  explanation: string;
}

export interface RemixedQuestionItem {
  slotIndex: number;
  question: PracticeQuestion;
}

interface RawOption {
  label: unknown;
  option_text: unknown;
  score_weight: unknown;
}

interface RawRemixed {
  slotIndex: unknown;
  sub_topic: unknown;
  question_text: unknown;
  explanation: unknown;
  options: unknown;
}

const VALID_LABELS: OptionLabel[] = ["A", "B", "C", "D", "E"];

function buildRemixPrompt(
  seeds: RemixSeedItem[],
  formationContext?: string
): string {
  const seedList = seeds
    .map(
      (s) =>
        `[slotIndex=${s.slotIndex} | kategori=${s.category} | sub_topic=${s.subTopic}]\nReferensi soal: ${s.questionText}\nInti konsep: ${s.explanation}`
    )
    .join("\n\n");

  const formationRule = formationContext?.trim()
    ? `Khusus soal kategori SKB, sesuaikan studi kasus dan istilah teknis dengan formasi peserta: ${formationContext.trim()}.`
    : "";

  return [
    `Kamu adalah penyusun soal HOTS EKSTREM tingkat tertinggi (level C4-C6, setara soal tersulit CAT CPNS BKN & olimpiade penalaran) mengacu KepmenPANRB No. 674 Tahun 2026.`,
    `Tugasmu: RACIK ULANG setiap soal referensi menjadi soal HOTS yang SANGAT SULIT, MENJEBAK, dan BERLAPIS (studi kasus dilematis 3-4 kalimat dengan syarat bertingkat; DILARANG keras membuat soal 1 langkah atau hafalan dangkal).`,
    `Aturan ketat HOTS Ekstrem:`,
    `- WAJIB buat kelima opsi (A-E) sama-sama terdengar logis, akademis/profesional, dan setara panjangnya. Pengecoh HARUS benar di sebagian besar syarat dan hanya meleset di satu detail kritis!`,
    `- Untuk TWK: gunakan benturan norma/kewenangan nyata antar-lembaga, konflik etika birokrasi abu-abu, atau paragraf akademik kompleks dengan inferensi implisit (bukan hafalan pasal/tanggal).`,
    `- Untuk TIU Penalaran Induktif: sertakan data komparatif bertingkat dengan variabel pengganggu (confounding variable) dan pengecoh berupa overgeneralisasi, bias seleksi, atau false cause. JANGAN buat Analogi Kata atau Ketidaksamaan Gambar.`,
    `- Untuk TKP/SKT: buat dilema etis tingkat pimpinan/strategis di mana kelima opsi terdengar sangat profesional dan sopan, dibedakan tipis dari skor 5 (sistemik, akuntabel, kolaboratif, pelindungan data/publik) turun bertahap ke 4, 3, 2, 1.`,
    `- Untuk TWK/TIU/SKB: tepat 1 opsi score_weight=5 dan 4 opsi lain score_weight=0 (acak huruf A-E). Untuk TKP/SKT: bobot unik 1, 2, 3, 4, 5 (acak huruf A-E).`,
    formationRule,
    `Soal referensi:\n${seedList}`,
    `Kembalikan HANYA array JSON murni tanpa markdown fence dengan format:`,
    `[{"slotIndex":2,"sub_topic":"string","question_text":"string","explanation":"string","options":[{"label":"A","option_text":"string","score_weight":0}]}]`,
  ]
    .filter(Boolean)
    .join("\n");
}

function parseRemixed(
  rawText: string,
  seeds: RemixSeedItem[]
): RemixedQuestionItem[] {
  const cleaned = rawText
    .trim()
    .replace(/^```(?:json)?\s*/i, "")
    .replace(/\s*```$/, "");

  const parsed: unknown = JSON.parse(cleaned);
  if (!Array.isArray(parsed)) return [];

  const seedBySlot = new Map(seeds.map((s) => [s.slotIndex, s]));
  const now = new Date().toISOString();
  const stamp = Date.now();
  const results: RemixedQuestionItem[] = [];

  for (const entry of parsed as RawRemixed[]) {
    const slotIndex = Number(entry?.slotIndex);
    const seed = seedBySlot.get(slotIndex);
    if (
      !seed ||
      typeof entry?.question_text !== "string" ||
      typeof entry?.explanation !== "string" ||
      !Array.isArray(entry?.options)
    ) {
      continue;
    }

    const qId = `remix-${stamp}-${slotIndex}`;
    const validOptions: PracticeQuestion["options"] = [];

    for (let i = 0; i < Math.min(5, entry.options.length); i += 1) {
      const opt = entry.options[i] as RawOption;
      if (typeof opt?.option_text !== "string") continue;
      const rawLabel =
        typeof opt.label === "string" ? opt.label.toUpperCase() : "";
      const label: OptionLabel = VALID_LABELS.includes(rawLabel as OptionLabel)
        ? (rawLabel as OptionLabel)
        : VALID_LABELS[i];
      const w = Number(opt.score_weight);
      const scoreWeight = Number.isFinite(w)
        ? Math.max(0, Math.min(5, Math.round(w)))
        : 0;

      validOptions.push({
        id: `${qId}-${label}`,
        question_id: qId,
        label,
        option_text: opt.option_text.trim(),
        image_url: null,
        score_weight: scoreWeight,
      });
    }

    if (validOptions.length !== 5) continue;
    validOptions.sort((a, b) => a.label.localeCompare(b.label));

    // Validasi integritas bobot agar tidak pernah lolos soal rusak ke layar user
    const weights = validOptions.map((o) => o.score_weight).sort((a, b) => a - b);
    const isWeighted = seed.category === "TKP" || seed.category === "SKT";
    const validWeights = isWeighted
      ? weights.join(",") === "1,2,3,4,5"
      : weights.join(",") === "0,0,0,0,5";
    if (!validWeights) continue;

    results.push({
      slotIndex,
      question: {
        id: qId,
        exam_id: null,
        batch_year: 2026,
        category: seed.category,
        sub_topic:
          typeof entry.sub_topic === "string" && entry.sub_topic.trim()
            ? entry.sub_topic.trim()
            : seed.subTopic,
        question_text: entry.question_text.trim(),
        image_url: null,
        explanation: entry.explanation.trim(),
        order_number: slotIndex + 1,
        created_at: now,
        options: validOptions,
        bookmarkReason: null,
      },
    });
  }

  return results;
}

/**
 * Meracik ulang beberapa soal latihan secara senyap di latar belakang menggunakan AI
 * berbasis referensi bank soal yang sudah ada. Mengembalikan array kosong jika AI
 * belum dikonfigurasi atau sedang sibuk, sehingga sesi latihan tidak pernah terganggu.
 */
export async function remixPracticeQuestions(
  seeds: RemixSeedItem[],
  formationContext?: string
): Promise<RemixedQuestionItem[]> {
  if (!Array.isArray(seeds) || seeds.length === 0) return [];
  if (!process.env.GEMINI_API_KEY?.trim()) return [];

  const user = await getCurrentUser();
  if (!user) return [];

  const limitedSeeds = seeds.slice(0, 3);
  const res = await callGeminiText(
    {
      prompt: buildRemixPrompt(limitedSeeds, formationContext),
      temperature: 0.85,
      responseMimeType: "application/json",
    },
    "ai/remix"
  );

  if (res.error || !res.text) return [];

  try {
    return parseRemixed(res.text, limitedSeeds);
  } catch {
    return [];
  }
}

export interface SupplementalQuestionsInput {
  category: Category;
  subTopic?: string;
  count: number;
  formationContext?: string;
}

/**
 * Melengkapi kekurangan soal latihan secara otomatis ketika jumlah soal di database
 * untuk suatu kategori/sub-topik (TWK, TKP, SKB, SKT, atau TIU Verbal) lebih sedikit
 * dari jumlah yang diminta user (misal 20 atau 30 soal).
 */
export async function generateSupplementalQuestions(
  input: SupplementalQuestionsInput
): Promise<PracticeQuestion[]> {
  if (!process.env.GEMINI_API_KEY?.trim()) return [];
  const user = await getCurrentUser();
  if (!user) return [];

  const safeCount = Math.max(1, Math.min(5, Math.round(input.count)));
  const isWeighted = input.category === "TKP" || input.category === "SKT";
  const weightRule = isWeighted
    ? "Setiap soal wajib punya 5 opsi (A-E) dengan bobot unik 1, 2, 3, 4, 5 (acak posisinya)."
    : "Setiap soal wajib punya 5 opsi (A-E): tepat 1 opsi score_weight=5 dan 4 opsi lain score_weight=0 (acak posisinya).";
  const topicText = input.subTopic?.trim()
    ? `khusus sub-topik "${input.subTopic.trim()}"`
    : "dengan sub-topik sesuai kisi-kisi KepmenPANRB No. 674 Tahun 2026";
  const tiuRule =
    input.category === "TIU"
      ? "JANGAN buat soal Analogi Kata atau Ketidaksamaan Gambar. Gunakan simbol matematika standar (×, ÷, ², →)."
      : "";
  const formRule =
    input.category === "SKB" && input.formationContext?.trim()
      ? `Sesuaikan studi kasus & istilah teknis dengan formasi peserta: ${input.formationContext.trim()}.`
      : "";

  const prompt = [
    `Buat ${safeCount} soal CPNS BARU bertipe HOTS TINGKAT TINGGI (C4-C6, setara soal tersulit CAT BKN 2026) sesuai KepmenPANRB No. 674 Tahun 2026 untuk kategori ${input.category} ${topicText}.`,
    `Wajib gunakan studi kasus berlapis (2-4 kalimat) dan pastikan KELIMA opsi (A-E) sama-sama terdengar logis, profesional, dan setara panjangnya (JANGAN buat pengecoh konyol/mudah ditebak).`,
    weightRule,
    tiuRule,
    formRule,
    `Kembalikan HANYA array JSON murni tanpa markdown fence:`,
    `[{"slotIndex":0,"sub_topic":"${input.subTopic?.trim() || input.category}","question_text":"string","explanation":"string","options":[{"label":"A","option_text":"string","score_weight":0}]}]`,
  ]
    .filter(Boolean)
    .join("\n");

  const res = await callGeminiText(
    {
      prompt,
      temperature: 0.85,
      responseMimeType: "application/json",
    },
    "ai/supplement"
  );
  if (res.error || !res.text) return [];

  try {
    const dummySeeds: RemixSeedItem[] = Array.from(
      { length: safeCount },
      (_, idx) => ({
        slotIndex: idx,
        category: input.category,
        subTopic: input.subTopic?.trim() || input.category,
        questionText: "",
        explanation: "",
      })
    );
    const cleaned = res.text
      .trim()
      .replace(/^```(?:json)?\s*/i, "")
      .replace(/\s*```$/, "");
    const rawArr: unknown = JSON.parse(cleaned);
    if (!Array.isArray(rawArr)) return [];

    // Normalisasi slotIndex 0..N-1 agar parseRemixed memvalidasi bobot setiap soal secara ketat
    const indexed = rawArr.map((item, idx) => ({
      ...(typeof item === "object" && item ? item : {}),
      slotIndex: idx,
    }));
    return parseRemixed(JSON.stringify(indexed), dummySeeds).map(
      (r) => r.question
    );
  } catch {
    return [];
  }
}
