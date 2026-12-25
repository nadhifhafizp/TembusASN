import { cache } from "react";
import {
  getFormationByCode,
  getTrackMeta,
  isValidTrackType,
  type CpnsFormation,
  type TrackMeta,
  type TrackType,
} from "@/lib/formations";
import { getCurrentUser, getServerClient } from "@/lib/supabase/auth";
import { getSupabaseEnv } from "@/lib/supabase/env";

export interface UserFormationProfile {
  userId: string;
  displayName: string;
  trackType: TrackType;
  track: TrackMeta;
  formationCode: string;
  formation: CpnsFormation | null;
  targetAgency: string;
  targetRole: string;
}

/**
 * Mengambil profil target formasi user aktif (dengan deduplikasi per-request).
 * Jika tabel `user_profiles` belum dimigrasi atau belum diisi, membaca fallback
 * dari `user_metadata` saat registrasi tanpa menyebabkan error halaman.
 */
export const getCurrentUserProfile = cache(
  async (): Promise<UserFormationProfile | null> => {
    if (!getSupabaseEnv()) return null;

    try {
      const [supabase, user] = await Promise.all([
        getServerClient(),
        getCurrentUser(),
      ]);
      if (!user) return null;

      const meta = user.user_metadata as Record<string, unknown> | undefined;
      const metaUsername =
        typeof meta?.username === "string" ? meta.username.trim() : "";
      const metaFullName =
        typeof meta?.full_name === "string" ? meta.full_name.trim() : "";
      const metaName = metaUsername || metaFullName;

      const primary = await supabase
        .from("user_profiles")
        .select(
          "user_id, display_name, track_type, formation_code, target_agency, target_role"
        )
        .eq("user_id", user.id)
        .maybeSingle();

      let data: {
        user_id: string;
        display_name?: string | null;
        track_type: string;
        formation_code: string;
        target_agency: string | null;
        target_role: string | null;
      } | null = primary.data;
      let error = primary.error;

      if (error && error.message.includes("display_name")) {
        const retry = await supabase
          .from("user_profiles")
          .select(
            "user_id, track_type, formation_code, target_agency, target_role"
          )
          .eq("user_id", user.id)
          .maybeSingle();
        data = retry.data;
        error = retry.error;
      }

      if (!error && data && data.formation_code) {
        const trackType: TrackType = isValidTrackType(data.track_type)
          ? data.track_type
          : "umum";
        return {
          userId: user.id,
          displayName: data.display_name?.trim() || metaName,
          trackType,
          track: getTrackMeta(trackType),
          formationCode: data.formation_code,
          formation: getFormationByCode(data.formation_code),
          targetAgency: data.target_agency ?? "",
          targetRole: data.target_role ?? "",
        };
      }

      // Fallback dari user_metadata yang diisi saat pendaftaran akun
      const metaFormation =
        typeof meta?.formation_code === "string" ? meta.formation_code : "";
      if (!metaFormation) return null;

      const metaTrackRaw =
        typeof meta?.track_type === "string" ? meta.track_type : "umum";
      const trackType: TrackType = isValidTrackType(metaTrackRaw)
        ? metaTrackRaw
        : "umum";
      const targetAgency =
        typeof meta?.target_agency === "string" ? meta.target_agency : "";
      const targetRole =
        typeof meta?.target_role === "string" ? meta.target_role : "";

      // Sinkronkan diam-diam ke tabel user_profiles jika tabel sudah tersedia
      if (!error) {
        const syncRes = await supabase.from("user_profiles").upsert(
          {
            user_id: user.id,
            display_name: metaName || null,
            track_type: trackType,
            formation_code: metaFormation,
            target_agency: targetAgency || null,
            target_role: targetRole || null,
            updated_at: new Date().toISOString(),
          },
          { onConflict: "user_id" }
        );
        if (syncRes.error?.message.includes("display_name")) {
          await supabase.from("user_profiles").upsert(
            {
              user_id: user.id,
              track_type: trackType,
              formation_code: metaFormation,
              target_agency: targetAgency || null,
              target_role: targetRole || null,
              updated_at: new Date().toISOString(),
            },
            { onConflict: "user_id" }
          );
        }
      }

      return {
        userId: user.id,
        displayName: metaName,
        trackType,
        track: getTrackMeta(trackType),
        formationCode: metaFormation,
        formation: getFormationByCode(metaFormation),
        targetAgency,
        targetRole,
      };
    } catch {
      return null;
    }
  }
);
