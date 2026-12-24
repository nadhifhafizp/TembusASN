import { getCurrentUser, getServerClient } from "@/lib/supabase/auth";
import { getSupabaseEnv } from "@/lib/supabase/env";
import type { Category, Database } from "@/types/database";

export type ModuleProgressRow =
  Database["public"]["Tables"]["user_module_progress"]["Row"];

export type ModuleQuizQuestion = {
  id: string;
  category: Category;
  sub_topic: string;
  question_text: string;
  explanation: string;
  options: Database["public"]["Tables"]["options"]["Row"][];
};

function hashSeed(seed: string): number {
  let h = 2166136261;
  for (let i = 0; i < seed.length; i += 1) {
    h ^= seed.charCodeAt(i);
    h = Math.imul(h, 16777619);
  }
  return h >>> 0;
}

function seededShuffle<T>(items: T[], seed: string): T[] {
  const arr = [...items];
  let state = hashSeed(seed) || 1;
  for (let i = arr.length - 1; i > 0; i -= 1) {
    state = (Math.imul(state, 1664525) + 1013904223) >>> 0;
    const j = state % (i + 1);
    [arr[i], arr[j]] = [arr[j], arr[i]];
  }
  return arr;
}

export async function getUserModuleProgressMap(): Promise<
  Record<string, ModuleProgressRow>
> {
  if (!getSupabaseEnv()) return {};

  try {
    const [supabase, user] = await Promise.all([
      getServerClient(),
      getCurrentUser(),
    ]);
    if (!user) return {};

    const { data, error } = await supabase
      .from("user_module_progress")
      .select(
        "id, user_id, material_id, pretest_score, pretest_max, pretest_completed_at, material_read_at, posttest_score, posttest_max, posttest_completed_at, updated_at"
      )
      .eq("user_id", user.id);

    if (error || !data) return {};

    const map: Record<string, ModuleProgressRow> = {};
    for (const row of data) {
      map[row.material_id] = row;
    }
    return map;
  } catch {
    return {};
  }
}

export async function getModuleProgress(
  materialId: string
): Promise<ModuleProgressRow | null> {
  if (!getSupabaseEnv() || !materialId) return null;

  try {
    const [supabase, user] = await Promise.all([
      getServerClient(),
      getCurrentUser(),
    ]);
    if (!user) return null;

    const { data, error } = await supabase
      .from("user_module_progress")
      .select(
        "id, user_id, material_id, pretest_score, pretest_max, pretest_completed_at, material_read_at, posttest_score, posttest_max, posttest_completed_at, updated_at"
      )
      .eq("user_id", user.id)
      .eq("material_id", materialId)
      .maybeSingle();

    if (error) return null;
    return data ?? null;
  } catch {
    return null;
  }
}

const SUBTOPIC_ALIASES: Record<string, string[]> = {
  nasionalisme: ["nasionalisme", "nasionalisme & bela negara"],
  "bela negara": ["bela negara", "nasionalisme & bela negara"],
  "kemampuan verbal": ["silogisme", "penalaran induktif", "penalaran analitis"],
  "kemampuan numerik": [
    "berhitung",
    "deret angka",
    "perbandingan kuantitatif",
    "soal cerita",
  ],
  "kemampuan figural": [
    "figural: serial",
    "figural: analogi gambar",
    "figural: penalaran matriks",
    "penalaran matriks",
  ],
  "adaptasi terhadap perkembangan tik": ["adaptasi tik", "teknologi informasi"],
  "anti radikalisme": ["anti radikalisme", "anti-radikalisme"],
};

function matchesModuleSubTopic(
  questionSubTopic: string,
  moduleSubTopic: string
): boolean {
  const qNorm = questionSubTopic.trim().toLowerCase();
  const mNorm = moduleSubTopic.trim().toLowerCase();
  if (qNorm === mNorm) return true;
  const aliases = SUBTOPIC_ALIASES[mNorm];
  return Boolean(aliases && aliases.some((a) => qNorm === a || qNorm.includes(a)));
}

/**
 * Mengambil paket soal deterministik per modul untuk Pre-Test & Post-Test.
 * Memprioritaskan sub-topik yang sama (termasuk pemetaan kelompok 674/2026),
 * lalu melengkapi dari kategori yang sama, dengan pengacakan stabil berbasis
 * `materialId` agar soal tidak berubah saat submit.
 */
export async function getModuleQuizQuestions(
  materialId: string,
  category: Category,
  subTopic: string,
  count = 10
): Promise<ModuleQuizQuestion[]> {
  if (!getSupabaseEnv()) return [];

  try {
    const supabase = await getServerClient();
    const { data: candidates, error } = await supabase
      .from("questions")
      .select("id, sub_topic")
      .eq("category", category)
      .order("id", { ascending: true });

    if (error || !candidates || candidates.length === 0) return [];

    const exact = candidates
      .filter((q) => matchesModuleSubTopic(q.sub_topic, subTopic))
      .map((q) => q.id);
    const others = candidates
      .filter((q) => !matchesModuleSubTopic(q.sub_topic, subTopic))
      .map((q) => q.id);

    const pickedIds = [
      ...seededShuffle(exact, `${materialId}:exact`),
      ...seededShuffle(others, `${materialId}:others`),
    ].slice(0, count);

    if (pickedIds.length === 0) return [];

    const [qRes, oRes] = await Promise.all([
      supabase
        .from("questions")
        .select("id, category, sub_topic, question_text, explanation")
        .in("id", pickedIds),
      supabase
        .from("options")
        .select("id, question_id, label, option_text, image_url, score_weight")
        .in("question_id", pickedIds)
        .order("label", { ascending: true }),
    ]);

    if (qRes.error || oRes.error) return [];

    const optMap = new Map<
      string,
      Database["public"]["Tables"]["options"]["Row"][]
    >();
    for (const opt of oRes.data ?? []) {
      const list = optMap.get(opt.question_id) ?? [];
      list.push(opt);
      optMap.set(opt.question_id, list);
    }

    const qMap = new Map((qRes.data ?? []).map((q) => [q.id, q]));
    const result: ModuleQuizQuestion[] = [];
    for (const id of pickedIds) {
      const q = qMap.get(id);
      if (!q) continue;
      result.push({
        ...q,
        options: optMap.get(id) ?? [],
      });
    }

    return result;
  } catch {
    return [];
  }
}
