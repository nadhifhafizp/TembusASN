export type TrackType = "umum" | "cumlaude" | "disabilitas" | "pppk";

export type SscasnGroup =
  | "Tenaga Teknis - TI & Data"
  | "Tenaga Teknis - Hukum & Pemerintahan"
  | "Tenaga Teknis - Keuangan & Audit"
  | "Tenaga Teknis - Kehutanan & Pangan"
  | "Tenaga Kesehatan"
  | "Tenaga Pendidik (Guru & Dosen)";

export interface TrackMeta {
  code: TrackType;
  label: string;
  shortLabel: string;
  passingSummary: string;
  ruleType: "per_subtest" | "cumulative";
  minTwk: number | null;
  minTiu: number;
  minTkp: number | null;
  minTotal: number | null;
}

export interface CpnsFormation {
  code: string;
  name: string;
  shortName: string;
  group: SscasnGroup;
  exampleAgencies: string;
  quota: number | null;
  skbFocus: string;
  skbKeywords: string[];
  defaultAiTopic: string;
}

export const TOTAL_CPNS_QUOTA = 154052;

export const SSCASN_GROUPS: SscasnGroup[] = [
  "Tenaga Teknis - TI & Data",
  "Tenaga Teknis - Hukum & Pemerintahan",
  "Tenaga Teknis - Keuangan & Audit",
  "Tenaga Teknis - Kehutanan & Pangan",
  "Tenaga Kesehatan",
  "Tenaga Pendidik (Guru & Dosen)",
];

export const SELECTION_TRACKS: TrackMeta[] = [
  {
    code: "umum",
    label: "CPNS Umum",
    shortLabel: "Umum",
    passingSummary: "TWK >= 65, TIU >= 80, TKP >= 166",
    ruleType: "per_subtest",
    minTwk: 65,
    minTiu: 80,
    minTkp: 166,
    minTotal: null,
  },
  {
    code: "cumlaude",
    label: "CPNS Cumlaude & Diaspora",
    shortLabel: "Cumlaude / Diaspora",
    passingSummary: "Total SKD >= 311 dan TIU >= 85",
    ruleType: "cumulative",
    minTwk: null,
    minTiu: 85,
    minTkp: null,
    minTotal: 311,
  },
  {
    code: "disabilitas",
    label: "CPNS Disabilitas & Putra/Putri Papua",
    shortLabel: "Disabilitas / Papua",
    passingSummary: "Total SKD >= 286 dan TIU >= 60",
    ruleType: "cumulative",
    minTwk: null,
    minTiu: 60,
    minTkp: null,
    minTotal: 286,
  },
  {
    code: "pppk",
    label: "PPPK (Teknis, Manajerial & Sosio Kultural)",
    shortLabel: "PPPK",
    passingSummary: "Fokus Kompetensi Teknis, Manajerial, Sosio Kultural & Wawancara",
    ruleType: "per_subtest",
    minTwk: 65,
    minTiu: 80,
    minTkp: 166,
    minTotal: null,
  },
];

