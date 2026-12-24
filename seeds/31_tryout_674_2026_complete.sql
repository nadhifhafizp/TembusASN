-- =====================================================================
-- SEED 31: Penyelarasan Penuh Soal & Paket Tryout ke KepmenPANRB No. 674/2026
-- 1. Menyelaraskan seluruh sub-topik TWK (5 pilar), TIU (9 subtes termasuk
--    Deret Angka & 3 subtes Figural bergambar), dan TKP (6 aspek resmi).
-- 2. Menambahkan ilustrasi diagram visual (Serial:, Analogi:, Matriks 3×3)
--    untuk seluruh soal Figural agar tidak ada soal gambar yang kosong.
-- 3. Menambah 15 soal baru (5 TWK Integritas, 4 TIU Analogi Gambar,
--    3 TIU Serial Gambar, 3 TIU Induktif & Kecukupan Data).
-- 4. Menyusun ulang pemetaan 110 soal (30 TWK + 35 TIU + 45 TKP) untuk
--    Tryout 1, Tryout 2, dan Tryout 3 agar 100% proporsional 674/2026.
-- Bersifat idempoten dan aman terhadap FK user_answers.
-- =====================================================================

-- 1. Penyelarasan nama sub-topik ke taksonomi resmi KepmenPANRB 674/2026

-- TWK: pisahkan Integritas, rapikan Empat Konsensus Kebangsaan
update public.questions
set sub_topic = 'Integritas'
where id in (
  '33333333-3333-4333-8333-333333333301',
  '66666666-6666-4666-8666-666666666603'
);

update public.questions
set sub_topic = 'Empat Konsensus Kebangsaan'
where category = 'TWK'
  and sub_topic in (
    'Pilar Negara',
    'UUD 1945',
    'Bhinneka Tunggal Ika',
    'NKRI & Pemerintahan',
    'NKRI & Wawasan Nusantara',
    'HAM & Demokrasi',
    'Sejarah & Kebangsaan'
  );

-- TIU: pisahkan Deret Angka dari Numerik & Berhitung, rapikan nama subtes resmi
update public.questions
set sub_topic = 'Deret Angka'
where category = 'TIU'
  and sub_topic = 'Numerik & Berhitung'
  and (question_text ilike '%deret%' or question_text ilike '%suku berikutnya%');

update public.questions
set sub_topic = 'Berhitung'
where category = 'TIU' and sub_topic = 'Numerik & Berhitung';

update public.questions
set sub_topic = 'Silogisme'
where category = 'TIU' and sub_topic = 'Silogisme & Logika';

update public.questions
set sub_topic = 'Soal Cerita'
where category = 'TIU'
  and sub_topic in ('Aritmetika Sosial', 'Aljabar & Geometri', 'Statistika & Peluang');

update public.questions
set sub_topic = 'Figural: Penalaran Matriks'
where category = 'TIU' and sub_topic = 'Penalaran Matriks';

-- TKP: selaraskan ke tepat 6 aspek resmi KepmenPANRB 674/2026
update public.questions
set sub_topic = 'Anti-Radikalisme'
where category = 'TKP' and sub_topic = 'Anti Radikalisme';

update public.questions
set sub_topic = 'Jejaring Kerja'
where category = 'TKP'
  and sub_topic = 'Profesionalisme & Jejaring Kerja'
  and id in (
    '22222222-2222-4222-8222-222222222223',
    '22222222-2222-4222-8222-222222222224',
    '22222222-2222-4222-8222-222222222225',
    '33333333-3333-4333-8333-333333333307',
    '44444444-4444-4444-8444-444444444407'
  );

update public.questions
set sub_topic = 'Profesionalisme'
where category = 'TKP'
  and sub_topic in ('Profesionalisme & Jejaring Kerja', 'Pengambilan Keputusan & Manajemen Waktu');

-- 2. Upgrade 2 soal Figural lama agar menampilkan diagram gambar SVG nyata
update public.questions
set
  sub_topic = 'Figural: Serial',
  question_text = E'Perhatikan serial rotasi panah berikut (diputar 90° searah jarum jam setiap langkah):\nSerial: [↑] [→] [↓] [?]\nArah panah yang tepat untuk mengisi kotak terakhir (?) adalah...',
  explanation = 'Setiap langkah panah berputar 90° searah jarum jam: ↑ (Utara) → → (Timur) → ↓ (Selatan) → ← (Barat). Maka gambar ke-4 adalah ← (Barat).'
