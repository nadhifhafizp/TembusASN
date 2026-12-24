-- =====================================================================
-- SEED 33: Bank Soal ULTRA-HOTS Raven's APM / 4x4 Matriks / Mensa-Level
-- 20 soal Ultra-HOTS baru (8 Figural Raven/4x4 + 4 TIU Ekstrem +
-- 4 TWK Ekstrem + 4 TKP Ekstrem) mengacu KepmenPANRB 674/2026.
-- Otomatis diprioritaskan pada Tryout 3 (Level 3: HOTS) dan Tryout 2.
-- Bersifat idempoten (on conflict do nothing).
-- =====================================================================

insert into public.questions (
  id, exam_id, batch_year, category, sub_topic, question_text, explanation, order_number
)
values
  -- ============ 8 ULTRA-HOTS FIGURAL & MATRIKS (RAVEN / 4x4) ============
  (
    '88880001-0002-4888-8888-000000000001', null, 2026, 'TIU', 'Figural: Penalaran Matriks',
    E'Perhatikan matriks Raven 3×3 berikut:\nBaris 1: [{grid:101010100}] [{grid:100011001}] [{grid:001001101}]\nBaris 2: [{grid:010110011}] [{grid:110010101}] [{grid:100100110}]\nBaris 3: [{grid:110001101}] [{grid:011101001}] [?]\nPola grid yang tepat untuk melengkapi sel (?) adalah...',
    'Aturan superposisi XOR per baris: gabungkan kotak kolom 1 dan kolom 2; piksel yang muncul di kedua kotak saling menghilangkan, sedangkan piksel yang hanya muncul di satu kotak dipertahankan. Pada baris 3: 110001101 XOR 011101001 = 101100100.',
    401
  ),
  (
    '88880001-0002-4888-8888-000000000002', null, 2026, 'TIU', 'Figural: Penalaran Matriks',
    E'Perhatikan matriks paritas 4×4 berikut:\nBaris 1: [{grid:100010001}] [{grid:110000010}] [{grid:010110000}] [{grid:000100011}]\nBaris 2: [{grid:001010100}] [{grid:101000001}] [{grid:010010101}] [{grid:110000000}]\nBaris 3: [{grid:101000101}] [{grid:010101010}] [{grid:100100100}] [{grid:011001011}]\nBaris 4: [{grid:110100100}] [{grid:011010001}] [{grid:101100010}] [?]\nPola grid yang tepat untuk mengisi sel (?) pada sudut kanan bawah adalah...',
    'Aturan paritas 3-arah (XOR tiga kolom) pada setiap baris: piksel pada kolom 4 menyala hanya jika muncul dalam jumlah GANJIL (1 kali atau 3 kali) pada kolom 1, 2, dan 3. Pada baris 4, hanya posisi tengah (indeks 5) serta seluruh baris bawah (indeks 7, 8, 9) yang berjumlah ganjil -> 000010111.',
    402
  ),
  (
    '88880001-0002-4888-8888-000000000003', null, 2026, 'TIU', 'Figural: Penalaran Matriks',
    E'Perhatikan matriks figural 4×4 empat-aturan berikut:\nBaris 1: [{cell:c-0-0-1}] [{cell:s-1-45-2}] [{cell:t-2-90-3}] [{cell:h-0-135-4}]\nBaris 2: [{cell:s-1-90-3}] [{cell:t-2-135-4}] [{cell:h-0-180-1}] [{cell:c-1-225-2}]\nBaris 3: [{cell:t-2-180-1}] [{cell:h-0-225-2}] [{cell:c-1-270-3}] [{cell:s-2-315-4}]\nBaris 4: [{cell:h-0-270-3}] [{cell:c-1-315-4}] [{cell:s-2-0-1}] [?]\nSel yang memenuhi seluruh pola bentuk, arsiran, arah jarum, dan titik sudut sekaligus adalah...',
    'Empat aturan berjalan serentak pada grid 4×4: (1) Bentuk mengikuti bujur sangkar Latin (lingkaran, persegi, segitiga, segienam) -> baris 4 kolom 4 adalah segitiga; (2) Arsiran bergeser siklis 3 tahap (+1 ke kanan, +1 ke bawah) -> kosong; (3) Jarum berputar +45° ke kanan dan +90° ke bawah -> dari 0° menjadi 45°; (4) Titik sudut bertambah +1 ke kanan (siklis 1-4) dan +2 ke bawah -> dari 1 menjadi 2.',
    403
  ),
  (
    '88880001-0002-4888-8888-000000000004', null, 2026, 'TIU', 'Figural: Penalaran Matriks',
    E'Perhatikan matriks bilangan 4×4 berikut:\nBaris 1: [4] [9] [6] [19]\nBaris 2: [6] [7] [11] [32]\nBaris 3: [5] [14] [8] [31]\nBaris 4: [7] [13] [15] [?]\nBilangan yang tepat untuk menggantikan tanda tanya (?) adalah...',
    'Aturan non-linear per baris: kolom 4 = (kolom 1)² + kolom 2 - kolom 3. Cek baris 1: 4² + 9 - 6 = 19; baris 2: 6² + 7 - 11 = 32; baris 3: 5² + 14 - 8 = 31; baris 4: 7² + 13 - 15 = 49 + 13 - 15 = 47.',
    404
  ),
  (
    '88880001-0002-4888-8888-000000000005', null, 2026, 'TIU', 'Figural: Penalaran Matriks',
    E'Perhatikan matriks Raven 3×3 pola vertikal berikut:\nBaris 1: [{grid:110010000}] [{grid:101000100}] [{grid:010110001}]\nBaris 2: [{grid:001011000}] [{grid:101000001}] [{grid:010011100}]\nBaris 3: [{grid:111001000}] [{grid:000000101}] [?]\nPola grid yang tepat untuk menggantikan tanda tanya (?) adalah...',
    'Pola berjalan VERTIKAL (per kolom): baris 2 adalah hasil rotasi 90° searah jarum jam dari baris 1, kemudian baris 3 adalah hasil XOR (elemen bertumpuk saling menghapus) antara baris 1 dan baris 2. Pada kolom 3: 010110001 XOR 010011100 = 000101101.',
    405
  ),
  (
    '88880001-0002-4888-8888-000000000006', null, 2026, 'TIU', 'Figural: Penalaran Matriks',
    E'Perhatikan matriks campuran 4×4 berikut:\nBaris 1: [3 ▲] [5 ◆] [4 ●] [11 ■]\nBaris 2: [4 ■] [6 ▲] [7 ◆] [17 ●]\nBaris 3: [5 ●] [4 ■] [9 ▲] [11 ◆]\nBaris 4: [6 ◆] [7 ●] [13 ■] [?]\nElemen yang tepat untuk mengisi sel (?) adalah...',
    'Terdapat dua aturan terpisah: (1) Bilangan kolom 4 = (kolom 1 × kolom 2) - kolom 3 -> baris 4: (6 × 7) - 13 = 42 - 13 = 29; (2) Empat simbol (▲, ■, ●, ◆) membentuk bujur sangkar Latin 4×4, sehingga satu-satunya simbol yang belum muncul pada baris 4 dan kolom 4 adalah ▲. Hasilnya 29 ▲.',
    406
  ),
  (
    '88880001-0002-4888-8888-000000000007', null, 2026, 'TIU', 'Figural: Serial',
    E'Perhatikan serial gambar 4-aturan berikut:\nSerial: [{cell:c-0-0-1}] [{cell:s-1-45-3}] [{cell:h-2-135-2}] [{cell:c-0-270-4}] [?]\nGambar yang tepat untuk melanjutkan pola pada kotak terakhir (?) adalah...',
    'Empat pola berjalan bersama: (1) Bentuk luar berulang siklis 3 tahap (lingkaran → persegi → segienam → lingkaran → persegi); (2) Arsiran bergeser siklis 0 → 1 → 2 → 0 → 1; (3) Jarum berputar dipercepat searah jarum jam: +45°, +90°, +135°, lalu +180° (dari 270° ke 90°); (4) Titik sudut bergantian +2, -1, +2, -1 (1 → 3 → 2 → 4 → 3).',
    407
  ),
  (
    '88880001-0002-4888-8888-000000000008', null, 2026, 'TIU', 'Figural: Analogi Gambar',
    E'Perhatikan analogi transformasi grid 3×3 berikut:\nAnalogi: [{grid:110100000}] : [{grid:100110111}] = [{grid:100110010}] : [?]\nPola grid yang tepat untuk menggantikan tanda tanya (?) adalah...',
    'Transformasi gambar 1 ke gambar 2 menerapkan DUA operasi serentak: rotasi grid 90° searah jarum jam (110100000 → 011001000), lalu inversi penuh semua piksel (0 ↔ 1 menjadi 100110111). Terapkan pada gambar 3: rotasi 90° searah jarum jam dari 100110010 adalah 011110000, lalu inversi penuh menghasilkan 100001111.',
    408
  ),

  -- ============ 4 ULTRA-HOTS TIU NON-FIGURAL ============
  (
    '88880001-0002-4888-8888-000000000009', null, 2026, 'TIU', 'Penalaran Analitis',
    'Enam proyek strategis (P, Q, R, S, T, U) dijadwalkan diaudit berurutan dari Senin sampai Sabtu (1 proyek per hari) dengan syarat: (1) P harus diaudit tepat 2 hari sebelum Q; (2) R tidak boleh diaudit pada hari Senin atau Sabtu; (3) S harus diaudit tepat keesokan hari setelah T; (4) U diaudit pada hari Kamis. Jika P diaudit pada hari Senin, proyek manakah yang PASTI diaudit pada hari Selasa?',
    'Diketahui P = Senin dan U = Kamis. Karena Q tepat 2 hari setelah P, maka Q = Rabu. Hari tersisa adalah Selasa, Jumat, dan Sabtu untuk {R, S, T}. Karena S harus tepat keesokan hari setelah T, pasangan (T, S) wajib menempati dua hari berurutan yang tersisa, yaitu Jumat (T) dan Sabtu (S). Satu-satunya slot tersisa untuk R adalah hari Selasa (memenuhi syarat tidak di Senin/Sabtu). Jadi proyek yang pasti diaudit pada hari Selasa adalah R.',
    409
  ),
  (
    '88880001-0002-4888-8888-000000000010', null, 2026, 'TIU', 'Perbandingan Kuantitatif',
    E'Untuk bilangan real x dan y, apakah x > y? Putuskan kecukupan pernyataan berikut:\n(1) x² - y² > 0\n(2) x + y > 0',
    'Ingat pemfaktoran x² - y² = (x - y)(x + y). Pernyataan (1) saja tidak cukup karena bila x = -5 dan y = 2 maka (-5)² - 2² = 21 > 0 tetapi x < y. Pernyataan (2) saja tidak cukup karena x + y > 0 bisa x = 1, y = 4 (x < y) atau x = 4, y = 1 (x > y). Namun bila (1) dan (2) DIGABUNGKAN: karena (x - y)(x + y) > 0 dan (x + y) > 0, maka PASTI (x - y) > 0 sehingga x > y. Jadi DUA pernyataan BERSAMA-SAMA cukup.',
    410
  ),
  (
    '88880001-0002-4888-8888-000000000011', null, 2026, 'TIU', 'Silogisme',
    'Premis 1: Tidak ada berkas hibah yang lolos verifikasi tahap akhir kecuali telah memuat audit eksternal dan tanda tangan kuasa pengguna anggaran. Premis 2: Sebagian berkas dari wilayah timur telah ditandatangani kuasa pengguna anggaran, tetapi tidak satu pun dari berkas wilayah timur yang memiliki audit eksternal. Simpulan yang PASTI BENAR adalah...',
    'Premis 1 berarti: Lolos verifikasi tahap akhir ⇒ (Audit eksternal DAN Tanda tangan KPA). Karena TIDAK SATU PUN berkas wilayah timur memiliki audit eksternal, syarat konjungsi (DAN) gagal untuk SELURUH berkas wilayah timur, meskipun sebagian sudah bertanda tangan KPA. Oleh karena itu, tidak ada satu pun berkas wilayah timur yang lolos verifikasi tahap akhir.',
    411
  ),
  (
    '88880001-0002-4888-8888-000000000012', null, 2026, 'TIU', 'Soal Cerita',
    'Mesin A dan Mesin B bekerja bersama menyelesaikan pencetakan satu batch dokumen dalam 6 jam. Jika Mesin A bekerja sendiri selama 4 jam lalu berhenti, Mesin B membutuhkan 9 jam lagi untuk menyelesaikan sisanya. Berapa jam waktu yang dibutuhkan Mesin A jika bekerja sendirian sejak awal?',
    'Misal laju A = a dan laju B = b (batch/jam). Diketahui 6a + 6b = 1 dan 4a + 9b = 1. Dari kedua persamaan: 6a + 6b = 4a + 9b → 2a = 3b → b = (2/3)a. Substitusi ke 6a + 6(2/3)a = 1 → 6a + 4a = 1 → 10a = 1 → a = 1/10. Jadi Mesin A sendiri membutuhkan 10 jam.',
    412
  ),

  -- ============ 4 ULTRA-HOTS TWK EKSTREM ============
  (
    '88880001-0001-4888-8888-000000000013', null, 2026, 'TWK', 'Empat Konsensus Kebangsaan',
    'Presiden menerbitkan Peraturan Pemerintah Pengganti Undang-Undang (Perppu) dalam kegentingan memaksa, tetapi pada masa sidang berikutnya DPR menolak memberikan persetujuan terhadap Perppu tersebut. Implikasi konstitusional yang tepat berdasarkan Pasal 22 UUD NRI Tahun 1945 adalah...',
    'Berdasarkan Pasal 22 ayat (2) dan (3) UUD NRI Tahun 1945, Perppu harus mendapat persetujuan DPR dalam persidangan yang berikut; jika tidak mendapat persetujuan, maka Perppu itu HARUS DICABUT (tidak otomatis sah dan tidak diuji dulu ke MA).',
    413
  ),
  (
    '88880001-0001-4888-8888-000000000014', null, 2026, 'TWK', 'Integritas',
    'Seorang pejabat pembuat komitmen (PPK) membeli barang melalui e-katalog resmi pemerintah, tetapi sebelum transaksi ia diam-diam menyepakati komisi 3% dengan penyedia serta mengarahkan spesifikasi teknis hanya agar cocok dengan merek penyedia tersebut. Meski pembelian dilakukan lewat e-katalog resmi, mengapa tindakan tersebut tetap merupakan tindak pidana korupsi?',
    'Penggunaan kanal e-katalog bukan tameng legalitas bila disertai pengkondisian spesifikasi yang mematikan persaingan sehat (persekongkolan) serta penerimaan suap/kickback 3%. Tindakan ini melanggar prinsip persaingan usaha sehat, akuntabilitas pengadaan, serta memenuhi unsur suap dan penyalahgunaan wewenang.',
    414
  ),
  (
    '88880001-0001-4888-8888-000000000015', null, 2026, 'TWK', 'Bahasa Indonesia',
    'Bacalah paragraf berikut: "Meskipun digitalisasi perizinan memangkas waktu tatap muka hingga 60%, ketimpangan literasi digital pada pelaku usaha mikro di daerah terpencil memunculkan perantara tidak resmi yang justru menambah biaya transaksi. Tanpa pendampingan luring terintegrasi di tingkat kecamatan, kebijakan efisiensi berbasis aplikasi berisiko memperlebar kesenjangan akses layanan publik." Simpulan implisit yang paling tepat mewakili keseluruhan gagasan paragraf tersebut adalah...',
    'Paragraf menyoroti bahwa digitalisasi perizinan saja belum otomatis menghasilkan efisiensi yang adil bagi usaha mikro di daerah terpencil; keberhasilannya mensyaratkan pendampingan luring agar tidak memicu perantara tidak resmi dan kesenjangan akses.',
    415
  ),
  (
    '88880001-0001-4888-8888-000000000016', null, 2026, 'TWK', 'Nasionalisme & Bela Negara',
    'Seorang ASN peneliti di lembaga pemerintah mendapat tawaran kolaborasi riset internasional yang didanai lembaga asing untuk memetakan keanekaragaman hayati endemik Indonesia, dengan klausul bahwa seluruh sampel genetik mentah dan hak paten awal akan didaftarkan eksklusif di negara pemberi dana. Sikap bela negara dan nasionalisme yang paling tepat adalah...',
    'Sumber daya genetik endemik merupakan kedaulatan kekayaan hayati bangsa. Kolaborasi ilmiah tetap dapat dijalankan hanya bila mematuhi perjanjian transfer material (MTA), pembagian manfaat yang adil (access and benefit sharing), serta menjaga kepemilikan data dan hak kekayaan intelektual nasional.',
    416
  ),

  -- ============ 4 ULTRA-HOTS TKP EKSTREM ============
  (
    '88880001-0003-4888-8888-000000000017', null, 2026, 'TKP', 'Adaptasi TIK',
    'Kamu menemukan celah keamanan pada portal layanan publik instansimu yang memungkinkan pengguna biasa melihat NIK pemohon lain hanya dengan mengubah angka pada tautan URL. Sementara itu, besok portal tersebut akan diluncurkan secara resmi oleh pimpinan instansi. Tindakan yang paling tepat adalah...',
    'Pelindungan data pribadi warga bersifat wajib dan tidak boleh ditunda demi seremoni peluncuran. Melaporkan temuan teknis secara segera dan terukur kepada tim keamanan TI serta pimpinan disertai rekomendasi penutupan sementara fitur bermasalah hingga ditambal adalah langkah paling bertanggung jawab.',
    417
  ),
  (
    '88880001-0003-4888-8888-000000000018', null, 2026, 'TKP', 'Jejaring Kerja',
    'Dalam proyek lintas kementerian, unit mitra menolak berbagi data operasional karena khawatir temuan ketidaksesuaian data akan menurunkan skor evaluasi kinerja unit mereka di akhir tahun. Padahal tanpa data tersebut, analisis kebijakan nasional akan bias. Sikap yang paling efektif adalah...',
    'Membangun kepercayaan kolaboratif dengan menegaskan bahwa integrasi data bertujuan memperbaiki kebijakan bersama (bukan mencari kesalahan), menyepakati protokol anonimisasi/verifikasi bersama sebelum publikasi, serta melibatkan koordinator lintas unit menyelesaikan hambatan secara konstruktif.',
    418
  ),
  (
    '88880001-0003-4888-8888-000000000019', null, 2026, 'TKP', 'Pelayanan Publik',
    'Seorang warga penyandang disabilitas netra datang mengurus layanan administrasi kependudukan yang seluruh formulirnya baru saja dialihkan ke layar sentuh mandiri tanpa fitur pembaca layar (screen reader) dan tanpa jalur antrean prioritas. Kamu bertugas sebagai analis kebijakan di bagian lain, bukan petugas loket. Tindakan terbaik yang kamu lakukan adalah...',
    'Pelayanan publik inklusif adalah tanggung jawab seluruh ASN. Membantu pemohon secara langsung dengan sopan hingga dilayani petugas loket yang berwenang, lalu mengusulkan perbaikan sistemik berupa loket prioritas dan fitur aksesibilitas layar sentuh ke pengelola layanan merupakan nilai tertinggi.',
    419
  ),
  (
    '88880001-0003-4888-8888-000000000020', null, 2026, 'TKP', 'Anti-Radikalisme',
    'Dalam rapat penyusunan program pembinaan pegawai, seorang senior mengusulkan agar kegiatan kerohanian di kantor hanya difasilitasi bagi pemeluk agama mayoritas demi efisiensi anggaran, sambil menyindir bahwa kelompok minoritas cukup beribadah di luar lingkungan kantor. Posisi terbaik yang kamu ambil adalah...',
    'ASN wajib menjunjung kesetaraan hak beragama dan kebinekaan tanpa diskriminasi di ruang publik pemerintahan. Menyampaikan masukan secara objektif dan santun di forum rapat bahwa efisiensi anggaran dapat dicapai melalui penjadwalan ruang bersama yang adil bagi seluruh pegawai lintas agama menjaga harmoni sekaligus prinsip konstitusi.',
    420
  )
