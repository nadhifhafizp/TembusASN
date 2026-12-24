import * as React from "react";

function regularPolygonPoints(
  sides: number,
  cx = 12,
  cy = 12,
  r = 9
): string {
  const pts: string[] = [];
  for (let i = 0; i < sides; i += 1) {
    const angle = -Math.PI / 2 + (i * 2 * Math.PI) / sides;
    const x = cx + r * Math.cos(angle);
    const y = cy + r * Math.sin(angle);
    pts.push(`${x.toFixed(1)},${y.toFixed(1)}`);
  }
  return pts.join(" ");
}

function renderDotGroup(count: number, sizeCls: string) {
  const layouts: Record<number, [number, number][]> = {
    1: [[12, 12]],
    2: [
      [8, 12],
      [16, 12],
    ],
    3: [
      [12, 6.5],
      [7, 16.5],
      [17, 16.5],
    ],
    4: [
      [7.5, 7.5],
      [16.5, 7.5],
      [7.5, 16.5],
      [16.5, 16.5],
    ],
    5: [
      [6.5, 6.5],
      [17.5, 6.5],
      [12, 12],
      [6.5, 17.5],
      [17.5, 17.5],
    ],
  };
  const coords = layouts[count] ?? layouts[1];
  return (
    <svg viewBox="0 0 24 24" className={sizeCls} aria-label={`${count} titik`}>
      {coords.map(([cx, cy], i) => (
        <circle key={i} cx={cx} cy={cy} r="2.3" fill="currentColor" />
      ))}
    </svg>
  );
}

function renderMiniGrid3x3(bits: string, size: "sm" | "lg") {
  const cls =
    size === "lg"
      ? "inline-block h-12 w-12 shrink-0 align-middle"
      : "inline-block h-9 w-9 shrink-0 align-middle";
  return (
    <svg
      viewBox="0 0 30 30"
      className={cls}
      aria-label="pola grid 3 kali 3"
    >
      <rect
        x="1.5"
        y="1.5"
        width="27"
        height="27"
        rx="2"
        fill="none"
        stroke="currentColor"
        strokeWidth="1.2"
        opacity="0.45"
      />
      <line x1="10.5" y1="1.5" x2="10.5" y2="28.5" stroke="currentColor" strokeWidth="0.7" opacity="0.28" />
      <line x1="19.5" y1="1.5" x2="19.5" y2="28.5" stroke="currentColor" strokeWidth="0.7" opacity="0.28" />
      <line x1="1.5" y1="10.5" x2="28.5" y2="10.5" stroke="currentColor" strokeWidth="0.7" opacity="0.28" />
      <line x1="1.5" y1="19.5" x2="28.5" y2="19.5" stroke="currentColor" strokeWidth="0.7" opacity="0.28" />
      {bits.split("").map((ch, idx) => {
        const r = Math.floor(idx / 3);
        const c = idx % 3;
        const x = 3 + c * 9;
        const y = 3 + r * 9;
        const cx = x + 3;
        const cy = y + 3;
        if (ch === "1") {
          return (
            <rect
              key={idx}
              x={x + 0.5}
              y={y + 0.5}
              width="5"
              height="5"
              rx="1"
              fill="currentColor"
            />
          );
        }
        if (ch === "2") {
          return (
            <circle
              key={idx}
              cx={cx}
              cy={cy}
              r="2.4"
              fill="none"
              stroke="currentColor"
              strokeWidth="1.4"
            />
          );
        }
        if (ch === "3") {
          return (
            <g key={idx} stroke="currentColor" strokeWidth="1.4" strokeLinecap="round">
              <line x1={x + 1} y1={y + 1} x2={x + 5} y2={y + 5} />
              <line x1={x + 5} y1={y + 1} x2={x + 1} y2={y + 5} />
            </g>
          );
        }
        return null;
      })}
    </svg>
  );
}

