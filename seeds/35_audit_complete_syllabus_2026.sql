-- =====================================================================
-- SEED 35: Audit Menyeluruh & Kelengkapan Materi SKD 2026 + Semua SKB
-- Tujuan: memastikan ZERO konten menyesatkan (tidak ada lagi materi
-- Ketidaksamaan Gambar, Analogi Kata, atau acuan 321/2024 yang usang)
-- serta melengkapi 4 modul SKD 2026 + 6 modul SKB agar seluruh 15
-- formasi SSCASN di aplikasi memiliki modul yang akurat dan lengkap.
-- Bersifat idempoten.
-- =====================================================================

-- =====================================================================
-- BAGIAN 1: PERBAIKAN & PEMBERSIHAN MODUL/SOAL YANG MENYESATKAN
-- =====================================================================

-- 1A. Tulis ulang total modul `tiu-lengkap-figural-spasial` yang sebelumnya
--     masih mengajarkan Ketidaksamaan Gambar & mengacu KepmenPANRB 321/2024
update public.materials
set
  sub_topic = 'Kemampuan Figural',
  title = 'Modul Lengkap TIU Figural 2026: Rotasi, Pencerminan, Serial, Analogi, & Penalaran Matriks',
  estimated_read_minutes = 12,
  is_published = true,
  content_markdown = E'## 1. Tiga Sub-Materi Resmi TIU Figural 2026 (KepmenPANRB 674/2026)

Berdasarkan Keputusan MenPANRB Nomor 674 Tahun 2026, sub-materi **Ketidaksamaan Gambar resmi dihapus** dan digantikan oleh **Penalaran Matriks**. Tiga sub-materi figural yang diujikan pada CAT BKN 2026 adalah:

1. **Serial Gambar:** melacak perubahan konsisten dari kotak ke-1 hingga kotak terakhir (rotasi tetap/dipercepat, penambahan sisi, siklus arsiran, dan pergerakan dua elemen berlawanan arah).
2. **Analogi Gambar (`A : B = C : ?`):** memetakan seluruh operasi transformasi dari `A` ke `B` (rotasi + pencerminan/inversi warna/tukar bangun dalam-luar), lalu menerapkannya persis sama pada `C`.
3. **Penalaran Matriks (3×3 dan 4×4):** membaca aturan serentak menurut baris, kolom (vertikal), diagonal, bujur sangkar Latin, maupun superposisi XOR (elemen bertumpuk saling menghapus).

## 2. Trik Cepat Rotasi vs Pencerminan
- **Rotasi Datar (45°, 90°, 135°, 180°):** tidak pernah mengubah orientasi kiri-kanan bangun asimetris (seperti huruf `L`, `F`, atau panah bengkok).
- **Pencerminan (Horizontal/Vertikal):** membalik orientasi kiri-kanan atau atas-bawah. Pada soal Analogi Gambar, cek apakah gambar kedua hanya diputar atau ikut dicerminkan/diinversi warnanya.

## 3. Strategi Anti-Jebakan di Ruang CAT
1. **Jangan lihat gambar secara utuh sekaligus:** pecah menjadi atribut terpisah (1) bentuk luar, (2) arsiran/bingkai ganda, (3) sudut jarum/panah, dan (4) jumlah titik atau piksel.
2. **Coret opsi per atribut:** eliminasi opsi yang salah di atribut paling mudah dilihat terlebih dahulu agar sisa 1-2 kandidat saja dalam 15 detik.
3. **Waspadai pola vertikal pada Matriks:** jika pola kiri-ke-kanan tidak konsisten, segera uji pola atas-ke-bawah (kolom 1, 2, 3).'
where slug = 'tiu-lengkap-figural-spasial';

-- 1B. Perbaiki kalimat usang "ketidaksamaan" di `strategi-tiu-figural-rotasi-seri`
update public.materials
set
  sub_topic = 'Kemampuan Figural',
  content_markdown = replace(
    replace(content_markdown, 'atau ketidaksamaan', 'atau penalaran matriks'),
    'Ketidaksamaan',
    'Penalaran Matriks'
  )
where slug = 'strategi-tiu-figural-rotasi-seri';

