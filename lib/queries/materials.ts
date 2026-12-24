import { getServerClient } from "@/lib/supabase/auth";
import { getSupabaseEnv } from "@/lib/supabase/env";
import type { Category, Database } from "@/types/database";

export type MaterialRow = Database["public"]["Tables"]["materials"]["Row"];
export type MaterialSummary = Omit<MaterialRow, "content_markdown">;

export interface QueryResult<T> {
  data: T;
  error: string | null;
}

export async function getPublishedMaterials(
  category?: Category
): Promise<QueryResult<MaterialSummary[]>> {
  if (!getSupabaseEnv()) {
    return {
      data: [],
      error: "[materials/list] Konfigurasi Supabase belum diisi di .env.local.",
    };
  }

  try {
    const supabase = await getServerClient();
    let query = supabase
      .from("materials")
      .select(
        "id, category, sub_topic, title, slug, estimated_read_minutes, is_published, created_at"
      )
      .eq("is_published", true)
      .order("category", { ascending: true })
      .order("estimated_read_minutes", { ascending: false })
      .order("created_at", { ascending: true });

    if (category) {
      query = query.eq("category", category);
    }

    const { data, error } = await query;

    if (error) {
      return {
        data: [],
        error: `[materials/list] Gagal memuat materi: ${error.message}`,
      };
    }

    return { data: data ?? [], error: null };
  } catch (err) {
    const message = err instanceof Error ? err.message : "Unknown error";
    return {
      data: [],
      error: `[materials/list] Gagal terhubung ke database: ${message}`,
    };
  }
}

export async function getMaterialBySlug(
  slug: string
): Promise<QueryResult<MaterialRow | null>> {
  if (!slug) {
    return { data: null, error: "[materials/detail] Slug materi kosong." };
  }

  if (!getSupabaseEnv()) {
    return {
      data: null,
      error:
        "[materials/detail] Konfigurasi Supabase belum diisi di .env.local.",
    };
  }

  try {
    const supabase = await getServerClient();
    const { data, error } = await supabase
      .from("materials")
      .select(
        "id, category, sub_topic, title, slug, content_markdown, estimated_read_minutes, is_published, created_at"
      )
      .eq("slug", slug)
      .eq("is_published", true)
      .maybeSingle();

    if (error) {
      return {
        data: null,
        error: `[materials/detail] Gagal memuat materi "${slug}": ${error.message}`,
      };
    }

    return { data: data ?? null, error: null };
  } catch (err) {
    const message = err instanceof Error ? err.message : "Unknown error";
    return {
      data: null,
      error: `[materials/detail] Gagal terhubung ke database: ${message}`,
    };
  }
}
