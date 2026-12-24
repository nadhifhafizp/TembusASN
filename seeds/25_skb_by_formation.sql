-- =====================================================================
-- SEED 25: Modul & Soal SKB Khusus Bidang Formasi CPNS Prioritas
-- Menambahkan materi & bank soal SKB untuk bidang formasi dengan kuota
-- terbesar: Kehutanan, Tenaga Kesehatan, Pendidikan/Dosen/Guru,
-- Statistik & Data, Audit Internal, dan Keamanan Siber.
-- Bersifat idempoten (on conflict do nothing).
-- =====================================================================

insert into public.materials (
  id, category, sub_topic, title, slug, content_markdown,
  estimated_read_minutes, is_published
)
values
  (
    '55555555-5555-4555-8555-555555555501',
    'SKB',
    'Kehutanan & Konservasi',
    'SKB Kehutanan: UU No. 41/1999, Fungsi Kawasan Hutan, dan Perlindungan Hutan',
    'skb-kehutanan-uu-41-1999-konservasi',
    '## 1. Landasan Hukum Pengelolaan Hutan
Pengelolaan hutan di Indonesia berlandaskan **UU No. 41 Tahun 1999 tentang Kehutanan** (sebagaimana diubah dalam UU Cipta Kerja) serta **UU No. 5 Tahun 1990 jo. UU No. 32 Tahun 2024 tentang Konservasi Sumber Daya Alam Hayati dan Ekosistemnya**.

## 2. Pembagian Fungsi Pokok Hutan
| Fungsi Hutan | Tujuan Utama | Contoh Kawasan |
|---|---|---|
| **Hutan Konservasi** | Pengawetan keanekaragaman tumbuhan, satwa, dan ekosistem | Taman Nasional, Cagar Alam, Suaka Margasatwa |
| **Hutan Lindung** | Perlindungan sistem penyangga kehidupan (tata air, cegah banjir & erosi) | Kawasan hulu DAS, lereng curam |
| **Hutan Produksi** | Menghasilkan hasil hutan kayu maupun bukan kayu secara lestari | HPT, HP, HPK |

## 3. Poin Wajib Hafal SKB Kehutanan
- **Silvikultur:** ilmu dan teknik pembinaan hutan mulai dari perbenihan, penanaman, pemeliharaan, hingga pemanenan lestari (sistem TPTI/Tebang Pilih Tanam Indonesia).
- **Polisi Kehutanan (Polhut):** melaksanakan perlindungan dan pengamanan hutan, hasil hutan, serta peredaran tumbuhan dan satwa liar (preventif, preemtif, dan represif non-yustisial/yustisial melalui PPNS).
- **Perhutanan Sosial:** sistem pengelolaan hutan lestari oleh masyarakat setempat (Hutan Desa, Hutan Kemasyarakatan, Hutan Tanaman Rakyat, Hutan Adat, dan Kemitraan Kehutanan).',
    10,
    true
  ),
  (
    '55555555-5555-4555-8555-555555555502',
    'SKB',
    'Tenaga Kesehatan & Gizi',
    'SKB Kesehatan: UU No. 17/2023, 6 Pilar Transformasi Kesehatan, dan Keselamatan Pasien',
    'skb-kesehatan-uu-17-2023-transformasi',
    '## 1. UU No. 17 Tahun 2023 tentang Kesehatan
UU Kesehatan terbaru menyatukan (omnibus) berbagai regulasi kesehatan sebelumnya untuk memperkuat ketahanan sistem kesehatan nasional, pemerataan tenaga medis/kesehatan, serta digitalisasi rekam medis elektronik (SATUSEHAT).

## 2. Enam Pilar Transformasi Kesehatan Kemenkes
1. **Transformasi Layanan Primer:** penguatan Puskesmas, Posyandu, imunisasi rutin, dan pencegahan stunting.
2. **Transformasi Layanan Rujukan:** peningkatan akses dan mutu RS rujukan (KJSU: Kanker, Jantung, Stroke, Uronefrologi).
3. **Transformasi Sistem Ketahanan Kesehatan:** kemandirian farmasi/alkes dalam negeri dan kesiapsiagaan pandemi.
4. **Transformasi Pembiayaan Kesehatan:** transparansi dan keberlanjutan JKN.
5. **Transformasi SDM Kesehatan:** pemerataan dokter, perawat, bidan, dan tenaga gizi.
6. **Transformasi Teknologi Kesehatan:** integrasi rekam medis elektronik dan bioteknologi.

## 3. Enam Sasaran Keselamatan Pasien (SKP)
- Ketepatan identifikasi pasien (minimal 2 identitas).
- Peningkatan komunikasi efektif (metode SBAR dan TBaK).
- Peningkatan keamanan obat yang perlu diwaspadai (*high-alert medication*).
- Kepastian tepat-lokasi, tepat-prosedur, tepat-pasien operasi.
- Pengurangan risiko infeksi terkait pelayanan kesehatan (*5 moments hand hygiene*).
- Pengurangan risiko pasien jatuh.',
    10,
    true
  ),
  (
    '55555555-5555-4555-8555-555555555503',
    'SKB',
    'Pendidikan, Dosen & Guru',
    'SKB Pendidikan: Tridharma PT, Pedagogik, Kurikulum Merdeka, dan Asesmen',
    'skb-pendidikan-tridharma-pedagogik-kurikulum',
    '## 1. Pilar Utama Tenaga Pendidik & Dosen
- **Guru (UU No. 14 Tahun 2005):** wajib menguasai 4 kompetensi utama, yakni **Pedagogik, Kepribadian, Sosial, dan Profesional**.
- **Dosen (UU No. 12 Tahun 2012 tentang Pendidikan Tinggi):** melaksanakan **Tridharma Perguruan Tinggi** yang meliputi **Pendidikan & Pengajaran, Penelitian, serta Pengabdian kepada Masyarakat**.

## 2. Prinsip Asesmen Pembelajaran
| Jenis Asesmen | Waktu Pelaksanaan | Tujuan |
|---|---|---|
| **Diagnostik** | Awal pembelajaran | Memetakan kemampuan awal dan kebutuhan belajar peserta didik |
| **Formatif** | Selama proses belajar | Memberi umpan balik cepat untuk memperbaiki proses belajar |
| **Sumatif** | Akhir lingkup materi / semester | Mengukur ketercapaian tujuan pembelajaran sebagai dasar penilaian akhir |

## 3. Taksonomi Bloom Revisi (Anderson & Krathwohl)
Urutan ranah kognitif dari tingkat rendah (LOTS) ke tinggi (HOTS): **C1 Mengingat -> C2 Memahami -> C3 Menerapkan -> C4 Menganalisis -> C5 Mengevaluasi -> C6 Mencipta**. Soal HOTS berada pada level **C4, C5, dan C6**.',
    10,
    true
  ),
  (
    '55555555-5555-4555-8555-555555555504',
    'SKB',
    'Statistik & Data Pembangunan',
    'SKB Statistik & Data: Satu Data Indonesia, Teknik Sampling, dan Uji Hipotesis',
    'skb-statistik-satu-data-sampling-hipotesis',
    '## 1. Satu Data Indonesia (Perpres No. 39 Tahun 2019)
Satu Data Indonesia bertujuan menghasilkan data pemerintah yang akurat, mutakhir, terpadu, dapat dipertanggungjawabkan, dan mudah dibagipakaikan antar instansi berdasarkan 4 prinsip:
1. **Standar Data** (konsep, definisi, klasifikasi, ukuran, satuan).
2. **Metadata** baku.
3. **Interoperabilitas Data** (konsisten dalam sintak, struktur, dan semantik).
4. **Kode Referensi dan Data Induk**.

## 2. Teknik Pengambilan Sampel (Probability vs Non-Probability)
- **Simple Random Sampling:** setiap unit populasi punya peluang sama untuk terpilih.
- **Stratified Random Sampling:** populasi heterogen dibagi menjadi strata homogen terlebih dahulu, lalu diambil acak dari tiap strata.
- **Cluster Sampling:** memilih kelompok/wilayah (misal blok sensus) secara acak, cocok untuk populasi tersebar luas.
- **Systematic Sampling:** memilih sampel berdasarkan interval tetap (`k = N / n`).

## 3. Kesalahan Uji Hipotesis
- **Galat Tipe I (Alpha):** menolak H0 padahal H0 benar.
- **Galat Tipe II (Beta):** gagal menolak H0 padahal H0 salah.',
    10,
    true
  )
