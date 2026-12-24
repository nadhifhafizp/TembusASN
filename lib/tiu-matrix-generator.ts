import type { PracticeQuestion } from "@/lib/queries/practice";
import type { OptionLabel } from "@/types/database";

const LABELS: OptionLabel[] = ["A", "B", "C", "D", "E"];
const SHAPES = ["c", "s", "t", "d", "h"] as const;
const ANGLES = [0, 45, 90, 135, 180, 225, 270, 315] as const;

export function randInt(min: number, max: number): number {
  return Math.floor(Math.random() * (max - min + 1)) + min;
}

export function pick<T>(arr: readonly T[]): T {
  return arr[randInt(0, arr.length - 1)];
}

export function shuffle<T>(arr: readonly T[]): T[] {
  const copy = [...arr];
  for (let i = copy.length - 1; i > 0; i -= 1) {
    const j = Math.floor(Math.random() * (i + 1));
    [copy[i], copy[j]] = [copy[j], copy[i]];
  }
  return copy;
}

export function makeTiuQuestion(
  qId: string,
  order: number,
  subTopic: string,
  questionText: string,
  explanation: string,
  correctText: string,
  wrongTexts: string[]
): PracticeQuestion {
  const uniqueWrong = Array.from(
    new Set(wrongTexts.filter((t) => t !== correctText))
  ).slice(0, 4);
  const combined = shuffle([
    { text: correctText, weight: 5 },
    ...uniqueWrong.map((text) => ({ text, weight: 0 })),
  ]);

  return {
    id: qId,
    exam_id: null,
    batch_year: 2026,
    category: "TIU",
    sub_topic: subTopic,
    question_text: questionText,
    image_url: null,
    explanation,
    order_number: order,
    created_at: new Date().toISOString(),
    options: combined.map((item, idx) => ({
      id: `${qId}-${LABELS[idx]}`,
      question_id: qId,
      label: LABELS[idx],
      option_text: item.text,
      image_url: null,
      score_weight: item.weight,
    })),
    bookmarkReason: null,
  };
}

function randomBits(minOnes = 3, maxOnes = 5): number[] {
  const count = randInt(minOnes, maxOnes);
  const idxs = shuffle([0, 1, 2, 3, 4, 5, 6, 7, 8]).slice(0, count);
  const bits = Array(9).fill(0);
  for (const i of idxs) bits[i] = 1;
  return bits;
}

function bitsToToken(bits: number[]): string {
  return `{grid:${bits.join("")}}`;
}

function xorBits(a: number[], b: number[]): number[] {
  return a.map((v, i) => (v ^ b[i]) as number);
}

function orBits(a: number[], b: number[]): number[] {
  return a.map((v, i) => (v | b[i]) as number);
}

function rotateGrid90CW(bits: number[]): number[] {
  const out = Array(9).fill(0);
  for (let r = 0; r < 3; r += 1) {
    for (let c = 0; c < 3; c += 1) {
      out[c * 3 + (2 - r)] = bits[r * 3 + c];
    }
  }
  return out;
}

function invertGrid(bits: number[]): number[] {
  return bits.map((v) => (v === 1 ? 0 : 1));
}

function flipBit(bits: number[], idx: number): number[] {
  const copy = [...bits];
  copy[idx] = copy[idx] === 1 ? 0 : 1;
  return copy;
}

function cellToken(
  shape: (typeof SHAPES)[number],
  fill: number,
  angleIdx: number,
  dots: number
): string {
  const ang = ANGLES[((angleIdx % 8) + 8) % 8];
  return `{cell:${shape}-${((fill % 3) + 3) % 3}-${ang}-${dots}}`;
}

/**
 * 1) Raven's APM 3x3 Binary Grid Superposition (XOR baris / XOR kolom / Rotasi+XOR)
 */