-- 1C. Pastikan tidak ada modul aktif lain yang masih mengutip 321/2024 sebagai regulasi berlaku
update public.materials
set content_markdown = replace(
  replace(content_markdown, 'KepmenPANRB No. 321/2024', 'KepmenPANRB No. 674/2026'),
  'KepmenPANRB 321/2024',
  'KepmenPANRB 674/2026'
)
where is_published = true
  and slug <> 'panduan-resmi-skd-kepmenpanrb-674-2026'
  and content_markdown like '%321/2024%';

-- 1D. Rapikan sisa sub_topic TKP dan TWK lama agar masuk tepat ke 14 pilar resmi 2026
update public.materials
set sub_topic = 'Adaptasi terhadap Perkembangan TIK'
where category = 'TKP'
  and slug = 'etika-digital-keamanan-informasi-tkp';

update public.materials
set sub_topic = 'Profesionalisme'
where category = 'TKP'
  and sub_topic in (
    'Core Values ASN',
    'Pengambilan Keputusan & Manajemen Waktu',
    'Panduan Seleksi'
  );

update public.materials
set sub_topic = 'Empat Konsensus Kebangsaan'
where category = 'TWK'
  and sub_topic in ('Panduan Seleksi', 'Regulasi Resmi');

-- 1E. Pastikan tidak ada soal aktif di bank soal yang masih menanyakan "ketidaksamaan gambar"
update public.questions
set
  sub_topic = 'Figural: Penalaran Matriks',
  question_text = E'Perhatikan matriks rotasi panah 3×3 berikut:\nBaris 1: [↑] [→] [↓]\nBaris 2: [→] [↓] [←]\nBaris 3: [↓] [←] [?]\nArah panah yang tepat untuk menggantikan tanda tanya (?) adalah...',
  explanation = 'Setiap bergeser 1 kolom ke kanan maupun turun 1 baris, arah panah berputar 90° searah jarum jam: ↑ → ↓ ← ↑. Dari ← pada baris 3 kolom 2 diperoleh ↑.'
where category = 'TIU'
  and question_text ilike '%ketidaksamaan gambar%';

-- =====================================================================
-- BAGIAN 2: TAMBAHAN 4 MODUL SKD 2026 (MENGISI CELAH YANG MASIH TIPIS)
-- =====================================================================