where id = '88888888-8888-4888-8888-888888880063';

update public.options set option_text = '↑ (Utara)', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880063' and label = 'A';
update public.options set option_text = '→ (Timur)', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880063' and label = 'B';
update public.options set option_text = '↓ (Selatan)', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880063' and label = 'C';
update public.options set option_text = '← (Barat)', score_weight = 5 where question_id = '88888888-8888-4888-8888-888888880063' and label = 'D';
update public.options set option_text = '◆ (Belah ketupat)', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880063' and label = 'E';

update public.questions
set
  sub_topic = 'Figural: Serial',
  question_text = E'Perhatikan serial bangun datar berurutan berikut:\nSerial: [{poly3}] [{poly4}] [{poly5}] [{poly6}] [?]\nBangun berikutnya beserta jumlah besar seluruh sudut dalamnya yang tepat adalah...',
  explanation = 'Jumlah sisi bertambah +1 setiap langkah (3 → 4 → 5 → 6 → 7 sisi, yaitu Segitujuh). Jumlah sudut dalam segi-n adalah (n - 2) × 180° = (7 - 2) × 180° = 900°.'
where id = '88888888-8888-4888-8888-888888880064';

update public.options set option_text = '{poly7} Segitujuh (900°)', score_weight = 5 where question_id = '88888888-8888-4888-8888-888888880064' and label = 'A';
update public.options set option_text = '{poly7} Segitujuh (720°)', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880064' and label = 'B';
update public.options set option_text = '{poly8} Segidelapan (1.080°)', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880064' and label = 'C';
update public.options set option_text = '{poly7} Segitujuh (1.080°)', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880064' and label = 'D';
update public.options set option_text = '{poly8} Segidelapan (900°)', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880064' and label = 'E';

