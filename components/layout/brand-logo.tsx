"use client";

import { useId } from "react";
import { cn } from "@/lib/utils";

interface BrandMarkProps {
  className?: string;
}

export function BrandMark({ className }: BrandMarkProps) {
  const uid = useId().replace(/:/g, "");
  const bgId = `ta-bg-${uid}`;
  const stemId = `ta-stem-${uid}`;
  const wingId = `ta-wing-${uid}`;

  return (
    <svg
      viewBox="0 0 40 40"
      fill="none"
      aria-hidden="true"
      className={cn("shrink-0", className)}
    >
      <defs>
        <linearGradient
          id={bgId}
          x1="2"
          y1="0"
          x2="38"
          y2="40"
          gradientUnits="userSpaceOnUse"
        >
          <stop stopColor="#2884FC" />
          <stop offset="0.58" stopColor="#1A64D8" />
          <stop offset="1" stopColor="#0E3D94" />
        </linearGradient>
        <linearGradient
          id={stemId}
          x1="19"
          y1="17"
          x2="19"
          y2="33"
          gradientUnits="userSpaceOnUse"
        >
          <stop stopColor="#BFDBFE" />
          <stop offset="0.34" stopColor="#F0F7FF" />
          <stop offset="1" stopColor="#FFFFFF" />
        </linearGradient>
        <linearGradient
          id={wingId}
          x1="23"
          y1="18"
          x2="34"
          y2="8"
          gradientUnits="userSpaceOnUse"
        >
          <stop stopColor="#10B981" />
          <stop offset="1" stopColor="#5EEAD4" />
        </linearGradient>
      </defs>

      <rect width="40" height="40" rx="11.5" fill={`url(#${bgId})`} />
      <path d="M21 0H40V19L21 0Z" fill="#FFFFFF" fillOpacity="0.06" />
      <rect
        x="0.75"
        y="0.75"
        width="38.5"
        height="38.5"
        rx="10.75"
        stroke="#FFFFFF"
        strokeOpacity="0.2"
        strokeWidth="1.5"
      />

      {/* Pilar huruf T dengan lipatan origami dan bevel dinamis */}
      <path
        d="M16.2 16.5H22.2V28.4C22.2 29.12 21.84 29.78 21.24 30.18L17.84 32.38C17.04 32.9 16.2 32.32 16.2 31.36V16.5Z"
        fill={`url(#${stemId})`}
      />

      {/* Palang ambang batas horizontal */}
      <path
        d="M9.6 12H24.6L21.2 17.8H9.6C8.44 17.8 7.5 16.86 7.5 15.7V14.1C7.5 12.94 8.44 12 9.6 12Z"
        fill="#FFFFFF"
      />

      {/* Sayap tembus passing grade miring ke atas */}
      <path
        d="M23.7 17.8L27.1 12L31.4 8.85C32.25 8.22 33.42 8.98 33.14 10.0L31.32 16.5C31.1 17.27 30.4 17.8 29.6 17.8H23.7Z"
        fill={`url(#${wingId})`}
      />
    </svg>
  );
}

interface BrandLogoProps {
  size?: "sm" | "md" | "lg";
  className?: string;
}

const SIZE_MAP = {
  sm: {
    mark: "h-7 w-7",
    text: "text-base",
    gap: "gap-2",
  },
  md: {
    mark: "h-9 w-9",
    text: "text-[19px]",
    gap: "gap-2.5",
  },
  lg: {
    mark: "h-11 w-11",
    text: "text-2xl",
    gap: "gap-3",
  },
} as const;

export function BrandLogo({ size = "md", className }: BrandLogoProps) {
  const s = SIZE_MAP[size];

  return (
    <span
      className={cn(
        "group inline-flex items-center font-display font-extrabold tracking-[-0.03em] select-none",
        s.gap,
        className
      )}
    >
      <BrandMark
        className={cn(
          s.mark,
          "transition-transform duration-200 group-hover:scale-[1.04]"
        )}
      />
      <span className={cn("leading-none", s.text)}>
        Tembus<span className="text-[var(--accent)]">ASN</span>
      </span>
    </span>
  );
}
