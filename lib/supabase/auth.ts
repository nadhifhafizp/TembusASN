import { cache } from "react";
import type { User } from "@supabase/supabase-js";
import { getSupabaseEnv } from "@/lib/supabase/env";
import { createClient } from "@/lib/supabase/server";

/**
 * Memoize Supabase Server Client per-request agar layout dan page
 * tidak membuat instance baru berulang kali pada satu render RSC.
 */
export const getServerClient = cache(async () => {
  return createClient();
});

/**
 * Memoize `auth.getUser()` per-request agar Layout + semua Query
 * cukup melakukan 1 kali cek sesi pada satu render RSC.
 */
export const getCurrentUser = cache(async (): Promise<User | null> => {
  if (!getSupabaseEnv()) return null;

  try {
    const supabase = await getServerClient();
    const {
      data: { user },
    } = await supabase.auth.getUser();
    return user ?? null;
  } catch {
    return null;
  }
});
