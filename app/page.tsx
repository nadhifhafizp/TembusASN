import Link from "next/link";
import {
  ArrowRight,
  BookOpen,
  Brain,
  ClipboardCheck,
  Target,
  Trophy,
} from "lucide-react";
import { InteractiveCatPreview } from "@/components/landing/interactive-cat-preview";
import { LiveStatsStrip } from "@/components/landing/live-stats-strip";
import { BrandLogo } from "@/components/layout/brand-logo";
import { ThemeToggle } from "@/components/layout/theme-toggle";
import { SKD_DEFAULTS } from "@/lib/constants";
import { getPublicPlatformStats } from "@/lib/queries/public-stats";

export const dynamic = "force-dynamic";

const features = [
  {
    icon: ClipboardCheck,
    title: "Simulasi CAT Realistis",
    detail:
      "110 soal dalam 100 menit dengan navigasi nomor, tanda ragu-ragu, dan simpan otomatis.",
  },
  {
    icon: Brain,
    title: "Soal HOTS & Matriks 2026",
    detail:
      "Penalaran Induktif, Kecukupan Data, Matriks 4×4, Raven XOR, dan studi kasus dilematis.",
  },
  {
    icon: Trophy,
    title: "Peringkat SKD Tie-Break BKN",
    detail:
      "Urutan resmi Lulus PG → Total → TKP → TIU → TWK secara nasional dan per formasi.",
  },
  {
    icon: Target,
    title: "SKB Sesuai Jabatan SSCASN",
    detail:
      "Target formasi langsung menyesuaikan ambang batas SKD dan modul SKB jurusanmu.",
  },
];

const subtests = [
  {
    code: "TWK",
    name: "Tes Wawasan Kebangsaan",
    count: 30,
    min: SKD_DEFAULTS.passingGrades.TWK,
    max: 150,
    topics: [
      "Nasionalisme & Bela Negara",
      "Integritas & Antikorupsi",
      "Empat Konsensus Kebangsaan",
      "Bahasa Indonesia & Evaluasi Teks",
    ],
    href: "/learn?category=TWK",
  },
  {
    code: "TIU",
    name: "Tes Intelegensia Umum",
    count: 35,
    min: SKD_DEFAULTS.passingGrades.TIU,
    max: 175,
    topics: [
      "Verbal: Silogisme, Induktif, Analitis",
      "Numerik: Berhitung, Deret, Kuantitatif",
      "Figural: Serial, Analogi, Matriks",
    ],
    href: "/learn?category=TIU",
  },
  {
    code: "TKP",
    name: "Tes Karakteristik Pribadi",
    count: 45,
    min: SKD_DEFAULTS.passingGrades.TKP,
    max: 225,
    topics: [
      "Pelayanan Publik & Jejaring Kerja",
      "Sosial Budaya & Profesionalisme",
      "Adaptasi Perkembangan TIK",
      "Anti Radikalisme",
    ],
    href: "/learn?category=TKP",
  },
];

const roadmap = [
  {
    num: "01",
    title: "Pilih Formasi",
    detail: "Atur jalur kebutuhan dan jabatan SSCASN tujuanmu.",
    href: "/profile",
  },
  {
    num: "02",
    title: "Tuntaskan Modul",
    detail: "Pre-Test, baca ringkasan 2026, lalu Post-Test per topik.",
    href: "/learn",
  },
  {
    num: "03",
    title: "Latihan HOTS",
    detail: "Drill sub-topik lemah lengkap dengan pembahasan langsung.",
    href: "/practice",
  },
  {
    num: "04",
    title: "Tryout & Ranking",
    detail: "Uji paket 110 soal dan cek posisimu di peringkat SKD.",
    href: "/exam",
  },
];

