import { AppShell } from "@/components/layout/app-shell";
import { getCurrentUser } from "@/lib/supabase/auth";

export default async function AppLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  const user = await getCurrentUser();
  return <AppShell userEmail={user?.email ?? null}>{children}</AppShell>;
}
