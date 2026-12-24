import type { Category } from "@/types/database";

export interface SyllabusPillar {
  num: string;
  key: string;
  title: string;
  summary: string;
  subSkills?: string[];
  practiceSubTopic?: string;
  matchTokens: string[];
}

export const SYLLABUS_CHANGES_2026 = [
  {
    area: "TWK",
    note: "Pilar Negara → Empat Konsensus Kebangsaan; Bahasa Negara → Bahasa Indonesia.",
  },
  {
    area: "TIU Verbal",
    note: "Analogi Kata dihapus, diganti Penalaran Induktif.",
  },
  {
    area: "TIU Figural",
    note: "Ketidaksamaan Gambar dihapus, diganti Penalaran Matriks.",
  },
  {
    area: "TKP",
    note: "Teknologi Informasi diperluas menjadi Adaptasi terhadap Perkembangan TIK.",
  },
] as const;

export const SKD_SYLLABUS_2026: Record<"TWK" | "TIU" | "TKP", SyllabusPillar[]> =
  {
    TWK: [
      {
        num: "01",
        key: "nasionalisme",
        title: "Nasionalisme",
        summary:
          "Aktualisasi cinta tanah air, kesadaran berbangsa, dan persatuan untuk kepentingan nasional.",
        practiceSubTopic: "Nasionalisme & Bela Negara",
        matchTokens: ["nasionalisme", "sejarah", "hubungan internasional", "asean"],
      },
      {
        num: "02",
        key: "integritas",
        title: "Integritas",
        summary:
          "Keselarasan pikiran, ucapan, dan tindakan berdasarkan kejujuran, konsistensi, serta antikorupsi.",
        practiceSubTopic: "Integritas",
        matchTokens: ["integritas", "korupsi", "kasus-twk", "gratifikasi"],
      },
      {
        num: "03",
        key: "bela-negara",
        title: "Bela Negara",
        summary:
          "Kesetiaan pada Pancasila, kerelaan berkorban, dan kemampuan awal menjaga kedaulatan negara.",
        practiceSubTopic: "Nasionalisme & Bela Negara",
        matchTokens: ["bela negara", "uu-23-2019", "ketahanan", "wawasan nusantara"],
      },
      {
        num: "04",
        key: "empat-konsensus",
        title: "Empat Konsensus Kebangsaan",
        summary:
          "Pancasila, UUD NRI 1945, NKRI, dan Bhinneka Tunggal Ika sebagai landasan bernegara.",
        practiceSubTopic: "Empat Konsensus Kebangsaan",
        matchTokens: [
          "konsensus",
          "pilar",
          "pancasila",
          "uud",
          "nkri",
          "bhinneka",
          "ham",
          "demokrasi",
          "regulasi",
          "panduan",
        ],
      },
      {
        num: "05",
        key: "bahasa-indonesia",
        title: "Bahasa Indonesia",
        summary:
          "Penggunaan bahasa baku, EYD V, kalimat efektif, serta evaluasi informasi teks secara tepat.",
        practiceSubTopic: "Bahasa Indonesia",
        matchTokens: ["bahasa", "eyd", "kalimat efektif"],
      },
    ],
    TIU: [
      {
        num: "01",
        key: "verbal",
        title: "Kemampuan Verbal",
        summary:
          "Penarikan simpulan deduktif, identifikasi pola induktif dari data, dan pemetaan syarat kompleks.",
        subSkills: ["Silogisme", "Penalaran Induktif", "Analitis"],
        practiceSubTopic: "Penalaran Induktif",
        matchTokens: [
          "verbal",
          "silogisme",
          "induktif",
          "analitis",
          "logika",
          "bacaan",
        ],
      },
      {
        num: "02",
        key: "numerik",
        title: "Kemampuan Numerik",
        summary:
          "Operasi hitung, pola deret, perbandingan 2-3 kuantitas & kecukupan data, serta analisis soal cerita.",
        subSkills: [
          "Berhitung",
          "Deret Angka",
          "Perbandingan Kuantitatif",
          "Soal Cerita",
        ],
        practiceSubTopic: "Perbandingan Kuantitatif",
        matchTokens: [
          "numerik",
          "berhitung",
          "deret",
          "kuantitatif",
          "kecukupan",
          "aljabar",
          "geometri",
          "statistika",
          "peluang",
          "aritmetika",
          "rumus",
          "soal cerita",
        ],
      },
      {
        num: "03",
        key: "figural",
        title: "Kemampuan Figural",
        summary:
          "Membaca pola perubahan serial gambar, analogi transformasi, dan penalaran matriks 3×3 / 4×4.",
        subSkills: ["Serial", "Analogi Gambar", "Penalaran Matriks"],
        practiceSubTopic: "Figural: Penalaran Matriks",
        matchTokens: ["figural", "matriks", "serial", "analogi gambar", "raven"],
      },
    ],
    TKP: [
      {
        num: "01",
        key: "pelayanan-publik",
        title: "Pelayanan Publik",
        summary:
          "Ramah, cekatan, inklusif, tanpa pamrih, dan terus memperbaiki kualitas layanan warga.",
        practiceSubTopic: "Pelayanan Publik",
        matchTokens: ["pelayanan publik", "pelayanan"],
      },
      {
        num: "02",
        key: "jejaring-kerja",
        title: "Jejaring Kerja",
        summary:
          "Membangun kolaborasi internal maupun lintas instansi untuk mencapai tujuan organisasi.",
        practiceSubTopic: "Jejaring Kerja",
        matchTokens: ["jejaring"],
      },
      {
        num: "03",
        key: "sosial-budaya",
        title: "Sosial Budaya",
        summary:
          "Menjalin relasi positif yang menghargai keberagaman latar belakang sosial dan budaya.",
        practiceSubTopic: "Sosial Budaya",
        matchTokens: ["sosial budaya", "sosbud"],
      },
      {
        num: "04",
        key: "adaptasi-tik",
        title: "Adaptasi terhadap Perkembangan TIK",
        summary:
          "Memanfaatkan pembaruan teknologi secara bijak, aman, dan etis untuk mempermudah kerja.",
        practiceSubTopic: "Adaptasi TIK",
        matchTokens: ["tik", "teknologi", "spbe", "digital"],
      },
      {
        num: "05",
        key: "profesionalisme",
        title: "Profesionalisme",
        summary:
          "Menampilkan keahlian, akuntabilitas, integritas, dan komitmen penuh terhadap tugas.",
        practiceSubTopic: "Profesionalisme",
        matchTokens: ["profesionalisme", "panduan seleksi", "perankingan", "skb"],
      },
      {
        num: "06",
        key: "anti-radikalisme",
        title: "Anti Radikalisme",
        summary:
          "Berpikir terbuka, menolak pemaksaan kehendak atau kekerasan, serta menjaga ideologi bangsa.",
        practiceSubTopic: "Anti-Radikalisme",
        matchTokens: ["radikalisme"],
      },
    ],
  };

export function matchMaterialToSkdPillar(
  category: Category,
  subTopic: string,
  title: string,
  slug: string
): string | null {
  if (category !== "TWK" && category !== "TIU" && category !== "TKP") {
    return null;
  }
  const pillars = SKD_SYLLABUS_2026[category];
  const subLower = subTopic.toLowerCase();
  const exactTitle = pillars.find((p) => p.title.toLowerCase() === subLower);
  if (exactTitle) return exactTitle.key;

  const haystack = `${subLower} ${title.toLowerCase()} ${slug.toLowerCase()}`;
  for (const pillar of pillars) {
    if (pillar.matchTokens.some((tok) => haystack.includes(tok))) {
      return pillar.key;
    }
  }
  return pillars[0]?.key ?? null;
}