export default async function LandingPage() {
  const initialStats = await getPublicPlatformStats();

  return (
    <div className="min-h-screen bg-[var(--bg)] text-[var(--text)] flex flex-col">
      {/* Sticky Header */}
      <header className="sticky top-0 z-30 border-b border-[var(--border)] bg-[var(--bg)]/95 backdrop-blur-sm">
        <div className="max-w-6xl mx-auto px-4 sm:px-6 h-16 flex items-center justify-between gap-4">
          <Link href="/">
            <BrandLogo />
          </Link>

          <nav
            aria-label="Navigasi utama"
            className="hidden md:flex items-center gap-7 text-sm font-semibold text-[var(--text-muted)]"
          >
            <a
              href="#coba-soal"
              className="hover:text-[var(--accent)] transition-colors"
            >
              Coba CAT
            </a>
            <a
              href="#fitur"
              className="hover:text-[var(--accent)] transition-colors"
            >
              Fitur
            </a>
            <a
              href="#subtes"
              className="hover:text-[var(--accent)] transition-colors"
            >
              Kisi-Kisi 2026
            </a>
            <Link
              href="/ranking"
              className="hover:text-[var(--accent)] transition-colors"
            >
              Peringkat
            </Link>
          </nav>

          <div className="flex items-center gap-2.5">
            <ThemeToggle />
            <Link
              href="/login"
              className="inline-flex h-10 items-center rounded-xl border border-[var(--border)] px-4 text-sm font-semibold hover:bg-[var(--surface)] transition-colors"
            >
              Masuk
            </Link>
            <Link
              href="/dashboard"
              className="inline-flex h-10 items-center rounded-xl bg-[var(--accent)] text-[var(--accent-fg)] px-4 text-sm font-semibold hover:opacity-95 transition-opacity"
            >
              Mulai Gratis
            </Link>
          </div>
        </div>
      </header>

      <main className="flex-1 w-full">
        {/* Hero Band */}
        <section className="bg-[var(--surface)] border-b border-[var(--border)]">
          <div className="max-w-6xl mx-auto px-4 sm:px-6 py-12 sm:py-20 grid gap-12 lg:grid-cols-12 lg:items-center">
            <div className="lg:col-span-6 space-y-6">
              <div className="space-y-4">
                <span className="inline-flex items-center rounded-full border border-[var(--accent)]/25 bg-[var(--surface-tint)] px-3.5 py-1 text-xs font-bold text-[var(--accent)]">
                  {SKD_DEFAULTS.regulation}
                </span>
                <h1 className="font-display text-4xl sm:text-5xl font-extrabold tracking-tight leading-[1.12]">
                  Belajar fokus, tembus ambang batas{" "}
                  <span className="text-[var(--accent)]">CPNS 2026</span>.
                </h1>
                <p className="text-base sm:text-lg text-[var(--text-muted)] leading-relaxed max-w-lg">
                  Materi lengkap 14 pilar SKD &amp; 15 formasi SKB, latihan HOTS
                  otomatis, simulasi CAT 110 soal, dan peringkat nasional.
                </p>
              </div>

              <div className="flex flex-wrap items-center gap-3">
                <Link
                  href="/dashboard"
                  className="inline-flex h-12 items-center gap-2 rounded-2xl bg-[var(--accent)] px-6 text-base font-bold text-[var(--accent-fg)] hover:opacity-95 active:scale-[0.98] transition-all"
                >
                  Mulai Tryout Gratis
                  <ArrowRight className="h-4.5 w-4.5" />
                </Link>
                <Link
                  href="/learn"
                  className="inline-flex h-12 items-center gap-2 rounded-2xl border border-[var(--border)] bg-[var(--bg)] px-5 text-base font-semibold hover:border-[var(--accent)] transition-colors"
                >
                  <BookOpen className="h-4.5 w-4.5 text-[var(--accent)]" />
                  Kisi-Kisi 2026
                </Link>
              </div>

              <div className="grid grid-cols-3 gap-3 pt-2 max-w-md tabular-nums">
                <div className="rounded-2xl border border-[var(--border)] bg-[var(--bg)] px-4 py-3 card-elevated">
                  <p className="font-display text-xl font-extrabold">110</p>
                  <p className="text-xs text-[var(--text-muted)] font-medium">
                    Butir CAT
                  </p>
                </div>
                <div className="rounded-2xl border border-[var(--border)] bg-[var(--bg)] px-4 py-3 card-elevated">
                  <p className="font-display text-xl font-extrabold">100</p>
                  <p className="text-xs text-[var(--text-muted)] font-medium">
                    Menit
                  </p>
                </div>
                <div className="rounded-2xl border border-[var(--border)] bg-[var(--bg)] px-4 py-3 card-elevated">
                  <p className="font-display text-xl font-extrabold">550</p>
                  <p className="text-xs text-[var(--text-muted)] font-medium">
                    Skor Maks
                  </p>
                </div>
              </div>
            </div>

            <div className="lg:col-span-6">
              <InteractiveCatPreview />
            </div>
          </div>
        </section>

        <div className="max-w-6xl mx-auto px-4 sm:px-6 py-16 sm:py-20 space-y-20">
          {/* Statistik Real-Time */}
          <LiveStatsStrip initialStats={initialStats} />

          {/* 4 Keunggulan Nyata */}
          <section id="fitur" className="space-y-8">
            <div className="max-w-xl space-y-2">
              <p className="text-sm font-bold text-[var(--accent)]">
                Kenapa TembusASN?
              </p>
              <h2 className="font-display text-3xl font-extrabold tracking-tight">
                Satu ruang belajar dari materi sampai peringkat nasional
              </h2>
            </div>

            <div className="grid gap-5 sm:grid-cols-2">
              {features.map((feat) => {
                const Icon = feat.icon;
                return (
                  <div
                    key={feat.title}
                    className="rounded-3xl border border-[var(--border)] bg-[var(--surface)] p-6 sm:p-7 flex items-start gap-4 card-elevated"
                  >
                    <span className="h-12 w-12 shrink-0 rounded-2xl bg-[var(--surface-tint)] text-[var(--accent)] flex items-center justify-center">
                      <Icon className="h-5.5 w-5.5" />
                    </span>
                    <div className="space-y-1.5">
                      <h3 className="text-lg font-bold">{feat.title}</h3>
                      <p className="text-[15px] text-[var(--text-muted)] leading-relaxed">
                        {feat.detail}
                      </p>
                    </div>
                  </div>
                );
              })}
            </div>
          </section>

          {/* Tiga Subtes, Tiga Ambang Batas */}
          <section id="subtes" className="space-y-8">
            <div className="flex flex-wrap items-end justify-between gap-4">
              <div className="space-y-2 max-w-xl">
                <p className="text-sm font-bold text-[var(--accent)]">
                  Struktur SKD 2026
                </p>
                <h2 className="font-display text-3xl font-extrabold tracking-tight">
                  Tiga subtes, tiga ambang batas
                </h2>
              </div>
              <Link
                href="/learn"
                className="text-sm font-bold text-[var(--accent)] hover:underline"
              >
                Lihat 14 pilar materi
              </Link>
            </div>

            <div className="grid gap-5 lg:grid-cols-3">
              {subtests.map((sub) => (
                <div
                  key={sub.code}
                  className="rounded-3xl border border-[var(--border)] bg-[var(--bg)] p-6 sm:p-7 flex flex-col justify-between gap-6 card-elevated"
                >
                  <div className="space-y-4">
                    <div className="flex items-center justify-between gap-2">
                      <span className="inline-flex items-center rounded-full bg-[var(--surface-tint)] px-3 py-1 font-display text-xs font-bold text-[var(--accent)]">
                        {sub.code}
                      </span>
                      <span className="text-sm text-[var(--text-muted)] tabular-nums font-medium">
                        {sub.count} soal · Maks {sub.max}
                      </span>
                    </div>

                    <div>
                      <h3 className="text-lg font-bold">{sub.name}</h3>
                      <p className="mt-1.5 text-3xl font-display font-extrabold tabular-nums">
                        ≥ {sub.min}{" "}
                        <span className="text-sm font-medium text-[var(--text-muted)]">
                          minimal umum
                        </span>
                      </p>
                    </div>

                    <ul className="space-y-2 text-sm text-[var(--text-muted)] border-t border-[var(--border)] pt-4">
                      {sub.topics.map((topic) => (
                        <li key={topic} className="flex items-center gap-2.5">
                          <span
                            aria-hidden="true"
                            className="h-2 w-2 rounded-full bg-[var(--accent)] shrink-0"
                          />
                          <span>{topic}</span>
                        </li>
                      ))}
                    </ul>
                  </div>

                  <Link
                    href={sub.href}
                    className="inline-flex h-10 items-center justify-center rounded-xl bg-[var(--surface-tint)] text-[var(--accent)] text-sm font-bold hover:opacity-90 transition-opacity"
                  >
                    Pelajari {sub.code}
                  </Link>
                </div>
              ))}
            </div>
          </section>

          {/* 4 Langkah Terukur */}
          <section id="alur" className="space-y-8">
            <div className="space-y-2 max-w-xl">
              <p className="text-sm font-bold text-[var(--accent)]">
                Alur persiapan
              </p>
              <h2 className="font-display text-3xl font-extrabold tracking-tight">
                Empat langkah menuju skor aman
              </h2>
            </div>

            <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
              {roadmap.map((step) => (
                <Link
                  key={step.num}
                  href={step.href}
                  className="group rounded-3xl border border-[var(--border)] bg-[var(--surface)] p-6 flex flex-col justify-between gap-5 hover:border-[var(--accent)] hover:bg-[var(--bg)] hover:-translate-y-0.5 transition-all card-elevated"
                >
                  <div className="space-y-2.5">
                    <span className="font-display text-2xl font-extrabold text-[var(--accent)] tabular-nums">
                      {step.num}
                    </span>
                    <h3 className="text-base font-bold">{step.title}</h3>
                    <p className="text-sm text-[var(--text-muted)] leading-relaxed">
                      {step.detail}
                    </p>
                  </div>
                  <span className="text-sm font-bold text-[var(--accent)]">
                    Buka
                  </span>
                </Link>
              ))}
            </div>
          </section>

          {/* Closing CTA Band (Cerahkan dengan permukaan aksen biru tegas!) */}
          <section className="rounded-3xl bg-[var(--accent)] text-[var(--accent-fg)] p-8 sm:p-11 flex flex-col md:flex-row md:items-center justify-between gap-6">
            <div className="space-y-2 max-w-xl">
              <h2 className="font-display text-2xl sm:text-3xl font-extrabold tracking-tight">
                Mulai latihan hari ini, cek posisimu di peringkat SKD.
              </h2>
              <p className="text-base opacity-90">
                Akses materi 2026, latihan HOTS, simulasi CAT 110 soal, dan
                peringkat antar peserta secara gratis.
              </p>
            </div>
            <div className="flex flex-wrap items-center gap-3 shrink-0">
              <Link
                href="/login"
                className="inline-flex h-12 items-center gap-2 rounded-2xl bg-[var(--bg)] text-[var(--text)] px-6 text-base font-bold hover:opacity-95 transition-opacity"
              >
                Daftar &amp; Mulai
                <ArrowRight className="h-4.5 w-4.5" />
              </Link>
              <Link
                href="/practice"
                className="inline-flex h-12 items-center rounded-2xl border border-current/35 px-5 text-base font-semibold hover:opacity-85 transition-opacity"
              >
                Latihan Bebas
              </Link>
            </div>
          </section>
        </div>
      </main>

      <footer className="border-t border-[var(--border)] bg-[var(--surface)] py-8">
        <div className="max-w-6xl mx-auto px-4 sm:px-6 flex flex-wrap items-center justify-between gap-4 text-sm text-[var(--text-muted)]">
          <div className="flex items-center gap-3">
            <BrandLogo size="sm" />
            <span>· Belajar &amp; Simulasi CAT 2026</span>
          </div>
          <div className="flex flex-wrap items-center gap-6 font-medium">
            <Link href="/learn" className="hover:text-[var(--accent)]">
              Materi
            </Link>
            <Link href="/practice" className="hover:text-[var(--accent)]">
              Latihan
            </Link>
            <Link href="/exam" className="hover:text-[var(--accent)]">
              Tryout CAT
            </Link>
            <Link href="/ranking" className="hover:text-[var(--accent)]">
              Peringkat
            </Link>
          </div>
        </div>
      </footer>
    </div>
  );
}
