-- =====================================================================
-- MODUL LENGKAP TKP (3 Modul Mendalam — Seluruh 6 Aspek Resmi + Kasus)
-- Mengacu KepmenPANRB No. 321/2024 & Core Values ASN BerAKHLAK.
-- Jalankan di Supabase Dashboard -> SQL Editor (idempoten).
-- =====================================================================

insert into public.materials (
  category, sub_topic, title, slug, content_markdown,
  estimated_read_minutes, is_published
)
values
  (
    'TKP',
    'Pelayanan Publik',
    'Modul Lengkap TKP Bagian 1: Pelayanan Publik, Jejaring Kerja, & Sosial Budaya',
    'tkp-lengkap-pelayanan-jejaring-sosbud',
    $md$## 1. Kerangka Berpikir Skor 5 TKP
Di TKP (45 soal, nilai maks 225, PG resmi 166), tidak ada jawaban benar mutlak. Setiap opsi diberi bobot **1 sampai 5** (dan **0 jika kosong**). Untuk aman menembus skor **185–205**, gunakan kerangka **"PRO-ATAS"** setiap membaca opsi:
- **P**roaktif (tidak menunggu disuruh / tidak pasif)
- **R**amah & empatik (tenang menghadapi emosi)
- **O**bjektif & adil (nondiskriminatif, tidak pilih kasih)
- **A**turan ditaati (tidak melanggar SOP demi jalan pintas)
- **T**untas & solutif (menyelesaikan masalah sampai akar)
- **A**sih / kolaboratif (melibatkan tim & koordinasi)
- **S**istemik (mencegah masalah serupa terulang)

## 2. Bedah Aspek 1 — Pelayanan Publik
**Tujuan:** Menilai kemampuan menampilkan perilaku keramahtamahan dalam bekerja yang efektif agar memenuhi kebutuhan dan kepuasan orang lain sesuai tugas & wewenang.

| Situasi Kasus | Jebakan Skor Rendah (1–2) | Jawaban Optimal Skor 5 |
| --- | --- | --- |
| Warga marah/komplain keras | Membalas emosi / menyuruh baca papan aturan | Tenangkan dengan empati, dengarkan keluhan, jelaskan prosedur jelas, bantu solusi sah |
| Kerabat minta didahulukan | Mendahulukan diam-diam / lempar ke rekan | Tolak perlakuan istimewa secara sopan, jelaskan asas keadilan, arahkan antre sesuai aturan |
| Warga lansia/disabilitas bingung | Membiarkan / menyuruh minta tolong orang lain | Proaktif mendampingi secara bermartabat tanpa merendahkan |
| Menjelang jam tutup loket | Menutup paksa meski warga sudah di antrean | Tetap melayani tuntas sesuai prosedur bagi warga yang tiba sebelum jam tutup resmi |

## 3. Bedah Aspek 2 — Jejaring Kerja
**Tujuan:** Menilai kemampuan membangun & membina hubungan, bekerja sama, berbagi informasi, dan berkolaborasi secara efektif.
- **Kunci skor 5:** terbuka menerima kritik, menghargai kontribusi divisi lain, tidak menyalahkan rekan di depan umum, aktif menyamakan persepsi demi target bersama, serta membangun komunikasi dua arah yang transparan.
- **Pembeda Skor 4 vs 5:** Skor 4 hanya berhenti di *"mendengarkan masukan"*; Skor 5 menambahkan *"mendiskusikan titik temu dan menyempurnakan hasil bersama"*.

## 4. Bedah Aspek 3 — Sosial Budaya
**Tujuan:** Menilai kemampuan beradaptasi dan bekerja efektif dalam masyarakat majemuk (agama, suku, budaya, bahasa, kebiasaan).
- **Kunci skor 5:** menghormati kearifan lokal tanpa mengorbankan integritas, mau belajar budaya baru, tidak membawa stereotip/prasangka, dan tetap profesional dalam pelayanan lintas latar belakang.

---

## 5. Studi Kasus Terpecahkan (Skor 1–5)

> **Kasus:** Saat Anda baru bertugas di daerah terpencil, masyarakat lokal memiliki tradisi musyawarah adat sebelum menerima program baru dari pemerintah, padahal tenggat pelaporan proyek cukup mepet. Sikap Anda?
- *(Skor 1)* Langsung menjalankan proyek tanpa perlu bicara dengan tokoh adat karena ini program pusat.
- *(Skor 2)* Menunda proyek sepenuhnya sampai masyarakat datang sendiri menemui kantor.
- *(Skor 3)* Menyampaikan surat pemberitahuan tertulis lalu langsung melaksanakan proyek.
- *(Skor 4)* Menghadiri musyawarah adat meski jadwal proyek menjadi sedikit terlambat.
- **(Skor 5)** **Menghormati tradisi dengan segera berkoordinasi bersama tokoh adat untuk mempercepat dialog musyawarah, menjelaskan manfaat program secara santun, dan mengatur jadwal agar target tetap tercapai.** $md$,
    13,
    true
  ),
  (
    'TKP',
    'Profesionalisme & Jejaring Kerja',
    'Modul Lengkap TKP Bagian 2: Profesionalisme, TIK, & Anti Radikalisme',
    'tkp-lengkap-profesionalisme-tik-antiradikalisme',
    $md$## 1. Bedah Aspek 4 — Teknologi Informasi & Komunikasi (TIK)
**Tujuan:** Menilai kemampuan memanfaatkan teknologi informasi secara efektif untuk meningkatkan kinerja sekaligus menjaga keamanan dan etika digital.
- **Ciri Skor 5:**
  - Cepat beradaptasi dan proaktif mempelajari aplikasi/sistem kerja baru.
  - Mau membimbing rekan senior/tim yang masih kesulitan beralih ke sistem digital.
  - **Menjaga keamanan data & privasi:** tidak membagikan kata sandi/OTP, tidak mengunggah data rahasia warga ke layanan publik/AI tidak resmi, dan selalu memverifikasi informasi digital.
- **Ciri Skor Rendah:** menolak sistem baru, tetap pakai cara manual diam-diam, atau memakai teknologi tanpa memperhatikan keamanan informasi.

## 2. Bedah Aspek 5 — Profesionalisme
**Tujuan:** Menilai kemampuan melaksanakan tugas dan fungsi sesuai tuntutan jabatan secara tuntas, cermat, disiplin, dan bertanggung jawab.
- **Dilema klasik 1 — Urusan Pribadi vs Tenggat Tugas Mendesak:**
  - Pilih opsi yang **menuntaskan tanggung jawab kerja utama secara bertanggung jawab**, berkomunikasi jujur bila kondisi darurat kemanusiaan, dan mencari solusi koordinasi (bukan kabur atau meninggalkan tugas terbengkalai).
- **Dilema klasik 2 — Rekan Sakit / Beban Tim Mendadak Bertambah:**
  - Pilih opsi yang **melapor & berkoordinasi dengan atasan** untuk memetakan prioritas lalu membantu menyelesaikan bagian kritis sesuai kapasitas.
- **Dilema klasik 3 — Kesalahan Kerja Diri Sendiri:**
  - Mengakui secara jujur tanpa mencari kambing hitam, segera memperbaiki dampak kesalahan, dan menyiapkan langkah pencegahan.

## 3. Bedah Aspek 6 — Anti Radikalisme
**Tujuan:** Menjaring ketahanan diri terhadap pengaruh radikalisme, intoleransi, ekstremisme, dan tindakan yang bertentangan dengan Pancasila, UUD 1945, NKRI, dan Bhinneka Tunggal Ika.
- **4 Prinsip Emas Jawaban Skor 5 Anti Radikalisme:**
  1. **Tegas menolak** ajakan, konten, atau paham intoleran/ekstrem — tidak pasif dan tidak kompromi.
  2. **Mengedepankan dialog & cek fakta** secara tenang bila masih berupa kesalahpahaman atau berita belum terverifikasi.
  3. **Melaporkan melalui jalur resmi** (atasan, unit kepatuhan, atau aparat berwenang) jika menemukan indikasi pelanggaran serius atau berulang.
  4. **Tidak main hakim sendiri** (menolak kekerasan dan tetap patuh koridor hukum).

---

## 4. Studi Kasus Terpecahkan (Skor 5 vs Jebakan)

> **Kasus 1 (TIK):** Instansi meluncurkan aplikasi absensi dan kinerja baru yang sering dikeluhkan rekan karena tampilannya berbeda. Sikap Anda?
- **Analisis:** Skor 4 = *mempelajari sendiri sampai bisa*. **Skor 5** = **mempelajari hingga lancar, membuat panduan ringkas, membantu rekan yang kesulitan, dan memberi masukan konstruktif ke tim IT**.

> **Kasus 2 (Anti Radikalisme):** Seorang anggota grup WhatsApp keluarga besar rutin menyebarkan narasi yang menolak ideologi Pancasila dan memicu kebencian terhadap kelompok lain. Sikap Anda?
- **Analisis:** Diam saja = skor 2 (pasif). Membalas dengan makian = skor 2 (memperkeruh). **Skor 5** = **menolak konten tersebut dengan santun namun tegas, meluruskan dengan narasi kebangsaan berbasis fakta, serta mengajak anggota grup menjaga persatuan**. $md$,
    13,
    true
  ),
  (
    'TKP',
    'Core Values ASN',
    'Modul Lengkap TKP Bagian 3: Pemetaan 7 Core Values BerAKHLAK ke Soal TKP & Manajemen Waktu',
    'tkp-lengkap-berakhlak-manajemen-waktu',
    $md$## 1. Kaitan Langsung BerAKHLAK (UU No. 20/2023) dengan Soal TKP
Seluruh soal TKP modern dirancang mengukur kesiapan pelamar menjalankan **7 Nilai Dasar ASN (BerAKHLAK)**:

| Core Value | Indikator Perilaku di Soal TKP | Contoh Frasa Skor 5 |
| --- | --- | --- |
| **Berorientasi Pelayanan** | Memahami kebutuhan warga, cekatan, solutif | *"mendengarkan dengan empati lalu memandu solusi sesuai prosedur"* |
| **Akuntabel** | Jujur, cermat, jaga aset/BMN, anti korupsi | *"menolak gratifikasi dan melaporkan sesuai jalur resmi"* |
| **Kompeten** | Terus belajar, bantu rekan berkembang, mutu tinggi | *"mempelajari sistem baru dan berbagi panduan ke tim"* |
| **Harmonis** | Hargai perbedaan, suka menolong, kondusif | *"menjadi penengah yang objektif dan menghargai keberagaman"* |
| **Loyal** | Setia Pancasila/NKRI, jaga rahasia jabatan | *"menjaga kerahasiaan data dan menolak paham intoleran"* |
| **Adaptif** | Proaktif hadapi perubahan, inovatif | *"segera menyesuaikan format kerja dan menyusun checklist baru"* |
| **Kolaboratif** | Sinergi lintas unit, terbuka masukan | *"berkoordinasi dengan unit terkait demi target bersama"* |

## 2. Teknik Cepat Membaca Soal TKP Panjang (Hemat 15 Menit!)
Soal TKP sering panjang 4–6 baris. Agar tidak kehabisan waktu untuk 45 soal:
1. **Baca kalimat terakhir terlebih dahulu** (*"Sikap Anda yang paling tepat adalah..."* / *"Tindakan pertama Anda..."*) agar otak langsung tahu konteks pertanyaannya.
2. **Identifikasi 1 aspek yang diuji** (Pelayanan? TIK? Profesionalisme? Anti Radikalisme?).
3. **Coret cepat 2–3 opsi** yang pasif, melanggar aturan, defensif, atau egois.
4. **Bandingkan 2 opsi terbaik tersisa (Skor 4 vs Skor 5):** pilih yang **paling tuntas, paling kolaboratif, dan berdampak paling luas** tanpa keluar dari wewenang.

## 3. Simulasi Alokasi Waktu 100 Menit (110 Soal SKD)
- **Menit 0–35 (35 menit):** 45 soal **TKP** (~45 detik/soal). Pastikan **0 soal kosong**!
- **Menit 35–55 (20 menit):** 30 soal **TWK** (~40 detik/soal). Tandai `Ragu-ragu` jika buntu > 50 detik.
- **Menit 55–90 (35 menit):** 35 soal **TIU** (~60 detik/soal). Kerjakan verbal & figural cepat dulu, baru hitung cerita.
- **Menit 90–100 (10 menit):** Review semua nomor bertanda `Ragu-ragu` dan pastikan **110 dari 110 soal terjawab**. $md$,
    11,
    true
  )
on conflict (slug) do update set
  category = excluded.category,
  sub_topic = excluded.sub_topic,
  title = excluded.title,
  content_markdown = excluded.content_markdown,
  estimated_read_minutes = excluded.estimated_read_minutes,
  is_published = excluded.is_published;
