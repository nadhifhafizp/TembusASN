import * as React from "react";
import { FiguralSvg } from "@/components/shared/figural-svg";
import { cn } from "@/lib/utils";

const SUPERSCRIPTS: Record<string, string> = {
  "0": "⁰",
  "1": "¹",
  "2": "²",
  "3": "³",
  "4": "⁴",
  "5": "⁵",
  "6": "⁶",
  "7": "⁷",
  "8": "⁸",
  "9": "⁹",
};

export function normalizeCpnsMath(text: string): string {
  return text
    .replace(/\uFE0F/g, "")
    .replace(/\^(\d)/g, (_, d: string) => SUPERSCRIPTS[d] ?? `^${d}`)
    .replace(/<=/g, "≤")
    .replace(/>=/g, "≥")
    .replace(/!=/g, "≠")
    .replace(/=>/g, "⇒")
    .replace(/->/g, "→")
    .replace(/\b(\d+(?:,\d+)?)\s+x\s+(\d+(?:,\d+)?)\b/g, "$1 × $2")
    .replace(/\b3x3\b/gi, "3×3")
    .replace(/\b4x4\b/gi, "4×4")
    .replace(/\bcm2\b/g, "cm²")
    .replace(/\bm2\b/g, "m²")
    .replace(/\bm3\b/g, "m³");
}

const TOKEN_OR_SHAPE_RE =
  /(\{(?:poly[3-8](?:-empty)?|dot[1-5]|tri-in-cir|cir-in-tri|sq-in-cir|cir-in-sq|dia-in-sq|sq-in-dia|half-[trbl]|grid:[0-3]{9}|cell:[cstdh]-[0-2]-(?:0|45|90|135|180|225|270|315)-[0-4])\}|[▲▼▶◀■□●○◆◇↑↓←→])/;

export function FormattedInlineText({
  text,
  shapeSize = "sm",
}: {
  text: string;
  shapeSize?: "sm" | "lg";
}) {
  const normalized = normalizeCpnsMath(text);
  const parts = normalized.split(TOKEN_OR_SHAPE_RE);

  return (
    <>
      {parts.map((part, idx) => {
        if (!part) return null;
        if (part.startsWith("{") && part.endsWith("}")) {
          return (
            <FiguralSvg
              key={idx}
              token={part.slice(1, -1)}
              size={shapeSize}
            />
          );
        }
        if (part.length === 1 && /^[▲▼▶◀■□●○◆◇↑↓←→]$/.test(part)) {
          return <FiguralSvg key={idx} token={part} size={shapeSize} />;
        }
        return <React.Fragment key={idx}>{part}</React.Fragment>;
      })}
    </>
  );
}

function DiagramCell({
  content,
  size = "md",
}: {
  content: string;
  size?: "md" | "sm" | "xs";
}) {
  const isUnknown = content.trim() === "?";
  const boxCls =
    size === "md"
      ? "h-16 w-20 sm:h-18 sm:w-24 text-base"
      : size === "xs"
        ? "h-14 w-16 sm:h-16 sm:w-18 text-xs sm:text-sm"
        : "h-14 w-16 sm:h-16 sm:w-20 text-sm";

  return (
    <div
      className={cn(
        "rounded-lg border flex items-center justify-center gap-1 font-semibold tabular-nums select-none shrink-0",
        boxCls,
        isUnknown
          ? "border-dashed border-[var(--accent)] bg-[var(--bg)] text-[var(--accent)] text-xl"
          : "border-[var(--border)] bg-[var(--bg)] text-[var(--text)]"
      )}
    >
      {isUnknown ? "?" : <FormattedInlineText text={content} shapeSize="lg" />}
    </div>
  );
}

function tryParseMatrix(text: string) {
  const normalized = text.replace(/\s*\|\s*(?=Baris\s+[234]:)/gi, "\n");
  const cells = (s: string) =>
    Array.from(s.matchAll(/\[([^\]]+)\]/g)).map((m) => m[1].trim());

  const m4 = normalized.match(
    /([\s\S]*?)Baris\s*1:\s*([^\n]+)\nBaris\s*2:\s*([^\n]+)\nBaris\s*3:\s*([^\n]+)\nBaris\s*4:\s*([^\n]+)([\s\S]*)/i
  );
  if (m4) {
    const rows = [cells(m4[2]), cells(m4[3]), cells(m4[4]), cells(m4[5])];
    if (rows.every((r) => r.length === 4)) {
      return { before: m4[1].trim(), cols: 4 as const, rows, after: m4[6].trim() };
    }
  }

  const m3 = normalized.match(
    /([\s\S]*?)Baris\s*1:\s*([^\n]+)\nBaris\s*2:\s*([^\n]+)\nBaris\s*3:\s*([^\n]+)([\s\S]*)/i
  );
  if (!m3) return null;
  const rows = [cells(m3[2]), cells(m3[3]), cells(m3[4])];
  if (!rows.every((r) => r.length === 3)) return null;
  return { before: m3[1].trim(), cols: 3 as const, rows, after: m3[5].trim() };
}

