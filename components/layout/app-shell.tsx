"use client";

import * as React from "react";
import Link from "next/link";
import { usePathname } from "next/navigation";
import {
  BookOpen,
  ClipboardCheck,
  LayoutDashboard,
  ListChecks,
  Loader2,
  LogOut,
  Menu,
  Trophy,
  UserCog,
  X,
} from "lucide-react";
import { BrandLogo } from "@/components/layout/brand-logo";
import { NavLinks } from "@/components/layout/nav-links";
import { PresencePing } from "@/components/layout/presence-ping";
import { ThemeToggle } from "@/components/layout/theme-toggle";
import { Button } from "@/components/ui/button";
import { useActionLock } from "@/hooks/use-action-lock";
import { signOut } from "@/lib/actions/auth";
import { APP_NAV_ITEMS, type NavItem } from "@/lib/constants";
import { cn } from "@/lib/utils";

const mobileIconMap: Record<
  NavItem["icon"],
  React.ComponentType<{ className?: string }>
> = {
  dashboard: LayoutDashboard,
  learn: BookOpen,
  practice: ListChecks,
  exam: ClipboardCheck,
  ranking: Trophy,
};

interface AppShellProps {
  children: React.ReactNode;
  userEmail?: string | null;
  userName?: string | null;
}

export function AppShell({ children, userEmail, userName }: AppShellProps) {
  const [drawerOpen, setDrawerOpen] = React.useState(false);
  const { isLocked: isSigningOut, run: runSignOut } = useActionLock();
  const pathname = usePathname();

  const currentItem = APP_NAV_ITEMS.find(
    (item) => pathname === item.href || pathname.startsWith(`${item.href}/`)
  );
  const pageTitle =
    pathname === "/profile"
      ? "Pengaturan Profil"
      : (currentItem?.label ?? "TembusASN");
  const displayLabel =
    userName?.trim() || (userEmail ? userEmail.split("@")[0] : null);

  const footerContent = (
    <div className="p-3.5 border-t border-[var(--border)] space-y-2.5">
      {userEmail && displayLabel ? (
        <div className="flex items-center justify-between gap-2 px-1">
          <Link
            href="/profile"
            onClick={() => setDrawerOpen(false)}
            className="flex items-center gap-2.5 min-w-0 rounded-xl p-1 -m-1 hover:bg-[var(--bg)] transition-colors"
            title="Buka Pengaturan Profil"
          >
            <span className="h-9 w-9 shrink-0 rounded-full bg-[var(--accent)] text-[var(--accent-fg)] text-sm font-bold flex items-center justify-center uppercase">
              {displayLabel.charAt(0)}
            </span>
            <div className="min-w-0">
              <p className="text-sm font-bold text-[var(--text)] truncate leading-tight">
                {displayLabel}
              </p>
              <p className="text-xs text-[var(--text-muted)] truncate leading-tight mt-0.5">
                {userEmail}
              </p>
            </div>
          </Link>
          <ThemeToggle />
        </div>
      ) : null}

      <div className="flex flex-col gap-1">
        {userEmail ? (
          <>
            <Link
              href="/profile"
              onClick={() => setDrawerOpen(false)}
              className={cn(
                "flex items-center gap-2.5 rounded-xl px-3 py-2 text-sm font-medium transition-colors",
                pathname === "/profile"
                  ? "bg-[var(--surface-tint)] text-[var(--accent)] font-semibold"
                  : "text-[var(--text-muted)] hover:text-[var(--text)] hover:bg-[var(--bg)]"
              )}
            >
              <UserCog className="h-4 w-4" />
              Pengaturan Profil
            </Link>
            <Button
              type="button"
              variant="ghost"
              size="sm"
              disabled={isSigningOut}
              onClick={() => void runSignOut(() => signOut())}
              className="w-full justify-start px-3"
            >
              {isSigningOut ? (
                <Loader2 className="h-4 w-4 animate-spin" />
              ) : (
                <LogOut className="h-4 w-4" />
              )}
              {isSigningOut ? "Keluar..." : "Keluar"}
            </Button>
          </>
        ) : (
          <div className="flex items-center justify-between px-2">
            <Link
              href="/login"
              onClick={() => setDrawerOpen(false)}
              className="text-sm font-semibold text-[var(--accent)] hover:underline"
            >
              Masuk Akun
            </Link>
            <ThemeToggle />
          </div>
        )}
      </div>
    </div>
  );

  return (
    <div className="min-h-screen bg-[var(--bg)] text-[var(--text)] flex">
      <PresencePing enabled={Boolean(userEmail)} />

      {/* Desktop Sidebar */}
      <aside className="hidden lg:flex lg:w-64 lg:flex-col lg:fixed lg:inset-y-0 border-r border-[var(--border)] bg-[var(--surface)]">
        <div className="h-16 px-5 flex items-center border-b border-[var(--border)]">
          <Link href="/dashboard">
            <BrandLogo />
          </Link>
        </div>

        <div className="flex-1 p-3.5 overflow-y-auto">
          <NavLinks />
        </div>

        {footerContent}
      </aside>

      {/* Mobile Drawer */}
      {drawerOpen ? (
        <div className="fixed inset-0 z-50 lg:hidden flex">
          <div
            className="fixed inset-0 bg-black/40"
            onClick={() => setDrawerOpen(false)}
            aria-hidden="true"
          />
          <aside className="relative w-72 max-w-[82vw] bg-[var(--surface)] border-r border-[var(--border)] flex flex-col z-10">
            <div className="h-16 px-5 flex items-center justify-between border-b border-[var(--border)]">
              <Link href="/dashboard" onClick={() => setDrawerOpen(false)}>
                <BrandLogo size="sm" />
              </Link>
              <Button
                variant="ghost"
                size="icon"
                onClick={() => setDrawerOpen(false)}
                aria-label="Tutup menu"
              >
                <X className="h-5 w-5" />
              </Button>
            </div>
            <div className="flex-1 p-3.5 overflow-y-auto">
              <NavLinks onNavigate={() => setDrawerOpen(false)} />
            </div>
            {footerContent}
          </aside>
        </div>
      ) : null}

      {/* Main Content Area */}
      <div className="flex-1 flex flex-col min-w-0 lg:pl-64">
        <header className="sticky top-0 z-30 h-16 border-b border-[var(--border)] bg-[var(--bg)]/95 backdrop-blur-sm px-4 sm:px-6 lg:px-8 flex items-center justify-between gap-4">
          <div className="flex items-center gap-3 min-w-0">
            <Button
              variant="ghost"
              size="icon"
              className="lg:hidden"
              onClick={() => setDrawerOpen(true)}
              aria-label="Buka menu akun"
            >
              <Menu className="h-5 w-5" />
            </Button>
            <p className="text-base font-bold truncate">{pageTitle}</p>
          </div>

          <div className="flex items-center gap-2.5">
            <div className="lg:hidden">
              <ThemeToggle />
            </div>
            {!pathname.startsWith("/exam") ? (
              <Link
                href="/exam"
                className="inline-flex h-10 items-center rounded-xl bg-[var(--accent)] px-4 text-sm font-semibold text-[var(--accent-fg)] hover:opacity-95 transition-opacity"
              >
                Tryout CAT
              </Link>
            ) : null}
          </div>
        </header>

        <main className="flex-1 px-4 sm:px-6 lg:px-8 pt-7 pb-24 lg:pb-10 max-w-6xl w-full mx-auto">
          {children}
        </main>

        {/* Mobile Bottom Tab Bar */}
        <nav
          aria-label="Navigasi bawah mobile"
          className="fixed bottom-0 inset-x-0 z-30 lg:hidden border-t border-[var(--border)] bg-[var(--bg)] grid grid-cols-5 h-16"
        >
          {APP_NAV_ITEMS.map((item) => {
            const Icon = mobileIconMap[item.icon];
            const active =
              pathname === item.href || pathname.startsWith(`${item.href}/`);
            return (
              <Link
                key={item.href}
                href={item.href}
                aria-current={active ? "page" : undefined}
                className={cn(
                  "flex flex-col items-center justify-center gap-1 text-xs font-semibold transition-colors",
                  active
                    ? "text-[var(--accent)]"
                    : "text-[var(--text-muted)] hover:text-[var(--text)]"
                )}
              >
                <Icon className="h-4.5 w-4.5" />
                <span className="truncate">
                  {item.label === "Tryout CAT" ? "Tryout" : item.label}
                </span>
              </Link>
            );
          })}
        </nav>
      </div>
    </div>
  );
}
