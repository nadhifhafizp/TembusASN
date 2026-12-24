"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import {
  BookOpen,
  ClipboardCheck,
  LayoutDashboard,
  ListChecks,
  Trophy,
} from "lucide-react";
import { APP_NAV_ITEMS, type NavItem } from "@/lib/constants";
import { cn } from "@/lib/utils";

const iconMap: Record<
  NavItem["icon"],
  React.ComponentType<{ className?: string }>
> = {
  dashboard: LayoutDashboard,
  learn: BookOpen,
  practice: ListChecks,
  exam: ClipboardCheck,
  ranking: Trophy,
};

interface NavLinksProps {
  onNavigate?: () => void;
}

export function NavLinks({ onNavigate }: NavLinksProps) {
  const pathname = usePathname();

  return (
    <nav aria-label="Navigasi utama" className="flex flex-col gap-1.5">
      {APP_NAV_ITEMS.map((item) => {
        const Icon = iconMap[item.icon];
        const active =
          pathname === item.href || pathname.startsWith(`${item.href}/`);

        return (
          <Link
            key={item.href}
            href={item.href}
            onClick={onNavigate}
            className={cn(
              "flex items-center gap-3 rounded-xl px-3.5 py-2.5 text-[15px] transition-all duration-150",
              active
                ? "bg-[var(--surface-tint)] text-[var(--accent)] font-bold"
                : "text-[var(--text-muted)] font-medium hover:bg-[var(--bg)] hover:text-[var(--text)]"
            )}
            aria-current={active ? "page" : undefined}
          >
            <Icon className="h-[18px] w-[18px] shrink-0" />
            <span>{item.label}</span>
          </Link>
        );
      })}
    </nav>
  );
}