export const CPNS_FORMATIONS: CpnsFormation[] = [
  // 1. Tenaga Teknis - TI & Data
  {
    code: "pranata_komputer",
    name: "Pranata Komputer (Ahli Pertama / Terampil)",
    shortName: "Pranata Komputer",
    group: "Tenaga Teknis - TI & Data",
    exampleAgencies: "BPS, BKN, Kemenkeu, Kemenkumham, Kementerian & Pemda",
    quota: null,
    skbFocus:
      "PermenPANRB 32/2020: Basis data (SQL/normalisasi), jaringan (OSI/TCP-IP), RPL, keamanan informasi, dan SPBE",
    skbKeywords: [
      "pranata komputer",
      "teknologi informasi",
      "spbe",
      "siber",
      "basis data",
      "jaringan",
      "data",
    ],
    defaultAiTopic:
      "SKB Pranata Komputer (PermenPANRB 32/2020): Basis Data SQL, Jaringan Komputer, Rekayasa Perangkat Lunak, Keamanan Informasi, dan SPBE",
  },
  {
    code: "siber_diplomasi",
    name: "Manggala Informatika, Sandiman & Keamanan Siber",
    shortName: "Keamanan Siber & Sandiman",
    group: "Tenaga Teknis - TI & Data",
    exampleAgencies: "BSSN, Kemlu, Komdigi, BIN, Kementerian Pusat",
    quota: 785,
    skbFocus:
      "Keamanan informasi, kriptografi, UU PDP 27/2022, manajemen insiden siber, SPBE, dan diplomasi",
    skbKeywords: ["siber", "teknologi", "spbe", "keamanan", "diplomasi", "data"],
    defaultAiTopic:
      "Keamanan Siber, Kriptografi, UU Pelindungan Data Pribadi, dan SPBE",
  },
  {
    code: "statistik_data",
    name: "Statistisi & Analis Data Pembangunan",
    shortName: "Statistisi & Data",
    group: "Tenaga Teknis - TI & Data",
    exampleAgencies: "BPS, Bappenas, Kementerian & Pemda",
    quota: 7285,
    skbFocus:
      "Statistika inferensial, teknik sampling survei/sensus, Satu Data Indonesia, dan analisis data",
    skbKeywords: ["statistik", "data", "spbe", "teknologi"],
    defaultAiTopic:
      "Statistika Inferensial, Metodologi Survei BPS, dan Satu Data Indonesia",
  },

  // 2. Tenaga Teknis - Hukum & Pemerintahan
  {
    code: "hukum_ham",
    name: "Penjaga Tahanan, Analis Hukum, Jaksa & Peradilan",
    shortName: "Hukum, HAM & Peradilan",
    group: "Tenaga Teknis - Hukum & Pemerintahan",
    exampleAgencies: "Kemenkumham, Kejaksaan Agung, Mahkamah Agung, KPK",
    quota: 19016,
    skbFocus:
      "KUHP/KUHAP, hukum administrasi negara, HAM, hukum acara peradilan, dan pemasyarakatan",
    skbKeywords: ["hukum", "administrasi", "ham", "peradilan", "pemasyarakatan"],
    defaultAiTopic:
      "Hukum Administrasi Negara, KUHP/KUHAP, HAM, dan Pemasyarakatan",
  },
  {
    code: "analis_kebijakan_sdm",
    name: "Analis Kebijakan, Arsiparis, Perencana & SDM Aparatur",
    shortName: "Kebijakan, Arsip & SDM",
    group: "Tenaga Teknis - Hukum & Pemerintahan",
    exampleAgencies: "KemenPANRB, BKN, ANRI, LAN, Kementerian & Pemda",
    quota: null,
    skbFocus:
      "UU ASN 20/2023, perumusan kebijakan publik, pengelolaan arsip dinamis/statis, dan manajemen SDM ASN",
    skbKeywords: ["hukum", "administrasi", "tata kelola", "asn", "arsip", "sdm"],
    defaultAiTopic:
      "Manajemen ASN (UU 20/2023), Analisis Kebijakan Publik, dan Tata Kelola Kearsipan",
  },
  {
    code: "generasi_unggul",
    name: "Pekerja Sosial, Penggerak Swadaya & Pelayanan Publik",
    shortName: "Sosial & Pelayanan Publik",
    group: "Tenaga Teknis - Hukum & Pemerintahan",
    exampleAgencies: "Kemensos, Kemenpora, KemenPPPA, Pemda",
    quota: 1395,
    skbFocus:
      "Pembangunan SDM, perlindungan anak dan sosial, standar pelayanan publik, dan pemberdayaan masyarakat",
    skbKeywords: ["sosial", "sdm", "pendidikan", "pelayanan"],
    defaultAiTopic:
      "Pembangunan SDM Nasional, Perlindungan Sosial, dan Standar Pelayanan Publik",
  },

  // 3. Tenaga Teknis - Keuangan & Audit
  {
    code: "audit_internal",
    name: "Auditor & Pengawas Penyelenggaraan Pemerintahan (APIP)",
    shortName: "Auditor & APIP",
    group: "Tenaga Teknis - Keuangan & Audit",
    exampleAgencies: "BPKP, BPK, Inspektorat Kementerian/Lembaga & Daerah",
    quota: 2007,
    skbFocus:
      "SPIP (PP 60/2008), standar audit intern pemerintah (SAIPI), manajemen risiko, dan tata kelola",
    skbKeywords: ["audit", "tata kelola", "keuangan", "spip", "pengawasan"],
    defaultAiTopic:
      "SPIP, Standar Audit Intern Pemerintah, dan Manajemen Risiko Sektor Publik",
  },
  {
    code: "keuangan_negara",
    name: "Analis Keuangan, Pemeriksa Pajak & Perbendaharaan",
    shortName: "Keuangan & Perpajakan",
    group: "Tenaga Teknis - Keuangan & Audit",
    exampleAgencies: "Kemenkeu (DJP, DJBC, DJPb), Kementerian & Pemda",
    quota: 2867,
    skbFocus:
      "UU Keuangan Negara, siklus APBN, perpajakan, bea cukai, dan Standar Akuntansi Pemerintahan (SAP)",
    skbKeywords: ["keuangan", "tata kelola", "apbn", "pajak", "akuntansi"],
    defaultAiTopic:
      "Pengelolaan APBN, UU Keuangan Negara, Perpajakan, dan Akuntansi Pemerintahan",
  },
  {
    code: "pengawas_koperasi",
    name: "Pengawas Koperasi & Analis Perdagangan / UMKM",
    shortName: "Pengawas Koperasi",
    group: "Tenaga Teknis - Keuangan & Audit",
    exampleAgencies: "Kementerian Koperasi, Kementerian UMKM, Kemendag",
    quota: 986,
    skbFocus:
      "UU Perkoperasian, penilaian kesehatan koperasi simpan pinjam, dan pembinaan UMKM",
    skbKeywords: ["koperasi", "keuangan", "pengawasan", "tata kelola"],
    defaultAiTopic:
      "UU Perkoperasian, Penilaian Kesehatan Koperasi, dan Pengawasan KSP",
  },

  // 4. Tenaga Teknis - Kehutanan & Pangan
  {
    code: "kehutanan",
    name: "Polisi Kehutanan, Penyuluh & Pengendali Ekosistem Hutan",
    shortName: "Kehutanan & Konservasi",
    group: "Tenaga Teknis - Kehutanan & Pangan",
    exampleAgencies: "Kementerian Kehutanan, Kementerian LH, UPT KSDA",
    quota: 70000,
    skbFocus:
      "UU Kehutanan 41/1999, konservasi SDA hayati, silvikultur, pengamanan hutan, dan perhutanan sosial",
    skbKeywords: ["kehutanan", "konservasi", "lingkungan", "hutan"],
    defaultAiTopic:
      "UU Kehutanan, Konservasi SDA Hayati, Silvikultur, dan Pengamanan Hutan",
  },
  {
    code: "pangan_ekonomi_biru",
    name: "Penyuluh Pertanian, Pengawas Perikanan & Ketahanan Pangan",
    shortName: "Pertanian, Pangan & Kelautan",
    group: "Tenaga Teknis - Kehutanan & Pangan",
    exampleAgencies: "Kementan, KKP, Badan Pangan Nasional",
    quota: 4496,
    skbFocus:
      "Ketahanan pangan nasional, agribisnis berkelanjutan, pengelolaan kelautan, dan perikanan",
    skbKeywords: ["pangan", "pertanian", "kelautan", "perikanan", "lingkungan"],
    defaultAiTopic:
      "Ketahanan Pangan Nasional, Pertanian Berkelanjutan, dan Ekonomi Biru",
  },

  // 5. Tenaga Kesehatan
  {
    code: "kesehatan",
    name: "Dokter, Perawat, Bidan, Apoteker & Tenaga Kesehatan",
    shortName: "Tenaga Kesehatan",
    group: "Tenaga Kesehatan",
    exampleAgencies: "Kemenkes, RS Vertikal, Puskesmas & RSUD",
    quota: 13362,
    skbFocus:
      "UU Kesehatan No. 17/2023, 6 pilar transformasi kesehatan, keselamatan pasien (SKP), dan epidemiologi",
    skbKeywords: ["kesehatan", "medis", "pasien", "epidemiologi", "gizi"],
    defaultAiTopic:
      "UU Kesehatan 17/2023, Keselamatan Pasien, dan Kesehatan Masyarakat",
  },
  {
    code: "pemenuhan_gizi",
    name: "Nutrisionis & Tenaga Pelayanan Pemenuhan Gizi",
    shortName: "Nutrisionis & Gizi",
    group: "Tenaga Kesehatan",
    exampleAgencies: "Badan Gizi Nasional, Kemenkes, Puskesmas & RS",
    quota: 1618,
    skbFocus:
      "Ilmu gizi masyarakat, pencegahan stunting, keamanan pangan, dan standar layanan gizi",
    skbKeywords: ["gizi", "kesehatan", "pangan", "stunting"],
    defaultAiTopic:
      "Gizi Masyarakat, Pencegahan Stunting, dan Keamanan Pangan",
  },

  // 6. Tenaga Pendidik
  {
    code: "dosen_dikti",
    name: "Dosen & Tenaga Teknis Pendidikan Tinggi",
    shortName: "Dosen & Dikti",
    group: "Tenaga Pendidik (Guru & Dosen)",
    exampleAgencies: "Kemendiktisaintek, PTN, Kemenag (PTKN)",
    quota: 26614,
    skbFocus:
      "Tridharma perguruan tinggi, metodologi penelitian, etika akademik, dan pedagogik perguruan tinggi",
    skbKeywords: ["dosen", "pendidikan", "tridharma", "kurikulum", "akademik"],
    defaultAiTopic:
      "Tridharma Perguruan Tinggi, Metodologi Penelitian, dan Etika Akademik",
  },
  {
    code: "guru_tendik",
    name: "Guru & Tenaga Kependidikan",
    shortName: "Guru & Tendik",
    group: "Tenaga Pendidik (Guru & Dosen)",
    exampleAgencies: "Kemendikdasmen, Kemenag, Dinas Pendidikan Daerah",
    quota: 3621,
    skbFocus:
      "Kompetensi pedagogik, Kurikulum Merdeka, asesmen pembelajaran, dan UU Sisdiknas",
    skbKeywords: ["guru", "pendidikan", "pedagogik", "kurikulum", "pembelajaran"],
    defaultAiTopic:
      "Kompetensi Pedagogik, Kurikulum Merdeka, dan Evaluasi Pembelajaran",
  },
];

const TRACK_MAP = new Map<TrackType, TrackMeta>(
  SELECTION_TRACKS.map((t) => [t.code, t])
);

const FORMATION_MAP = new Map<string, CpnsFormation>(
  CPNS_FORMATIONS.map((f) => [f.code, f])
);

export function isValidTrackType(value: string): value is TrackType {
  return TRACK_MAP.has(value as TrackType);
}

export function getTrackMeta(code: string | null | undefined): TrackMeta {
  if (code && TRACK_MAP.has(code as TrackType)) {
    return TRACK_MAP.get(code as TrackType)!;
  }
  return SELECTION_TRACKS[0];
}

export function getFormationByCode(
  code: string | null | undefined
): CpnsFormation | null {
  if (!code) return null;
  return FORMATION_MAP.get(code) ?? null;
}

export function formatFormationQuota(formation: CpnsFormation): string {
  if (formation.quota != null) {
    return `${formation.quota.toLocaleString("id-ID")} formasi`;
  }
  return "Berbagai Instansi";
}

export function matchesFormationSkb(
  formation: CpnsFormation | null,
  text: string
): boolean {
  if (!formation) return false;
  const lower = text.toLowerCase();
  return formation.skbKeywords.some((kw) => lower.includes(kw));
}