export function genMatrixRavenXor(
  qId: string,
  order: number
): PracticeQuestion {
  const mode = pick(["xorRow", "xorCol", "rotXor"] as const);
  const grid: number[][][] = [
    [[], [], []],
    [[], [], []],
    [[], [], []],
  ];

  if (mode === "xorRow") {
    for (let r = 0; r < 3; r += 1) {
      grid[r][0] = randomBits(3, 5);
      grid[r][1] = randomBits(3, 5);
      grid[r][2] = xorBits(grid[r][0], grid[r][1]);
    }
  } else if (mode === "xorCol") {
    for (let c = 0; c < 3; c += 1) {
      grid[0][c] = randomBits(3, 5);
      grid[1][c] = randomBits(3, 5);
      grid[2][c] = xorBits(grid[0][c], grid[1][c]);
    }
  } else {
    for (let r = 0; r < 3; r += 1) {
      grid[r][0] = randomBits(3, 4);
      grid[r][1] = rotateGrid90CW(grid[r][0]);
      grid[r][2] = xorBits(grid[r][0], grid[r][1]);
    }
  }

  const ansBits = grid[2][2];
  const ans = bitsToToken(ansBits);
  const unionTrap =
    mode === "xorCol"
      ? orBits(grid[0][2], grid[1][2])
      : orBits(grid[2][0], grid[2][1]);
  const wrongs = [
    bitsToToken(unionTrap),
    bitsToToken(rotateGrid90CW(ansBits)),
    bitsToToken(flipBit(ansBits, randInt(0, 4))),
    bitsToToken(flipBit(ansBits, randInt(5, 8))),
    bitsToToken(invertGrid(ansBits)),
  ];

  const ruleText =
    mode === "xorRow"
      ? "Aturan superposisi XOR per baris: gabungkan kotak kolom 1 dan kolom 2; piksel yang muncul di KEDUANYA saling menghilangkan, sedangkan piksel yang hanya muncul di salah satu dipertahankan di kolom 3."
      : mode === "xorCol"
        ? "Aturan superposisi XOR per kolom (vertikal): gabungkan baris 1 dan baris 2 pada kolom yang sama; piksel yang bertumpuk saling menghapus, sisanya menjadi baris 3."
        : "Aturan ganda per baris: kolom 2 adalah rotasi 90° searah jarum jam dari kolom 1, lalu kolom 3 adalah hasil XOR (elemen bertumpuk saling menghapus) antara kolom 1 dan kolom 2.";

  const text = [
    "Perhatikan matriks Raven 3×3 berikut:",
    `Baris 1: [${bitsToToken(grid[0][0])}] [${bitsToToken(grid[0][1])}] [${bitsToToken(grid[0][2])}]`,
    `Baris 2: [${bitsToToken(grid[1][0])}] [${bitsToToken(grid[1][1])}] [${bitsToToken(grid[1][2])}]`,
    `Baris 3: [${bitsToToken(grid[2][0])}] [${bitsToToken(grid[2][1])}] [?]`,
    "Pola grid yang tepat untuk melengkapi sel (?) adalah...",
  ].join("\n");

  return makeTiuQuestion(
    qId,
    order,
    "Figural: Penalaran Matriks",
    text,
    ruleText,
    ans,
    wrongs
  );
}

/**
 * 2) Raven's APM 3x3 Multi-Attribute 4-Rule Matrix (Shape + Fill + 45°/90° Rot + Dots)
 * Setiap pengecoh benar di 3 aturan dan hanya meleset di 1 aturan.
 */