insert into public.materials (
  category, sub_topic, title, slug, content_markdown, estimated_read_minutes, is_published
)
values
  (
    'TWK',
    'Bahasa Indonesia',
    'Modul Lengkap TWK 2026: Evaluasi & Refleksi Informasi Teks, Inferensi, & Kohesi Paragraf',
    'twk-2026-evaluasi-refleksi-teks',
    E'## Mengapa Bahasa Indonesia 2026 Bukan Sekadar Hafalan EYD?

Dalam KepmenPANRB Nomor 674 Tahun 2026, materi **Bahasa Indonesia** secara tegas menilai kemampuan **memahami, menggunakan, mengevaluasi, dan merefleksi informasi** dalam berbagai bidang kehidupan bermasyarakat, berbangsa, dan bernegara.

### 1. Empat Keterampilan Baca Teks HOTS SKD
1. **Menentukan Ide Pokok vs Gagasan Penjelas:** ide pokok merangkum keseluruhan paragraf (tidak terlalu sempit seperti contoh angka, tidak terlalu luas melampaui isi teks).
2. **Menarik Simpulan Implisit:** menggabungkan dua kalimat fakta (misal kalimat efisiensi digital + kalimat ketimpangan literasi digital) menjadi satu simpulan utuh yang mencerminkan kedua sisi paragraf.
3. **Menilai Kohesi & Koherensi:** kalimat sumbang adalah kalimat yang subjek atau arah argumennya melenceng dari gagasan utama paragraf, meski memakai kosakata serupa.
4. **Mengevaluasi Keefektifan Kalimat:** waspadai 4 kesalahan tersering:
   - **Subjek ganda / hilang karena kata depan:** *"Bagi peserta yang terlambat tidak diperkenankan masuk"* (salah; hapus *"Bagi"*).
   - **Pleonasmus (boros kata):** *"agar supaya"*, *"para hadirin sekalian"*, *"saling tolong-menolong"*, *"hanya ... saja"*.
   - **Ketidaksejajaran bentuk:** *"peningkatan mutu, mempercepat layanan, dan transparansi"* (perbaiki menjadi paralel: *"peningkatan mutu, percepatan layanan, dan penguatan transparansi"*).
   - **Kata baku & serapan EYD V:** *risiko* (bukan resiko), *analisis* (bukan analisa), *praktik* (bukan praktek), *sistem* (bukan sistim), *izin* (bukan ijin), *asas* (bukan azas), *nasihat* (bukan nasehat), *standar* (bukan standard).

### 2. Jebakan Opsi Pengecoh pada Soal Paragraf
- Opsi yang membalik fakta teks (*sebaiknya dihentikan* padahal teks menyarankan *pendampingan*).
- Opsi berlabel mutlak (*seluruh, pasti, semata-mata*) padahal teks menggunakan batas terukur (*sebagian, berisiko, di daerah terpencil*).',
    10,
    true
  ),
  (
    'TIU',
    'Kemampuan Numerik',
    'Modul Lengkap TIU 2026: Deret Angka Tingkat Lanjut & 6 Pola Soal Cerita HOTS',
    'tiu-2026-deret-lanjut-dan-soal-cerita-hots',
    E'## 1. Membedah Deret Angka HOTS dalam 30 Detik

Saat pola selisih 1 tingkat tidak konstan, uji secara berurutan 5 pola tingkat lanjut berikut:

1. **Operasi Ganda Berulang (`×a ± b`):** contoh `4, 7, 13, 25, 49, ...` mengikuti pola `×2 - 1` (berikutnya `97`).
2. **Deret Bertingkat Kuadrat & Kubik:**
   - Selisih tingkat 2 konstan `+2` menandakan pola `n² + an + c`.
   - Selisih tingkat 3 konstan `+6` menandakan pola kubik seperti `n³ + n` (`2, 10, 30, 68, 130, 222`) atau `n³ - n² + c`.
3. **Fibonacci Tergeser (`U(n) = U(n-1) + U(n-2) - k`):** setiap suku adalah jumlah dua suku sebelumnya dikurangi konstanta tetap.
4. **Deret Lompat 2 & Lompat 3 Jalur:** jika angka naik-turun drastis, pisahkan posisi `(1, 4, 7)`, `(2, 5, 8)`, dan `(3, 6, 9)` karena tiap jalur bisa memakai aturan berbeda (`×2`, `-d`, dan `n²`).
5. **Deret Tabel & Pola Baris-Kolom:** cek relasi antarkolom pada tiap baris terlebih dahulu sebelum melihat urutan linear.

## 2. Enam Pola Soal Cerita HOTS Paling Sering Menjebak
1. **Proyek Terhenti (Cari TAMBAHAN Pekerja):**
   - `Tambahan pekerja = (Pekerja awal × Lama terhenti) ÷ Sisa hari aktual`.
   - *Jebakan:* soal menanyakan **tambahan pekerja**, bukan total pekerja!
2. **Diskon Bertingkat Terbalik (Cari Harga Awal):**
   - Diskon `20% + 10%` berarti bayar `0,8 × 0,9 = 72%` (bukan `70%`). Harga awal = `Harga bayar ÷ 0,72`.
3. **Berpapasan dengan Waktu Berangkat Berbeda (*Head-Start*):**
   - Hitung dulu jarak tempuh kendaraan pertama selama jeda waktu berangkat, kurangkan dari jarak total, baru bagi dengan jumlah kecepatan (`v1 + v2`).
4. **Perubahan Luas Persentase Majemuk:**
   - Panjang naik `p%`, lebar turun `q%` → faktor luas = `(1 + p/100)(1 - q/100)`. Misal `+20%` dan `-20%` hasilnya `1,2 × 0,8 = 0,96` (**turun 4%**, bukan tetap!).
5. **Rata-Rata Gabungan (Metode Aligasi):**
   - `nA : nB = |xB - xGab| : |xGab - xA|`.
6. **Laju Kerja Gabungan Bertahap:**
   - Nyatakan laju sebagai `1/t` pekerjaan per jam. Bila A dan B bersama tuntas 6 jam (`6a + 6b = 1`), lalu A 4 jam + B 9 jam tuntas (`4a + 9b = 1`), langsung samakan `6a + 6b = 4a + 9b → 2a = 3b`.',
    11,
    true
  ),
  (
    'TIU',
    'Kemampuan Figural',
    'Modul Khusus TIU 2026: Bedah Penalaran Matriks 3×3, 4×4, Raven XOR, & 4-Atribut',
    'tiu-2026-bedah-penalaran-matriks-hots',
    E'## Menguasai Penalaran Matriks (Sub-Materi Baru TIU 2026)

Penalaran Matriks menggantikan Ketidaksamaan Gambar sejak KepmenPANRB 674/2026. Untuk soal level HOTS (setara *Raven''s Advanced Progressive Matrices*), gunakan protokol audit **4 langkah cepat**:

### Langkah 1: Identifikasi Sumbu Aturan (Baris vs Kolom vs Diagonal)
- Jangan terpaku membaca kiri-ke-kanan saja. Soal HOTS sering menyembunyikan aturan secara **vertikal** (Baris 3 berasal dari Baris 1 dan Baris 2 pada kolom yang sama).

### Langkah 2: Kenali 4 Arsitektur Matriks Tersulit
1. **Bujur Sangkar Latin (3×3 atau 4×4):** setiap elemen (bentuk luar, arsiran, simbol) muncul tepat satu kali pada tiap baris dan tiap kolom.
2. **Superposisi XOR & Paritas 3-Arah (Mini-Grid 3×3 di dalam sel):**
   - Pada matriks 3×3: `Kolom 3 = Kolom 1 XOR Kolom 2` (piksel yang muncul di KEDUA kotak **hilang**, yang muncul hanya di satu kotak **bertahan**).
   - Pada matriks 4×4: `Kolom 4 = Kolom 1 XOR Kolom 2 XOR Kolom 3` (piksel bertahan hanya jika muncul **ganjil**: 1 kali atau 3 kali).
   - *Jebakan pengecoh:* opsi gabungan penuh (`OR`) dan opsi beda 1 piksel.
3. **Multi-Atribut Serentak (4 Aturan dalam 1 Sel):**
   - Pecah satu per satu: (a) Bentuk luar, (b) Mode arsiran/bingkai ganda, (c) Sudut rotasi jarum (waspadai rotasi berbeda antara sumbu kanan `+45°/+135°` dan sumbu bawah `+90°`), (d) Jumlah titik sudut.
   - Setiap pengecoh HOTS sengaja benar di 3 aturan dan hanya meleset di 1 aturan.
4. **Matriks Bilangan Non-Linear (3×3 & 4×4):**
   - Uji pola dua operasi: `(k × c1) - c2`, `c1² - c2²`, `(c1 × c2) - c3 = c4`, atau `c1² + c2 - c3 = c4`.

### Langkah 3: Verifikasi Cepat 2 Baris Pertama
Aturan yang benar WAJIB konsisten 100% pada Baris 1 dan Baris 2 (atau Baris 1-3 pada matriks 4×4) sebelum diterapkan pada sel `(?)`.',
    10,
    true
  ),
  (
    'TKP',
    'Anti Radikalisme',
    'Modul Lengkap TKP 2026: Anti Radikalisme, Moderasi Beragama, & Netralitas ASN',
    'tkp-2026-anti-radikalisme-moderasi',
    E'## Anti Radikalisme dalam Kisi-Kisi TKP 2026

Sesuai KepmenPANRB Nomor 674 Tahun 2026, aspek **Anti Radikalisme** mengukur kemampuan ASN berpikir dan bertindak bijak, menolak segala bentuk kekerasan dan/atau pemaksaan kehendak atas keyakinan pribadi (agama, politik, aliran), serta menerima perbedaan ideologi yang tidak bertentangan dengan ideologi bangsa (Pancasila).

### 1. Empat Indikator Moderasi Beragama bagi ASN
1. **Komitmen Kebangsaan:** menerima Pancasila, UUD NRI 1945, NKRI, dan Bhinneka Tunggal Ika sebagai konsensus final bernegara.
2. **Toleransi:** menghormati hak beribadah dan ruang berekspresi sesama pegawai maupun warga lintas keyakinan tanpa diskriminasi fasilitas kantor.
3. **Antikekerasan:** menolak pemaksaan kehendak, persekusi, maupun ujaran kebencian baik secara fisik maupun verbal di ruang digital.
4. **Akomodatif terhadap Budaya Lokal:** menghargai kearifan lokal yang tidak bertentangan dengan hukum dan nilai kemanusiaan.

### 2. Pola Dilema HOTS Anti Radikalisme & Kunci Skor 5
- **Rekan menyebarkan tautan paham intoleran di grup dinas:** Skor 5 mengajak dialog pribadi yang santun tentang komitmen ASN pada Pancasila dan etika grup kerja, serta berkoordinasi dengan atasan bila tetap berulang (bukan langsung mengusir sepihak atau membiarkan pasif).
- **Usulan diskriminatif fasilitas ibadah minoritas atas nama efisiensi:** Skor 5 menyampaikan masukan objektif dan santun di forum rapat agar efisiensi dicapai lewat jadwal ruang bersama yang adil bagi seluruh agama.
- **Disinformasi/hoaks provokatif SARA:** Skor 5 melakukan verifikasi kanal resmi, mengedukasi dengan tenang tanpa memicu polarisasi, dan melaporkan konten hoaks melalui saluran resmi.
- **Netralitas Politik ASN (UU ASN No. 20/2023):** ASN dilarang menjadi anggota/pengurus partai politik, memihak kandidat, atau menggunakan fasilitas negara untuk kampanye.',
    9,
    true
  ),