function renderCompoundCell(
  shape: string,
  fillMode: number,
  rot: number,
  dots: number,
  size: "sm" | "lg"
) {
  const cls =
    size === "lg"
      ? "inline-block h-12 w-12 shrink-0 align-middle"
      : "inline-block h-9 w-9 shrink-0 align-middle";

  const allDotCoords: readonly [number, number][] = [
    [6.5, 6.5],
    [33.5, 6.5],
    [33.5, 33.5],
    [6.5, 33.5],
  ];
  const dotCoords = allDotCoords.slice(0, dots);

  const renderShape = (isInner = false) => {
    const r = isInner ? 6.5 : 10.5;
    const sw = isInner ? "1.3" : "1.9";
    if (shape === "c") {
      return <circle cx="20" cy="20" r={r} fill="none" stroke="currentColor" strokeWidth={sw} />;
    }
    if (shape === "s") {
      return (
        <rect
          x={20 - r}
          y={20 - r}
          width={r * 2}
          height={r * 2}
          rx="1.2"
          fill="none"
          stroke="currentColor"
          strokeWidth={sw}
        />
      );
    }
    const sides = shape === "t" ? 3 : shape === "d" ? 4 : 6;
    return (
      <polygon
        points={regularPolygonPoints(sides, 20, 20, r + 1)}
        fill="none"
        stroke="currentColor"
        strokeWidth={sw}
        strokeLinejoin="round"
      />
    );
  };

  return (
    <svg viewBox="0 0 40 40" className={cls} aria-label="sel figural majemuk">
      {renderShape(false)}
      {fillMode === 1 ? (
        <path d="M 10 20 A 10 10 0 0 1 30 20 Z" fill="currentColor" opacity="0.28" />
      ) : null}
      {fillMode === 2 ? renderShape(true) : null}
      <g transform={`rotate(${rot} 20 20)`}>
        <line
          x1="20"
          y1="20"
          x2="20"
          y2="4.5"
          stroke="currentColor"
          strokeWidth="2.1"
          strokeLinecap="round"
        />
        <polygon points="20,2 23.2,7.5 16.8,7.5" fill="currentColor" />
      </g>
      <circle cx="20" cy="20" r="2" fill="currentColor" />
      {dotCoords.map(([cx, cy], i) => (
        <circle key={i} cx={cx} cy={cy} r="2.2" fill="currentColor" />
      ))}
    </svg>
  );
}

/**
 * Merender token figural CAT BKN (`{poly3}`, `{cir-in-sq}`, `{half-r}`, `{dot3}`,
 * `{grid:101010101}`, `{cell:h-1-135-3}`, dll.)
 * atau simbol Unicode tunggal (`▲ ▶ ▼ ◀ ■ □ ● ○ ◆ ↑ → ↓ ←`) sebagai vektor SVG monokrom.
 */
