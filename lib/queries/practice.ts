import { getCurrentUser, getServerClient } from "@/lib/supabase/auth";
import { getSupabaseEnv } from "@/lib/supabase/env";
import {
  canGenerateTiuSubTopic,
  generateDynamicTiuQuestions,
} from "@/lib/tiu-generator";
import type { BookmarkReason, Category, Database } from "@/types/database";

export type QuestionRow = Database["public"]["Tables"]["questions"]["Row"];
export type OptionRow = Database["public"]["Tables"]["options"]["Row"];

export interface PracticeQuestion extends QuestionRow {
  options: OptionRow[];
  bookmarkReason: BookmarkReason | null;
}

export interface PracticeFilterOptions {
  subTopics: string[];
  batchYears: number[];
  bookmarkCount: number;
  error: string | null;
}

export interface PracticeQueryParams {
  category?: Category;
  subTopic?: string;
  batchYear?: number;
  limit: number;
  bookmarksOnly: boolean;
}

export interface PracticeQuestionsResult {
  questions: PracticeQuestion[];
  error: string | null;
}

function shuffleArray<T>(items: T[]): T[] {
  const copy = [...items];
  for (let i = copy.length - 1; i > 0; i -= 1) {
    const j = Math.floor(Math.random() * (i + 1));
    [copy[i], copy[j]] = [copy[j], copy[i]];
  }
  return copy;
}

export async function getPracticeFilterOptions(
  category?: Category
): Promise<PracticeFilterOptions> {
  if (!getSupabaseEnv()) {
    return {
      subTopics: [],
      batchYears: [],
      bookmarkCount: 0,
      error: "[practice/filters] Konfigurasi Supabase belum diisi di .env.local.",
    };
  }

  try {
    const [supabase, user] = await Promise.all([
      getServerClient(),
      getCurrentUser(),
    ]);

    let topicQuery = supabase.from("questions").select("sub_topic, batch_year");
    if (category) {
      topicQuery = topicQuery.eq("category", category);
    }

    const [{ data: topicsData, error: topicError }, bookmarkRes] =
      await Promise.all([
        topicQuery,
        user
          ? supabase
              .from("user_bookmarks")
              .select("id", { count: "exact", head: true })
              .eq("user_id", user.id)
          : Promise.resolve({ count: 0, error: null }),
      ]);

    if (topicError) {
      return {
        subTopics: [],
        batchYears: [],
        bookmarkCount: 0,
        error: `[practice/filters] Gagal memuat sub-topik: ${topicError.message}`,
      };
    }

    const topicSet = new Set(
      (topicsData ?? []).map((row) => row.sub_topic).filter(Boolean)
    );
    if (!category || category === "TIU") {
      for (const t of [
        "Deret Angka",
        "Penalaran Induktif",
        "Perbandingan Kuantitatif",
        "Figural: Serial",
        "Figural: Analogi Gambar",
        "Figural: Penalaran Matriks",
      ]) {
        topicSet.add(t);
      }
    }
    const uniqueTopics = Array.from(topicSet).sort();

    const uniqueBatches = Array.from(
      new Set(
        (topicsData ?? [])
          .map((row) => row.batch_year)
          .filter((y): y is number => typeof y === "number")
      )
    ).sort((a, b) => b - a);

    return {
      subTopics: uniqueTopics,
      batchYears: uniqueBatches,
      bookmarkCount: bookmarkRes.count ?? 0,
      error: null,
    };
  } catch (err) {
    const message = err instanceof Error ? err.message : "Unknown error";
    return {
      subTopics: [],
      batchYears: [],
      bookmarkCount: 0,
      error: `[practice/filters] Gagal terhubung ke database: ${message}`,
    };
  }
}

const PRACTICE_SUBTOPIC_GROUPS: Record<string, string[]> = {
  nasionalisme: ["Nasionalisme", "Nasionalisme & Bela Negara"],
  "bela negara": ["Bela Negara", "Nasionalisme & Bela Negara"],
  "kemampuan verbal": ["Silogisme", "Penalaran Induktif", "Penalaran Analitis"],
  "kemampuan numerik": [
    "Berhitung",
    "Deret Angka",
    "Perbandingan Kuantitatif",
    "Soal Cerita",
  ],
  "kemampuan figural": [
    "Figural: Serial",
    "Figural: Analogi Gambar",
    "Figural: Penalaran Matriks",
    "Penalaran Matriks",
  ],
  "adaptasi terhadap perkembangan tik": ["Adaptasi TIK", "Teknologi Informasi"],
  "anti radikalisme": ["Anti-Radikalisme", "Anti Radikalisme"],
};

