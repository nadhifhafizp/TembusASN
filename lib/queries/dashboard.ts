import { getCurrentUser, getServerClient } from "@/lib/supabase/auth";
import { getSupabaseEnv } from "@/lib/supabase/env";
import type { Database } from "@/types/database";

export type RecentAttempt =
  Database["public"]["Tables"]["user_attempts"]["Row"] & {
    examTitle: string;
  };

export interface DashboardStats {
  materialCount: number;
  completedModuleCount: number;
  bookmarkCount: number;
  recentAttempts: RecentAttempt[];
  error: string | null;
}

export async function getDashboardStats(): Promise<DashboardStats> {
  if (!getSupabaseEnv()) {
    return {
      materialCount: 0,
      completedModuleCount: 0,
      bookmarkCount: 0,
      recentAttempts: [],
      error: "[dashboard] Konfigurasi Supabase belum diisi di .env.local.",
    };
  }

  try {
    const [supabase, user] = await Promise.all([
      getServerClient(),
      getCurrentUser(),
    ]);

    const [materialsRes, bookmarksRes, attemptsRes, progressRes] =
      await Promise.all([
        supabase
          .from("materials")
          .select("id", { count: "exact", head: true })
          .eq("is_published", true),
        user
          ? supabase
              .from("user_bookmarks")
              .select("id", { count: "exact", head: true })
              .eq("user_id", user.id)
          : Promise.resolve({ count: 0, error: null }),
        user
          ? supabase
              .from("user_attempts")
              .select(
                "id, user_id, exam_id, started_at, finished_at, score_twk, score_tiu, score_tkp, status, created_at, exams(title)"
              )
              .eq("user_id", user.id)
              .order("created_at", { ascending: false })
              .limit(5)
          : Promise.resolve({ data: [], error: null }),
        user
          ? supabase
              .from("user_module_progress")
              .select("id", { count: "exact", head: true })
              .eq("user_id", user.id)
              .not("material_read_at", "is", null)
              .not("posttest_completed_at", "is", null)
          : Promise.resolve({ count: 0, error: null }),
      ]);

    const firstError =
      materialsRes.error ?? bookmarksRes.error ?? attemptsRes.error;

    if (firstError) {
      return {
        materialCount: 0,
        completedModuleCount: 0,
        bookmarkCount: 0,
        recentAttempts: [],
        error: `[dashboard] Gagal memuat statistik: ${firstError.message}`,
      };
    }

    const recentAttempts: RecentAttempt[] = (attemptsRes.data ?? []).map(
      (row) => {
        const joined = row.exams as { title?: string } | null;
        return {
          id: row.id,
          user_id: row.user_id,
          exam_id: row.exam_id,
          started_at: row.started_at,
          finished_at: row.finished_at,
          score_twk: row.score_twk,
          score_tiu: row.score_tiu,
          score_tkp: row.score_tkp,
          status: row.status,
          created_at: row.created_at,
          examTitle: joined?.title ?? "Paket Tryout",
        };
      }
    );

    return {
      materialCount: materialsRes.count ?? 0,
      completedModuleCount: progressRes.error ? 0 : (progressRes.count ?? 0),
      bookmarkCount: bookmarksRes.count ?? 0,
      recentAttempts,
      error: null,
    };
  } catch (err) {
    const message = err instanceof Error ? err.message : "Unknown error";
    return {
      materialCount: 0,
      completedModuleCount: 0,
      bookmarkCount: 0,
      recentAttempts: [],
      error: `[dashboard] Gagal terhubung ke database: ${message}`,
    };
  }
}
