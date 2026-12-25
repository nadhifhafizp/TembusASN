import Link from "next/link";
import { ArrowLeft } from "lucide-react";
import { AccountSettingsForm } from "@/components/profile/account-settings-form";
import { FormationForm } from "@/components/profile/formation-form";
import { getCurrentUserProfile } from "@/lib/queries/profile";
import { getCurrentUser } from "@/lib/supabase/auth";
import { resolveDisplayName } from "@/lib/username";

export default async function ProfilePage() {
  const [user, profile] = await Promise.all([
    getCurrentUser(),
    getCurrentUserProfile(),
  ]);

  const initialUsername = resolveDisplayName({
    profileName: profile?.displayName,
    metadata: user?.user_metadata as Record<string, unknown> | undefined,
    email: user?.email,
  });

  return (
    <div className="space-y-7">
      <div className="space-y-2">
        <Link
          href="/dashboard"
          className="inline-flex items-center gap-1.5 text-sm font-semibold text-[var(--text-muted)] hover:text-[var(--accent)] transition-colors"
        >
          <ArrowLeft className="h-4 w-4" />
          Kembali ke Dashboard
        </Link>
        <h1 className="font-display text-2xl sm:text-3xl font-extrabold tracking-tight">
          Pengaturan Profil
        </h1>
        <p className="text-[15px] text-[var(--text-muted)]">
          Atur username, keamanan akun, jalur kebutuhan, dan target formasi CPNS
          kamu di satu tempat.
        </p>
      </div>

      <AccountSettingsForm
        initialUsername={initialUsername}
        email={user?.email ?? ""}
        formationLabel={profile?.formation?.shortName ?? null}
        trackLabel={profile?.track.shortLabel ?? null}
      />

      <FormationForm initialProfile={profile} />
    </div>
  );
}
