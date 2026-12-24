# Aturan Proyek — SKD CPNS

Ikuti aturan ini pada setiap penambahan atau perubahan kode di repositori ini.

## 1. Batas Ukuran & Modularitas
- **Maksimal 500–600 baris per file** (target ideal < 300 baris). Jika mulai membesar, pecah berdasarkan tanggung jawab: komponen UI, hook, query data, atau Server Action.
- Satu file = satu tanggung jawab yang jelas. Hindari file `utils` atau `helpers` yang menampung semuanya.
- Gunakan kembali komponen dan helper yang sudah ada sebelum membuat baru.

## 2. Kode Efektif & Mudah Di-Debug
- Gunakan TypeScript `strict` (hindari `any`, gunakan tipe dari `types/database.ts`).
- Beri pesan error yang spesifik dan kontekstual (sertakan nama operasi/modul), dan tangani kasus kosong/error secara eksplisit (early return).
- Pisahkan akses database (`lib/queries/` atau `lib/actions/`) dari komponen presentasi agar mudah dilacak saat debugging.
- Untuk mode ujian CAT (`status = 'in_progress'`), **wajib** `.select()` eksplisit tanpa kolom `explanation` dan `score_weight` (sesuai `PRD.md`).

## 3. Struktur Folder yang Rapi
```text
app/
  (app)/          # Route dengan AppShell (dashboard, learn, practice, exam)
  auth/callback/  # Handler OAuth callback Supabase
  exam/[attemptId]/ # Ruang ujian CAT fokus & halaman hasil (tanpa sidebar)
  login/          # Halaman autentikasi
  page.tsx        # Landing page publik
components/
  ui/             # Primitif UI datar (button, card, badge, input, dll.)
  layout/         # AppShell, navigasi, theme toggle
  <fitur>/        # Komponen spesifik fitur (auth, learn, practice, exam)
lib/
  supabase/       # env, client, server, middleware
  actions/        # Server Actions per fitur
  queries/        # Query server/client per fitur
  constants.ts    # Konstanta SKD & navigasi
  utils.ts        # Helper cn()
types/
  database.ts     # Tipe skema database Supabase
```

## 4. Konsistensi Desain (`Design.md`)
- Selalu gunakan CSS variables (`--bg`, `--surface`, `--border`, `--text`, `--text-muted`, `--accent`, `--answered`, `--flagged`) agar light/dark mode konsisten.
- **Anti AI-Slop:** tanpa gradien ungu/pink/neon, tanpa glassmorphism, tanpa shadow tebal, tanpa emoji sebagai ikon UI (gunakan `lucide-react`).
- Gunakan `tabular-nums` untuk timer, skor, dan nomor soal; gunakan `.reading-measure` (`70ch`, `line-height: 1.7`) untuk teks soal dan materi.
