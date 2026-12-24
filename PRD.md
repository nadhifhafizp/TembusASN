# PRD — Platform Belajar & Tryout SKD CPNS

## 1. Ringkasan Produk
Aplikasi web *all-in-one* untuk membantu pelamar CPNS belajar materi SKD (TWK, TIU, TKP), berlatih soal secara santai dengan pembahasan instan, dan mengikuti simulasi tryout **Computer Assisted Test (CAT)** dengan timer ketat serta penilaian otomatis.

## 2. Tech Stack
- **Frontend:** Next.js (App Router), TypeScript, Tailwind CSS, `shadcn/ui`, `lucide-react`
- **Backend & Database:** Supabase (PostgreSQL, Auth, Storage) via `@supabase/ssr`
- **State Management (Ruang Ujian):** Zustand atau React Context
- **Deployment:** Vercel

## 3. Arsitektur & Alur Pengguna (User Flow)
1. **Landing Page (`/`)**: Penjelasan singkat 3 pilar (Materi, Latihan, Simulasi CAT) + CTA Login/Daftar.
2. **Auth (`/login`)**: Login Google & Email/Password via Supabase Auth.
3. **Dashboard (`/dashboard`)**: Ringkasan progres belajar, riwayat skor tryout terakhir, dan akses cepat ke paket terbaru.
4. **Mode Belajar — Materi (`/learn` & `/learn/[slug]`)**:
   - Daftar rangkuman materi (*cheat sheet*) yang dikelompokkan per kategori: `TWK`, `TIU`, `TKP`.
   - Halaman baca merender `content_markdown` dengan format bersih dan fokus.
5. **Mode Belajar — Latihan Bebas (`/practice`)**:
   - Filter: Kategori (`TWK`/`TIU`/`TKP`), Sub-topik, dan jumlah soal (5/10/20).
   - **Feedback Instan**: Setelah memilih jawaban, langsung tampilkan benar/salah (atau bobot 1–5 untuk TKP) beserta `explanation`.
   - Fitur **Bookmark** & bank soal salah (`user_bookmarks`) untuk review ulang.
6. **Mode Ujian CAT (`/exam/[attemptId]`)**:
   - Mengacu ke paket di tabel `exams` (standar: 110 soal, 100 menit: 30 TWK, 35 TIU, 45 TKP).
   - Timer mundur sinkron dengan `started_at + duration_minutes`.
   - Navigasi nomor soal dengan indikator: aktif, sudah dijawab, ragu-ragu (`is_flagged`), belum dijawab.
   - Auto-save jawaban ke tabel `user_answers`.
7. **Hasil & Pembahasan (`/exam/[attemptId]/result`)**:
   - Perhitungan skor per kategori dan status Lulus/Tidak Lulus berdasarkan `passing_grade_*`.
   - Review seluruh soal beserta jawaban user, kunci jawaban (bobot 5), skor yang didapat, dan `explanation`.

## 4. Aturan Penilaian Resmi SKD
- **TWK & TIU:** Benar = `+5`, Salah / Kosong = `0`.
- **TKP:** Skala bobot `1–5` (tidak ada 0 kecuali kosong).
- **Passing Grade Default:** TWK `65`, TIU `80`, TKP `166` (disimpan dinamis di tabel `exams`).

## 5. Aturan Keamanan (WAJIB)
- **Ketat di Mode CAT (`/exam/[attemptId]`):** Saat `status = 'in_progress'`, Server Component / API **DILARANG** mengirimkan kolom `explanation` (dari `questions`) atau `score_weight` (dari `options`) ke client. Gunakan `.select()` eksplisit.
- Perhitungan skor akhir wajib dilakukan di sisi server (`Server Action submitExam(attemptId)`), baru mengubah `status` menjadi `'completed'`.
- Mode Latihan (`/practice`) diperbolehkan menampilkan `score_weight` dan `explanation` karena bersifat belajar mandiri.

## 6. Batasan MVP
**Termasuk (In-Scope):** Auth, Dashboard, Materi Markdown, Latihan Bebas + Bookmark, Simulasi CAT, Penilaian Server-Side + Pembahasan.
**Ditunda (Out-of-Scope):** Payment gateway, Leaderboard nasional, Sistem afiliasi.