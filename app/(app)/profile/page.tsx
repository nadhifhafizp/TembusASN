import Link from "next/link";
import { ArrowLeft } from "lucide-react";
import { FormationForm } from "@/components/profile/formation-form";
import { getCurrentUserProfile } from "@/lib/queries/profile";

export default async function ProfilePage() {
  const profile = await getCurrentUserProfile();

  return (
    <div className="space-y-6">
      <div className="space-y-2">
        <Link
          href="/dashboard"
          className="inline-flex items-center gap-1.5 text-xs font-medium text-[var(--text-muted)] hover:text-[var(--text)]"
        >
          <ArrowLeft className="h-3.5 w-3.5" />
          Dashboard
        </Link>
        <h1 className="font-display text-2xl sm:text-3xl font-extrabold tracking-tight">
          Target Formasi
        </h1>
        <p className="text-[15px] text-[var(--text-muted)]">
          Jalur kebutuhan mengatur ambang batas SKD; jabatan menyesuaikan materi
          SKB.
        </p>
      </div>

      <FormationForm initialProfile={profile} />
    </div>
  );
}
