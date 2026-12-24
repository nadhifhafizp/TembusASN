-- =====================================================================
-- SEED 34: Pembaruan Menyeluruh Materi Belajar Sesuai Kisi-Kisi 2026
-- Mengacu Keputusan MenPANRB Nomor 674 Tahun 2026 (selaras dengan
-- https://rekrutmencpns.id/materi#materi):
--   1. Nonaktifkan modul usang yang sudah dihapus (Analogi Kata, Kepmen 321/2024)
--   2. Normalisasi sub_topic seluruh modul TWK, TIU, TKP ke nomenklatur 2026
--   3. Perbarui isi modul lama yang masih menyebut 321/2024 atau Analogi Kata
--   4. Tambah 5 modul inti baru 2026 (Integritas, Penalaran Induktif,
--      Perbandingan Kuantitatif & Kecukupan Data, Figural 2026, Adaptasi TIK)
-- Bersifat idempoten.
-- =====================================================================

-- 1. Nonaktifkan modul yang sudah tidak relevan dengan kisi-kisi 2026
update public.materials
set is_published = false
where slug in (
  'analogi-kata-presisi',
  'kepmenpanrb-321-2024-skd-cpns'
);

-- 2. Normalisasi sub_topic seluruh modul SKD agar 100% sesuai nomenklatur 674/2026
-- TWK (5 materi resmi: Nasionalisme, Integritas, Bela Negara, Empat Konsensus Kebangsaan, Bahasa Indonesia)
update public.materials
set sub_topic = 'Empat Konsensus Kebangsaan'
where category = 'TWK'
  and sub_topic in (
    'Pilar Negara',
    'UUD 1945',
    'NKRI & Pemerintahan',
    'NKRI & Wawasan Nusantara',
    'Bhinneka Tunggal Ika',
    'HAM & Demokrasi'
  );

update public.materials
set sub_topic = 'Nasionalisme'
where category = 'TWK'
  and sub_topic in (
    'Nasionalisme & Bela Negara',
    'Nasionalisme & Hubungan Internasional',
    'Sejarah & Kebangsaan'
  )
  and slug not in ('uu-23-2019-nilai-dasar-bela-negara', 'strategi-penalaran-kasus-twk');

update public.materials
set sub_topic = 'Bela Negara'
where slug = 'uu-23-2019-nilai-dasar-bela-negara';

update public.materials
set sub_topic = 'Integritas'
where slug = 'strategi-penalaran-kasus-twk';

update public.materials
set sub_topic = 'Bahasa Indonesia'
where slug = 'eyd-v-resmi-perubahan-utama-puebi';

-- TIU (3 kelompok resmi: Kemampuan Verbal, Kemampuan Numerik, Kemampuan Figural)
update public.materials
set sub_topic = 'Kemampuan Verbal'
where category = 'TIU'
  and sub_topic in (
    'Silogisme & Logika',
    'Penalaran Analitis',
    'Verbal & Pemahaman Bacaan',
    'Analogi & Verbal',
    'Silogisme',
    'Penalaran Induktif'
  );

update public.materials
set sub_topic = 'Kemampuan Numerik'
where category = 'TIU'
  and sub_topic in (
    'Numerik & Berhitung',
    'Aljabar & Geometri',
    'Statistika & Peluang',
    'Aritmetika Sosial',
    'Deret Angka',
    'Perbandingan Kuantitatif',
    'Soal Cerita',
    'Berhitung'
  );

update public.materials
set sub_topic = 'Kemampuan Figural'
where category = 'TIU'
  and (
    sub_topic ilike 'figural%'
    or sub_topic ilike '%matriks%'
  );

-- TKP (6 materi resmi: Pelayanan Publik, Jejaring Kerja, Sosial Budaya,
-- Adaptasi terhadap Perkembangan TIK, Profesionalisme, Anti Radikalisme)
update public.materials
set sub_topic = 'Adaptasi terhadap Perkembangan TIK'
where category = 'TKP'
  and sub_topic in (
    'Teknologi Informasi',
    'Teknologi Informasi & SPBE',
    'Adaptasi TIK'
  );

update public.materials
set sub_topic = 'Profesionalisme'
where category = 'TKP'
  and sub_topic = 'Profesionalisme & Jejaring Kerja';

update public.materials
set sub_topic = 'Anti Radikalisme'
where category = 'TKP'
  and sub_topic = 'Anti-Radikalisme';

-- 3. Perbarui modul lama yang judul atau isinya masih merujuk 321/2024 / Analogi Kata
update public.materials
set
  sub_topic = 'Empat Konsensus Kebangsaan',
  title = 'Kisi-Kisi Resmi SKD CPNS 2026 (KepmenPANRB No. 674/2026) & Ketentuan Nilai SKD 2024',
  estimated_read_minutes = 10,
  is_published = true,
  content_markdown = E'## Ringkasan KepmenPANRB Nomor 674 Tahun 2026

Seleksi Kompetensi Dasar (SKD) CPNS Tahun Anggaran 2026 dilaksanakan dengan sistem **CAT BKN** sebanyak **110 butir soal** dalam waktu **100 menit** (atau **130 menit** khusus pelamar penyandang disabilitas sensorik netra pada kebutuhan khusus disabilitas).

| Komponen | Jumlah Soal | Bobot Nilai | Ambang Batas Umum | Nilai Maksimal |
| :--- | :---: | :---: | :---: | :---: |
| **TWK** | 30 soal | Benar 5, Salah/Kosong 0 | **65** | 150 |
| **TIU** | 35 soal | Benar 5, Salah/Kosong 0 | **80** | 175 |
| **TKP** | 45 soal | Skala 1 sampai 5, Kosong 0 | **166** | 225 |
| **Total** | **110 soal** | Kumulatif | Lulus ketiganya | **550** |

### 4 Perubahan Kunci Dibandingkan Kepmen 321/2024
1. **TWK:** "Pilar Negara" resmi diperbarui menjadi **Empat Konsensus Kebangsaan** (Pancasila, UUD 1945, NKRI, Bhinneka Tunggal Ika), dan "Bahasa Negara" menjadi **Bahasa Indonesia**.
2. **TIU Kemampuan Verbal:** **Analogi Kata dihapus**, digantikan oleh **Penalaran Induktif** bersama Silogisme dan Analitis.
3. **TIU Kemampuan Figural:** **Ketidaksamaan Gambar dihapus**, digantikan oleh **Penalaran Matriks** bersama Serial dan Analogi Gambar.
4. **TKP:** "Teknologi Informasi" diperluas menjadi **Adaptasi terhadap Perkembangan TIK** (menekankan literasi digital, etika, dan keamanan data).

### Struktur Lengkap Kisi-Kisi SKD 2026
- **TWK (5 Materi):** Nasionalisme, Integritas, Bela Negara, Empat Konsensus Kebangsaan, dan Bahasa Indonesia.
- **TIU (3 Kelompok / 10 Sub-Kemampuan):**
  - *Kemampuan Verbal:* Silogisme, Penalaran Induktif, Analitis.
  - *Kemampuan Numerik:* Berhitung, Deret Angka, Perbandingan Kuantitatif (2 atau 3 data & Kecukupan Data), Soal Cerita.
  - *Kemampuan Figural:* Serial, Analogi Gambar, Penalaran Matriks.
- **TKP (6 Materi):** Pelayanan Publik, Jejaring Kerja, Sosial Budaya, Adaptasi terhadap Perkembangan TIK, Profesionalisme, dan Anti Radikalisme.

### Ketentuan Penggunaan Nilai SKD Tahun Anggaran 2024 di CPNS 2026
Pelamar CPNS 2026 dapat memilih menggunakan nilai SKD tahun anggaran 2024 apabila memenuhi seluruh syarat berikut:
1. Melamar di SSCASN dengan **NIK yang sama** seperti saat seleksi 2024.
2. Melamar pada **jenjang pendidikan yang sama** dengan seleksi 2024.
3. Dapat melamar pada jabatan dan/atau instansi yang sama maupun berbeda pada 2026.
4. Nilai SKD 2024 memenuhi **Nilai Ambang Batas SKD 2026** sesuai jenis kebutuhan yang dilamar.
5. Dinyatakan lulus seleksi administrasi CPNS 2026.

**Catatan penting:** Pelamar yang memilih memakai nilai SKD 2024 tidak dapat mengikuti tes SKD 2026. Sebaliknya, jika memilih ikut ujian SKD 2026, maka nilai yang dipakai adalah hasil SKD 2026. Pelamar yang lolos ambang batas dapat melaju ke SKB paling banyak **3 kali jumlah kebutuhan jabatan**.'
where slug = 'panduan-resmi-skd-kepmenpanrb-674-2026';

update public.materials
set
  sub_topic = 'Kemampuan Verbal',
  title = 'Modul Lengkap TIU Kemampuan Verbal 2026: Silogisme, Penalaran Induktif, & Logika',
  estimated_read_minutes = 12,
  content_markdown = E'## Kemampuan Verbal SKD 2026 (Tanpa Analogi Kata)

Berdasarkan KepmenPANRB Nomor 674 Tahun 2026, Kemampuan Verbal TIU tidak lagi mengujikan Analogi Kata, melainkan berfokus pada tiga sub-kemampuan bernalar tingkat tinggi: **Silogisme**, **Penalaran Induktif**, dan **Penalaran Analitis**.

### 1. Silogisme (Penalaran Deduktif)
Menarik satu kesimpulan yang **pasti benar** murni dari premis tanpa menambah asumsi luar.
- **Modus Ponens:** Jika P maka Q; P terjadi; simpulan: Q terjadi.
- **Modus Tollens:** Jika P maka Q; tidak Q; simpulan: tidak P.
- **Silogisme Hipotetis (Rantai):** P → Q dan Q → R menghasilkan P → R.
- **Kontraposisi (Ekuivalen):** `P → Q` setara persis dengan `~Q → ~P`.
- **Hukum De Morgan (Sering jadi jebakan HOTS):**
  - Negasi dari `(P dan Q)` adalah `(~P atau ~Q)`.
  - Negasi dari `"Semua A adalah B"` adalah `"Sebagian A bukan B"` (bukan `"Semua A bukan B"`).
- **Aturan Kuantor:** Premis `Semua + Sebagian` selalu menghasilkan simpulan berkuantor `Sebagian`. Dua premis `Sebagian + Sebagian` tidak menghasilkan simpulan pasti.

### 2. Penalaran Induktif (Materi Baru 2026)
Mengidentifikasi pola, tren, generalisasi, atau hubungan sebab-akibat yang paling didukung data khusus.
- **Uji Variabel Pengganggu:** Jangan langsung menyimpulkan kausalitas bila dua kejadian hanya berkorelasi bersamaan.
- **Hindari Overgeneralisasi:** Data dari 1 wilayah atau 1 kelompok sampel tidak otomatis berlaku untuk "seluruh nasional" atau "semua pegawai".
- **Pilih Simpulan Paling Didukung Bukti:** Gunakan kata terukur (*cenderung, sebagian besar, berpeluang, pada sampel tersebut*) daripada klaim mutlak (*pasti, selalu, 100%*).

### 3. Strategi Cepat di Ruang CAT
1. Ubah kalimat panjang menjadi simbol singkat (`P → Q`, `~R`).
2. Coret opsi yang menyimpulkan `Q → P` (kesesatan *affirming the consequent*) atau `~P → ~Q`.
3. Pada soal Penalaran Induktif, eliminasi dulu opsi yang menambah fakta baru yang tidak disebut di tabel atau paragraf.'
where slug = 'tiu-lengkap-verbal-silogisme-analogi';

update public.materials
set
  sub_topic = 'Kemampuan Numerik',
  title = 'Peta Lengkap 3 Kelompok & 10 Sub-Materi TIU 2026 (KepmenPANRB 674/2026)',
  estimated_read_minutes = 11,
  content_markdown = E'## Peta Lengkap TIU SKD 2026 (35 Soal · Ambang Batas 80)

TIU 2026 terdiri dari **3 kelompok utama** dan **10 sub-kemampuan resmi**:

### A. Kemampuan Verbal
1. **Silogisme:** deduksi premis, kontraposisi, kuantor, hukum De Morgan.
2. **Penalaran Induktif (Baru):** generalisasi pola data, tren tabel, identifikasi bias/variabel pengganggu.
3. **Analitis:** pengurutan linear, meja bundar, jadwal bersyarat, dan kombinasi tim.

### B. Kemampuan Numerik
4. **Berhitung:** identitas aljabar (`a² - b²`, `a³ - b³`), pecahan/persen bertingkat, akar dan pangkat.
5. **Deret Angka:** deret bertingkat kuadrat/kubik, operasi ganda (`×2 - k`), Fibonacci tergeser, deret lompat 2/3 jalur.
6. **Perbandingan Kuantitatif:** membandingkan 2 atau 3 data (`P, Q, R`) serta **Kecukupan Data** (memutus apakah pernyataan (1) dan (2) cukup).
7. **Soal Cerita:** perbandingan berbalik nilai (proyek terhenti), diskon bertingkat terbalik, kecepatan berpapasan (*head-start*), rata-rata gabungan (aligasi), dan peluang komplemen.

### C. Kemampuan Figural
8. **Serial:** perubahan bertahap 3-4 atribut (rotasi dipercepat, jumlah sisi, arsiran, pergerakan dua elemen).
9. **Analogi Gambar:** memindahkan aturan transformasi (rotasi + inversi/tukar posisi) dari pasangan A:B ke C:?.
10. **Penalaran Matriks (Baru):** pola baris, kolom, diagonal, bujur sangkar Latin 3×3/4×4, serta superposisi XOR (elemen bertumpuk saling menghapus).

### Rumus Cepat Wajib Hafal
- Selisih kuadrat & kubus: `a² - b² = (a - b)(a + b)` dan `(a³ - b³)/(a² + ab + b²) = a - b`.
- Proyek terhenti: `Tambahan pekerja = (Pekerja × Hari terhenti) ÷ Sisa hari aktual`.
- Diskon bertingkat `d1% + d2%`: faktor bayar = `(1 - d1/100)(1 - d2/100)`.
- Perubahan luas (+p%, -q%): faktor baru = `(1 + p/100)(1 - q/100)`.
- Aligasi rata-rata gabungan: `nA : nB = |xB - xGab| : |xGab - xA|`.'
where slug = 'peta-lengkap-rumus-submateri-tiu';

update public.materials
set
  sub_topic = 'Pelayanan Publik',
  title = 'Peta Lengkap 6 Aspek Resmi TKP 2026 (KepmenPANRB 674/2026) + Indikator Skor 5',
  estimated_read_minutes = 11,
  content_markdown = E'## 6 Aspek Resmi TKP SKD 2026 (45 Soal · Ambang Batas 166)

Berbeda dari TWK dan TIU, seluruh opsi A sampai E pada TKP bernilai antara **1 hingga 5** (tidak menjawab = 0). Kunci menembus skor 190+ adalah membedakan opsi **skor 5** (solutif, sistemik, proaktif, taat aturan) dari opsi **skor 4** (sekadar sopan atau reaktif).

| No | Aspek Resmi 2026 | Fokus Penilaian | Indikator Kunci Skor 5 |
| :---: | :--- | :--- | :--- |
| 1 | **Pelayanan Publik** | Ramah, cekatan, tanpa pamrih, perbaikan berkelanjutan | Layani adil & cepat sesuai SOP + beri solusi tuntas dan perbaikan sistem |
| 2 | **Jejaring Kerja** | Kolaborasi internal dan eksternal mencapai tujuan organisasi | Inisiatif sinkronisasi, berbagi informasi transparan, win-win solution |
| 3 | **Sosial Budaya** | Harmoni di tengah keragaman latar belakang sosial budaya | Empati, dialog dengan tokoh/warga lokal, adaptif tanpa diskriminasi |
| 4 | **Adaptasi terhadap Perkembangan TIK** | Pemanfaatan TIK secara bijak, adaptif, dan etis | Adopsi teknologi baru + jaga keamanan data pribadi + verifikasi validitas |
| 5 | **Profesionalisme** | Keahlian, akuntabilitas, integritas, dan komitmen kerja | Tuntaskan tugas bermutu, transparan atas kesalahan, kelola prioritas |
| 6 | **Anti Radikalisme** | Menolak kekerasan/pemaksaan keyakinan, terbuka pada perbedaan | Tenang, tabayyun/dialog berbasis Pancasila, eskalasi jalur resmi bila melanggar |

### Rumus Eliminasi Opsi Skor 5 vs 4
1. **Jangan terjebak kata manis saja:** Opsi skor 4 sering terdengar sangat sopan, tetapi pasif (hanya menolak tanpa menawarkan solusi alternatif).
2. **Cari kombinasi "Tuntas + Sistemik":** Menangani kasus hari ini sekaligus mencegah masalah serupa terulang (misal melapor celah keamanan ke tim TI + menunda fitur rentan).
3. **Prioritas kepatuhan:** Dalam dilema antara kecepatan layanan dan pelindungan data/aturan hukum, skor 5 selalu menjaga aturan sambil tetap membantu pemohon secara manusiawi.'
where slug = 'peta-lengkap-6-aspek-resmi-tkp';

update public.materials
set
  sub_topic = 'Adaptasi terhadap Perkembangan TIK',
  title = 'Modul Lengkap TKP Bagian 2: Profesionalisme, Adaptasi TIK, & Anti Radikalisme',
  estimated_read_minutes = 12
where slug = 'tkp-lengkap-profesionalisme-tik-antiradikalisme';

-- 4. Tambahkan 5 Modul Inti Baru 100% Sesuai Kisi-Kisi KepmenPANRB 674/2026
insert into public.materials (
  category, sub_topic, title, slug, content_markdown, estimated_read_minutes, is_published
)
values
  (
    'TWK',
    'Integritas',
    'Modul Lengkap TWK 2026: Integritas ASN, Benturan Kepentingan, & Antikorupsi',
    'twk-2026-integritas-asn',
    E'## Hakikat Integritas dalam Kisi-Kisi TWK 2026

Sesuai KepmenPANRB Nomor 674 Tahun 2026, **Integritas** menilai keselarasan antara pikiran, perkataan, sikap, dan tindakan berdasarkan kejujuran, tanggung jawab, konsistensi, keteguhan moral, serta komitmen terhadap kepentingan bangsa dan negara.

### 1. Sembilan Nilai Integritas (KPK)
- **Inti:** Jujur, Disiplin, Tanggung Jawab.
- **Sikap:** Adil, Berani, Peduli.
- **Etos Kerja:** Kerja Keras, Mandiri, Sederhana.

### 2. Membedakan Gratifikasi, Suap, dan Pemerasan (UU Tipikor)
| Jenis | Inisiatif & Kesepakatan | Kewajiban ASN |
| :--- | :--- | :--- |
| **Gratifikasi** | Pemberian terkait jabatan tanpa kesepakatan awal (hadiah, tiket, fasilitas seminar) | Wajib ditolak; bila tidak dapat ditolak langsung, laporkan ke KPK maksimal **30 hari kerja** |
| **Suap** | Ada kesepakatan timbal balik (*meeting of minds*) untuk memengaruhi keputusan | Tindak pidana korupsi langsung bagi pemberi maupun penerima |
| **Pemerasan** | Pejabat memaksa pihak lain memberi sesuatu dengan menyalahgunakan kekuasaan | Tindak pidana korupsi berat |

### 3. Pola Kasus Dilematis HOTS yang Sering Muncul
1. **Pengadaan darurat bencana:** Percepatan penunjukan langsung tetap wajib akuntabel (dokumentasi kewajaran harga paralel) dan bebas konflik kepentingan dengan kenalan pribadi.
2. **Undangan narasumber dari pihak yang sedang dievaluasi:** Fasilitas tiket bisnis, hotel, atau honorarium dari pemohon izin adalah benturan kepentingan langsung. Hadir hanya atas penugasan resmi dengan biaya dinas instansi sendiri.
3. **E-katalog resmi namun spesifikasi dikondisikan:** Transaksi pada sistem resmi tetap korupsi apabila disertai rekayasa spesifikasi untuk mengunci merek tertentu atau kesepakatan komisi (*kickback*).
4. **Tekanan atasan melanggar aturan:** ASN wajib mengingatkan risiko hukum secara objektif dan profesional, tidak ikut menandatangani dokumen manipulatif, serta menggunakan mekanisme keberatan tertulis sesuai tata kelola pemerintahan.',
    10,
    true
  ),
  (
    'TIU',
    'Kemampuan Verbal',
    'Modul Lengkap TIU 2026: Penalaran Induktif (Pengganti Analogi Kata)',
    'tiu-2026-penalaran-induktif',
    E'## Menguasai Penalaran Induktif di SKD 2026

Mulai SKD CPNS 2026 (KepmenPANRB No. 674/2026), sub-materi Analogi Kata dihapus dan digantikan oleh **Penalaran Induktif**. Fokusnya adalah membaca pola hubungan, tren, atau prinsip umum dari serangkaian data/kasus khusus untuk merumuskan generalisasi atau penjelasan yang paling berpeluang benar.

### 1. Perbedaan Penalaran Deduktif vs Induktif
- **Deduktif (Silogisme):** Dari aturan umum ke kesimpulan khusus yang 100% pasti benar.
- **Induktif:** Dari beberapa pengamatan/data khusus ke hipotesis, tren, atau generalisasi yang paling kuat didukung bukti.

### 2. Empat Pola Soal Penalaran Induktif CAT BKN
1. **Tren Data Komparatif:** Membandingkan dua kelompok atau beberapa tahun (misal penurunan keluhan warga setelah loket digital dibuka) lalu menarik pola utama.
2. **Kontrol Variabel Pengganggu (*Confounding Variable*):** Contoh: desa yang memiliki aplikasi antrean juga baru saja menambah 2 kali lipat jumlah petugas. Menyimpulkan bahwa peningkatan layanan semata-mata karena aplikasi adalah kesimpulan keliru karena ada variabel lain yang berubah bersamaan.
3. **Bias Seleksi Sampel:** Survei kepuasan yang hanya diisi pengguna aplikasi ponsel tidak boleh digeneralisasi untuk seluruh warga lansia di pedesaan yang tidak memakai ponsel.
4. **Memperkuat vs Memperlemah Argumen:** Cari fakta tambahan yang menutup penjelasan alternatif (memperkuat) atau memunculkan penyebab lain/kasus tandingan (memperlemah).

### 3. Jebakan Pengecoh yang Wajib Dieliminasi
- **Overgeneralisasi:** Kata ekstrem seperti *"semua"*, *"selalu"*, *"pasti"*, *"satu-satunya penyebab"* padahal data hanya mencakup sebagian kecil kasus.
- **False Cause (Korelasi ≠ Kausalitas):** Dua angka naik bersamaan tidak otomatis berarti A menyebabkan B.
- **Di Luar Cakupan Data:** Opsi terdengar bijak secara umum, tetapi tidak pernah didukung fakta dalam soal.',
    10,
    true
  ),
  (
    'TIU',
    'Kemampuan Numerik',
    'Modul Lengkap TIU 2026: Perbandingan Kuantitatif (2-3 Data) & Kecukupan Data',
    'tiu-2026-perbandingan-kuantitatif-kecukupan-data',
    E'## Perbandingan Kuantitatif & Kecukupan Data (TIU Numerik 2026)

Pada kisi-kisi 2026, Perbandingan Kuantitatif tidak hanya membandingkan `P` dan `Q`, melainkan diperluas menjadi **3 kuantitas (`P, Q, R`)** serta soal **Kecukupan Data** (*Data Sufficiency*) yang menuntut ketelitian aljabar tanpa harus selalu menghitung hasil akhir sampai tuntas.

### 1. Perbandingan 2 dan 3 Kuantitas (`P, Q, R`)
- **Uji Kasus Batas (Boundary Test):** Jika soal memuat variabel seperti `x` dan `y`, uji minimal 4 jenis nilai: bilangan positif besar (`2`), pecahan antara 0 dan 1 (`1/2`), nol (`0`), dan bilangan negatif (`-2`).
- **Sederhanakan Sebelum Menghitung:** Gunakan pemfaktoran `(a² - b²)/(a + b) = a - b` dan konversi persen-pecahan (`25% = 1/4`, `12,5% = 1/8`, `37,5% = 3/8`).
- **Waspadai Margin Rapat:** Soal HOTS sengaja menyusun `P, Q, R` hanya terpaut 1 sampai 2 angka agar tebakan kasar meleset.

### 2. Lima Pilihan Baku Soal Kecukupan Data
- **(A)** Pernyataan (1) SAJA cukup, tetapi (2) SAJA tidak cukup.
- **(B)** Pernyataan (2) SAJA cukup, tetapi (1) SAJA tidak cukup.
- **(C)** DUA pernyataan BERSAMA-SAMA cukup, tetapi SATU pernyataan SAJA tidak cukup.
- **(D)** Pernyataan (1) SAJA cukup dan (2) SAJA cukup.
- **(E)** Pernyataan (1) dan (2) tidak cukup.

### 3. Lima Jebakan Paling Mematikan di Kecukupan Data
1. **Jebakan Bilangan Negatif pada Kuadrat:** `x² > y²` TIDAK menjamin `x > y` (uji `x = -5, y = 2`).
2. **Jebakan Pecahan `0 < x < 1`:** `x³ < x²` bernilai benar jika `0 < x < 1` atau `x < 0`, tetapi SALAH saat `x = 0` atau `x ≥ 1`.
3. **Jebakan Persamaan Dependen:** `a + 2b = 12` dan `3a + 6b = 36` tampak seperti 2 persamaan, padahal identik (kelipatan 3), sehingga tetap tidak cukup mencari `a`.
4. **Jebakan Akar Ganda Kuadrat:** `x² - 7x + 12 = 0` menghasilkan dua nilai (`x = 3` dan `x = 4`). Jika syarat (2) hanya `x > 1`, kedua akar masih lolos sehingga nilai `x` belum tunggal.
5. **Jawaban "Pasti Tidak" Tetap CUKUP:** Untuk pertanyaan Ya/Tidak ("Apakah x > 5?"), jika suatu pernyataan membuktikan x PASTI ≤ 5 (jawaban pasti TIDAK), maka pernyataan itu **SUDAH CUKUP**!',
    11,
    true
  ),
  (
    'TIU',
    'Kemampuan Figural',
    'Modul Lengkap TIU 2026: Figural Serial, Analogi Gambar, & Penalaran Matriks (3×3, 4×4, Raven XOR)',
    'tiu-2026-figural-serial-analogi-matriks',
    E'## Kemampuan Figural SKD 2026 (Tanpa Ketidaksamaan Gambar)

Sesuai KepmenPANRB Nomor 674 Tahun 2026, **Ketidaksamaan Gambar dihapus** dan digantikan oleh **Penalaran Matriks**, melengkapi **Serial** dan **Analogi Gambar**.

### 1. Penalaran Matriks (Sub-Materi Baru & Paling Menantang)
Pola matriks 3×3 maupun 4×4 tidak selalu dibaca kiri-ke-kanan; biasakan cek **baris, kolom (vertikal), dan diagonal** secara cepat:
- **Bujur Sangkar Latin (Distribusi):** Setiap bentuk/arsiran muncul tepat satu kali pada tiap baris dan kolom.
- **Superposisi XOR (Raven APM):** Gabungkan kolom 1 dan kolom 2; elemen yang bertumpuk di kedua kotak **saling menghilangkan**, sedangkan elemen yang hanya muncul di satu kotak **dipertahankan** di kolom 3. Pada matriks 4×4, paritas 3-arah mempertahankan piksel yang muncul **ganjil** (1 atau 3 kali).
- **Multi-Atribut Serentak (4 Aturan):** Pisahkan analisis satu per satu: (1) bentuk luar, (2) arsiran/bingkai ganda, (3) sudut rotasi jarum per kolom vs per baris, dan (4) aritmetika titik sudut. Eliminasi pengecoh yang meleset walau hanya di 1 atribut.
- **Matriks Bilangan Non-Linear:** Uji kombinasi dua operasi, seperti `(c1 × c2) - c3`, `c1² - c2²`, atau `c1² + c2 - c3`.

### 2. Figural Serial
- Cek **rotasi dipercepat** (misal `+45°, +90°, +135°, +180°`) bukan hanya rotasi tetap.
- Cek **pola dua elemen bergerak berlawanan arah** pada keliling grid 3×3 (misal satu elemen melompat `+2` searah jarum jam, elemen lain `-1` berlawanan arah, dan melebur saat bertemu).
- Cek **jumlah sisi poligon** dan **siklus arsiran** yang berbeda periode (misal bentuk siklus 3, arsiran siklus 2).

### 3. Figural Analogi Gambar (`A : B = C : ?`)
Identifikasi seluruh transformasi dari `A` ke `B` terlebih dahulu (misal rotasi 90° + inversi warna hitam-putih, atau pertukaran bangun dalam-luar + komplemen titik `5 - n`), lalu terapkan urutan operasi yang persis sama pada `C`.',
    11,
    true
  ),
  (
    'TKP',
    'Adaptasi terhadap Perkembangan TIK',
    'Modul Lengkap TKP 2026: Adaptasi terhadap Perkembangan TIK, Etika AI, & Keamanan Data',
    'tkp-2026-adaptasi-perkembangan-tik',
    E'## Adaptasi terhadap Perkembangan TIK dalam TKP 2026

Pada KepmenPANRB Nomor 674 Tahun 2026, aspek TIK diperbarui dari sekadar "Teknologi Informasi" menjadi **Adaptasi terhadap Perkembangan TIK**. Penekanannya mencakup kesiapan ASN menerima pembaruan sistem (SPBE, otomasi, AI), memanfaatkannya untuk meningkatkan kualitas layanan publik, sekaligus mematuhi etika dan keamanan informasi.

### 1. Empat Dimensi Utama Penilaian Skor 5
1. **Adaptif & Solutif pada Sistem Baru:** Saat sistem digital baru (misal OCR/AI verifikasi berkas) masih memiliki keterbatasan pada dokumen tertentu, skor 5 tetap memanfaatkannya untuk dokumen yang sesuai, melakukan verifikasi manual pada kasus rentan, dan melaporkan sampel galat ke tim pengembang (bukan membuang sistem atau pasrah mengikuti kesalahan mesin).
2. **Pelindungan Data Pribadi (UU No. 27 Tahun 2022 / UU PDP):** Dilarang keras mengunggah data pribadi warga (NIK, alamat, rekam medis) ke aplikasi gratis/AI publik eksternal. Skor 5 menolak dengan santun sekaligus membantu rekan memakai perangkat internal resmi dengan data agregat/anonim.
3. **Respons Cepat Celah Keamanan Layanan:** Bila menemukan celah kebocoran data pada portal instansi menjelang peluncuran, skor 5 segera mendokumentasikan bukti teknis, melapor ke tim keamanan TI dan pimpinan, serta merekomendasikan penutupan sementara fitur rentan hingga ditambal.
4. **Pendampingan Inklusif & Literasi Digital:** Membantu rekan senior atau warga yang belum terbiasa dengan layanan digital melalui panduan ringkas dan pendampingan praktis tanpa merendahkan.

### 2. Jebakan Opsi Skor 4 vs Skor 5
- **Skor 4:** Benar secara aturan (misal menolak unggah data ke web publik), tetapi berhenti di situ tanpa membantu solusi kerja rekan.
- **Skor 5:** Menjaga kepatuhan keamanan/etika TIK **sekaligus** menghadirkan solusi alternatif yang aman dan berkelanjutan.',
    10,
    true
  ),
  (
    'TKP',
    'Jejaring Kerja',
    'Modul Lengkap TKP 2026: Jejaring Kerja & Kolaborasi Lintas Unit',
    'tkp-2026-jejaring-kerja',
    E'## Jejaring Kerja dalam Kisi-Kisi TKP 2026

Aspek **Jejaring Kerja** mengukur kemampuan ASN membangun dan memelihara kolaborasi internal maupun eksternal agar seluruh pihak berperan aktif mencapai tujuan organisasi.

### 1. Prinsip Utama Skor 5 pada Jejaring Kerja
- **Inisiatif Sinkronisasi:** Saat terjadi perbedaan format data atau keterlambatan antar-instansi, skor 5 membuka ruang dialog singkat, menyamakan standar, dan menawarkan alat bantu bersama (bukan sekadar mengirim surat teguran atau menunggu pasif).
- **Membangun Kepercayaan Lintas Unit:** Jika unit mitra ragu berbagi data karena khawatir skor kinerjanya turun, skor 5 menegaskan tujuan perbaikan kebijakan bersama dan menyepakati protokol validasi/anonimisasi sebelum publikasi.
- **Berbagi Informasi Terbuka:** Menghindari ego sektoral dan aktif melibatkan koordinator lintas unit saat hambatan melampaui wewenang teknis pribadi.

### 2. Pembeda Skor 5 vs 4 vs 3
- **Skor 5:** Proaktif berkoordinasi + menawarkan solusi teknis bersama (*win-win*).
- **Skor 4:** Berkomunikasi sopan dan memberi panduan tertulis, namun tetap menunggu pihak lain bergerak sendiri.
- **Skor 3:** Langsung menyerahkan masalah ke atasan atau meminta perpanjangan tenggat tanpa upaya kolaborasi awal.',
    8,
    true
  ),
  (
    'TKP',
    'Sosial Budaya',
    'Modul Lengkap TKP 2026: Sosial Budaya & Adaptasi Masyarakat Majemuk',
    'tkp-2026-sosial-budaya',
    E'## Sosial Budaya dalam Kisi-Kisi TKP 2026

Aspek **Sosial Budaya** menilai kemampuan ASN membangun hubungan sosial yang positif, inklusif, dan empatik di tengah keragaman agama, suku, bahasa, dan adat istiadat.

### 1. Prinsip Utama Skor 5 pada Sosial Budaya
- **Pendekatan Dialogis & Kearifan Lokal:** Saat program pemerintah ditolak warga karena kesalahpahaman tradisi, skor 5 menemui langsung tokoh adat dan tokoh agama setempat, mendengarkan kekhawatiran warga, lalu menyampaikan program dengan bahasa budaya lokal tanpa memaksa.
- **Pelayanan Tanpa Diskriminasi:** Memberikan akses layanan setara bagi penyandang disabilitas, lansia, dan warga yang hanya fasih bahasa daerah.
- **Respek terhadap Perbedaan di Lingkungan Kerja:** Menyesuaikan jadwal rapat atau kegiatan kantor agar menghormati waktu ibadah dan hari besar seluruh pegawai lintas agama.

### 2. Pembeda Skor 5 vs 4 vs 2
- **Skor 5:** Mendengar aspirasi lokal + merangkul tokoh masyarakat + menyelaraskan cara penyampaian.
- **Skor 4:** Menyampaikan data ilmiah dengan ramah, tetapi belum menyentuh akar kekhawatiran budaya setempat.
- **Skor 2:** Memaksa kehadiran warga lewat aparat desa atau melewatkan wilayah tersebut karena dianggap merepotkan.',
    8,
    true
  )
on conflict (slug) do update set
  category = excluded.category,
  sub_topic = excluded.sub_topic,
  title = excluded.title,
  content_markdown = excluded.content_markdown,
  estimated_read_minutes = excluded.estimated_read_minutes,
  is_published = excluded.is_published;