export async function getPracticeQuestions(
  params: PracticeQueryParams
): Promise<PracticeQuestionsResult> {
  if (!getSupabaseEnv()) {
    return {
      questions: [],
      error:
        "[practice/questions] Konfigurasi Supabase belum diisi di .env.local.",
    };
  }

  try {
    const [supabase, user] = await Promise.all([
      getServerClient(),
      getCurrentUser(),
    ]);

    // Tahap 1 (ringan): ambil bookmark + daftar ID soal yang cocok secara paralel.
    let idQuery = supabase.from("questions").select("id");
    if (params.category) idQuery = idQuery.eq("category", params.category);
    if (params.subTopic) {
      const grouped =
        PRACTICE_SUBTOPIC_GROUPS[params.subTopic.trim().toLowerCase()];
      idQuery = grouped
        ? idQuery.in("sub_topic", grouped)
        : idQuery.eq("sub_topic", params.subTopic);
    }
    if (params.batchYear) idQuery = idQuery.eq("batch_year", params.batchYear);

    const [bookmarksRes, idsRes] = await Promise.all([
      user
        ? supabase
            .from("user_bookmarks")
            .select("question_id, reason")
            .eq("user_id", user.id)
        : Promise.resolve({ data: [], error: null }),
      idQuery,
    ]);

    if (bookmarksRes.error) {
      return {
        questions: [],
        error: `[practice/bookmarks] Gagal memuat bookmark: ${bookmarksRes.error.message}`,
      };
    }

    if (idsRes.error) {
      return {
        questions: [],
        error: `[practice/questions] Gagal memuat daftar soal: ${idsRes.error.message}`,
      };
    }

    const bookmarkMap = new Map<string, BookmarkReason>();
    for (const bm of bookmarksRes.data ?? []) {
      bookmarkMap.set(bm.question_id, bm.reason);
    }

    let candidateIds = (idsRes.data ?? []).map((row) => row.id);
    if (params.bookmarksOnly) {
      candidateIds = candidateIds.filter((id) => bookmarkMap.has(id));
    }

    if (candidateIds.length === 0) {
      // Jika sub-topik TIU belum ada di DB (misal "Deret Angka"), tetap penuhi via generator rumus!
      if (
        !params.bookmarksOnly &&
        !params.batchYear &&
        (params.category === "TIU" ||
          (!params.category && params.subTopic)) &&
        canGenerateTiuSubTopic(params.subTopic)
      ) {
        return {
          questions: generateDynamicTiuQuestions(params.limit, params.subTopic),
          error: null,
        };
      }
      return { questions: [], error: null };
    }

    // Acak ID lalu tarik hanya sejumlah `params.limit` (mis. 10) soal & opsi secara paralel.
    const pickedIds = shuffleArray(candidateIds).slice(0, params.limit);

    const [questionsRes, optionsRes] = await Promise.all([
      supabase
        .from("questions")
        .select(
          "id, exam_id, batch_year, category, sub_topic, question_text, image_url, explanation, order_number, created_at"
        )
        .in("id", pickedIds),
      supabase
        .from("options")
        .select("id, question_id, label, option_text, image_url, score_weight")
        .in("question_id", pickedIds)
        .order("label", { ascending: true }),
    ]);

    if (questionsRes.error) {
      return {
        questions: [],
        error: `[practice/questions] Gagal memuat soal: ${questionsRes.error.message}`,
      };
    }

    if (optionsRes.error) {
      return {
        questions: [],
        error: `[practice/options] Gagal memuat pilihan jawaban: ${optionsRes.error.message}`,
      };
    }

    const optionsByQuestion = new Map<string, OptionRow[]>();
    for (const opt of optionsRes.data ?? []) {
      const existing = optionsByQuestion.get(opt.question_id) ?? [];
      existing.push(opt);
      optionsByQuestion.set(opt.question_id, existing);
    }

    const questionById = new Map(
      (questionsRes.data ?? []).map((q) => [q.id, q])
    );

    const result: PracticeQuestion[] = [];
    for (const id of pickedIds) {
      const q = questionById.get(id);
      if (!q) continue;
      result.push({
        ...q,
        options: optionsByQuestion.get(q.id) ?? [],
        bookmarkReason: bookmarkMap.get(q.id) ?? null,
      });
    }

    // Penuhi jumlah soal yang diminta user (5/10/20/30) untuk sub-topik TIU numerik & matriks
    // serta sisipkan variasi angka/matriks baru secara instan tanpa menunggu AI.
    if (!params.bookmarksOnly && !params.batchYear) {
      const isTiuTarget =
        params.category === "TIU" ||
        (!params.category && Boolean(params.subTopic));

      if (isTiuTarget && canGenerateTiuSubTopic(params.subTopic)) {
        if (result.length < params.limit) {
          const missing = params.limit - result.length;
          const extras = generateDynamicTiuQuestions(missing, params.subTopic);
          return {
            questions: shuffleArray([...result, ...extras]),
            error: null,
          };
        }
        const blendRatio = params.subTopic ? 0.7 : 0.5;
        const blendCount = Math.max(
          2,
          Math.min(result.length, Math.ceil(result.length * blendRatio))
        );
        const dynamicSet = generateDynamicTiuQuestions(
          blendCount,
          params.subTopic
        );
        const trimmedDb = result.slice(0, result.length - dynamicSet.length);
        return {
          questions: shuffleArray([...trimmedDb, ...dynamicSet]),
          error: null,
        };
      }

      if (!params.category && !params.subTopic && result.length >= 5) {
        const dynamicSet = generateDynamicTiuQuestions(2);
        const trimmedDb = result.slice(0, result.length - dynamicSet.length);
        return {
          questions: shuffleArray([...trimmedDb, ...dynamicSet]),
          error: null,
        };
      }
    }

    return { questions: result, error: null };
  } catch (err) {
    const message = err instanceof Error ? err.message : "Unknown error";
    return {
      questions: [],
      error: `[practice/questions] Gagal terhubung ke database: ${message}`,
    };
  }
}