-- 3. Tambah 15 soal baru sesuai kisi-kisi KepmenPANRB 674/2026
--    (5 TWK Integritas + 4 TIU Analogi Gambar + 3 TIU Serial Gambar + 3 TIU Induktif/Kuantitatif)
insert into public.questions (
  id, exam_id, batch_year, category, sub_topic, question_text, explanation, order_number
)
values
  -- 5 TWK Integritas
  (
    '67420260-0001-4674-8674-000000000001', null, 2026, 'TWK', 'Integritas',
    'Seorang panitia pengadaan barang mengetahui bahwa perusahaan milik kerabat dekatnya ikut mendaftar sebagai peserta tender di unit kerjanya. Tindakan yang paling mencerminkan integritas ASN adalah...',
    'Integritas menuntut ASN mencegah benturan kepentingan (conflict of interest) sejak awal dengan melapor secara resmi dan mengundurkan diri dari tim penilai tender tersebut.',
    201
  ),
  (
    '67420260-0001-4674-8674-000000000002', null, 2026, 'TWK', 'Integritas',
    'Ketika menyusun laporan pertanggungjawaban perjalanan dinas, terdapat sisa uang akomodasi karena tarif hotel lebih murah dari pagu maksimal. Sikap ASN berintegritas adalah...',
    'Sesuai prinsip akuntabilitas dan integritas pengelolaan keuangan negara (at cost), sisa anggaran yang tidak terpakai wajib dikembalikan ke kas negara dengan bukti kuitansi asli.',
    202
  ),
  (
    '67420260-0001-4674-8674-000000000003', null, 2026, 'TWK', 'Integritas',
    'Seorang pejabat meminta stafnya mengubah tanggal surat keputusan agar terlihat tidak melewati batas waktu pelaporan kinerja. Respons yang paling mencerminkan integritas adalah...',
    'Memalsukan tanggal dokumen resmi melanggar kejujuran dan kode etik ASN. Pegawai berintegritas menolak dengan santun serta melaporkan kondisi faktual apa adanya.',
    203
  ),
  (
    '67420260-0001-4674-8674-000000000004', null, 2026, 'TWK', 'Integritas',
    'Setelah membantu pemohon menyelesaikan izin usaha sesuai SOP, pemohon menyerahkan amplop berisi uang terima kasih secara diam-diam. Apabila amplop tersebut tidak sempat ditolak di tempat, langkah ASN sesuai UU Tipikor adalah...',
    'Gratifikasi yang berhubungan dengan jabatan wajib ditolak; jika terpaksa diterima karena situasi tertentu, ASN wajib melaporkannya ke KPK atau Unit Pengendalian Gratifikasi (UPG) paling lambat 30 hari kerja.',
    204
  ),
  (
    '67420260-0001-4674-8674-000000000005', null, 2026, 'TWK', 'Integritas',
    'Menjelang pemilihan kepala daerah, seorang ASN diajak menghadiri deklarasi kampanye salah satu pasangan calon yang merupakan teman kuliahnya. Sikap yang tepat sesuai prinsip integritas dan netralitas ASN adalah...',
    'UU ASN mewajibkan setiap ASN menjaga netralitas dan bebas dari intervensi politik praktis, sehingga harus menolak menghadiri kegiatan kampanye atau deklarasi calon.',
    205
  ),

  -- 4 TIU Figural: Analogi Gambar (berilustrasi SVG CAT BKN)
  (
    '67420260-0002-4674-8674-000000000001', null, 2026, 'TIU', 'Figural: Analogi Gambar',
    E'Perhatikan analogi gambar berikut:\nAnalogi: [{tri-in-cir}] : [{cir-in-tri}] = [{sq-in-cir}] : [?]\nGambar yang tepat untuk melengkapi pasangan analogi tersebut adalah...',
    'Hubungan gambar ke-1 ke ke-2 adalah pertukaran posisi bangun dalam dan bangun luar (segitiga di dalam lingkaran menjadi lingkaran di dalam segitiga). Maka persegi di dalam lingkaran menjadi lingkaran di dalam persegi.',
    206
  ),
  (
    '67420260-0002-4674-8674-000000000002', null, 2026, 'TIU', 'Figural: Analogi Gambar',
    E'Perhatikan analogi gambar berikut:\nAnalogi: [{poly3-empty}] : [{poly3}] = [{poly5-empty}] : [?]\nGambar yang tepat untuk menggantikan tanda tanya (?) adalah...',
    'Hubungan gambar ke-1 ke ke-2 adalah perubahan bangun kosong (garis tepi saja) menjadi bangun penuh (terarsir) dengan jumlah sisi tetap. Maka segilima kosong berubah menjadi segilima penuh.',
    207
  ),
  (
    '67420260-0002-4674-8674-000000000003', null, 2026, 'TIU', 'Figural: Analogi Gambar',
    E'Perhatikan analogi gambar berikut:\nAnalogi: [{half-t}] : [{half-r}] = [{half-b}] : [?]\nGambar yang tepat untuk menggantikan tanda tanya (?) adalah...',
    'Hubungan gambar ke-1 ke ke-2 adalah rotasi arsiran setengah lingkaran sebesar 90° searah jarum jam (atas → kanan). Maka arsiran bawah berputar 90° searah jarum jam menjadi arsiran kiri.',
    208
  ),
  (
    '67420260-0002-4674-8674-000000000004', null, 2026, 'TIU', 'Figural: Analogi Gambar',
    E'Perhatikan analogi gambar berikut:\nAnalogi: [{poly3}] : [{poly4}] = [{poly5}] : [?]\nGambar yang tepat untuk melengkapi pasangan analogi tersebut adalah...',
    'Hubungan gambar ke-1 ke ke-2 adalah penambahan tepat 1 sisi bangun datar (segitiga 3 sisi → persegi 4 sisi). Maka segilima (5 sisi) berubah menjadi segienam (6 sisi).',
    209
  ),

  -- 3 TIU Figural: Serial (berilustrasi SVG CAT BKN)
  (
    '67420260-0002-4674-8674-000000000005', null, 2026, 'TIU', 'Figural: Serial',
    E'Perhatikan serial gambar berikut:\nSerial: [{half-t} {dot1}] [{half-r} {dot2}] [{half-b} {dot3}] [?]\nGambar yang tepat untuk melanjutkan urutan tersebut adalah...',
    'Arsiran setengah lingkaran berputar 90° searah jarum jam tiap langkah (atas → kanan → bawah → kiri) sambil jumlah titik bertambah +1 (1 → 2 → 3 → 4).',
    210
  ),
  (
    '67420260-0002-4674-8674-000000000006', null, 2026, 'TIU', 'Figural: Serial',
    E'Perhatikan serial bangun datar berikut:\nSerial: [{poly3-empty}] [{poly4}] [{poly5-empty}] [{poly6}] [?]\nGambar yang tepat untuk mengisi kotak terakhir (?) adalah...',
    'Jumlah sisi bertambah +1 setiap langkah (3 → 4 → 5 → 6 → 7) dan arsiran bergantian antara kosong dan penuh (kosong, penuh, kosong, penuh, kosong). Maka berikutnya adalah segitujuh kosong.',
    211
  ),
  (
    '67420260-0002-4674-8674-000000000007', null, 2026, 'TIU', 'Figural: Serial',
    E'Perhatikan serial perubahan bangun bersarang berikut:\nSerial: [{dia-in-sq}] [{sq-in-dia}] [{dia-in-sq}] [?]\nGambar yang tepat untuk melanjutkan pola selang-seling tersebut adalah...',
    'Pola bergantian antara belah ketupat di dalam persegi dan persegi di dalam belah ketupat. Maka kotak ke-4 adalah persegi di dalam belah ketupat.',
    212
  ),

  -- 3 TIU Penalaran Induktif & Perbandingan Kuantitatif (Kecukupan Data)
  (
    '67420260-0002-4674-8674-000000000008', null, 2026, 'TIU', 'Penalaran Induktif',
    'Di enam rumah sakit rujukan yang menerapkan rekam medis elektronik terintegrasi, waktu tunggu pengambilan obat turun rata-rata 35% dan kesalahan pembacaan resep berkurang hingga 80%. Kesimpulan induktif yang paling tepat adalah...',
    'Hasil konsisten di enam rumah sakit menunjukkan bahwa penerapan rekam medis elektronik cenderung mempercepat layanan farmasi dan meningkatkan ketepatan pembacaan resep.',
    213
  ),
  (
    '67420260-0002-4674-8674-000000000009', null, 2026, 'TIU', 'Perbandingan Kuantitatif',
    E'Berapakah nilai bilangan bulat x? Putuskan kecukupan pernyataan berikut:\n(1) x² = 25\n(2) x > 0',
    'Dari (1): x bisa bernilai 5 atau -5 (belum tunggal, tidak cukup sendiri). Dari (2): x > 0 terlalu banyak kemungkinan (tidak cukup sendiri). Bersama-sama: x² = 25 dan x > 0 menghasilkan tepat 1 nilai yaitu x = 5. Jadi dua pernyataan bersama-sama cukup.',
    214
  ),
  (
    '67420260-0002-4674-8674-000000000010', null, 2026, 'TIU', 'Perbandingan Kuantitatif',
    E'Diketahui tiga kuantitas berikut:\nP = 30% dari 150\nQ = (3/5) dari 80\nR = 7² - 4\nHubungan yang tepat antara P, Q, dan R adalah...',
    'Hitung masing-masing: P = 0,30 × 150 = 45; Q = (3/5) × 80 = 48; R = 49 - 4 = 45. Jadi hubungan yang tepat adalah Q > P = R.',
    215
  )
