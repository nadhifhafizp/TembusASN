import type { PracticeQuestion } from "@/lib/queries/practice";
import {
  genFiguralAnalogyVisual,
  genFiguralRotation,
  genFiguralSerialVisual,
  genMatrix4x4Extreme,
  genMatrix4x4Numeric,
  genMatrixCompound4Rule,
  genMatrixRavenXor,
  makeTiuQuestion,
  pick,
  randInt,
  shuffle,
} from "@/lib/tiu-matrix-generator";

function genInverseProportion(qId: string, order: number): PracticeQuestion {
  // HOTS Proyek Terhenti: P pekerja, target H hari, sudah kerja d hari, terhenti s hari -> berapa TAMBAHAN pekerja?
  const scenarios: readonly [number, number, number, number][] = [
    [15, 20, 8, 2],
    [20, 30, 10, 4],
    [24, 28, 8, 4],
    [16, 24, 6, 6],
    [21, 30, 6, 3],
    [30, 24, 9, 5],
    [12, 30, 10, 5],
    [25, 22, 6, 6],
  ];

  const [p, h, d, s] = pick(scenarios);
  const sisaNormal = h - d;
  const sisaAktual = sisaNormal - s;
  const totalNeeded = (sisaNormal * p) / sisaAktual;
  const extra = totalNeeded - p;

  const distractors = [extra - 2, extra - 1, extra + 1, extra + 2, totalNeeded]
    .filter((v) => v > 0 && v !== extra)
    .map((v) => `${v} pekerja`);

  return makeTiuQuestion(
    qId,
    order,
    "Soal Cerita",
    `Suatu proyek pembangunan gedung ditargetkan selesai dalam ${h} hari oleh ${p} pekerja. Setelah bekerja selama ${d} hari, pekerjaan terpaksa dihentikan selama ${s} hari karena kendala logistik. Agar proyek tetap selesai tepat waktu sesuai rencana awal, berapa TAMBAHAN pekerja yang harus didatangkan?`,
    `Sisa hari normal = ${h} - ${d} = ${sisaNormal} hari (beban kerja = ${sisaNormal} × ${p} = ${sisaNormal * p} orang-hari). Sisa hari aktual = ${sisaNormal} - ${s} = ${sisaAktual} hari. Pekerja dibutuhkan = ${sisaNormal * p} ÷ ${sisaAktual} = ${totalNeeded} orang. Tambahan pekerja = ${totalNeeded} - ${p} = ${extra} pekerja.`,
    `${extra} pekerja`,
    distractors
  );
}

function genDiscountOrProfit(qId: string, order: number): PracticeQuestion {
  // HOTS Diskon Bertingkat Terbalik (cari harga awal sebelum diskon d1% + d2%)
  const pairs: readonly [number, number, number][] = [
    [500000, 20, 10],
    [400000, 20, 25],
    [600000, 25, 20],
    [800000, 15, 20],
    [500000, 30, 10],
    [750000, 20, 20],
    [1000000, 20, 15],
  ];
  const [orig, d1, d2] = pick(pairs);
  const paid = Math.round((orig * (100 - d1) * (100 - d2)) / 10000);
  const fmt = (n: number) => `Rp${n.toLocaleString("id-ID")}`;
  const naiveTrap = Math.round(paid / (1 - (d1 + d2) / 100));
  const wrongs = [
    naiveTrap,
    orig - 50000,
    orig + 50000,
    orig + 100000,
    orig - 100000,
  ]
    .filter((v) => v > paid && v !== orig)
    .map(fmt);

  return makeTiuQuestion(
    qId,
    order,
    "Soal Cerita",
    `Setelah memperoleh diskon bertingkat sebesar ${d1}% + ${d2}%, sebuah perangkat kerja dibayar seharga ${fmt(paid)}. Berapakah harga label awal perangkat tersebut sebelum dikenai kedua diskon?`,
    `Diskon bertingkat ${d1}% + ${d2}% bukan ${d1 + d2}%, melainkan faktor bayar = (1 - ${d1}/100) × (1 - ${d2}/100) = ${((100 - d1) * (100 - d2)) / 100}%. Harga awal = ${fmt(paid)} ÷ ${((100 - d1) * (100 - d2)) / 10000} = ${fmt(orig)}.`,
    fmt(orig),
    wrongs
  );
}