export function genMatrixCompound4Rule(
  qId: string,
  order: number
): PracticeQuestion {
  const sPick = shuffle(SHAPES).slice(0, 3);
  const startAngle = randInt(0, 7);
  const colRot = pick([1, 2, 3]); // +45°, +90°, +135° per kolom
  const rowRot = pick([1, 2, 3].filter((v) => v !== colRot));
  const dotCol1 = [randInt(1, 2), randInt(1, 2), randInt(1, 2)];
  const dotCol2 = [randInt(1, 2), randInt(1, 2), randInt(1, 2)];

  const build = (r: number, c: number) => {
    const sh = sPick[(r + c) % 3];
    const fill = (r + 2 * c) % 3;
    const angIdx = (startAngle + c * colRot + r * rowRot) % 8;
    const dots =
      c === 0 ? dotCol1[r] : c === 1 ? dotCol2[r] : dotCol1[r] + dotCol2[r];
    return { sh, fill, angIdx, dots, tok: cellToken(sh, fill, angIdx, dots) };
  };

  const rows = [0, 1, 2].map((r) => [0, 1, 2].map((c) => build(r, c)));
  const a = rows[2][2];

  const wrongs = [
    cellToken(a.sh, a.fill, a.angIdx + 1, a.dots),
    cellToken(a.sh, (a.fill + 1) % 3, a.angIdx, a.dots),
    cellToken(sPick[(2 + 2 + 1) % 3], a.fill, a.angIdx, a.dots),
    cellToken(a.sh, a.fill, a.angIdx, a.dots === 4 ? 3 : a.dots + 1),
    cellToken(a.sh, (a.fill + 2) % 3, a.angIdx - 1, a.dots),
  ];

  const text = [
    "Perhatikan matriks 3×3 empat-atribut berikut:",
    `Baris 1: [${rows[0][0].tok}] [${rows[0][1].tok}] [${rows[0][2].tok}]`,
    `Baris 2: [${rows[1][0].tok}] [${rows[1][1].tok}] [${rows[1][2].tok}]`,
    `Baris 3: [${rows[2][0].tok}] [${rows[2][1].tok}] [?]`,
    "Sel yang memenuhi seluruh pola bentuk, arsiran, arah jarum, dan titik sudut sekaligus adalah...",
  ].join("\n");

  return makeTiuQuestion(
    qId,
    order,
    "Figural: Penalaran Matriks",
    text,
    `Empat aturan berjalan serentak: (1) Bangun luar bergeser siklis per baris/kolom (setiap baris memuat 3 bangun berbeda); (2) Arsiran/bingkai ganda juga muncul tepat sekali per baris dengan arah geser berlawanan; (3) Jarum berputar +${colRot * 45}° ke kanan dan +${rowRot * 45}° ke bawah; (4) Jumlah titik sudut kolom 3 = titik kolom 1 + titik kolom 2 (${dotCol1[2]} + ${dotCol2[2]} = ${a.dots}).`,
    a.tok,
    wrongs
  );
}

/**
 * 3) Matriks 4x4 Ekstrem: 4x4 3-Way Parity XOR Grid ATAU 4x4 Multi-Atribut Compound
 */
export function genMatrix4x4Extreme(
  qId: string,
  order: number
): PracticeQuestion {
  const mode = pick(["xor4x4", "compound4x4"] as const);

  if (mode === "xor4x4") {
    const g: number[][][] = Array.from({ length: 4 }, () =>
      Array.from({ length: 4 }, () => [])
    );
    for (let r = 0; r < 4; r += 1) {
      g[r][0] = randomBits(2, 4);
      g[r][1] = randomBits(2, 4);
      g[r][2] = randomBits(2, 4);
      g[r][3] = xorBits(xorBits(g[r][0], g[r][1]), g[r][2]);
    }
    const ansBits = g[3][3];
    const ans = bitsToToken(ansBits);
    const wrongs = [
      bitsToToken(xorBits(g[3][0], g[3][2])),
      bitsToToken(orBits(orBits(g[3][0], g[3][1]), g[3][2])),
      bitsToToken(flipBit(ansBits, randInt(0, 4))),
      bitsToToken(flipBit(ansBits, randInt(5, 8))),
      bitsToToken(rotateGrid90CW(ansBits)),
    ];
    const text = [
      "Perhatikan matriks paritas 4×4 berikut:",
      ...g.map((row, rIdx) => {
        const line = row.map((b, cIdx) =>
          rIdx === 3 && cIdx === 3 ? "[?]" : `[${bitsToToken(b)}]`
        );
        return `Baris ${rIdx + 1}: ${line.join(" ")}`;
      }),
      "Pola grid yang tepat untuk mengisi sel (?) pada sudut kanan bawah adalah...",
    ].join("\n");

    return makeTiuQuestion(
      qId,
      order,
      "Figural: Penalaran Matriks",
      text,
      "Aturan paritas 3-arah (XOR) pada tiap baris: kolom 4 menampilkan piksel yang muncul dalam jumlah GANJIL (1 kali atau 3 kali) pada kolom 1, 2, dan 3; piksel yang muncul genap (0 atau 2 kali) saling meniadakan.",
      ans,
      wrongs
    );
  }

  const s4 = shuffle(SHAPES).slice(0, 4);
  const startA = randInt(0, 7);
  const colStep = pick([1, 3]); // +45° atau +135°
  const rowStep = 2; // +90° per baris
  const build = (r: number, c: number) => {
    const sh = s4[(r + c) % 4];
    const fill = (r + c) % 3;
    const angIdx = (startA + c * colStep + r * rowStep) % 8;
    const dots = ((r * 2 + c) % 4) + 1;
    return { sh, fill, angIdx, dots, tok: cellToken(sh, fill, angIdx, dots) };
  };
  const grid = [0, 1, 2, 3].map((r) => [0, 1, 2, 3].map((c) => build(r, c)));
  const a = grid[3][3];
  const wrongs = [
    cellToken(a.sh, a.fill, a.angIdx + 1, a.dots),
    cellToken(a.sh, (a.fill + 1) % 3, a.angIdx, a.dots),
    cellToken(s4[(3 + 3 + 1) % 4], a.fill, a.angIdx, a.dots),
    cellToken(a.sh, a.fill, a.angIdx, (a.dots % 4) + 1),
    cellToken(a.sh, a.fill, a.angIdx + 2, a.dots),
  ];

  const text = [
    "Perhatikan matriks figural 4×4 empat-aturan berikut:",
    ...grid.map((row, rIdx) => {
      const cells = row.map((item, cIdx) =>
        rIdx === 3 && cIdx === 3 ? "[?]" : `[${item.tok}]`
      );
      return `Baris ${rIdx + 1}: ${cells.join(" ")}`;
    }),
    "Sel yang paling tepat menggantikan tanda tanya (?) adalah...",
  ].join("\n");

  return makeTiuQuestion(
    qId,
    order,
    "Figural: Penalaran Matriks",
    text,
    `Matriks 4×4 menggabungkan 4 aturan: (1) 4 bangun luar membentuk bujur sangkar Latin 4×4; (2) Arsiran bergeser siklis 3 tahap per langkah kanan/bawah; (3) Jarum berputar +${colStep * 45}° ke kanan dan +90° ke bawah; (4) Jumlah titik sudut bertambah +1 ke kanan (siklis 1-2-3-4) dan +2 ke bawah.`,
    a.tok,
    wrongs
  );
}