on conflict (id) do nothing;

-- Soal SKB per Formasi Prioritas (6 soal baru dengan 5 opsi akurat)
insert into public.questions (
  id, exam_id, batch_year, category, sub_topic, question_text, explanation, order_number
)
values
  (
    '55555555-6666-4555-8555-555555555501',
    null, 2026, 'SKB', 'Kehutanan & Konservasi',
    'Menurut UU No. 41 Tahun 1999 tentang Kehutanan, kawasan hutan yang mempunyai fungsi pokok sebagai perlindungan sistem penyangga kehidupan untuk mengatur tata air, mencegah banjir, mengendalikan erosi, dan memelihara kesuburan tanah disebut...',
    'Hutan Lindung didefinisikan dalam UU No. 41 Tahun 1999 sebagai kawasan hutan yang berfungsi melindungi sistem penyangga kehidupan seperti mengatur tata air, mencegah banjir, mengendalikan erosi, mencegah intrusi air laut, dan memelihara kesuburan tanah.',
    1
  ),
  (
    '55555555-6666-4555-8555-555555555502',
    null, 2026, 'SKB', 'Tenaga Kesehatan & Gizi',
    'Dalam enam Sasaran Keselamatan Pasien (SKP) di fasilitas pelayanan kesehatan, metode komunikasi terstruktur yang digunakan tenaga kesehatan saat melakukan serah terima pasien atau melaporkan kondisi kritis kepada dokter adalah...',
    'Metode SBAR (Situation, Background, Assessment, Recommendation) adalah standar komunikasi efektif antar tenaga kesehatan untuk mencegah kesalahan klinis saat serah terima atau pelaporan kondisi pasien.',
    2
  ),
  (
    '55555555-6666-4555-8555-555555555503',
    null, 2026, 'SKB', 'Pendidikan, Dosen & Guru',
    'Seorang guru memberikan tes singkat sebelum memulai bab baru untuk mengetahui kemampuan prasyarat dan kesulitan belajar tiap siswa agar strategi mengajar bisa disesuaikan. Penilaian tersebut termasuk asesmen...',
    'Asesmen diagnostik dilakukan di awal pembelajaran untuk memetakan kompetensi awal, kekuatan, dan kebutuhan belajar siswa sebelum menentukan rancangan pembelajaran.',
    3
  ),
  (
    '55555555-6666-4555-8555-555555555504',
    null, 2026, 'SKB', 'Statistik & Data Pembangunan',
    'Ketika peneliti ingin mengambil sampel rumah tangga dari populasi yang sangat heterogen menurut tingkat pendapatan (rendah, menengah, tinggi) agar setiap kelompok terwakili proporsional, teknik sampling probabilitas yang paling tepat adalah...',
    'Stratified Random Sampling membagi populasi heterogen ke dalam strata yang homogen (kelompok pendapatan), lalu mengambil sampel acak proporsional dari tiap strata sehingga keterwakilan terjamin.',
    4
  ),
  (
    '55555555-6666-4555-8555-555555555505',
    null, 2026, 'SKB', 'Audit Internal & Keuangan',
    'Dalam Sistem Pengendalian Intern Pemerintah (SPIP) sesuai PP No. 60 Tahun 2008, unsur yang berfokus pada identifikasi serta analisis kejadian potensial yang dapat menghambat pencapaian tujuan instansi pemerintah adalah...',
    'PP No. 60 Tahun 2008 menetapkan 5 unsur SPIP: Lingkungan Pengendalian, Penilaian Risiko, Kegiatan Pengendalian, Informasi dan Komunikasi, serta Pemantauan. Identifikasi dan analisis ancaman terhadap tujuan instansi merupakan unsur Penilaian Risiko.',
    5
  ),
  (
    '55555555-6666-4555-8555-555555555506',
    null, 2026, 'SKB', 'Keamanan Siber & SPBE',
    'Berdasarkan UU No. 27 Tahun 2022 tentang Pelindungan Data Pribadi (UU PDP), apabila terjadi kegagalan pelindungan data pribadi (kebocoran data), pengendali data pribadi wajib menyampaikan pemberitahuan tertulis paling lambat...',
    'Pasal 46 UU No. 27 Tahun 2022 mewajibkan Pengendali Data Pribadi menyampaikan pemberitahuan tertulis paling lambat 3 x 24 jam (72 jam) kepada Subjek Data Pribadi dan lembaga penyelenggara pelindungan data pribadi.',
    6
  )