function genAlgebraicTrap(qId: string, order: number): PracticeQuestion {
  // HOTS Berhitung Aljabar: (a^3 - b^3) / (a^2 + ab + b^2) atau (a^2 - b^2)/(a - b) - (c^2 - d^2)/(c + d)
  const mode = pick(["cubic", "dualSq"] as const);
  if (mode === "cubic") {
    const a = randInt(37, 68);
    const b = randInt(14, a - 12);
    const k = randInt(7, 19);
    const ans = a - b + k;
    return makeTiuQuestion(
      qId,
      order,
      "Berhitung",
      `Tanpa menghitung pangkat satu per satu, tentukan hasil eksak dari:\n(${a}³ - ${b}³) ÷ (${a}² + ${a} × ${b} + ${b}²) + ${k}`,
      `Gunakan identitas selisih kubus: a³ - b³ = (a - b)(a² + ab + b²). Pecahan tersebut langsung menyederhana menjadi (${a} - ${b}) = ${a - b}. Ditambah ${k} menghasilkan ${a - b} + ${k} = ${ans}.`,
      String(ans),
      [ans - 4, ans - 2, ans + 2, ans + 4, a + b + k].map(String)
    );
  }

  const a = randInt(41, 79);
  const b = randInt(18, 36);
  const c = randInt(33, 59);
  const d = randInt(11, 27);
  const ans = a + b - (c - d);
  return makeTiuQuestion(
    qId,
    order,
    "Berhitung",
    `Hasil eksak dari [(${a}² - ${b}²) ÷ (${a} - ${b})] - [(${c}² - ${d}²) ÷ (${c} + ${d})] adalah...`,
    `Sederhanakan dengan selisih kuadrat: bagian pertama = (${a} + ${b}) = ${a + b}; bagian kedua = (${c} - ${d}) = ${c - d}. Selisihnya = ${a + b} - ${c - d} = ${ans}.`,
    String(ans),
    [ans - 6, ans - 2, ans + 2, ans + 4, a + b - (c + d)].map(String)
  );
}

function genRelativeSpeedMeeting(qId: string, order: number): PracticeQuestion {
  // HOTS Berpapasan dengan Waktu Berangkat Berbeda (Head-Start)
  const cases: readonly [number, number, number, number][] = [
    // [vA, vB, headMin, totalDist] -> sisaDist = totalDist - vA*(headMin/60) habis dibagi (vA+vB)/2
    [60, 40, 30, 230], // 30m -> 30km; sisa 200km; vGab 100 -> 2 jam -> 09.30
    [60, 50, 30, 250], // 30m -> 30km; sisa 220km; vGab 110 -> 2 jam -> 09.30
    [70, 50, 30, 215], // 30m -> 35km; sisa 180km; vGab 120 -> 1.5 jam -> 09.00
    [80, 40, 30, 280], // 30m -> 40km; sisa 240km; vGab 120 -> 2 jam -> 09.30
    [60, 60, 60, 240], // 60m -> 60km; sisa 180km; vGab 120 -> 1.5 jam -> 09.30
    [50, 70, 60, 290], // 60m -> 50km; sisa 240km; vGab 120 -> 2 jam -> 10.00
  ];
  const [vA, vB, headMin, dist] = pick(cases);
  const startH = 7;
  const headDist = (vA * headMin) / 60;
  const remDist = dist - headDist;
  const meetMinsAfterB = (remDist * 60) / (vA + vB);
  const totalMins = startH * 60 + headMin + meetMinsAfterB;

  const fmtClock = (mins: number) => {
    const hh = String(Math.floor(mins / 60)).padStart(2, "0");
    const mm = String(Math.round(mins % 60)).padStart(2, "0");
    return `Pukul ${hh}.${mm}`;
  };
  const bStartStr = fmtClock(startH * 60 + headMin).replace("Pukul ", "");
  const ans = fmtClock(totalMins);

  return makeTiuQuestion(
    qId,
    order,
    "Soal Cerita",
    `Kota X dan Kota Y berjarak ${dist} km. Mobil A berangkat dari Kota X menuju Kota Y pukul 07.00 dengan kecepatan rata-rata ${vA} km/jam. Mobil B berangkat dari Kota Y menuju Kota X pukul ${bStartStr} dengan kecepatan rata-rata ${vB} km/jam melalui jalur yang sama. Pada pukul berapa kedua mobil tersebut berpapasan?`,
    `Saat Mobil B berangkat pukul ${bStartStr} (${headMin} menit kemudian), Mobil A sudah menempuh ${vA} × (${headMin}/60) = ${headDist} km. Sisa jarak = ${dist} - ${headDist} = ${remDist} km. Waktu berpapasan setelah pukul ${bStartStr} = ${remDist} ÷ (${vA} + ${vB}) = ${meetMinsAfterB} menit. Jadi keduanya berpapasan pada ${ans}.`,
    ans,
    [totalMins - 30, totalMins - 15, totalMins + 15, totalMins + 30].map(
      fmtClock
    )
  );
}

