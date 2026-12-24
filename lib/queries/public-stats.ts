import { createClient } from "@supabase/supabase-js";
import { getSupabaseEnv } from "@/lib/supabase/env";

export interface PublicPlatformStats {
  registeredUsers: number | null;
  onlineNow: number | null;
  activeToday: number | null;
  activeExams: number | null;
  totalAttempts: number | null;
  totalQuestions: number;
  totalMaterials: number;
  updatedAt: string;
  liveReady: boolean;
}

interface RpcPayload {
  registered_users?: number;
  online_now?: number;
  active_today?: number;
  active_exams?: number;
  total_attempts?: number;
  total_questions?: number;
  total_materials?: number;
  updated_at?: string;
}

function emptyStats(): PublicPlatformStats {
  return {
    registeredUsers: null,
    onlineNow: null,
    activeToday: null,
    activeExams: null,
    totalAttempts: null,
    totalQuestions: 0,
    totalMaterials: 0,
    updatedAt: new Date().toISOString(),
    liveReady: false,
  };
}

const CACHE_TTL_MS = 8_000;
let cachedStats: { value: PublicPlatformStats; expiresAt: number } | null =
  null;

export async function getPublicPlatformStats(): Promise<PublicPlatformStats> {
  if (cachedStats && Date.now() < cachedStats.expiresAt) {
    return cachedStats.value;
  }

  const env = getSupabaseEnv();
  if (!env) return emptyStats();

  try {
    const supabase = createClient(env.url, env.anonKey, {
      auth: { persistSession: false, autoRefreshToken: false },
    });

    const { data, error } = await supabase.rpc("get_public_platform_stats");

    if (!error && data && typeof data === "object") {
      const p = data as RpcPayload;
      const result: PublicPlatformStats = {
        registeredUsers: Number(p.registered_users ?? 0),
        onlineNow: Number(p.online_now ?? 0),
        activeToday: Number(p.active_today ?? 0),
        activeExams: Number(p.active_exams ?? 0),
        totalAttempts: Number(p.total_attempts ?? 0),
        totalQuestions: Number(p.total_questions ?? 0),
        totalMaterials: Number(p.total_materials ?? 0),
        updatedAt: p.updated_at ?? new Date().toISOString(),
        liveReady: true,
      };
      cachedStats = { value: result, expiresAt: Date.now() + CACHE_TTL_MS };
      return result;
    }

    // Fallback aman bila migrasi 004 belum dijalankan di Supabase
    const [qRes, mRes] = await Promise.all([
      supabase.from("questions").select("id", { count: "exact", head: true }),
      supabase
        .from("materials")
        .select("id", { count: "exact", head: true })
        .eq("is_published", true),
    ]);

    const fallback: PublicPlatformStats = {
      registeredUsers: null,
      onlineNow: null,
      activeToday: null,
      activeExams: null,
      totalAttempts: null,
      totalQuestions: qRes.count ?? 0,
      totalMaterials: mRes.count ?? 0,
      updatedAt: new Date().toISOString(),
      liveReady: false,
    };
    cachedStats = { value: fallback, expiresAt: Date.now() + CACHE_TTL_MS };
    return fallback;
  } catch {
    return emptyStats();
  }
}
