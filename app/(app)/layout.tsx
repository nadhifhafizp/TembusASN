import { AppShell } from "@/components/layout/app-shell";
import { getCurrentUserProfile } from "@/lib/queries/profile";
import { getCurrentUser } from "@/lib/supabase/auth";
import { resolveDisplayName } from "@/lib/username";

export default async function AppLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  const [user, profile] = await Promise.all([
    getCurrentUser(),
    getCurrentUserProfile(),
  ]);

  const userName = user
    ? resolveDisplayName({
        profileName: profile?.displayName,
        metadata: user.user_metadata as Record<string, unknown> | undefined,
        email: user.email,
      })
    : null;

  return (
    <AppShell userEmail={user?.email ?? null} userName={userName}>
      {children}
    </AppShell>
  );
}