function genNumberSeries(qId: string, order: number): PracticeQuestion {
  const mode = pick(["fibOffset", "cubicPoly", "mixed3Track"] as const);

  if (mode === "fibOffset") {
    const a0 = randInt(3, 7);
    const a1 = randInt(5, 11);
    const k = pick([1, 2, 3]);
    const seq = [a0, a1];
    for (let i = 2; i < 7; i += 1) {
      seq.push(seq[i - 1] + seq[i - 2] - k);
    }
    const ans = seq[6];
    return makeTiuQuestion(
      qId,
      order,
      "Deret Angka",
      `Tentukan suku berikutnya pada deret rekursif berikut: ${seq.slice(0, 6).join(", ")}, ...`,
      `Setiap suku mulai ke-3 mengikuti pola Fibonacci tergeser: U(n) = U(n-1) + U(n-2) - ${k}. Maka suku berikutnya = ${seq[5]} + ${seq[4]} - ${k} = ${ans}.`,
      String(ans),
      [ans - 3, ans - 1, ans + 1, ans + k, seq[5] + seq[4]].map(String)
    );
  }

  if (mode === "cubicPoly") {
    const shift = pick([-3, -2, 2, 3, 5]);
    const startN = pick([1, 2]);
    const seq = [0, 1, 2, 3, 4].map((i) => {
      const n = startN + i;
      return n * n * n - n * n + shift;
    });
    const nextN = startN + 5;
    const ans = nextN * nextN * nextN - nextN * nextN + shift;
    return makeTiuQuestion(
      qId,
      order,
      "Deret Angka",
      `Tentukan bilangan selanjutnya pada deret tingkat tinggi berikut: ${seq.join(", ")}, ...`,
      `Pola mengikuti n³ - n² ${shift >= 0 ? `+ ${shift}` : `- ${Math.abs(shift)}`} (selisih tingkat tiga konstan +6). Untuk n = ${nextN}: ${nextN}³ - ${nextN}² ${shift >= 0 ? `+ ${shift}` : `- ${Math.abs(shift)}`} = ${nextN ** 3} - ${nextN ** 2} ${shift >= 0 ? `+ ${shift}` : `- ${Math.abs(shift)}`} = ${ans}.`,
      String(ans),
      [ans - 12, ans - 6, ans + 6, ans + 12, ans - 4].map(String)
    );
  }

  // 3-Track Campuran: Track 1 (×2), Track 2 (-d), Track 3 (n²)
  const g0 = pick([3, 4, 5]);
  const b0 = randInt(32, 48);
  const db = randInt(5, 8);
  const s0 = pick([2, 3]);
  const seq = [
    g0,
    b0,
    s0 * s0,
    g0 * 2,
    b0 - db,
    (s0 + 1) * (s0 + 1),
    g0 * 4,
    b0 - 2 * db,
  ];
  const ans = (s0 + 2) * (s0 + 2);
  return makeTiuQuestion(
    qId,
    order,
    "Deret Angka",
    `Tentukan angka ke-9 pada deret tiga jalur campuran berikut: ${seq.join(", ")}, ...`,
    `Terdapat 3 jalur terpisah: posisi 1,4,7 dikali 2 (${g0} → ${g0 * 2} → ${g0 * 4}); posisi 2,5,8 dikurangi ${db}; posisi 3,6,9 adalah bilangan kuadrat berurutan (${s0}² → ${s0 + 1}² → ${s0 + 2}² = ${ans}).`,
    String(ans),
    [ans - 5, ans - 2, ans + 3, g0 * 8, b0 - 3 * db].map(String)
  );
}

