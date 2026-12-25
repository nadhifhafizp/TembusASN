const USERNAME_REGEX = /^[a-zA-Z0-9](?:[a-zA-Z0-9._-]{1,22}[a-zA-Z0-9])$/;

export interface UsernameValidation {
  ok: boolean;
  value: string;
  error?: string;
}

/**
 * Validasi format username untuk pendaftaran & pengaturan profil.
 * Panjang 3-24 karakter: huruf, angka, titik, garis bawah, atau tanda hubung.
 */
export function validateUsername(raw: string): UsernameValidation {
  const value = raw.trim().replace(/^@+/, "");

  if (value.length < 3) {
    return {
      ok: false,
      value,
      error: "Username minimal 3 karakter.",
    };
  }

  if (value.length > 24) {
    return {
      ok: false,
      value,
      error: "Username maksimal 24 karakter.",
    };
  }

  if (!USERNAME_REGEX.test(value)) {
    return {
      ok: false,
      value,
      error:
        "Username hanya boleh berisi huruf, angka, titik (.), garis bawah (_), atau strip (-) tanpa spasi.",
    };
  }

  return { ok: true, value };
}

export function resolveDisplayName(params: {
  profileName?: string | null;
  metadata?: Record<string, unknown> | null;
  email?: string | null;
}): string {
  const profileName = params.profileName?.trim();
  if (profileName) return profileName;

  const meta = params.metadata;
  const metaUsername =
    typeof meta?.username === "string" ? meta.username.trim() : "";
  if (metaUsername) return metaUsername;

  const metaFullName =
    typeof meta?.full_name === "string" ? meta.full_name.trim() : "";
  if (metaFullName) return metaFullName;

  const emailPrefix = params.email?.trim().split("@")[0];
  if (emailPrefix) return emailPrefix;

  return "Pejuang ASN";
}