on conflict (id) do nothing;

insert into public.options (id, question_id, label, option_text, score_weight)
values
  -- TWK Integritas 1 (B = 5)
  ('67420260-1001-4674-8674-000000000001', '67420260-0001-4674-8674-000000000001', 'A', 'Tetap menilai tender secara diam-diam asalkan berusaha bersikap objektif.', 0),
  ('67420260-1001-4674-8674-000000000002', '67420260-0001-4674-8674-000000000001', 'B', 'Melaporkan potensi benturan kepentingan kepada pimpinan dan mengundurkan diri dari kepanitiaan tender.', 5),
  ('67420260-1001-4674-8674-000000000003', '67420260-0001-4674-8674-000000000001', 'C', 'Meminta kerabatnya memakai nama perusahaan lain agar tidak diketahui.', 0),
  ('67420260-1001-4674-8674-000000000004', '67420260-0001-4674-8674-000000000001', 'D', 'Langsung menggugurkan perusahaan kerabat tanpa memeriksa dokumennya.', 0),
  ('67420260-1001-4674-8674-000000000005', '67420260-0001-4674-8674-000000000001', 'E', 'Membocorkan kisaran harga perkiraan sendiri kepada semua peserta tender.', 0),

  -- TWK Integritas 2 (C = 5)
  ('67420260-1001-4674-8674-000000000006', '67420260-0001-4674-8674-000000000002', 'A', 'Menggunakan sisa uang tersebut untuk membeli oleh-oleh rekan sekantor.', 0),
  ('67420260-1001-4674-8674-000000000007', '67420260-0001-4674-8674-000000000002', 'B', 'Meminta pihak hotel mencetak kuitansi sesuai batas pagu maksimal.', 0),
  ('67420260-1001-4674-8674-000000000008', '67420260-0001-4674-8674-000000000002', 'C', 'Melaporkan biaya sesuai kuitansi asli dan mengembalikan sisa anggaran ke kas negara.', 5),
  ('67420260-1001-4674-8674-000000000009', '67420260-0001-4674-8674-000000000002', 'D', 'Menyimpan sisa uang sebagai dana cadangan pribadi untuk dinas berikutnya.', 0),
  ('67420260-1001-4674-8674-000000000010', '67420260-0001-4674-8674-000000000002', 'E', 'Membagikan selisih dana kepada anggota tim perjalanan dinas.', 0),

  -- TWK Integritas 3 (A = 5)
  ('67420260-1001-4674-8674-000000000011', '67420260-0001-4674-8674-000000000003', 'A', 'Menolak dengan santun karena mengubah tanggal dokumen melanggar aturan dan mengusulkan pencatatan sesuai tanggal sebenarnya.', 5),
  ('67420260-1001-4674-8674-000000000012', '67420260-0001-4674-8674-000000000003', 'B', 'Mengikuti perintah atasan sepenuhnya demi menjaga keharmonisan kantor.', 0),
  ('67420260-1001-4674-8674-000000000013', '67420260-0001-4674-8674-000000000003', 'C', 'Mengubah tanggal surat asalkan atasan menandatangani surat pernyataan pribadi.', 0),
  ('67420260-1001-4674-8674-000000000014', '67420260-0001-4674-8674-000000000003', 'D', 'Meminta pegawai magang yang mengubah tanggal surat tersebut.', 0),
  ('67420260-1001-4674-8674-000000000015', '67420260-0001-4674-8674-000000000003', 'E', 'Menghapus arsip surat asli agar tidak ada bukti keterlambatan.', 0),

  -- TWK Integritas 4 (D = 5)
  ('67420260-1001-4674-8674-000000000016', '67420260-0001-4674-8674-000000000004', 'A', 'Menyimpannya selama tidak ada orang lain yang mengetahui.', 0),
  ('67420260-1001-4674-8674-000000000017', '67420260-0001-4674-8674-000000000004', 'B', 'Menyumbangkannya langsung tanpa perlu membuat laporan apa pun.', 0),
  ('67420260-1001-4674-8674-000000000018', '67420260-0001-4674-8674-000000000004', 'C', 'Menggunakannya untuk kas makan siang bersama di unit kerja.', 0),
  ('67420260-1001-4674-8674-000000000019', '67420260-0001-4674-8674-000000000004', 'D', 'Melaporkannya kepada KPK atau Unit Pengendalian Gratifikasi (UPG) paling lambat 30 hari kerja.', 5),
  ('67420260-1001-4674-8674-000000000020', '67420260-0001-4674-8674-000000000004', 'E', 'Menerimanya karena pelayanan sudah dilakukan sesuai prosedur.', 0),

  -- TWK Integritas 5 (B = 5)
  ('67420260-1001-4674-8674-000000000021', '67420260-0001-4674-8674-000000000005', 'A', 'Tetap hadir memakai pakaian bebas agar tidak dikenali sebagai ASN.', 0),
  ('67420260-1001-4674-8674-000000000022', '67420260-0001-4674-8674-000000000005', 'B', 'Menolak secara sopan dan menjelaskan kewajiban menjaga netralitas ASN.', 5),
  ('67420260-1001-4674-8674-000000000023', '67420260-0001-4674-8674-000000000005', 'C', 'Hadir di barisan belakang lalu ikut berfoto bersama pasangan calon.', 0),
  ('67420260-1001-4674-8674-000000000024', '67420260-0001-4674-8674-000000000005', 'D', 'Membagikan poster kampanye calon tersebut melalui grup pesan instansi.', 0),
  ('67420260-1001-4674-8674-000000000025', '67420260-0001-4674-8674-000000000005', 'E', 'Mengambil cuti sehari agar bebas berkampanye di panggung deklarasi.', 0),

  -- TIU Analogi Gambar 1 (C = 5)
  ('67420260-1002-4674-8674-000000000001', '67420260-0002-4674-8674-000000000001', 'A', '{sq-in-cir}', 0),
  ('67420260-1002-4674-8674-000000000002', '67420260-0002-4674-8674-000000000001', 'B', '{dia-in-sq}', 0),
  ('67420260-1002-4674-8674-000000000003', '67420260-0002-4674-8674-000000000001', 'C', '{cir-in-sq}', 5),
  ('67420260-1002-4674-8674-000000000004', '67420260-0002-4674-8674-000000000001', 'D', '{sq-in-dia}', 0),
  ('67420260-1002-4674-8674-000000000005', '67420260-0002-4674-8674-000000000001', 'E', '{tri-in-cir}', 0),

  -- TIU Analogi Gambar 2 (B = 5)
  ('67420260-1002-4674-8674-000000000006', '67420260-0002-4674-8674-000000000002', 'A', '{poly5-empty}', 0),
  ('67420260-1002-4674-8674-000000000007', '67420260-0002-4674-8674-000000000002', 'B', '{poly5}', 5),
  ('67420260-1002-4674-8674-000000000008', '67420260-0002-4674-8674-000000000002', 'C', '{poly6}', 0),
  ('67420260-1002-4674-8674-000000000009', '67420260-0002-4674-8674-000000000002', 'D', '{poly4}', 0),
  ('67420260-1002-4674-8674-000000000010', '67420260-0002-4674-8674-000000000002', 'E', '{poly3}', 0),

  -- TIU Analogi Gambar 3 (D = 5)
  ('67420260-1002-4674-8674-000000000011', '67420260-0002-4674-8674-000000000003', 'A', '{half-t}', 0),
  ('67420260-1002-4674-8674-000000000012', '67420260-0002-4674-8674-000000000003', 'B', '{half-r}', 0),
  ('67420260-1002-4674-8674-000000000013', '67420260-0002-4674-8674-000000000003', 'C', '{half-b}', 0),
  ('67420260-1002-4674-8674-000000000014', '67420260-0002-4674-8674-000000000003', 'D', '{half-l}', 5),
  ('67420260-1002-4674-8674-000000000015', '67420260-0002-4674-8674-000000000003', 'E', '●', 0),

  -- TIU Analogi Gambar 4 (A = 5)
  ('67420260-1002-4674-8674-000000000016', '67420260-0002-4674-8674-000000000004', 'A', '{poly6}', 5),
  ('67420260-1002-4674-8674-000000000017', '67420260-0002-4674-8674-000000000004', 'B', '{poly5}', 0),
  ('67420260-1002-4674-8674-000000000018', '67420260-0002-4674-8674-000000000004', 'C', '{poly7}', 0),
  ('67420260-1002-4674-8674-000000000019', '67420260-0002-4674-8674-000000000004', 'D', '{poly6-empty}', 0),
  ('67420260-1002-4674-8674-000000000020', '67420260-0002-4674-8674-000000000004', 'E', '{poly4}', 0),

  -- TIU Serial 1 (C = 5)
  ('67420260-1002-4674-8674-000000000021', '67420260-0002-4674-8674-000000000005', 'A', '{half-t} {dot4}', 0),
  ('67420260-1002-4674-8674-000000000022', '67420260-0002-4674-8674-000000000005', 'B', '{half-r} {dot4}', 0),
  ('67420260-1002-4674-8674-000000000023', '67420260-0002-4674-8674-000000000005', 'C', '{half-l} {dot4}', 5),
  ('67420260-1002-4674-8674-000000000024', '67420260-0002-4674-8674-000000000005', 'D', '{half-l} {dot5}', 0),
  ('67420260-1002-4674-8674-000000000025', '67420260-0002-4674-8674-000000000005', 'E', '{half-b} {dot4}', 0),

  -- TIU Serial 2 (B = 5)
  ('67420260-1002-4674-8674-000000000026', '67420260-0002-4674-8674-000000000006', 'A', '{poly7}', 0),
  ('67420260-1002-4674-8674-000000000027', '67420260-0002-4674-8674-000000000006', 'B', '{poly7-empty}', 5),
  ('67420260-1002-4674-8674-000000000028', '67420260-0002-4674-8674-000000000006', 'C', '{poly8-empty}', 0),
  ('67420260-1002-4674-8674-000000000029', '67420260-0002-4674-8674-000000000006', 'D', '{poly6-empty}', 0),
  ('67420260-1002-4674-8674-000000000030', '67420260-0002-4674-8674-000000000006', 'E', '{poly8}', 0),

  -- TIU Serial 3 (D = 5)
  ('67420260-1002-4674-8674-000000000031', '67420260-0002-4674-8674-000000000007', 'A', '{dia-in-sq}', 0),
  ('67420260-1002-4674-8674-000000000032', '67420260-0002-4674-8674-000000000007', 'B', '{sq-in-cir}', 0),
  ('67420260-1002-4674-8674-000000000033', '67420260-0002-4674-8674-000000000007', 'C', '{cir-in-sq}', 0),
  ('67420260-1002-4674-8674-000000000034', '67420260-0002-4674-8674-000000000007', 'D', '{sq-in-dia}', 5),
  ('67420260-1002-4674-8674-000000000035', '67420260-0002-4674-8674-000000000007', 'E', '{tri-in-cir}', 0),

  -- TIU Induktif (B = 5)
  ('67420260-1002-4674-8674-000000000036', '67420260-0002-4674-8674-000000000008', 'A', 'Kesalahan medis di enam rumah sakit tersebut telah hilang 100%.', 0),
  ('67420260-1002-4674-8674-000000000037', '67420260-0002-4674-8674-000000000008', 'B', 'Penerapan rekam medis elektronik cenderung mempercepat layanan obat dan meningkatkan ketepatan pembacaan resep.', 5),
  ('67420260-1002-4674-8674-000000000038', '67420260-0002-4674-8674-000000000008', 'C', 'Tenaga apoteker tidak lagi dibutuhkan setelah ada rekam medis elektronik.', 0),
  ('67420260-1002-4674-8674-000000000039', '67420260-0002-4674-8674-000000000008', 'D', 'Rumah sakit tanpa rekam medis elektronik pasti selalu salah membaca resep.', 0),
  ('67420260-1002-4674-8674-000000000040', '67420260-0002-4674-8674-000000000008', 'E', 'Waktu tunggu di semua rumah sakit Indonesia akan turun tepat 35%.', 0),

  -- TIU Kecukupan Data x^2=25 (C = 5)
  ('67420260-1002-4674-8674-000000000041', '67420260-0002-4674-8674-000000000009', 'A', 'Pernyataan (1) SAJA cukup, tetapi pernyataan (2) SAJA tidak cukup.', 0),
  ('67420260-1002-4674-8674-000000000042', '67420260-0002-4674-8674-000000000009', 'B', 'Pernyataan (2) SAJA cukup, tetapi pernyataan (1) SAJA tidak cukup.', 0),
  ('67420260-1002-4674-8674-000000000043', '67420260-0002-4674-8674-000000000009', 'C', 'DUA pernyataan BERSAMA-SAMA cukup, tetapi SATU pernyataan SAJA tidak cukup.', 5),
  ('67420260-1002-4674-8674-000000000044', '67420260-0002-4674-8674-000000000009', 'D', 'Pernyataan (1) SAJA cukup dan pernyataan (2) SAJA cukup.', 0),
  ('67420260-1002-4674-8674-000000000045', '67420260-0002-4674-8674-000000000009', 'E', 'Pernyataan (1) dan pernyataan (2) tidak cukup untuk menjawab pertanyaan.', 0),

  -- TIU Perbandingan 3 Data (D = 5)
  ('67420260-1002-4674-8674-000000000046', '67420260-0002-4674-8674-000000000010', 'A', 'P > Q > R', 0),
  ('67420260-1002-4674-8674-000000000047', '67420260-0002-4674-8674-000000000010', 'B', 'P = Q > R', 0),
  ('67420260-1002-4674-8674-000000000048', '67420260-0002-4674-8674-000000000010', 'C', 'R > Q > P', 0),
  ('67420260-1002-4674-8674-000000000049', '67420260-0002-4674-8674-000000000010', 'D', 'Q > P = R', 5),
  ('67420260-1002-4674-8674-000000000050', '67420260-0002-4674-8674-000000000010', 'E', 'Q > R > P', 0)