function genQuantitative3Data(qId: string, order: number): PracticeQuestion {
  // HOTS Perbandingan 3 Kuantitas dengan margin rapat (selisih 1-3)
  const base = randInt(16, 26);
  const pVal = base;
  const qVal = base + pick([-2, -1, 0, 1, 2]);
  const rVal = base + pick([-2, -1, 1, 2]);

  const pA = base + 9;
  const pB = 9;
  const qRoot = pick([4, 5, 6]);
  const qSq = qRoot * qRoot;
  const qOff = qVal - qRoot;
  const rPct = 25;
  const rBase = rVal * 4;

  const items = [
    { name: "P", val: pVal },
    { name: "Q", val: qVal },
    { name: "R", val: rVal },
  ].sort((a, b) => b.val - a.val || a.name.localeCompare(b.name));

  const sep1 = items[0].val === items[1].val ? " = " : " > ";
  const sep2 = items[1].val === items[2].val ? " = " : " > ";
  const correctRel = `${items[0].name}${sep1}${items[1].name}${sep2}${items[2].name}`;

  const candidates = [
    "P > Q > R",
    "P > R > Q",
    "Q > P > R",
    "Q > R > P",
    "R > P > Q",
    "R > Q > P",
    "P = Q > R",
    "P = R > Q",
    "Q = R > P",
    "R > P = Q",
    "Q > P = R",
    "P > Q = R",
  ];

  const qOffStr = qOff >= 0 ? `+ ${qOff}` : `- ${Math.abs(qOff)}`;
  return makeTiuQuestion(
    qId,
    order,
    "Perbandingan Kuantitatif",
    `Diketahui tiga kuantitas berikut:\nP = (${pA}² - ${pB}²) ÷ (${pA} + ${pB})\nQ = √${qSq} ${qOffStr}\nR = ${rPct}% dari ${rBase}\nHubungan yang tepat antara P, Q, dan R adalah...`,
    `Sederhanakan tiap kuantitas: P = ${pA} - ${pB} = ${pVal}; Q = ${qRoot} ${qOffStr} = ${qVal}; R = (${rPct}/100) × ${rBase} = ${rVal}. Urutan eksak: ${correctRel}.`,
    correctRel,
    candidates
  );
}

function genDataSufficiency(qId: string, order: number): PracticeQuestion {
  const opts = [
    "Pernyataan (1) SAJA cukup, tetapi pernyataan (2) SAJA tidak cukup.",
    "Pernyataan (2) SAJA cukup, tetapi pernyataan (1) SAJA tidak cukup.",
    "DUA pernyataan BERSAMA-SAMA cukup, tetapi SATU pernyataan SAJA tidak cukup.",
    "Pernyataan (1) SAJA cukup dan pernyataan (2) SAJA cukup.",
    "Pernyataan (1) dan pernyataan (2) tidak cukup untuk menjawab pertanyaan.",
  ];

  const variant = pick([
    "fractionCubeTrap",
    "quadraticTwoRoots",
    "negSquareTrap",
    "dependentSystem",
  ] as const);

  if (variant === "fractionCubeTrap") {
    return makeTiuQuestion(
      qId,
      order,
      "Perbandingan Kuantitatif",
      "Untuk bilangan real x, apakah x³ < x²? Putuskan kecukupan pernyataan berikut:\n(1) x < 1\n(2) x > 0",
      "Pernyataan (1) saja TIDAK cukup karena bila x = 0 maka x³ = x² (0 < 0 salah), sedangkan bila x = -2 maka -8 < 4 (benar). Pernyataan (2) saja TIDAK cukup karena bila x = 2 maka 8 < 4 (salah), sedangkan bila x = 1/2 maka 1/8 < 1/4 (benar). Bersama-sama (0 < x < 1), x³ selalu lebih kecil dari x². Jadi DUA pernyataan BERSAMA-SAMA cukup.",
      opts[2],
      opts.filter((_, idx) => idx !== 2)
    );
  }

  if (variant === "quadraticTwoRoots") {
    const r1 = pick([2, 3, 4]);
    const r2 = r1 + pick([3, 4]);
    const sum = r1 + r2;
    const prod = r1 * r2;
    return makeTiuQuestion(
      qId,
      order,
      "Perbandingan Kuantitatif",
      `Berapakah nilai tunggal bilangan real x? Putuskan kecukupan pernyataan berikut:\n(1) x² - ${sum}x + ${prod} = 0\n(2) x > 1`,
      `Dari (1): (x - ${r1})(x - ${r2}) = 0 sehingga x = ${r1} atau x = ${r2} (belum tunggal). Dari (2): x > 1 mencakup tak hingga nilai. Bahkan jika (1) dan (2) DIGABUNGKAN, kedua akar (${r1} dan ${r2}) sama-sama lebih besar dari 1 sehingga nilai x tetap belum tunggal. Jadi keduanya TIDAK cukup.`,
      opts[4],
      opts.filter((_, idx) => idx !== 4)
    );
  }

  if (variant === "negSquareTrap") {
    const k = pick([4, 5, 6, 7, 8]);
    return makeTiuQuestion(
      qId,
      order,
      "Perbandingan Kuantitatif",
      `Apakah bilangan real x lebih besar dari y? Putuskan kecukupan pernyataan berikut:\n(1) x² > y²\n(2) x = ${k} dan y < 0`,
      `Pernyataan (1) saja TIDAK cukup karena bisa saja x = -5 dan y = 2 (x² > y², tetapi x < y). Pernyataan (2) saja SUDAH CUKUP karena x = ${k} (positif) pasti lebih besar dari y yang negatif (y < 0). Jadi pernyataan (2) SAJA cukup.`,
      opts[1],
      opts.filter((_, idx) => idx !== 1)
    );
  }

  const m = pick([2, 3]);
  const c = pick([10, 12, 14, 16]);
  return makeTiuQuestion(
    qId,
    order,
    "Perbandingan Kuantitatif",
    `Berapakah nilai bilangan real a? Putuskan kecukupan pernyataan berikut:\n(1) a + 2b = ${c}\n(2) ${m}a + ${2 * m}b = ${m * c}`,
    `Perhatikan bahwa persamaan (2) hanyalah kelipatan ${m} kali dari persamaan (1), sehingga keduanya identik dan hanya membentuk 1 persamaan dengan 2 variabel. Oleh karena itu, pernyataan (1) dan (2) BERSAMA-SAMA pun TIDAK cukup untuk menentukan nilai a secara tunggal.`,
    opts[4],
    opts.filter((_, idx) => idx !== 4)
  );
}