function tryParseSerial(text: string) {
  const match = text.match(/([\s\S]*?)Serial:\s*([^\n]+)([\s\S]*)/i);
  if (!match) return null;
  const items = Array.from(match[2].matchAll(/\[([^\]]+)\]/g)).map((m) =>
    m[1].trim()
  );
  if (items.length < 3) return null;
  return { before: match[1].trim(), items, after: match[3].trim() };
}

function tryParseAnalogy(text: string) {
  const match = text.match(
    /([\s\S]*?)Analogi:\s*\[([^\]]+)\]\s*:\s*\[([^\]]+)\]\s*=\s*\[([^\]]+)\]\s*:\s*\[([^\]]+)\]([\s\S]*)/i
  );
  if (!match) return null;
  return {
    before: match[1].trim(),
    a: match[2].trim(),
    b: match[3].trim(),
    c: match[4].trim(),
    d: match[5].trim(),
    after: match[6].trim(),
  };
}

interface QuestionContentProps {
  text: string;
  imageUrl?: string | null;
  className?: string;
}

/**
 * Renderer teks & diagram soal standar CAT CPNS (KepmenPANRB 674/2026):
 * - Matriks 3×3 -> grid 3×3 visual
 * - Serial: [...] -> deret kotak gambar horizontal berpanah
 * - Analogi: [A] : [B] = [C] : [?] -> panel analogi gambar berpasangan
 * - imageUrl opsional -> menampilkan gambar bila tersedia
 * - Simbol figural -> SVG monokrom seragam (bukan emoji OS)
 */
export function QuestionContent({
  text,
  imageUrl,
  className,
}: QuestionContentProps) {
  const matrix = tryParseMatrix(text);
  const serial = !matrix ? tryParseSerial(text) : null;
  const analogy = !matrix && !serial ? tryParseAnalogy(text) : null;

  return (
    <div className={cn("space-y-4", className)}>
      {imageUrl ? (
        // eslint-disable-next-line @next/next/no-img-element
        <img
          src={imageUrl}
          alt="Ilustrasi soal"
          className="max-h-64 rounded-lg border border-[var(--border)] bg-[var(--surface)] object-contain p-2"
        />
      ) : null}

      {matrix ? (
        <>
          {matrix.before ? (
            <p className="whitespace-pre-line">
              <FormattedInlineText text={matrix.before} />
            </p>
          ) : null}
          <div className="overflow-x-auto pb-1">
            <div
              role="table"
              aria-label={`Matriks pola ${matrix.cols} kali ${matrix.cols}`}
              className={cn(
                "inline-grid gap-2 rounded-xl border border-[var(--border)] bg-[var(--surface)] p-3",
                matrix.cols === 4 ? "grid-cols-4" : "grid-cols-3"
              )}
            >
              {matrix.rows.flatMap((row, rIdx) =>
                row.map((cell, cIdx) => (
                  <DiagramCell
                    key={`${rIdx}-${cIdx}`}
                    content={cell}
                    size={matrix.cols === 4 ? "xs" : "md"}
                  />
                ))
              )}
            </div>
          </div>
          {matrix.after ? (
            <p className="whitespace-pre-line">
              <FormattedInlineText text={matrix.after} />
            </p>
          ) : null}
        </>
      ) : serial ? (
        <>
          {serial.before ? (
            <p className="whitespace-pre-line">
              <FormattedInlineText text={serial.before} />
            </p>
          ) : null}
          <div
            aria-label="Serial gambar figural"
            className="flex flex-wrap items-center gap-2 rounded-xl border border-[var(--border)] bg-[var(--surface)] p-3"
          >
            {serial.items.map((item, idx) => (
              <React.Fragment key={idx}>
                <DiagramCell content={item} size="sm" />
                {idx < serial.items.length - 1 ? (
                  <span
                    aria-hidden="true"
                    className="text-[var(--text-muted)] text-sm font-semibold"
                  >
                    →
                  </span>
                ) : null}
              </React.Fragment>
            ))}
          </div>
          {serial.after ? (
            <p className="whitespace-pre-line">
              <FormattedInlineText text={serial.after} />
            </p>
          ) : null}
        </>
      ) : analogy ? (
        <>
          {analogy.before ? (
            <p className="whitespace-pre-line">
              <FormattedInlineText text={analogy.before} />
            </p>
          ) : null}
          <div
            aria-label="Analogi gambar figural"
            className="flex flex-wrap items-center gap-2.5 rounded-xl border border-[var(--border)] bg-[var(--surface)] p-3"
          >
            <DiagramCell content={analogy.a} size="sm" />
            <span className="font-bold text-[var(--text-muted)]">:</span>
            <DiagramCell content={analogy.b} size="sm" />
            <span className="font-bold text-[var(--accent)] px-1">=</span>
            <DiagramCell content={analogy.c} size="sm" />
            <span className="font-bold text-[var(--text-muted)]">:</span>
            <DiagramCell content={analogy.d} size="sm" />
          </div>
          {analogy.after ? (
            <p className="whitespace-pre-line">
              <FormattedInlineText text={analogy.after} />
            </p>
          ) : null}
        </>
      ) : (
        <p className="whitespace-pre-line">
          <FormattedInlineText text={text} />
        </p>
      )}
    </div>
  );
}