-- =====================================================================
-- BAGIAN 3: TAMBAHAN 6 MODUL SKB AGAR SELURUH 15 FORMASI SSCASN TERISI
-- =====================================================================

  (
    'SKB',
    'Audit Internal & APIP',
    'SKB Auditor & APIP: 5 Unsur SPIP (PP 60/2008), SAIPI, & Manajemen Risiko',
    'skb-2026-auditor-spip-saipi',
    E'## Ringkasan Inti SKB Auditor & Pengawas Pemerintahan (APIP)

### 1. Lima Unsur SPIP (PP Nomor 60 Tahun 2008)
Sistem Pengendalian Intern Pemerintah (SPIP) bertujuan memberi keyakinan memadai atas efektivitas/efisiensi, keandalan pelaporan keuangan, pengamanan aset negara, dan ketaatan peraturan melalui **5 unsur**:
1. **Lingkungan Pengendalian:** integritas, nilai etika, komitmen kompetensi, kepemimpinan kondusif.
2. **Penilaian Risiko:** identifikasi risiko dan analisis risiko terhadap pencapaian tujuan instansi.
3. **Kegiatan Pengendalian:** reviu kinerja, pemisahan fungsi, otorisasi transaksi, pencatatan akurat.
4. **Informasi dan Komunikasi:** penyampaian informasi tepat waktu melalui saluran efektif.
5. **Pemantauan Pengendalian Intern:** pemantauan berkelanjutan, evaluasi terpisah, dan tindak lanjut rekomendasi audit.

### 2. Jenis Pengawasan APIP & Standar Audit (SAIPI)
- **Audit Kinerja:** menilai aspek **3E** (*Ekonomis, Efisien, Efektif*).
- **Audit dengan Tujuan Tertentu (ADTT):** meliputi audit kepatuhan dan audit investigatif/penghitungan kerugian negara.
- **Probity Audit:** penilaian independen terhadap integritas dan kepatuhan proses pengadaan barang/jasa secara *real-time* sebelum kontrak disahkan.
- **Prinsip Etika Auditor (SAIPI):** Integritas, Objektivitas, Kerahasiaan, Kompetensi, Akuntabel, dan Perilaku Profesional.
- **Tindak Lanjut Temuan BPK (UU 15/2004):** pejabat wajib menindaklanjuti rekomendasi hasil pemeriksaan BPK selambat-lambatnya **60 hari** setelah laporan diterima.',
    10,
    true
  ),
  (
    'SKB',
    'Keuangan Negara & Perpajakan',
    'SKB Keuangan & Perpajakan: UU 17/2003, Siklus APBN, KUP-PPh-PPN, & SAP Akrual',
    'skb-2026-keuangan-perpajakan-sap',
    E'## Ringkasan Inti SKB Keuangan Negara, Perbendaharaan, & Perpajakan

### 1. Pokok UU No. 17/2003 (Keuangan Negara) & UU No. 1/2004 (Perbendaharaan)
- **Pemegang Kekuasaan Pengelolaan Keuangan Negara:** Presiden, dikuasakan kepada **Menteri Keuangan** selaku pengelola fiskal (*Chief Financial Officer*/CFO) dan **Menteri/Pimpinan Lembaga** selaku Pengguna Anggaran (*Chief Operational Officer*/COO).
- **Batas Defisit APBN:** defisit APBN dibatasi maksimal **3% dari PDB** dan rasio utang pemerintah maksimal **60% dari PDB**.
- **Asas Pengelolaan Keuangan:** tahunan, universalitas, kesatuan, spesialitas, akuntabilitas berorientasi hasil, profesionalitas, proporsionalitas, dan keterbukaan.

### 2. Standar Akuntansi Pemerintahan (PP Nomor 71 Tahun 2010)
Pemerintah menerapkan **SAP Berbasis Akrual** dengan **7 komponen Laporan Keuangan**:
- **Pelaksanaan Anggaran (basis kas):** LRA (Laporan Realisasi Anggaran) dan Laporan Perubahan SAL.
- **Laporan Finansial (basis akrual):** Neraca, LO (Laporan Operasional), LPE (Laporan Perubahan Ekuitas), LAK (Laporan Arus Kas), serta CaLK (Catatan atas Laporan Keuangan).

### 3. Dasar Perpajakan (UU HPP & KUP)
- **Sistem Pemungutan:** *Self Assessment* (PPh, PPN), *Withholding* (PPh 21/22/23), dan *Official Assessment* (PBB).
- **Batas Pelaporan SPT Tahunan:** Orang Pribadi maksimal **3 bulan** setelah akhir tahun pajak (31 Maret); Badan maksimal **4 bulan** (30 April).
- **PPN & PPh:** memahami perbedaan Objek Pajak, Subjek Pajak, PTKP, Pajak Masukan vs Pajak Keluaran, dan faktur pajak.',
    10,
    true
  ),
  (
    'SKB',
    'Hukum, HAM & Pemasyarakatan',
    'SKB Hukum, HAM & Peradilan: KUHP Baru (UU 1/2023), KUHAP, HAM, & Pemasyarakatan',
    'skb-2026-hukum-kuhp-ham-pemasyarakatan',
    E'## Ringkasan Inti SKB Hukum, HAM, Peradilan, & Pemasyarakatan

### 1. Pembaruan KUHP Nasional (UU Nomor 1 Tahun 2023)
- **Asas Legalitas (Pasal 1):** tidak ada perbuatan pidana tanpa aturan perundang-undangan sebelumnya, disertai pengakuan hukum yang hidup dalam masyarakat (*living law*) sepanjang sesuai Pancasila dan HAM.
- **Jenis Pidana Pokok (Pasal 65):** pidana penjara, pidana tutupan, pidana pengawasan, pidana denda, dan **pidana kerja sosial**.
- **Tujuan Pemidanaan:** tidak semata-mata pembalasan (*retributif*), melainkan pencegahan, pemasyarakatan/rehabilitasi, penyelesaian konflik, pemulihan keseimbangan (*restorative justice*), dan menumbuhkan rasa penyesalan.

### 2. Hukum Acara Pidana (KUHAP) & Peradilan
- **Asas Praduga Tak Bersalah (*Presumption of Innocence*):** setiap orang wajib dianggap tidak bersalah sampai ada putusan pengadilan berkekuatan hukum tetap (*inkracht*).
- **Alat Bukti Sah (Pasal 184 KUHAP):** keterangan saksi, keterangan ahli, surat, petunjuk, dan keterangan terdakwa (minimal 2 alat bukti sah + keyakinan hakim).
- **Kompetensi Peradilan:** Peradilan Umum, Agama, Militer, dan TUN (sengketa Keputusan Tata Usaha Negara/KTUN yang bersifat konkret, individual, dan final).

### 3. HAM (UU 39/1999) & Pemasyarakatan (UU 22/2022)
- **Hak yang Tidak Dapat Dikurangi (*Non-Derogable Rights*, Pasal 28I ayat 1 UUD 1945):** hak hidup, hak tidak disiksa, kemerdekaan pikiran dan hati nurani, beragama, tidak diperbudak, diakui di hadapan hukum, dan tidak dituntut atas dasar hukum yang berlaku surut.
- **Sistem Pemasyarakatan (UU 22/2022):** berfokus pada pelayanan tahanan, pembinaan narapidana, pembimbingan klien, serta pelindungan hak dasar tanpa penyiksaan maupun diskriminasi.',
    10,
    true
  ),
  (
    'SKB',
    'Pengawas Koperasi & UMKM',
    'SKB Pengawas Koperasi & UMKM: UU 25/1992, Pengawasan KSP, & Pembinaan UMKM',
    'skb-2026-pengawas-koperasi-umkm',
    E'## Ringkasan Inti SKB Pengawas Koperasi & Analis UMKM

### 1. Jati Diri & Prinsip Koperasi (UU Nomor 25 Tahun 1992)
- **Perangkat Organisasi Koperasi:** (1) **Rapat Anggota** sebagai pemegang kekuasaan tertinggi, (2) Pengurus, dan (3) Pengawas.
- **Prinsip Koperasi:** keanggotaan sukarela dan terbuka, pengelolaan demokratis (*one member one vote*), pembagian SHU adil sebanding jasa usaha anggota, pemberian balas jasa terbatas terhadap modal, kemandirian, pendidikan perkoperasian, dan kerja sama antarkoperasi.
- **Modal Koperasi:** modal sendiri (simpanan pokok, simpanan wajib, dana cadangan, hibah) dan modal pinjaman.

### 2. Pengawasan & Penilaian Kesehatan KSP/USP
- **Empat Aspek Penilaian Kesehatan KSP:** Tata Kelola (*Governance*), Profil Risiko, Kinerja Keuangan (rentabilitas, likuiditas, kemandirian), dan Permodalan.
- **Predikat Kesehatan:** Sehat, Cukup Sehat, Dalam Pengawasan, dan Dalam Pengawasan Khusus.
- **Kepatuhan Usaha Simpan Pinjam:** KSP hanya melayani anggota (*close loop*), wajib memiliki izin usaha simpan pinjam, dan menerapkan prinsip kehati-hatian serta pencegahan pencucian uang (APU-PPT).

### 3. Pemberdayaan UMKM (PP Nomor 7 Tahun 2021)
- Kriteria usaha Mikro, Kecil, dan Menengah berdasarkan modal usaha (tidak termasuk tanah/bangunan tempat usaha) atau hasil penjualan tahunan, kemudahan NIB melalui OSS, kemitraan rantai pasok, serta alokasi minimal 40% belanja pengadaan pemerintah untuk produk UMKM dan koperasi dalam negeri.',
    9,
    true
  ),
  (
    'SKB',
    'Pertanian, Pangan & Kelautan',
    'SKB Pertanian, Pangan & Kelautan: UU 18/2012 Pangan, Penyuluhan, & Ekonomi Biru',
    'skb-2026-pertanian-pangan-kelautan',
    E'## Ringkasan Inti SKB Pertanian, Ketahanan Pangan, & Kelautan

### 1. Ketahanan Pangan Nasional (UU Nomor 18 Tahun 2012)
- **Tiga Pilar Ketahanan Pangan:**
  1. **Ketersediaan Pangan:** produksi dalam negeri, cadangan pangan nasional, dan stabilisasi pasokan.
  2. **Keterjangkauan Pangan:** distribusi lancar, stabilitas harga, dan daya beli masyarakat.
  3. **Pemanfaatan Pangan:** konsumsi pangan beragam, bergizi seimbang, dan aman (B2SA).
- **Konsep Kunci:** Kedaulatan Pangan (hak negara menentukan kebijakan pangan mandiri), Kemandirian Pangan (kemampuan produksi dalam negeri), dan Keamanan Pangan (bebas cemaran biologis, kimia, dan benda lain).

### 2. Penyuluhan Pertanian & Pertanian Berkelanjutan
- **Peran Penyuluh (UU 16/2006 SP3K):** fasilitator perubahan perilaku petani, diseminasi teknologi budi daya adaptif iklim, penguatan kelembagaan Kelompok Tani (Poktan) dan Gapoktan.
- **Pengendalian Hama Terpadu (PHT):** memadukan budi daya sehat, pemanfaatan musuh alami, pengamatan rutin, dan pestisida kimia hanya sebagai pilihan terakhir pada ambang ekonomi.

### 3. Ekonomi Biru & Pengawasan Perikanan
- **Lima Kebijakan Ekonomi Biru:** perluasan kawasan konservasi laut, penangkapan ikan terukur berbasis kuota (*Output Control*), pengembangan budi daya ramah lingkungan, pengawasan wilayah pesisir/pulau kecil, dan penanganan sampah plastik laut.
- **Pemberantasan IUU Fishing:** mencegah penangkapan ilegal (*Illegal*), tidak dilaporkan (*Unreported*), dan tidak diatur (*Unregulated*) untuk menjaga keberlanjutan stok ikan nasional.',
    9,
    true
  ),
  (
    'SKB',
    'Nutrisionis & Gizi',
    'SKB Nutrisionis & Pemenuhan Gizi: 1000 HPK, Pencegahan Stunting, Antropometri, & HACCP',
    'skb-2026-nutrisionis-gizi-stunting',
    E'## Ringkasan Inti SKB Nutrisionis & Layanan Pemenuhan Gizi

### 1. Percepatan Penurunan Stunting (Perpres No. 72/2021) & 1000 HPK
- **1000 Hari Pertama Kehidupan (HPK):** 270 hari selama kehamilan ditambah 730 hari hingga anak berusia 2 tahun merupakan periode emas pencegahan stunting.
- **Intervensi Spesifik (sektor kesehatan):** tablet tambah darah (TTD) remaja putri & ibu hamil, PMT ibu hamil KEK, IMD dan ASI eksklusif 6 bulan, MP-ASI kaya protein hewani, pemantauan tumbuh kembang di Posyandu, serta tata laksana gizi buruk.
- **Intervensi Sensitif (lintas sektor):** air minum layak, sanitasi aman, jaminan kesehatan, dan edukasi pola asuh keluarga.

### 2. Penilaian Status Gizi Antropometri Balita (Permenkes No. 2/2020)
| Indeks | Mengukur | Ambang Batas Masalah Utama |
| :--- | :--- | :--- |
| **BB/U** | Berat badan kurang (*underweight*) | Z-score `< -2 SD` (kurang), `< -3 SD` (sangat kurang) |
| **PB/U atau TB/U** | Gizi kronis (**stunting**) | Z-score `< -2 SD` (pendek), `< -3 SD` (sangat pendek) |
| **BB/PB atau BB/TB** | Gizi akut (**wasting**) | Z-score `< -2 SD` (gizi kurang), `< -3 SD` (gizi buruk) |
| **IMT/U** | Risiko gizi lebih / obesitas | Z-score `> +2 SD` (gizi lebih), `> +3 SD` (obesitas) |

### 3. Keamanan Pangan & Prinsip HACCP dalam Penyelenggaraan Makanan
- **7 Prinsip HACCP:** analisis bahaya, penentuan Titik Kendali Kritis (CCP), batas kritis, pemantauan, tindakan korektif, verifikasi, dan dokumentasi.
- **Zona Bahaya Suhu (*Temperature Danger Zone*):** `5°C` hingga `60°C` merupakan suhu pertumbuhan bakteri cepat; makanan panas wajib dijaga `> 60°C` dan bahan dingin `< 5°C`.',
    10,
    true
  )
on conflict (slug) do update set
  category = excluded.category,
  sub_topic = excluded.sub_topic,
  title = excluded.title,
  content_markdown = excluded.content_markdown,
  estimated_read_minutes = excluded.estimated_read_minutes,
  is_published = excluded.is_published;