on conflict (id) do nothing;

insert into public.options (id, question_id, label, option_text, score_weight)
values
  -- Q1 Kehutanan (B = 5)
  ('55555555-7777-4555-8555-555555555501', '55555555-6666-4555-8555-555555555501', 'A', 'Hutan Produksi Terbatas', 0),
  ('55555555-7777-4555-8555-555555555502', '55555555-6666-4555-8555-555555555501', 'B', 'Hutan Lindung', 5),
  ('55555555-7777-4555-8555-555555555503', '55555555-6666-4555-8555-555555555501', 'C', 'Hutan Konversi', 0),
  ('55555555-7777-4555-8555-555555555504', '55555555-6666-4555-8555-555555555501', 'D', 'Hutan Tanaman Industri', 0),
  ('55555555-7777-4555-8555-555555555505', '55555555-6666-4555-8555-555555555501', 'E', 'Hutan Adat Produksi', 0),

  -- Q2 Kesehatan (C = 5)
  ('55555555-7777-4555-8555-555555555506', '55555555-6666-4555-8555-555555555502', 'A', 'SOAP (Subjective, Objective, Assessment, Plan)', 0),
  ('55555555-7777-4555-8555-555555555507', '55555555-6666-4555-8555-555555555502', 'B', 'PDCA (Plan, Do, Check, Act)', 0),
  ('55555555-7777-4555-8555-555555555508', '55555555-6666-4555-8555-555555555502', 'C', 'SBAR (Situation, Background, Assessment, Recommendation)', 5),
  ('55555555-7777-4555-8555-555555555509', '55555555-6666-4555-8555-555555555502', 'D', 'ABCD (Airway, Breathing, Circulation, Disability)', 0),
  ('55555555-7777-4555-8555-555555555510', '55555555-6666-4555-8555-555555555502', 'E', 'SWOT (Strength, Weakness, Opportunity, Threat)', 0),

  -- Q3 Pendidikan (A = 5)
  ('55555555-7777-4555-8555-555555555511', '55555555-6666-4555-8555-555555555503', 'A', 'Asesmen diagnostik', 5),
  ('55555555-7777-4555-8555-555555555512', '55555555-6666-4555-8555-555555555503', 'B', 'Asesmen sumatif akhir semester', 0),
  ('55555555-7777-4555-8555-555555555513', '55555555-6666-4555-8555-555555555503', 'C', 'Asesmen akreditasi satuan pendidikan', 0),
  ('55555555-7777-4555-8555-555555555514', '55555555-6666-4555-8555-555555555503', 'D', 'Asesmen normatif nasional', 0),
  ('55555555-7777-4555-8555-555555555515', '55555555-6666-4555-8555-555555555503', 'E', 'Asesmen sertifikasi kompetensi', 0),

  -- Q4 Statistik (D = 5)
  ('55555555-7777-4555-8555-555555555516', '55555555-6666-4555-8555-555555555504', 'A', 'Convenience Sampling', 0),
  ('55555555-7777-4555-8555-555555555517', '55555555-6666-4555-8555-555555555504', 'B', 'Snowball Sampling', 0),
  ('55555555-7777-4555-8555-555555555518', '55555555-6666-4555-8555-555555555504', 'C', 'Purposive Sampling', 0),
  ('55555555-7777-4555-8555-555555555519', '55555555-6666-4555-8555-555555555504', 'D', 'Stratified Random Sampling', 5),
  ('55555555-7777-4555-8555-555555555520', '55555555-6666-4555-8555-555555555504', 'E', 'Quota Non-Random Sampling', 0),

  -- Q5 Audit Internal (B = 5)
  ('55555555-7777-4555-8555-555555555521', '55555555-6666-4555-8555-555555555505', 'A', 'Lingkungan Pengendalian', 0),
  ('55555555-7777-4555-8555-555555555522', '55555555-6666-4555-8555-555555555505', 'B', 'Penilaian Risiko', 5),
  ('55555555-7777-4555-8555-555555555523', '55555555-6666-4555-8555-555555555505', 'C', 'Informasi dan Komunikasi', 0),
  ('55555555-7777-4555-8555-555555555524', '55555555-6666-4555-8555-555555555505', 'D', 'Pemantauan Berkelanjutan', 0),
  ('55555555-7777-4555-8555-555555555525', '55555555-6666-4555-8555-555555555505', 'E', 'Pemisahan Fungsi Otorisasi', 0),

  -- Q6 Siber / UU PDP (C = 5)
  ('55555555-7777-4555-8555-555555555526', '55555555-6666-4555-8555-555555555506', 'A', '1 x 24 jam sejak insiden terjadi', 0),
  ('55555555-7777-4555-8555-555555555527', '55555555-6666-4555-8555-555555555506', 'B', '2 x 24 jam sejak laporan masyarakat diterima', 0),
  ('55555555-7777-4555-8555-555555555528', '55555555-6666-4555-8555-555555555506', 'C', '3 x 24 jam sejak diketahui terjadi kegagalan', 5),
  ('55555555-7777-4555-8555-555555555529', '55555555-6666-4555-8555-555555555506', 'D', '7 hari kerja sejak audit keamanan selesai', 0),
  ('55555555-7777-4555-8555-555555555530', '55555555-6666-4555-8555-555555555506', 'E', '14 hari kalender setelah sistem dipulihkan', 0)
on conflict (id) do nothing;