function genAlgebraGeometry(qId: string, order: number): PracticeQuestion {
  // HOTS Persentase Perubahan Luas (jebakan penjumlahan p - q)
  const cases: readonly [number, number][] = [
    [20, 20],
    [30, 20],
    [40, 25],
    [20, 25],
    [50, 20],
    [10, 30],
  ];

  const [p, q] = pick(cases);
  const netPct = ((100 + p) * (100 - q)) / 100 - 100;
  const absNet = Math.abs(netPct);
  const ans = netPct > 0 ? `Naik ${absNet}%` : `Turun ${absNet}%`;
  const naive = p - q;
  const naiveStr =
    naive === 0
      ? "Tetap (tidak berubah)"
      : naive > 0
        ? `Naik ${naive}%`
        : `Turun ${Math.abs(naive)}%`;

  return makeTiuQuestion(
    qId,
    order,
    "Soal Cerita",
    `Jika panjang sebuah ruang kerja persegi panjang diperbesar ${p}% sedangkan lebarnya diperkecil ${q}%, bagaimana perubahan luas ruang tersebut dibandingkan luas awal?`,
    `Faktor luas baru = (1 + ${p}/100) × (1 - ${q}/100) = ${(100 + p) / 100} × ${(100 - q) / 100} = ${((100 + p) * (100 - q)) / 10000}. Perubahan bersih = ${netPct > 0 ? "+" : ""}${netPct}% (${ans}), bukan sekadar ${p}% - ${q}%.`,
    ans,
    [
      naiveStr,
      netPct > 0 ? `Turun ${absNet}%` : `Naik ${absNet}%`,
      `Naik ${absNet + 5}%`,
      `Turun ${absNet + 5}%`,
      "Tetap (tidak berubah)",
    ]
  );
}

function genStatistics(qId: string, order: number): PracticeQuestion {
  // HOTS Rata-Rata Gabungan -> Rasio Jumlah Anggota (Metode Jungkat-Jungkit / Alligasi)
  const pairs: readonly [number, number, number, string][] = [
    [72, 84, 76, "2 : 1"], // |84-76| : |76-72| = 8 : 4 = 2 : 1
    [68, 80, 77, "1 : 3"], // 3 : 9 = 1 : 3
    [70, 85, 79, "2 : 3"], // 6 : 9 = 2 : 3
    [65, 85, 73, "3 : 2"], // 12 : 8 = 3 : 2
    [74, 86, 78, "2 : 1"], // 8 : 4 = 2 : 1
    [60, 84, 78, "1 : 3"], // 6 : 18 = 1 : 3
  ];
  const [avgA, avgB, avgAll, ratio] = pick(pairs);
  const wrongs = ["1 : 2", "2 : 1", "1 : 3", "3 : 1", "2 : 3", "3 : 2", "3 : 4"];

  return makeTiuQuestion(
    qId,
    order,
    "Soal Cerita",
    `Rata-rata nilai simulasi SKD kelompok A adalah ${avgA}, sedangkan rata-rata kelompok B adalah ${avgB}. Jika rata-rata gabungan kedua kelompok adalah ${avgAll}, berapakah perbandingan jumlah peserta kelompok A terhadap kelompok B?`,
    `Gunakan keseimbangan deviasi rata-rata gabungan: nA × (${avgAll} - ${avgA}) = nB × (${avgB} - ${avgAll}) → nA × ${avgAll - avgA} = nB × ${avgB - avgAll}. Maka nA : nB = ${avgB - avgAll} : ${avgAll - avgA} = ${ratio}.`,
    ratio,
    wrongs
  );
}