on conflict (id) do nothing;

-- 4. Susun ulang komposisi 110 soal (30 TWK + 35 TIU + 45 TKP) untuk
--    KETIGA Tryout 2026 (Level 1, Level 2, Level 3) agar 100% sesuai kisi-kisi
--    KepmenPANRB No. 674/2026 (termasuk 9 soal Figural bergambar di tiap paket!)

delete from public.exam_questions
where exam_id in (
  '11111111-1111-4111-8111-111111111120',
  '11111111-1111-4111-8111-111111111121',
  '11111111-1111-4111-8111-111111111116'
);

do $$
declare
  pack record;
begin
  for pack in
    select * from (values
      ('11111111-1111-4111-8111-111111111120'::uuid, 'seed_l1'),
      ('11111111-1111-4111-8111-111111111121'::uuid, 'seed_l2'),
      ('11111111-1111-4111-8111-111111111116'::uuid, 'seed_l3')
    ) as t(eid, salt)
  loop
    with
      -- TWK (30 soal): 5 Integritas + 6 Nasionalisme/Bela Negara + 6 Bahasa Indonesia + 13 Empat Konsensus Kebangsaan
      twk_int as (select id, 1 as grp from public.questions where category='TWK' and sub_topic='Integritas' order by md5(id::text || pack.salt) limit 5),
      twk_nas as (select id, 2 as grp from public.questions where category='TWK' and sub_topic='Nasionalisme & Bela Negara' order by md5(id::text || pack.salt) limit 6),
      twk_ind as (select id, 3 as grp from public.questions where category='TWK' and sub_topic='Bahasa Indonesia' order by md5(id::text || pack.salt) limit 6),
      twk_kon as (select id, 4 as grp from public.questions where category='TWK' and sub_topic='Empat Konsensus Kebangsaan' order by md5(id::text || pack.salt) limit 13),

      -- TIU (35 soal): 10 Verbal (4 Silogisme, 3 Analitis, 3 Induktif) + 16 Numerik (4 Berhitung, 4 Deret, 4 Perbandingan, 4 Cerita) + 9 Figural Bergambar (3 Serial, 3 Analogi Gambar, 3 Matriks)
      tiu_sil as (select id, 5 as grp from public.questions where category='TIU' and sub_topic='Silogisme' order by md5(id::text || pack.salt) limit 4),
      tiu_ana as (select id, 6 as grp from public.questions where category='TIU' and sub_topic='Penalaran Analitis' order by md5(id::text || pack.salt) limit 3),
      tiu_ind as (select id, 7 as grp from public.questions where category='TIU' and sub_topic='Penalaran Induktif' order by md5(id::text || pack.salt) limit 3),
      tiu_hit as (select id, 8 as grp from public.questions where category='TIU' and sub_topic='Berhitung' order by md5(id::text || pack.salt) limit 4),
      tiu_der as (select id, 9 as grp from public.questions where category='TIU' and sub_topic='Deret Angka' order by md5(id::text || pack.salt) limit 4),
      tiu_kua as (select id, 10 as grp from public.questions where category='TIU' and sub_topic='Perbandingan Kuantitatif' order by md5(id::text || pack.salt) limit 4),
      tiu_cer as (select id, 11 as grp from public.questions where category='TIU' and sub_topic='Soal Cerita' order by md5(id::text || pack.salt) limit 4),
      tiu_ser as (select id, 12 as grp from public.questions where category='TIU' and sub_topic='Figural: Serial' order by md5(id::text || pack.salt) limit 3),
      tiu_anl as (select id, 13 as grp from public.questions where category='TIU' and sub_topic='Figural: Analogi Gambar' order by md5(id::text || pack.salt) limit 3),
      tiu_mat as (select id, 14 as grp from public.questions where category='TIU' and sub_topic='Figural: Penalaran Matriks' order by md5(id::text || pack.salt) limit 3),

      -- TKP (45 soal): 8 Pelayanan Publik + 7 Jejaring Kerja + 7 Sosial Budaya + 8 Adaptasi TIK + 8 Profesionalisme + 7 Anti-Radikalisme
      tkp_pel as (select id, 15 as grp from public.questions where category='TKP' and sub_topic='Pelayanan Publik' order by md5(id::text || pack.salt) limit 8),
      tkp_jej as (select id, 16 as grp from public.questions where category='TKP' and sub_topic='Jejaring Kerja' order by md5(id::text || pack.salt) limit 7),
      tkp_sos as (select id, 17 as grp from public.questions where category='TKP' and sub_topic='Sosial Budaya' order by md5(id::text || pack.salt) limit 7),
      tkp_tik as (select id, 18 as grp from public.questions where category='TKP' and sub_topic='Adaptasi TIK' order by md5(id::text || pack.salt) limit 8),
      tkp_pro as (select id, 19 as grp from public.questions where category='TKP' and sub_topic='Profesionalisme' order by md5(id::text || pack.salt) limit 8),
      tkp_rad as (select id, 20 as grp from public.questions where category='TKP' and sub_topic='Anti-Radikalisme' order by md5(id::text || pack.salt) limit 7),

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
        select id, row_number() over (order by grp, md5(id::text || pack.salt)) as rn
        from all_selected
      )
    insert into public.exam_questions (exam_id, question_id, order_number)
    select pack.eid, id, rn
    from numbered
    on conflict (exam_id, question_id) do nothing;
  end loop;
end $$;
