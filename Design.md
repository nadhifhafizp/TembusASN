# DESIGN.md — Anti AI-Slop UI Guidelines

## 1. Filosofi Desain
Tenang, presisi, dan nyaman untuk membaca teks panjang selama 100 menit. Mengadopsi kejelasan visual ala **Vercel / Linear / Stripe** — memprioritaskan kontras tinggi, hierarki tipografi yang tegas, dan ruang napas (*whitespace*) yang cukup.

## 2. Aturan Larangan Keras (Anti AI-Slop)
- **NO** gradien ungu/pink/neon di background, tombol, atau card.
- **NO** *glassmorphism* berlebihan atau *drop shadow* tebal warna-warni.
- **NO** penggunaan emoji sebagai pengganti ikon UI (gunakan `lucide-react`).
- **NO** animasi dekoratif yang mengganggu saat user sedang mengerjakan soal.

## 3. Palet Warna (Dual Mode / Light-First)
- **Background Utama:** `#FFFFFF` (Light) / `#09090B` (Dark)
- **Surface / Card:** `#F8FAFC` (Light) / `#18181B` (Dark)
- **Border:** `1px solid #E2E8F0` (Light) / `#27272A` (Dark)
- **Teks Utama:** `#0F172A` (Light) / `#FAFAFA` (Dark)
- **Teks Sekunder:** `#475569` (Light) / `#A1A1AA` (Dark)
- **Aksen Utama (CTA/Aktif):** `#0F172A` atau `#2563EB` (biru tegas, datar, tanpa gradien)
- **Indikator Status CAT:**
  - Sudah dijawab: `#16A34A` (Hijau tegas)
  - Ragu-ragu: `#D97706` (Kuning/Amber)
  - Belum dijawab: `#E2E8F0` (Netral)
  - Nomor aktif: Ring/Border `#2563EB`

## 4. Tipografi & Keterbacaan
- **Font UI:** `Inter` atau `Plus Jakarta Sans`.
- **Font Timer & Nomor Soal:** Gunakan `tabular-nums` agar angka timer tidak bergetar saat detik berubah.
- **Area Baca Soal & Materi:** Maksimal lebar teks `65ch–72ch` dengan `line-height: 1.65`–`1.75` untuk mencegah mata lelah.

## 5. Layout Ruang Ujian CAT (`/exam/[attemptId]`)
- **Top Bar Sticky (Minimalis):** Judul paket di kiri, Timer mundur (`tabular-nums`) di tengah/kanan, tombol `Selesai` di ujung kanan.
- **Split View (Desktop):**
  - Kiri (~75%): Area soal, pilihan jawaban A–E berbentuk card datar dengan area klik besar (`min-height: 48px`), dan footer tombol `Sebelumnya`, `Ragu-ragu`, `Selanjutnya`.
  - Kanan (~25%): Panel navigasi grid nomor soal (5 kolom).
- **Mobile:** Panel navigasi nomor soal disembunyikan ke dalam *drawer* / *bottom sheet*.