on conflict (id) do nothing;

insert into public.options (id, question_id, label, option_text, score_weight)
values
  -- Q1 Raven 3x3 XOR (ans: 101100100 -> C)
  ('88880002-0002-4888-8888-000000000001', '88880001-0002-4888-8888-000000000001', 'A', '{grid:111101101}', 0),
  ('88880002-0002-4888-8888-000000000002', '88880001-0002-4888-8888-000000000001', 'B', '{grid:101100101}', 0),
  ('88880002-0002-4888-8888-000000000003', '88880001-0002-4888-8888-000000000001', 'C', '{grid:101100100}', 5),
  ('88880002-0002-4888-8888-000000000004', '88880001-0002-4888-8888-000000000001', 'D', '{grid:111100100}', 0),
  ('88880002-0002-4888-8888-000000000005', '88880001-0002-4888-8888-000000000001', 'E', '{grid:010001001}', 0),

  -- Q2 4x4 3-Way Parity XOR (ans: 000010111 -> D)
  ('88880002-0002-4888-8888-000000000006', '88880001-0002-4888-8888-000000000002', 'A', '{grid:111110111}', 0),
  ('88880002-0002-4888-8888-000000000007', '88880001-0002-4888-8888-000000000002', 'B', '{grid:000010101}', 0),
  ('88880002-0002-4888-8888-000000000008', '88880001-0002-4888-8888-000000000002', 'C', '{grid:000110111}', 0),
  ('88880002-0002-4888-8888-000000000009', '88880001-0002-4888-8888-000000000002', 'D', '{grid:000010111}', 5),
  ('88880002-0002-4888-8888-000000000010', '88880001-0002-4888-8888-000000000002', 'E', '{grid:010010110}', 0),

  -- Q3 4x4 4-Attribute Compound (ans: {cell:t-0-45-2} -> B)
  ('88880002-0002-4888-8888-000000000011', '88880001-0002-4888-8888-000000000003', 'A', '{cell:t-0-90-2}', 0),
  ('88880002-0002-4888-8888-000000000012', '88880001-0002-4888-8888-000000000003', 'B', '{cell:t-0-45-2}', 5),
  ('88880002-0002-4888-8888-000000000013', '88880001-0002-4888-8888-000000000003', 'C', '{cell:t-1-45-2}', 0),
  ('88880002-0002-4888-8888-000000000014', '88880001-0002-4888-8888-000000000003', 'D', '{cell:h-0-45-2}', 0),
  ('88880002-0002-4888-8888-000000000015', '88880001-0002-4888-8888-000000000003', 'E', '{cell:t-0-45-3}', 0),

  -- Q4 4x4 Non-Linear Numeric (ans: 47 -> E)
  ('88880002-0002-4888-8888-000000000016', '88880001-0002-4888-8888-000000000004', 'A', '43', 0),
  ('88880002-0002-4888-8888-000000000017', '88880001-0002-4888-8888-000000000004', 'B', '45', 0),
  ('88880002-0002-4888-8888-000000000018', '88880001-0002-4888-8888-000000000004', 'C', '49', 0),
  ('88880002-0002-4888-8888-000000000019', '88880001-0002-4888-8888-000000000004', 'D', '51', 0),
  ('88880002-0002-4888-8888-000000000020', '88880001-0002-4888-8888-000000000004', 'E', '47', 5),

  -- Q5 3x3 Vertical Rot90 + XOR (ans: 000101101 -> A)
  ('88880002-0002-4888-8888-000000000021', '88880001-0002-4888-8888-000000000005', 'A', '{grid:000101101}', 5),
  ('88880002-0002-4888-8888-000000000022', '88880001-0002-4888-8888-000000000005', 'B', '{grid:010111101}', 0),
  ('88880002-0002-4888-8888-000000000023', '88880001-0002-4888-8888-000000000005', 'C', '{grid:000111101}', 0),
  ('88880002-0002-4888-8888-000000000024', '88880001-0002-4888-8888-000000000005', 'D', '{grid:010101101}', 0),
  ('88880002-0002-4888-8888-000000000025', '88880001-0002-4888-8888-000000000005', 'E', '{grid:000101001}', 0),

  -- Q6 4x4 Coupled Number + Symbol (ans: 29 ▲ -> C)
  ('88880002-0002-4888-8888-000000000026', '88880001-0002-4888-8888-000000000006', 'A', '29 ●', 0),
  ('88880002-0002-4888-8888-000000000027', '88880001-0002-4888-8888-000000000006', 'B', '27 ▲', 0),
  ('88880002-0002-4888-8888-000000000028', '88880001-0002-4888-8888-000000000006', 'C', '29 ▲', 5),
  ('88880002-0002-4888-8888-000000000029', '88880001-0002-4888-8888-000000000006', 'D', '31 ▲', 0),
  ('88880002-0002-4888-8888-000000000030', '88880001-0002-4888-8888-000000000006', 'E', '29 ◆', 0),

  -- Q7 5-Frame Accelerating Rotation Serial (ans: {cell:s-1-90-3} -> D)
  ('88880002-0002-4888-8888-000000000031', '88880001-0002-4888-8888-000000000007', 'A', '{cell:s-1-45-3}', 0),
  ('88880002-0002-4888-8888-000000000032', '88880001-0002-4888-8888-000000000007', 'B', '{cell:s-2-90-3}', 0),
  ('88880002-0002-4888-8888-000000000033', '88880001-0002-4888-8888-000000000007', 'C', '{cell:h-1-90-3}', 0),
  ('88880002-0002-4888-8888-000000000034', '88880001-0002-4888-8888-000000000007', 'D', '{cell:s-1-90-3}', 5),
  ('88880002-0002-4888-8888-000000000035', '88880001-0002-4888-8888-000000000007', 'E', '{cell:s-1-90-1}', 0),

  -- Q8 Analogy Rot90 + Invert (ans: 100001111 -> B)
  ('88880002-0002-4888-8888-000000000036', '88880001-0002-4888-8888-000000000008', 'A', '{grid:011110000}', 0),
  ('88880002-0002-4888-8888-000000000037', '88880001-0002-4888-8888-000000000008', 'B', '{grid:100001111}', 5),
  ('88880002-0002-4888-8888-000000000038', '88880001-0002-4888-8888-000000000008', 'C', '{grid:011001101}', 0),
  ('88880002-0002-4888-8888-000000000039', '88880001-0002-4888-8888-000000000008', 'D', '{grid:111100001}', 0),
  ('88880002-0002-4888-8888-000000000040', '88880001-0002-4888-8888-000000000008', 'E', '{grid:100011111}', 0),

  -- Q9 Analitis 6 Proyek (ans: R -> B)
  ('88880002-0002-4888-8888-000000000041', '88880001-0002-4888-8888-000000000009', 'A', 'Proyek Q', 0),
  ('88880002-0002-4888-8888-000000000042', '88880001-0002-4888-8888-000000000009', 'B', 'Proyek R', 5),
  ('88880002-0002-4888-8888-000000000043', '88880001-0002-4888-8888-000000000009', 'C', 'Proyek S', 0),
  ('88880002-0002-4888-8888-000000000044', '88880001-0002-4888-8888-000000000009', 'D', 'Proyek T', 0),
  ('88880002-0002-4888-8888-000000000045', '88880001-0002-4888-8888-000000000009', 'E', 'Tidak dapat ditentukan secara tunggal', 0),

  -- Q10 Kecukupan Data x^2 - y^2 > 0 & x + y > 0 (ans: C)
  ('88880002-0002-4888-8888-000000000046', '88880001-0002-4888-8888-000000000010', 'A', 'Pernyataan (1) SAJA cukup, tetapi pernyataan (2) SAJA tidak cukup.', 0),
  ('88880002-0002-4888-8888-000000000047', '88880001-0002-4888-8888-000000000010', 'B', 'Pernyataan (2) SAJA cukup, tetapi pernyataan (1) SAJA tidak cukup.', 0),
  ('88880002-0002-4888-8888-000000000048', '88880001-0002-4888-8888-000000000010', 'C', 'DUA pernyataan BERSAMA-SAMA cukup, tetapi SATU pernyataan SAJA tidak cukup.', 5),
  ('88880002-0002-4888-8888-000000000049', '88880001-0002-4888-8888-000000000010', 'D', 'Pernyataan (1) SAJA cukup dan pernyataan (2) SAJA cukup.', 0),
  ('88880002-0002-4888-8888-000000000050', '88880001-0002-4888-8888-000000000010', 'E', 'Pernyataan (1) dan pernyataan (2) tidak cukup untuk menjawab pertanyaan.', 0),

  -- Q11 Silogisme Kecuali + Konjungsi (ans: D)
  ('88880002-0002-4888-8888-000000000051', '88880001-0002-4888-8888-000000000011', 'A', 'Sebagian berkas wilayah timur lolos verifikasi tahap akhir karena telah ditandatangani kuasa pengguna anggaran.', 0),
  ('88880002-0002-4888-8888-000000000052', '88880001-0002-4888-8888-000000000011', 'B', 'Sebagian berkas wilayah timur lolos verifikasi bersyarat sambil melengkapi audit eksternal.', 0),
  ('88880002-0002-4888-8888-000000000053', '88880001-0002-4888-8888-000000000011', 'C', 'Semua berkas yang memiliki audit eksternal pasti lolos verifikasi tahap akhir.', 0),
  ('88880002-0002-4888-8888-000000000054', '88880001-0002-4888-8888-000000000011', 'D', 'Tidak ada satu pun berkas dari wilayah timur yang lolos verifikasi tahap akhir.', 5),
  ('88880002-0002-4888-8888-000000000055', '88880001-0002-4888-8888-000000000011', 'E', 'Sebagian berkas wilayah timur tidak memiliki tanda tangan kuasa pengguna anggaran sehingga ditolak.', 0),

  -- Q12 Laju Kerja Bertahap Mesin A & B (ans: 10 jam -> C)
  ('88880002-0002-4888-8888-000000000056', '88880001-0002-4888-8888-000000000012', 'A', '8 jam', 0),
  ('88880002-0002-4888-8888-000000000057', '88880001-0002-4888-8888-000000000012', 'B', '9 jam', 0),
  ('88880002-0002-4888-8888-000000000058', '88880001-0002-4888-8888-000000000012', 'C', '10 jam', 5),
  ('88880002-0002-4888-8888-000000000059', '88880001-0002-4888-8888-000000000012', 'D', '12 jam', 0),
  ('88880002-0002-4888-8888-000000000060', '88880001-0002-4888-8888-000000000012', 'E', '15 jam', 0),

  -- Q13 TWK Perppu Ditolak DPR (ans: B)
  ('88880002-0001-4888-8888-000000000061', '88880001-0001-4888-8888-000000000013', 'A', 'Perppu tetap berlaku sementara selama 30 hari sambil menunggu putusan pengujian materiil di Mahkamah Konstitusi.', 0),
  ('88880002-0001-4888-8888-000000000062', '88880001-0001-4888-8888-000000000013', 'B', 'Perppu tersebut harus dicabut karena tidak memperoleh persetujuan DPR pada masa persidangan berikutnya.', 5),
  ('88880002-0001-4888-8888-000000000063', '88880001-0001-4888-8888-000000000013', 'C', 'Presiden berwenang langsung mengubah Perppu tersebut menjadi Peraturan Pemerintah tanpa persetujuan DPR.', 0),
  ('88880002-0001-4888-8888-000000000064', '88880001-0001-4888-8888-000000000013', 'D', 'DPR wajib mengajukan hak angket terlebih dahulu sebelum menyatakan penolakan terhadap Perppu.', 0),
  ('88880002-0001-4888-8888-000000000065', '88880001-0001-4888-8888-000000000013', 'E', 'Perppu otomatis batal demi hukum sejak tanggal diterbitkan sehingga seluruh akibat hukum sebelumnya dianggap tidak sah.', 0),

  -- Q14 TWK Korupsi E-Katalog (ans: D)
  ('88880002-0001-4888-8888-000000000066', '88880001-0001-4888-8888-000000000014', 'A', 'Tindakan tersebut hanya pelanggaran administratif ringan selama harga barang tidak melampaui pagu anggaran.', 0),
  ('88880002-0001-4888-8888-000000000067', '88880001-0001-4888-8888-000000000014', 'B', 'Pembelian lewat e-katalog tidak dapat dipidana kecuali ditemukan kekurangan volume barang secara fisik oleh auditor.', 0),
  ('88880002-0001-4888-8888-000000000068', '88880001-0001-4888-8888-000000000014', 'C', 'Kesalahan terletak semata pada penyedia barang, sedangkan PPK dibebaskan karena bertransaksi pada sistem resmi.', 0),
  ('88880002-0001-4888-8888-000000000069', '88880001-0001-4888-8888-000000000014', 'D', 'Pengkondisian spesifikasi yang mematikan persaingan sehat disertai kesepakatan komisi tetap memenuhi unsur suap dan penyalahgunaan wewenang meskipun memakai e-katalog.', 5),
  ('88880002-0001-4888-8888-000000000070', '88880001-0001-4888-8888-000000000014', 'E', 'Komisi 3% baru dianggap gratifikasi terlarang jika diberikan dalam bentuk uang tunai dan tidak dilaporkan dalam 90 hari kerja.', 0),

  -- Q15 TWK Bahasa Indonesia Inferensi Paragraf (ans: C)
  ('88880002-0001-4888-8888-000000000071', '88880001-0001-4888-8888-000000000015', 'A', 'Digitalisasi perizinan sebaiknya dihentikan di daerah terpencil dan diganti sepenuhnya dengan sistem manual.', 0),
  ('88880002-0001-4888-8888-000000000072', '88880001-0001-4888-8888-000000000015', 'B', 'Pemangkasan waktu tatap muka sebesar 60% telah membuktikan bahwa seluruh pelaku usaha mikro menikmati penurunan biaya.', 0),
  ('88880002-0001-4888-8888-000000000073', '88880001-0001-4888-8888-000000000015', 'C', 'Efisiensi perizinan digital hanya akan adil dan efektif bagi usaha mikro terpencil bila disertai pendampingan luring agar tidak memicu biaya perantara.', 5),
  ('88880002-0001-4888-8888-000000000074', '88880001-0001-4888-8888-000000000015', 'D', 'Keberadaan perantara tidak resmi merupakan solusi sementara yang efektif untuk mengatasi rendahnya literasi digital di kecamatan.', 0),
  ('88880002-0001-4888-8888-000000000075', '88880001-0001-4888-8888-000000000015', 'E', 'Kesenjangan akses layanan publik di daerah terpencil disebabkan semata-mata oleh kurangnya jumlah aplikasi perizinan.', 0),

  -- Q16 TWK Bela Negara Kedaulatan Genetik (ans: A)
  ('88880002-0001-4888-8888-000000000076', '88880001-0001-4888-8888-000000000016', 'A', 'Menolak klausul kepemilikan eksklusif asing lalu mengajukan renegosiasi kerja sama riset dengan perjanjian transfer material dan pembagian hak kekayaan intelektual yang melindungi kedaulatan hayati nasional.', 5),
  ('88880002-0001-4888-8888-000000000077', '88880001-0001-4888-8888-000000000016', 'B', 'Menyetujui klausul tersebut agar peneliti Indonesia segera memperoleh publikasi jurnal bereputasi dan pendanaan laboratorium.', 0),
  ('88880002-0001-4888-8888-000000000078', '88880001-0001-4888-8888-000000000016', 'C', 'Mengirimkan sebagian sampel genetik mentah terlebih dahulu sebagai bukti iktikad baik sambil membahas pembagian paten di akhir proyek.', 0),
  ('88880002-0001-4888-8888-000000000079', '88880001-0001-4888-8888-000000000016', 'D', 'Menolak seluruh bentuk kolaborasi riset internasional di bidang hayati secara permanen demi mencegah kebocoran data.', 0),
  ('88880002-0001-4888-8888-000000000080', '88880001-0001-4888-8888-000000000016', 'E', 'Menyerahkan keputusan klausul paten sepenuhnya kepada pihak donor karena seluruh biaya operasional riset ditanggung oleh mereka.', 0),

  -- Q17 TKP Adaptasi TIK Celah NIK (1..5, acak -> 5 di D)
  ('88880002-0003-4888-8888-000000000081', '88880001-0003-4888-8888-000000000017', 'A', 'Membiarkan peluncuran berjalan sesuai jadwal lalu memasukkan perbaikan celah tersebut ke daftar pemeliharaan rutin bulan depan.', 2),
  ('88880002-0003-4888-8888-000000000082', '88880001-0003-4888-8888-000000000017', 'B', 'Mengirimkan pesan singkat kepada salah satu pengembang tentang celah itu tanpa memberi tahu pimpinan agar tidak merusak suasana peluncuran.', 3),
  ('88880002-0003-4888-8888-000000000083', '88880001-0003-4888-8888-000000000017', 'C', 'Mengunggah temuan celah tersebut di forum terbuka agar tim TI segera tergerak memperbaikinya sebelum acara besok.', 1),
  ('88880002-0003-4888-8888-000000000084', '88880001-0003-4888-8888-000000000017', 'D', 'Segera mendokumentasikan bukti celah keamanan, melapor langsung ke tim TI dan pimpinan, serta merekomendasikan penutupan sementara fitur bermasalah hingga ditambal sebelum dibuka ke publik.', 5),
  ('88880002-0003-4888-8888-000000000085', '88880001-0003-4888-8888-000000000017', 'E', 'Melaporkan temuan ke tim TI dan menyarankan peluncuran tetap berlangsung dengan catatan fitur pencarian data dipantau secara manual.', 4),

  -- Q18 TKP Jejaring Kerja Data Lintas Kementerian (1..5, acak -> 5 di B)
  ('88880002-0003-4888-8888-000000000086', '88880001-0003-4888-8888-000000000018', 'A', 'Mengirim surat resmi bernada tegas melalui pimpinan agar unit mitra wajib menyerahkan data sesuai mandat proyek.', 3),
  ('88880002-0003-4888-8888-000000000087', '88880001-0003-4888-8888-000000000018', 'B', 'Mengajak dialog konstruktif untuk menegaskan tujuan perbaikan kebijakan bersama, menawarkan protokol validasi dan anonimisasi bersama sebelum publikasi, serta melibatkan koordinator lintas unit.', 5),
  ('88880002-0003-4888-8888-000000000088', '88880001-0003-4888-8888-000000000018', 'C', 'Menyusun analisis menggunakan estimasi data sekunder saja agar tidak memicu konflik dengan unit mitra.', 2),
  ('88880002-0003-4888-8888-000000000089', '88880001-0003-4888-8888-000000000018', 'D', 'Menjelaskan secara tertulis manfaat integrasi data bagi evaluasi nasional dan menunggu kesediaan unit mitra menyerahkannya.', 4),
  ('88880002-0003-4888-8888-000000000090', '88880001-0003-4888-8888-000000000018', 'E', 'Mencantumkan nama unit mitra secara terbuka dalam laporan sebagai pihak yang menghambat proyek nasional.', 1),

  -- Q19 TKP Pelayanan Publik Inklusif Disabilitas (1..5, acak -> 5 di E)
  ('88880002-0003-4888-8888-000000000091', '88880001-0003-4888-8888-000000000019', 'A', 'Meminta petugas keamanan mengarahkan pemohon tersebut ke loket pengaduan karena itu bukan wilayah kerjamu.', 2),
  ('88880002-0003-4888-8888-000000000092', '88880001-0003-4888-8888-000000000019', 'B', 'Mencatat kekurangan aksesibilitas tersebut sebagai bahan evaluasi internal tanpa turun tangan agar tidak melampaui kewenangan loket.', 3),
  ('88880002-0003-4888-8888-000000000093', '88880001-0003-4888-8888-000000000019', 'C', 'Membantu membacakan dan mengisikan layar sentuh bagi pemohon saat itu saja lalu langsung kembali ke ruang kerja.', 4),
  ('88880002-0003-4888-8888-000000000094', '88880001-0003-4888-8888-000000000019', 'D', 'Membiarkan petugas loket menangani sendiri karena setiap unit memiliki uraian tugas masing-masing.', 1),
  ('88880002-0003-4888-8888-000000000095', '88880001-0003-4888-8888-000000000019', 'E', 'Membantu pemohon dengan sopan menghubungkannya ke petugas loket agar terlayani segera, sekaligus mengajukan usulan resmi penyediaan antrean prioritas dan fitur pembaca layar ke pengelola layanan.', 5),

  -- Q20 TKP Anti-Radikalisme Diskriminasi Ruang Kerja (1..5, acak -> 5 di C)
  ('88880002-0003-4888-8888-000000000096', '88880001-0003-4888-8888-000000000020', 'A', 'Menyetujui usulan senior demi menjaga kesopanan di forum rapat dan efisiensi anggaran kantor.', 1),
  ('88880002-0003-4888-8888-000000000097', '88880001-0003-4888-8888-000000000020', 'B', 'Diam selama rapat berlangsung lalu menyampaikan keberatan secara pribadi kepada panitia setelah rapat usai.', 4),
  ('88880002-0003-4888-8888-000000000098', '88880001-0003-4888-8888-000000000020', 'C', 'Menyampaikan masukan secara santun dan objektif di rapat agar efisiensi dicapai lewat jadwal penggunaan ruang bersama yang adil bagi seluruh pegawai lintas agama tanpa diskriminasi.', 5),
  ('88880002-0003-4888-8888-000000000099', '88880001-0003-4888-8888-000000000020', 'D', 'Mengusulkan penghapusan seluruh kegiatan kerohanian di kantor agar tidak menimbulkan perdebatan anggaran.', 3),
  ('88880002-0003-4888-8888-000000000100', '88880001-0003-4888-8888-000000000020', 'E', 'Menegur senior secara emosional di depan peserta rapat karena usulannya bertentangan dengan Pancasila.', 2)