/**
 * 4) Matriks 4x4 Numerik Non-Linear: (c1 * c2) - c3 = c4 atau c1^2 + c2 - c3 = c4
 */
export function genMatrix4x4Numeric(
  qId: string,
  order: number
): PracticeQuestion {
  const mode = pick(["mulSub4", "sqAddSub4"] as const);
  const rows: [number, number, number, number][] = [];
  const isMulSub = mode === "mulSub4";
  for (let r = 0; r < 4; r += 1) {
    const c1 = randInt(3, isMulSub ? 9 : 8);
    const c2 = randInt(isMulSub ? 3 : 5, isMulSub ? 8 : 16);
    const c3 = randInt(isMulSub ? 4 : 3, isMulSub ? 15 : 12);
    const c4 = isMulSub ? c1 * c2 - c3 : c1 * c1 + c2 - c3;
    rows.push([c1, c2, c3, c4]);
  }
  const last = rows[3];
  const ans = last[3];
  const text = [
    "Perhatikan matriks bilangan 4×4 berikut:",
    ...rows.map((row, idx) =>
      idx === 3
        ? `Baris 4: [${row[0]}] [${row[1]}] [${row[2]}] [?]`
        : `Baris ${idx + 1}: [${row[0]}] [${row[1]}] [${row[2]}] [${row[3]}]`
    ),
    "Bilangan yang tepat untuk menggantikan tanda tanya (?) adalah...",
  ].join("\n");

  const explanation = isMulSub
    ? `Aturan tiap baris: kolom 4 = (kolom 1 × kolom 2) - kolom 3. Cek baris 4: (${last[0]} × ${last[1]}) - ${last[2]} = ${last[0] * last[1]} - ${last[2]} = ${ans}.`
    : `Aturan tiap baris: kolom 4 = (kolom 1)² + kolom 2 - kolom 3. Cek baris 4: ${last[0]}² + ${last[1]} - ${last[2]} = ${last[0] * last[0]} + ${last[1]} - ${last[2]} = ${ans}.`;

  const trap = isMulSub
    ? last[0] * last[1] + last[2]
    : last[0] * last[0] - last[1] + last[2];

  return makeTiuQuestion(
    qId,
    order,
    "Figural: Penalaran Matriks",
    text,
    explanation,
    String(ans),
    [ans - 5, ans - 2, ans + 2, ans + 4, trap].map(String)
  );
}