export function FiguralSvg({
  token,
  size = "sm",
}: {
  token: string;
  size?: "sm" | "lg";
}) {
  const gridMatch = token.match(/^grid:([0-3]{9})$/);
  if (gridMatch) {
    return renderMiniGrid3x3(gridMatch[1], size);
  }

  const cellMatch = token.match(
    /^cell:([cstdh])-([0-2])-(0|45|90|135|180|225|270|315)-([0-4])$/
  );
  if (cellMatch) {
    return renderCompoundCell(
      cellMatch[1],
      Number(cellMatch[2]),
      Number(cellMatch[3]),
      Number(cellMatch[4]),
      size
    );
  }

  const cls =
    size === "lg"
      ? "inline-block h-7 w-7 shrink-0 align-middle"
      : "inline-block h-4 w-4 shrink-0 align-[-0.2em]";

  // Poligon reguler 3..8 sisi (penuh / kosong)
  const polyMatch = token.match(/^poly([3-8])(-empty)?$/);
  if (polyMatch) {
    const sides = Number(polyMatch[1]);
    const isEmpty = Boolean(polyMatch[2]);
    return (
      <svg viewBox="0 0 24 24" className={cls} aria-label={`segi ${sides}`}>
        <polygon
          points={regularPolygonPoints(sides)}
          fill={isEmpty ? "none" : "currentColor"}
          stroke="currentColor"
          strokeWidth={isEmpty ? "2.1" : "1"}
          strokeLinejoin="round"
        />
      </svg>
    );
  }

  // Titik 1..5
  const dotMatch = token.match(/^dot([1-5])$/);
  if (dotMatch) {
    return renderDotGroup(Number(dotMatch[1]), cls);
  }

  // Bangun bersarang (untuk Analogi Gambar CAT BKN)
  switch (token) {
    case "tri-in-cir":
      return (
        <svg viewBox="0 0 24 24" className={cls} aria-label="segitiga di dalam lingkaran">
          <circle cx="12" cy="12" r="9.5" fill="none" stroke="currentColor" strokeWidth="1.9" />
          <polygon points="12,6 17.5,16 6.5,16" fill="currentColor" />
        </svg>
      );
    case "cir-in-tri":
      return (
        <svg viewBox="0 0 24 24" className={cls} aria-label="lingkaran di dalam segitiga">
          <polygon points="12,2.5 22,20.5 2,20.5" fill="none" stroke="currentColor" strokeWidth="1.9" strokeLinejoin="round" />
          <circle cx="12" cy="14.5" r="4" fill="currentColor" />
        </svg>
      );
    case "sq-in-cir":
      return (
        <svg viewBox="0 0 24 24" className={cls} aria-label="persegi di dalam lingkaran">
          <circle cx="12" cy="12" r="9.5" fill="none" stroke="currentColor" strokeWidth="1.9" />
          <rect x="7.5" y="7.5" width="9" height="9" fill="currentColor" />
        </svg>
      );
    case "cir-in-sq":
      return (
        <svg viewBox="0 0 24 24" className={cls} aria-label="lingkaran di dalam persegi">
          <rect x="3" y="3" width="18" height="18" rx="1" fill="none" stroke="currentColor" strokeWidth="1.9" />
          <circle cx="12" cy="12" r="5" fill="currentColor" />
        </svg>
      );
    case "dia-in-sq":
      return (
        <svg viewBox="0 0 24 24" className={cls} aria-label="belah ketupat di dalam persegi">
          <rect x="3" y="3" width="18" height="18" fill="none" stroke="currentColor" strokeWidth="1.9" />
          <polygon points="12,6 18,12 12,18 6,12" fill="currentColor" />
        </svg>
      );
    case "sq-in-dia":
      return (
        <svg viewBox="0 0 24 24" className={cls} aria-label="persegi di dalam belah ketupat">
          <polygon points="12,2 22,12 12,22 2,12" fill="none" stroke="currentColor" strokeWidth="1.9" />
          <rect x="8.5" y="8.5" width="7" height="7" fill="currentColor" />
        </svg>
      );
    case "half-t":
    case "half-r":
    case "half-b":
    case "half-l": {
      const rot =
        token === "half-t"
          ? 0
          : token === "half-r"
            ? 90
            : token === "half-b"
              ? 180
              : 270;
      return (
        <svg viewBox="0 0 24 24" className={cls} aria-label="lingkaran setengah arsir">
          <g transform={`rotate(${rot} 12 12)`}>
            <circle cx="12" cy="12" r="9" fill="none" stroke="currentColor" strokeWidth="2" />
            <path d="M 3 12 A 9 9 0 0 1 21 12 Z" fill="currentColor" />
          </g>
        </svg>
      );
    }
    case "▲":
      return (
        <svg viewBox="0 0 24 24" className={cls} aria-label="segitiga atas">
          <polygon points="12,3 21,20 3,20" fill="currentColor" />
        </svg>
      );
    case "▼":
      return (
        <svg viewBox="0 0 24 24" className={cls} aria-label="segitiga bawah">
          <polygon points="3,4 21,4 12,21" fill="currentColor" />
        </svg>
      );
    case "▶":
      return (
        <svg viewBox="0 0 24 24" className={cls} aria-label="segitiga kanan">
          <polygon points="4,3 21,12 4,21" fill="currentColor" />
        </svg>
      );
    case "◀":
      return (
        <svg viewBox="0 0 24 24" className={cls} aria-label="segitiga kiri">
          <polygon points="20,3 3,12 20,21" fill="currentColor" />
        </svg>
      );
    case "■":
      return (
        <svg viewBox="0 0 24 24" className={cls} aria-label="persegi penuh">
          <rect x="4" y="4" width="16" height="16" rx="1.5" fill="currentColor" />
        </svg>
      );
    case "□":
      return (
        <svg viewBox="0 0 24 24" className={cls} aria-label="persegi kosong">
          <rect x="4" y="4" width="16" height="16" rx="1.5" fill="none" stroke="currentColor" strokeWidth="2.2" />
        </svg>
      );
    case "●":
      return (
        <svg viewBox="0 0 24 24" className={cls} aria-label="lingkaran penuh">
          <circle cx="12" cy="12" r="8.5" fill="currentColor" />
        </svg>
      );
    case "○":
      return (
        <svg viewBox="0 0 24 24" className={cls} aria-label="lingkaran kosong">
          <circle cx="12" cy="12" r="8" fill="none" stroke="currentColor" strokeWidth="2.2" />
        </svg>
      );
    case "◆":
      return (
        <svg viewBox="0 0 24 24" className={cls} aria-label="belah ketupat">
          <polygon points="12,2 22,12 12,22 2,12" fill="currentColor" />
        </svg>
      );
    case "◇":
      return (
        <svg viewBox="0 0 24 24" className={cls} aria-label="belah ketupat kosong">
          <polygon points="12,3 21,12 12,21 3,12" fill="none" stroke="currentColor" strokeWidth="2.2" />
        </svg>
      );
    case "↑":
    case "→":
    case "↓":
    case "←": {
      const rot =
        token === "↑" ? 0 : token === "→" ? 90 : token === "↓" ? 180 : 270;
      return (
        <svg viewBox="0 0 24 24" className={cls} aria-label="panah">
          <g transform={`rotate(${rot} 12 12)`}>
            <path
              d="M12 19V5m0 0-6 6m6-6 6 6"
              fill="none"
              stroke="currentColor"
              strokeWidth="2.4"
              strokeLinecap="round"
              strokeLinejoin="round"
            />
          </g>
        </svg>
      );
    }
    default:
      return <>{token}</>;
  }
}
