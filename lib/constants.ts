import type { Category } from "@/types/database";

export interface NavItem {
  label: string;
  href: string;
  description: string;
  icon: "dashboard" | "learn" | "practice" | "exam" | "ranking";
}

export const APP_NAV_ITEMS: NavItem[] = [
  {
    label: "Dashboard",
    href: "/dashboard",
    description: "Ringkasan progres belajar & riwayat tryout",
    icon: "dashboard",
  },
  {
    label: "Materi",
    href: "/learn",
    description: "Rangkuman materi TWK, TIU, dan TKP",
    icon: "learn",
  },
  {
    label: "Latihan",
    href: "/practice",
    description: "Latihan bebas dengan pembahasan instan",
    icon: "practice",
  },
  {
    label: "Tryout CAT",
    href: "/exam",
    description: "Simulasi ujian SKD dengan timer ketat",
    icon: "exam",
  },
  {
    label: "Peringkat",
    href: "/ranking",
    description: "Peringkat SKD antar peserta",
    icon: "ranking",
  },
];

export const SKD_DEFAULTS = {
  regulation: "KepmenPANRB No. 674 Tahun 2026",
  batchYear: 2026,
  durationMinutes: 100,
  totalQuestions: 110,
  questionCounts: {
    TWK: 30,
    TIU: 35,
    TKP: 45,
  },
  passingGrades: {
    TWK: 65,
    TIU: 80,
    TKP: 166,
  },
} as const;

export const SKD_KISI_KISI_2026 = {
  TWK: [
    "Nasionalisme",
    "Integritas",
    "Bela Negara",
    "Empat Konsensus Kebangsaan (Pancasila, UUD 1945, NKRI, Bhinneka Tunggal Ika)",
    "Bahasa Indonesia",
  ],
  TIU: [
    "Kemampuan Verbal: Silogisme, Penalaran Induktif, Analitis",
    "Kemampuan Numerik: Berhitung, Deret Angka, Perbandingan Kuantitatif (2-3 data & Kecukupan Data), Soal Cerita",
    "Kemampuan Figural: Serial, Analogi Gambar, Penalaran Matriks",
  ],
  TKP: [
    "Pelayanan Publik",
    "Jejaring Kerja",
    "Sosial Budaya",
    "Adaptasi terhadap Perkembangan TIK",
    "Profesionalisme",
    "Anti Radikalisme",
  ],
} as const;

export const ALL_CATEGORIES: Category[] = ["TWK", "TIU", "TKP", "SKB", "SKT"];

export function parseCategory(raw: string | undefined): Category | undefined {
  if (!raw) return undefined;
  const upper = raw.toUpperCase();
  if (ALL_CATEGORIES.includes(upper as Category)) {
    return upper as Category;
  }
  return undefined;
}

export const CATEGORY_META: Record<
  Category,
  {
    name: string;
    fullName: string;
    group: "SKD" | "SKB" | "SKT";
    questionCount: number | null;
    passingGrade: number | null;
  }
> = {
  TWK: {
    name: "TWK",
    fullName: "Tes Wawasan Kebangsaan",
    group: "SKD",
    questionCount: SKD_DEFAULTS.questionCounts.TWK,
    passingGrade: SKD_DEFAULTS.passingGrades.TWK,
  },
  TIU: {
    name: "TIU",
    fullName: "Tes Intelegensia Umum",
    group: "SKD",
    questionCount: SKD_DEFAULTS.questionCounts.TIU,
    passingGrade: SKD_DEFAULTS.passingGrades.TIU,
  },
  TKP: {
    name: "TKP",
    fullName: "Tes Karakteristik Pribadi",
    group: "SKD",
    questionCount: SKD_DEFAULTS.questionCounts.TKP,
    passingGrade: SKD_DEFAULTS.passingGrades.TKP,
  },
  SKB: {
    name: "SKB",
    fullName: "Seleksi Kompetensi Bidang",
    group: "SKB",
    questionCount: null,
    passingGrade: null,
  },
  SKT: {
    name: "SKT",
    fullName: "Seleksi Kompetensi Teknis (PPPK)",
    group: "SKT",
    questionCount: null,
    passingGrade: null,
  },
};