/**
 * 5) Figural Serial HOTS: Rotasi Dipercepat (+45°, +90°, +135°, +180°) + Bentuk + Arsiran + Titik
 */
export function genFiguralSerialVisual(
  qId: string,
  order: number
): PracticeQuestion {
  const sPick = shuffle(SHAPES).slice(0, 3);
  const startA = randInt(0, 7);
  const startFill = randInt(0, 2);
  // Posisi sudut kumulatif: 0, +1 (45°), +3 (+90°), +6 (+135°), +10 (+180°)
  const offsets = [0, 1, 3, 6, 10];
  const dotSeq = [1, 3, 2, 4, 3]; // +2, -1, +2, -1

  const frames = offsets.map((off, i) => ({
    sh: sPick[i % 3],
    fill: (startFill + i) % 3,
    angIdx: (startA + off) % 8,
    dots: dotSeq[i],
    tok: cellToken(sPick[i % 3], (startFill + i) % 3, startA + off, dotSeq[i]),
  }));
  const ans = frames[4];

  const text = [
    "Perhatikan serial gambar 4-aturan berikut:",
    `Serial: [${frames[0].tok}] [${frames[1].tok}] [${frames[2].tok}] [${frames[3].tok}] [?]`,
    "Gambar yang tepat untuk melanjutkan pola pada kotak terakhir (?) adalah...",
  ].join("\n");

  return makeTiuQuestion(
    qId,
    order,
    "Figural: Serial",
    text,
    "Ada 4 pola serentak: (1) Jarum berputar dipercepat: +45°, +90°, +135°, lalu +180° searah jarum jam; (2) Bangun luar berulang siklis 3 bentuk; (3) Arsiran bergeser 1 tahap tiap langkah; (4) Titik sudut mengikuti pola bergantian +2, -1, +2, -1 (1 → 3 → 2 → 4 → 3).",
    ans.tok,
    [
      cellToken(ans.sh, ans.fill, ans.angIdx - 1, ans.dots), // jebakan +135° konstan
      cellToken(ans.sh, (ans.fill + 1) % 3, ans.angIdx, ans.dots),
      cellToken(sPick[0], ans.fill, ans.angIdx, ans.dots),
      cellToken(ans.sh, ans.fill, ans.angIdx, 1),
    ]
  );
}

/**
 * 6) Figural Serial Dual-Track Perimeter (2 elemen bergerak berlawanan arah di grid 3x3)
 */
export function genFiguralRotation(
  qId: string,
  order: number
): PracticeQuestion {
  const perimeter = [0, 1, 2, 5, 8, 7, 6, 3]; // 8 sel keliling searah jarum jam
  const startA = randInt(0, 7);
  const startB = (startA + pick([2, 3, 5])) % 8;

  const makeFrame = (step: number) => {
    const bits = Array(9).fill(0);
    const posA = perimeter[(startA + step * 2) % 8]; // +2 searah jarum jam
    const posB = perimeter[(((startB - step) % 8) + 8) % 8]; // -1 berlawanan arah
    if (posA === posB) {
      bits[posA] = 2; // bertumpuk -> lingkaran kosong
    } else {
      bits[posA] = 1; // persegi hitam
      bits[posB] = 3; // tanda silang X
    }
    return bitsToToken(bits);
  };

  const f = [0, 1, 2, 3, 4].map(makeFrame);

  const wrongShift = (dA: number, dB: number) => {
    const b = Array(9).fill(0);
    const pA = perimeter[(((startA + 8 + dA) % 8) + 8) % 8];
    const pB = perimeter[(((startB - 4 + dB) % 8) + 8) % 8];
    if (pA === pB) b[pA] = 2;
    else {
      b[pA] = 1;
      b[pB] = 3;
    }
    return bitsToToken(b);
  };

  const text = [
    "Perhatikan serial pergerakan dua elemen pada grid 3×3 berikut (bila kotak hitam dan tanda silang bertemu di sel yang sama, keduanya melebur menjadi lingkaran kosong):",
    `Serial: [${f[0]}] [${f[1]}] [${f[2]}] [${f[3]}] [?]`,
    "Posisi yang tepat pada bingkai ke-5 (?) adalah...",
  ].join("\n");

  return makeTiuQuestion(
    qId,
    order,
    "Figural: Serial",
    text,
    "Kotak hitam melompat +2 sel keliling searah jarum jam tiap langkah (sehingga langkah ke-5 kembali ke posisi awal), sedangkan tanda silang (×) bergeser 1 sel keliling berlawanan arah jarum jam tiap langkah.",
    f[4],
    [
      wrongShift(1, 0),
      wrongShift(0, 1),
      wrongShift(0, -1),
      wrongShift(-1, 1),
      wrongShift(2, 0),
    ]
  );
}