type TiuGenFn = (qId: string, order: number) => PracticeQuestion;

const MATRIX_GENERATORS: TiuGenFn[] = [
  genMatrixRavenXor,
  genMatrixCompound4Rule,
  genMatrix4x4Extreme,
  genMatrix4x4Numeric,
];

const GENERATORS_BY_SUBTOPIC: Record<string, TiuGenFn[]> = {
  "penalaran matriks": MATRIX_GENERATORS,
  "figural: penalaran matriks": MATRIX_GENERATORS,
  "figural: serial": [genFiguralSerialVisual, genFiguralRotation],
  "figural: analogi gambar": [genFiguralAnalogyVisual],
  "perbandingan kuantitatif": [genQuantitative3Data, genDataSufficiency],
  "deret angka": [genNumberSeries],
  berhitung: [genAlgebraicTrap, genRelativeSpeedMeeting],
  "numerik & berhitung": [
    genAlgebraicTrap,
    genRelativeSpeedMeeting,
    genNumberSeries,
  ],
  "soal cerita": [
    genInverseProportion,
    genDiscountOrProfit,
    genRelativeSpeedMeeting,
    genAlgebraGeometry,
    genStatistics,
  ],
  "aritmetika sosial": [genInverseProportion, genDiscountOrProfit],
  "aljabar & geometri": [genAlgebraGeometry, genAlgebraicTrap],
  "statistika & peluang": [genStatistics],
  "kemampuan numerik": [
    genAlgebraicTrap,
    genNumberSeries,
    genQuantitative3Data,
    genDataSufficiency,
    genInverseProportion,
    genDiscountOrProfit,
    genRelativeSpeedMeeting,
    genAlgebraGeometry,
    genStatistics,
  ],
  "kemampuan figural": [
    genMatrixRavenXor,
    genMatrixCompound4Rule,
    genMatrix4x4Extreme,
    genMatrix4x4Numeric,
    genFiguralSerialVisual,
    genFiguralAnalogyVisual,
    genFiguralRotation,
  ],
  figural: [
    genMatrixRavenXor,
    genMatrix4x4Extreme,
    genFiguralSerialVisual,
    genFiguralAnalogyVisual,
    genFiguralRotation,
  ],
};

const ALL_TIU_GENERATORS: TiuGenFn[] = [
  genInverseProportion,
  genDiscountOrProfit,
  genAlgebraicTrap,
  genRelativeSpeedMeeting,
  genNumberSeries,
  genQuantitative3Data,
  genDataSufficiency,
  genMatrixRavenXor,
  genMatrixCompound4Rule,
  genMatrix4x4Extreme,
  genMatrix4x4Numeric,
  genAlgebraGeometry,
  genStatistics,
  genFiguralSerialVisual,
  genFiguralAnalogyVisual,
  genFiguralRotation,
];

export function canGenerateTiuSubTopic(subTopic?: string): boolean {
  if (!subTopic) return true;
  return subTopic.trim().toLowerCase() in GENERATORS_BY_SUBTOPIC;
}

export function generateDynamicTiuQuestions(
  count: number,
  subTopic?: string
): PracticeQuestion[] {
  const safeCount = Math.max(1, Math.min(30, Math.round(count)));
  const seedStamp = Date.now();
  const key = subTopic?.trim().toLowerCase();
  const pool =
    key && key in GENERATORS_BY_SUBTOPIC
      ? GENERATORS_BY_SUBTOPIC[key]
      : ALL_TIU_GENERATORS;

  const questions: PracticeQuestion[] = [];
  for (let i = 0; i < safeCount; i += 1) {
    const fn = pool[i % pool.length];
    questions.push(fn(`tiu-dyn-${seedStamp}-${i}`, i + 1));
  }
  return shuffle(questions).map((q, idx) => ({ ...q, order_number: idx + 1 }));
}
