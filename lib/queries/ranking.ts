import { getServerClient } from "@/lib/supabase/auth";
import { getSupabaseEnv } from "@/lib/supabase/env";

export interface RankingEntry {
  rankNo: number;
  displayName: string;
  formationCode: string | null;
  trackType: string;
  examTitle: string;
  scoreTwk: number;
  scoreTiu: number;
  scoreTkp: number;
  totalScore: number;
  isPassed: boolean;
  durationSeconds: number;
  finishedAt: string;
  isCurrentUser: boolean;
}

export interface RankingExamOption {
  id: string;
  title: string;
  batchYear: number;
}

export interface SkdLeaderboardResult {
  entries: RankingEntry[];
  myRank: RankingEntry | null;
  totalParticipants: number;
  passedCount: number;
  exams: RankingExamOption[];
  needsMigration: boolean;
  error: string | null;
}

interface RawEntry {
  rank_no?: number;
  display_name?: string;
  formation_code?: string | null;
  track_type?: string;
  exam_title?: string;
  score_twk?: number;
  score_tiu?: number;
  score_tkp?: number;
  total_score?: number;
  is_passed?: boolean;
  duration_seconds?: number;
  finished_at?: string;
  is_current_user?: boolean;
}

interface RawLeaderboardPayload {
  entries?: RawEntry[];
  my_rank?: RawEntry | null;
  total_participants?: number;
  passed_count?: number;
}

function mapEntry(raw: RawEntry): RankingEntry {
  return {
    rankNo: Number(raw.rank_no ?? 0),
    displayName: String(raw.display_name ?? "Peserta"),
    formationCode:
      typeof raw.formation_code === "string" ? raw.formation_code : null,
    trackType: String(raw.track_type ?? "umum"),
    examTitle: String(raw.exam_title ?? "Tryout SKD"),
    scoreTwk: Number(raw.score_twk ?? 0),
    scoreTiu: Number(raw.score_tiu ?? 0),
    scoreTkp: Number(raw.score_tkp ?? 0),
    totalScore: Number(raw.total_score ?? 0),
    isPassed: Boolean(raw.is_passed),
    durationSeconds: Number(raw.duration_seconds ?? 0),
    finishedAt: String(raw.finished_at ?? ""),
    isCurrentUser: Boolean(raw.is_current_user),
  };
}

export async function getSkdLeaderboard(params: {
  examId?: string;
  formationCode?: string;
  limit?: number;
}): Promise<SkdLeaderboardResult> {
  if (!getSupabaseEnv()) {
    return {
      entries: [],
      myRank: null,
      totalParticipants: 0,
      passedCount: 0,
      exams: [],
      needsMigration: false,
      error: "[ranking] Konfigurasi Supabase belum diisi di .env.local.",
    };
  }

  try {
    const supabase = await getServerClient();

    const [examsRes, rpcRes] = await Promise.all([
      supabase
        .from("exams")
        .select("id, title, batch_year")
        .eq("is_published", true)
        .order("batch_year", { ascending: false })
        .order("title", { ascending: true }),
      supabase.rpc("get_skd_leaderboard", {
        p_exam_id: params.examId ?? null,
        p_formation_code: params.formationCode ?? null,
        p_limit: params.limit ?? 100,
      }),
    ]);

    const exams: RankingExamOption[] = (examsRes.data ?? []).map((e) => ({
      id: e.id,
      title: e.title,
      batchYear: e.batch_year,
    }));

    if (rpcRes.error) {
      const msg = rpcRes.error.message;
      const missingRpc =
        msg.includes("get_skd_leaderboard") ||
        rpcRes.error.code === "PGRST202" ||
        rpcRes.error.code === "42883";

      return {
        entries: [],
        myRank: null,
        totalParticipants: 0,
        passedCount: 0,
        exams,
        needsMigration: missingRpc,
        error: missingRpc
          ? null
          : `[ranking] Gagal memuat peringkat SKD: ${msg}`,
      };
    }

    const payload = (rpcRes.data ?? {}) as RawLeaderboardPayload;
    const entries = Array.isArray(payload.entries)
      ? payload.entries.map(mapEntry)
      : [];
    const myRank = payload.my_rank ? mapEntry(payload.my_rank) : null;

    return {
      entries,
      myRank,
      totalParticipants: Number(payload.total_participants ?? entries.length),
      passedCount: Number(payload.passed_count ?? 0),
      exams,
      needsMigration: false,
      error: null,
    };
  } catch (err) {
    const message = err instanceof Error ? err.message : "Unknown error";
    return {
      entries: [],
      myRank: null,
      totalParticipants: 0,
      passedCount: 0,
      exams: [],
      needsMigration: false,
      error: `[ranking] Gagal terhubung ke database: ${message}`,
    };
  }
}