on conflict (id) do nothing;

-- =====================================================================
-- Bangun ulang Tryout 3 (Level 3: HOTS) dengan prioritas:
-- 1) Semua 20 soal Ultra-HOTS (8888...)
-- 2) Semua 30 soal HOTS Ekstrem (7777...)
-- 3) Sisa penggenap tepat 110 soal (30 TWK + 35 TIU + 45 TKP)
-- =====================================================================
delete from public.exam_questions
where exam_id = '11111111-1111-4111-8111-111111111116';

with
  twk_int as (select id, 1 as grp from public.questions where category='TWK' and sub_topic='Integritas' order by case when id::text like '8888%' then 0 when id::text like '7777%' then 1 else 2 end, md5(id::text || 'ultra3') limit 5),
  twk_nas as (select id, 2 as grp from public.questions where category='TWK' and sub_topic='Nasionalisme & Bela Negara' order by case when id::text like '8888%' then 0 when id::text like '7777%' then 1 else 2 end, md5(id::text || 'ultra3') limit 6),
  twk_ind as (select id, 3 as grp from public.questions where category='TWK' and sub_topic='Bahasa Indonesia' order by case when id::text like '8888%' then 0 when id::text like '7777%' then 1 else 2 end, md5(id::text || 'ultra3') limit 6),
  twk_kon as (select id, 4 as grp from public.questions where category='TWK' and sub_topic='Empat Konsensus Kebangsaan' order by case when id::text like '8888%' then 0 when id::text like '7777%' then 1 else 2 end, md5(id::text || 'ultra3') limit 13),

  tiu_sil as (select id, 5 as grp from public.questions where category='TIU' and sub_topic='Silogisme' order by case when id::text like '8888%' then 0 when id::text like '7777%' then 1 else 2 end, md5(id::text || 'ultra3') limit 4),
  tiu_ana as (select id, 6 as grp from public.questions where category='TIU' and sub_topic='Penalaran Analitis' order by case when id::text like '8888%' then 0 when id::text like '7777%' then 1 else 2 end, md5(id::text || 'ultra3') limit 3),
  tiu_ind as (select id, 7 as grp from public.questions where category='TIU' and sub_topic='Penalaran Induktif' order by case when id::text like '8888%' then 0 when id::text like '7777%' then 1 else 2 end, md5(id::text || 'ultra3') limit 3),
  tiu_hit as (select id, 8 as grp from public.questions where category='TIU' and sub_topic='Berhitung' order by case when id::text like '8888%' then 0 when id::text like '7777%' then 1 else 2 end, md5(id::text || 'ultra3') limit 3),
  tiu_der as (select id, 9 as grp from public.questions where category='TIU' and sub_topic='Deret Angka' order by case when id::text like '8888%' then 0 when id::text like '7777%' then 1 else 2 end, md5(id::text || 'ultra3') limit 3),
  tiu_kua as (select id, 10 as grp from public.questions where category='TIU' and sub_topic='Perbandingan Kuantitatif' order by case when id::text like '8888%' then 0 when id::text like '7777%' then 1 else 2 end, md5(id::text || 'ultra3') limit 4),
  tiu_cer as (select id, 11 as grp from public.questions where category='TIU' and sub_topic='Soal Cerita' order by case when id::text like '8888%' then 0 when id::text like '7777%' then 1 else 2 end, md5(id::text || 'ultra3') limit 4),
  tiu_ser as (select id, 12 as grp from public.questions where category='TIU' and sub_topic='Figural: Serial' order by case when id::text like '8888%' then 0 else 1 end, md5(id::text || 'ultra3') limit 3),
  tiu_anl as (select id, 13 as grp from public.questions where category='TIU' and sub_topic='Figural: Analogi Gambar' order by case when id::text like '8888%' then 0 else 1 end, md5(id::text || 'ultra3') limit 2),
  tiu_mat as (select id, 14 as grp from public.questions where category='TIU' and sub_topic='Figural: Penalaran Matriks' order by case when id::text like '8888%' then 0 when id::text like '7777%' then 1 else 2 end, md5(id::text || 'ultra3') limit 6),

  tkp_pel as (select id, 15 as grp from public.questions where category='TKP' and sub_topic='Pelayanan Publik' order by case when id::text like '8888%' then 0 when id::text like '7777%' then 1 else 2 end, md5(id::text || 'ultra3') limit 8),
  tkp_jej as (select id, 16 as grp from public.questions where category='TKP' and sub_topic='Jejaring Kerja' order by case when id::text like '8888%' then 0 when id::text like '7777%' then 1 else 2 end, md5(id::text || 'ultra3') limit 7),
  tkp_sos as (select id, 17 as grp from public.questions where category='TKP' and sub_topic='Sosial Budaya' order by case when id::text like '8888%' then 0 when id::text like '7777%' then 1 else 2 end, md5(id::text || 'ultra3') limit 7),
  tkp_tik as (select id, 18 as grp from public.questions where category='TKP' and sub_topic='Adaptasi TIK' order by case when id::text like '8888%' then 0 when id::text like '7777%' then 1 else 2 end, md5(id::text || 'ultra3') limit 8),
  tkp_pro as (select id, 19 as grp from public.questions where category='TKP' and sub_topic='Profesionalisme' order by case when id::text like '8888%' then 0 when id::text like '7777%' then 1 else 2 end, md5(id::text || 'ultra3') limit 8),
  tkp_rad as (select id, 20 as grp from public.questions where category='TKP' and sub_topic='Anti-Radikalisme' order by case when id::text like '8888%' then 0 when id::text like '7777%' then 1 else 2 end, md5(id::text || 'ultra3') limit 7),

  all_selected as (
    select id, grp from twk_int
    union all select id, grp from twk_nas
    union all select id, grp from twk_ind
    union all select id, grp from twk_kon
    union all select id, grp from tiu_sil
    union all select id, grp from tiu_ana
    union all select id, grp from tiu_ind
    union all select id, grp from tiu_hit
    union all select id, grp from tiu_der
    union all select id, grp from tiu_kua
    union all select id, grp from tiu_cer
    union all select id, grp from tiu_ser
    union all select id, grp from tiu_anl
    union all select id, grp from tiu_mat
    union all select id, grp from tkp_pel
    union all select id, grp from tkp_jej
    union all select id, grp from tkp_sos
    union all select id, grp from tkp_tik
    union all select id, grp from tkp_pro
    union all select id, grp from tkp_rad
  ),
  numbered as (
    select id, row_number() over (order by grp, case when id::text like '8888%' then 0 when id::text like '7777%' then 1 else 2 end, id) as rn
    from all_selected
  )
insert into public.exam_questions (exam_id, question_id, order_number)
select '11111111-1111-4111-8111-111111111116', id, rn
from numbered
on conflict (exam_id, question_id) do nothing;
