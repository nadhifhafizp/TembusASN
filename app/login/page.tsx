import Link from "next/link";
import { redirect } from "next/navigation";
import { LoginForm } from "@/components/auth/login-form";
import { BrandLogo } from "@/components/layout/brand-logo";
import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";
import { getSupabaseEnv } from "@/lib/supabase/env";
import { createClient } from "@/lib/supabase/server";

interface LoginPageProps {
  searchParams: Promise<{ next?: string; error?: string }>;
}

export default async function LoginPage({ searchParams }: LoginPageProps) {
  const params = await searchParams;
  const nextPath =
    params.next && params.next.startsWith("/") && !params.next.startsWith("//")
      ? params.next
      : "/dashboard";

  if (getSupabaseEnv()) {
    const supabase = await createClient();
    const {
      data: { user },
    } = await supabase.auth.getUser();

    if (user) {
      redirect(nextPath);
    }
  }

  return (
    <div className="min-h-screen bg-[var(--surface)] flex items-center justify-center p-4 sm:p-6">
      <div className="w-full max-w-md space-y-5">
        <Card className="bg-[var(--bg)] rounded-3xl">
          <CardHeader className="space-y-3">
            <Link href="/" className="w-fit">
              <BrandLogo />
            </Link>
            <div className="space-y-1">
              <CardTitle className="text-2xl font-extrabold">
                Masuk ke TembusASN
              </CardTitle>
              <CardDescription className="text-[15px]">
                Simpan progres modul, soal tersimpan, dan riwayat peringkat
                SKD-mu dalam satu akun.
              </CardDescription>
            </div>
          </CardHeader>
          <CardContent>
            <LoginForm nextPath={nextPath} initialError={params.error} />
          </CardContent>
        </Card>

        <p className="text-center text-sm text-[var(--text-muted)]">
          <Link href="/" className="hover:text-[var(--accent)] font-medium">
            Kembali ke beranda
          </Link>
        </p>
      </div>
    </div>
  );
}