/**
 * 7) Figural Analogi HOTS: Rotasi 90° + Inversi Piksel Grid 3x3 ATAU 3-Atribut Transformasi
 */
export function genFiguralAnalogyVisual(
  qId: string,
  order: number
): PracticeQuestion {
  const mode = pick(["gridRotInvert", "compound3Op"] as const);

  if (mode === "gridRotInvert") {
    const a = randomBits(3, 4);
    const b = invertGrid(rotateGrid90CW(a));
    const c = randomBits(3, 4);
    const d = invertGrid(rotateGrid90CW(c));

    const text = [
      "Perhatikan analogi transformasi grid 3×3 berikut:",
      `Analogi: [${bitsToToken(a)}] : [${bitsToToken(b)}] = [${bitsToToken(c)}] : [?]`,
      "Grid yang paling tepat menggantikan tanda tanya (?) adalah...",
    ].join("\n");

    return makeTiuQuestion(
      qId,
      order,
      "Figural: Analogi Gambar",
      text,
      "Transformasi dari gambar 1 ke gambar 2 terdiri dari DUA operasi serentak: rotasi 90° searah jarum jam, kemudian inversi warna (sel hitam menjadi kosong dan sel kosong menjadi hitam). Terapkan kedua operasi tersebut pada gambar ke-3.",
      bitsToToken(d),
      [
        bitsToToken(rotateGrid90CW(c)),
        bitsToToken(invertGrid(c)),
        bitsToToken(invertGrid(rotateGrid90CW(rotateGrid90CW(rotateGrid90CW(c))))),
        bitsToToken(flipBit(d, randInt(0, 8))),
      ]
    );
  }

  const [s1, s2] = shuffle(SHAPES).slice(0, 2);
  const aRot = randInt(0, 7);
  const cRot = (aRot + pick([1, 3, 5])) % 8;
  const aFill = randInt(0, 2);
  const cFill = (aFill + 1) % 3;
  const aDots = randInt(1, 3);
  const cDots = aDots === 1 ? 2 : aDots === 2 ? 4 : 1;

  const transform = (
    sh: (typeof SHAPES)[number],
    fill: number,
    rot: number,
    dots: number
  ) => cellToken(sh, (fill + 1) % 3, rot + 3, 5 - dots);

  const tokA = cellToken(s1, aFill, aRot, aDots);
  const tokB = transform(s1, aFill, aRot, aDots);
  const tokC = cellToken(s2, cFill, cRot, cDots);
  const tokD = transform(s2, cFill, cRot, cDots);

  const text = [
    "Perhatikan analogi figural majemuk berikut:",
    `Analogi: [${tokA}] : [${tokB}] = [${tokC}] : [?]`,
    "Gambar yang tepat untuk melengkapi pasangan analogi tersebut adalah...",
  ].join("\n");

  return makeTiuQuestion(
    qId,
    order,
    "Figural: Analogi Gambar",
    text,
    `Transformasi gambar 1 → 2 menerapkan 3 perubahan sekaligus: (1) jarum berputar +135° searah jarum jam; (2) mode arsiran bergeser +1 tahap; (3) jumlah titik sudut dibalik menjadi komplemen 5 (5 - n, sehingga ${cDots} → ${5 - cDots}).`,
    tokD,
    [
      cellToken(s2, (cFill + 1) % 3, cRot + 2, 5 - cDots),
      cellToken(s2, cFill, cRot + 3, 5 - cDots),
      cellToken(s2, (cFill + 1) % 3, cRot + 3, cDots),
      cellToken(s2, (cFill + 2) % 3, cRot + 3, 5 - cDots),
    ]
  );
}
