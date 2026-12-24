-- =====================================================================
-- Paket Tryout Tambahan: Modifikasi (Batch 2025) & Prediksi (Batch 2026)
-- Jalankan di Supabase Dashboard -> SQL Editor setelah seed.sql.
-- Bersifat idempoten (on conflict do nothing).
-- =====================================================================

-- 1. Dua Paket Tryout Baru
insert into public.exams (
  id, title, description, batch_year, duration_minutes,
  passing_grade_twk, passing_grade_tiu, passing_grade_tkp, is_published
)
values
  (
    '11111111-1111-4111-8111-111111111112',
    'Modifikasi Soal & Penalaran SKD — Paket 2',
    'Kumpulan soal modifikasi bertipe studi kasus dan penalaran (HOTS) berdasarkan pola ujian tahun-tahun sebelumnya.',
    2025, 30, 65, 80, 166, true
  ),
  (
    '11111111-1111-4111-8111-111111111113',
    'Prediksi SKD CPNS 2026 — Paket 3',
    'Latihan prediksi SKD dengan penekanan pada nilai dasar ASN, literasi digital, keamanan data, dan pelayanan publik modern.',
    2026, 30, 65, 80, 166, true
  )
on conflict (id) do nothing;

-- 2. Soal Paket 2 (Batch 2025 — Modifikasi & Penalaran)
insert into public.questions (
  id, exam_id, batch_year, category, sub_topic,
  question_text, explanation, order_number
)
values
  ('33333333-3333-4333-8333-333333333301', '11111111-1111-4111-8111-111111111112', 2025, 'TWK', 'Pilar Negara',
   'Seorang pejabat daerah menolak menerima parsel hari raya dari vendor proyek meski vendor tersebut tidak meminta imbalan apa pun saat itu. Sikap tersebut paling kuat mencerminkan nilai...',
   'Menolak gratifikasi dalam kondisi apa pun meski tanpa permintaan langsung adalah wujud utama integritas dan kepatuhan hukum ASN.', 1),
  ('33333333-3333-4333-8333-333333333302', '11111111-1111-4111-8111-111111111112', 2025, 'TWK', 'UUD 1945',
   'Jika sebuah Peraturan Menteri dinilai bertentangan dengan Undang-Undang di atasnya, jalur pengujian yang tepat diajukan kepada...',
   'Mahkamah Agung berwenang menguji peraturan perundang-undangan di bawah Undang-Undang terhadap Undang-Undang (Pasal 24A UUD 1945).', 2),
  ('33333333-3333-4333-8333-333333333303', '11111111-1111-4111-8111-111111111112', 2025, 'TWK', 'Bhinneka Tunggal Ika',
   'Suatu tim kerja yang terdiri atas pegawai dari latar belakang suku berbeda sepakat menggunakan Bahasa Indonesia dalam seluruh rapat resmi agar tidak ada anggota yang merasa terasing. Hal ini menunjukkan fungsi Bahasa Indonesia sebagai...',
   'Bahasa Indonesia berfungsi sebagai bahasa pemersatu dan alat komunikasi resmi yang inklusif dalam keberagaman bangsa.', 3),
  ('33333333-3333-4333-8333-333333333304', '11111111-1111-4111-8111-111111111112', 2025, 'TIU', 'Silogisme & Logika',
   'Jika hari hujan maka jalanan basah. Jika jalanan basah maka kendaraan harus melaju pelan. Hari ini kendaraan tidak melaju pelan. Kesimpulan yang sah adalah...',
   'Dengan silogisme hipotetik: Hujan → Pelan. Karena tidak pelan (Modus Tollens), maka hari ini tidak hujan.', 4),
  ('33333333-3333-4333-8333-333333333305', '11111111-1111-4111-8111-111111111112', 2025, 'TIU', 'Numerik & Berhitung',
   'Perhatikan pola deret lompat dua berikut: 5, 10, 7, 13, 9, 16, ... Angka berikutnya adalah...',
   'Posisi ganjil: 5, 7, 9 (+2) → 11. Posisi genap: 10, 13, 16 (+3). Jadi suku ke-7 adalah 11.', 5),
  ('33333333-3333-4333-8333-333333333306', '11111111-1111-4111-8111-111111111112', 2025, 'TIU', 'Aritmetika Sosial',
   'Seorang pedagang membeli barang seharga Rp200.000 lalu menjualnya seharga Rp240.000. Persentase keuntungan yang diperoleh adalah...',
   'Untung = 240.000 - 200.000 = 40.000. Persentase = (40.000 / 200.000) × 100% = 20%.', 6),
  ('33333333-3333-4333-8333-333333333307', '11111111-1111-4111-8111-111111111112', 2025, 'TKP', 'Pelayanan Publik',
   'Seorang kerabat dekat meminta Anda mendahulukan pengurusan izin usahanya karena ia sedang terburu-buru. Sementara itu banyak warga lain sudah mengantre sejak pagi. Sikap Anda adalah...',
   'Skor 5 menjaga integritas dan asas keadilan pelayanan publik dengan menolak perlakuan istimewa secara sopan dan meminta kerabat mengikuti antrean.', 7),
  ('33333333-3333-4333-8333-333333333308', '11111111-1111-4111-8111-111111111112', 2025, 'TKP', 'Profesionalisme & Jejaring Kerja',
   'Anda menemukan kekeliruan angka pada laporan yang sudah hampir dikirim oleh rekan satu tim. Jika dibiarkan, keputusan pimpinan bisa keliru. Tindakan Anda adalah...',
   'Menyampaikan temuan secara sopan dan faktual kepada rekan serta membantu memperbaikinya sebelum laporan dikirim adalah skor 5.', 8),
  ('33333333-3333-4333-8333-333333333309', '11111111-1111-4111-8111-111111111112', 2025, 'TKP', 'Anti Radikalisme',
   'Anda menerima tautan berita sensasional yang menjelekkan kelompok masyarakat tertentu dan memicu perpecahan. Rekan Anda mengajak membagikannya di media sosial. Sikap Anda adalah...',
   'Skor 5 menolak menyebarkan informasi belum terverifikasi, mengingatkan rekan secara bijak untuk memeriksa fakta, dan mendorong konten yang menyejukkan.', 9),

  -- 3. Soal Paket 3 (Batch 2026 — Prediksi SKD)
  ('44444444-4444-4444-8444-444444444401', '11111111-1111-4111-8111-111111111113', 2026, 'TWK', 'Nasionalisme & Bela Negara',
   'Upaya instansi pemerintah menjaga kerahasiaan data pribadi warga negara dari kebocoran siber merupakan bentuk implementasi bela negara modern karena...',
   'Melindungi data dan kedaulatan digital warga merupakan wujud tanggung jawab negara serta kesadaran berbangsa dan bernegara di era modern.', 1),
  ('44444444-4444-4444-8444-444444444402', '11111111-1111-4111-8111-111111111113', 2026, 'TWK', 'Pilar Negara',
   'Program pemerataan jaringan internet ke wilayah 3T (Terdepan, Terluar, Tertinggal) agar seluruh siswa memperoleh akses belajar setara sejalan dengan sila ke...',
   'Pemerataan akses dan fasilitas pembangunan bagi seluruh rakyat merupakan pengamalan sila ke-5 (Keadilan Sosial bagi Seluruh Rakyat Indonesia).', 2),
  ('44444444-4444-4444-8444-444444444403', '11111111-1111-4111-8111-111111111113', 2026, 'TWK', 'Bahasa Indonesia',
   'Penulisan huruf kapital yang paling tepat menurut EYD V terdapat pada kalimat...',
   'Nama jabatan yang diikuti nama orang/wilayah ditulis kapital (Gubernur Jawa Barat), sedangkan kata "gubernur" tanpa nama orang/wilayah ditulis kecil.', 3),
  ('44444444-4444-4444-8444-444444444404', '11111111-1111-4111-8111-111111111113', 2026, 'TIU', 'Numerik & Berhitung',
   'Sebuah berkas berukuran 1.200 MB diunduh dengan kecepatan konstan 20 MB/detik. Berapa menit waktu yang dibutuhkan hingga selesai?',
   'Waktu = 1.200 / 20 = 60 detik = 1 menit.', 4),
  ('44444444-4444-4444-8444-444444444405', '11111111-1111-4111-8111-111111111113', 2026, 'TIU', 'Penalaran Analitis',
   'Empat rapat (P, Q, R, S) dijadwalkan pukul 09.00, 10.00, 11.00, dan 13.00. R rapat terakhir. Q dilaksanakan tepat sebelum P. S dijadwalkan pukul 09.00. Pukul berapa rapat P berlangsung?',
   'S pukul 09.00, R pukul 13.00. Tersisa 10.00 dan 11.00. Karena Q tepat sebelum P, maka Q = 10.00 dan P = 11.00.', 5),
  ('44444444-4444-4444-8444-444444444406', '11111111-1111-4111-8111-111111111113', 2026, 'TIU', 'Analogi & Verbal',
   'ARIP : BIJAKSANA = ... : ...',
   'Arip bersinonim dengan bijaksana (makna setara/mirip). Pasangan bersinonim yang tepat adalah Cermat : Teliti.', 6),
  ('44444444-4444-4444-8444-444444444407', '11111111-1111-4111-8111-111111111113', 2026, 'TKP', 'Profesionalisme & Jejaring Kerja',
   'Anda ingin memanfaatkan alat bantu berbasis AI untuk mempercepat penyusunan draf ringkasan laporan internal yang berisi data sensitif masyarakat. Langkah yang paling tepat adalah...',
   'Skor 5 menunjukkan literasi digital & keamanan data: tidak mengunggah data sensitif ke layanan publik, memverifikasi ulang hasil, dan mengikuti kebijakan keamanan instansi.', 7),
  ('44444444-4444-4444-8444-444444444408', '11111111-1111-4111-8111-111111111113', 2026, 'TKP', 'Pelayanan Publik',
   'Warga mengeluhkan alur layanan daring instansi Anda yang membingungkan di media sosial resmi. Sebagai admin layanan, respons Anda adalah...',
   'Skor 5 merespons cepat dengan empati, memberikan panduan solusi jelas, serta meneruskan masukan untuk perbaikan sistem layanan.', 8),
  ('44444444-4444-4444-8444-444444444409', '11111111-1111-4111-8111-111111111113', 2026, 'TKP', 'Pengambilan Keputusan & Manajemen Waktu',
   'Menjelang akhir bulan, muncul kebijakan baru yang mengharuskan perubahan format seluruh dokumen laporan yang sudah 80% selesai. Sikap Anda adalah...',
   'Skor 5 tetap tenang dan adaptif: mengevaluasi bagian yang perlu disesuaikan, berkoordinasi dengan tim agar tenggat tetap tercapai, dan memastikan kepatuhan pada format baru.', 9)
on conflict (id) do nothing;

-- 4. Opsi A-E Paket 2 & Paket 3
insert into public.options (question_id, label, option_text, score_weight)
values
  -- Paket 2 TWK
  ('33333333-3333-4333-8333-333333333301', 'A', 'Integritas', 5),
  ('33333333-3333-4333-8333-333333333301', 'B', 'Keterbukaan informasi', 0),
  ('33333333-3333-4333-8333-333333333301', 'C', 'Diplomasi', 0),
  ('33333333-3333-4333-8333-333333333301', 'D', 'Kompetensi teknis', 0),
  ('33333333-3333-4333-8333-333333333301', 'E', 'Adaptabilitas', 0),

  ('33333333-3333-4333-8333-333333333302', 'A', 'Mahkamah Konstitusi', 0),
  ('33333333-3333-4333-8333-333333333302', 'B', 'Mahkamah Agung', 5),
  ('33333333-3333-4333-8333-333333333302', 'C', 'Komisi Yudisial', 0),
  ('33333333-3333-4333-8333-333333333302', 'D', 'Badan Pemeriksa Keuangan', 0),
  ('33333333-3333-4333-8333-333333333302', 'E', 'Dewan Perwakilan Daerah', 0),

  ('33333333-3333-4333-8333-333333333303', 'A', 'Alat pemersatu bangsa', 5),
  ('33333333-3333-4333-8333-333333333303', 'B', 'Pengganti seluruh bahasa daerah', 0),
  ('33333333-3333-4333-8333-333333333303', 'C', 'Bahasa pergaulan internasional', 0),
  ('33333333-3333-4333-8333-333333333303', 'D', 'Simbol keunggulan budaya tertentu', 0),
  ('33333333-3333-4333-8333-333333333303', 'E', 'Syarat tunggal kewarganegaraan', 0),

  -- Paket 2 TIU
  ('33333333-3333-4333-8333-333333333304', 'A', 'Hari ini hujan.', 0),
  ('33333333-3333-4333-8333-333333333304', 'B', 'Hari ini tidak hujan.', 5),
  ('33333333-3333-4333-8333-333333333304', 'C', 'Jalanan pasti licin.', 0),
  ('33333333-3333-4333-8333-333333333304', 'D', 'Kendaraan mengalami mogok.', 0),
  ('33333333-3333-4333-8333-333333333304', 'E', 'Tidak dapat disimpulkan.', 0),

  ('33333333-3333-4333-8333-333333333305', 'A', '10', 0),
  ('33333333-3333-4333-8333-333333333305', 'B', '11', 5),
  ('33333333-3333-4333-8333-333333333305', 'C', '12', 0),
  ('33333333-3333-4333-8333-333333333305', 'D', '18', 0),
  ('33333333-3333-4333-8333-333333333305', 'E', '19', 0),

  ('33333333-3333-4333-8333-333333333306', 'A', '15%', 0),
  ('33333333-3333-4333-8333-333333333306', 'B', '18%', 0),
  ('33333333-3333-4333-8333-333333333306', 'C', '20%', 5),
  ('33333333-3333-4333-8333-333333333306', 'D', '24%', 0),
  ('33333333-3333-4333-8333-333333333306', 'E', '25%', 0),

  -- Paket 2 TKP
  ('33333333-3333-4333-8333-333333333307', 'A', 'Langsung mendahulukan berkas kerabat diam-diam.', 1),
  ('33333333-3333-4333-8333-333333333307', 'B', 'Meminta rekan lain mendahulukannya agar bukan saya yang terlihat.', 2),
  ('33333333-3333-4333-8333-333333333307', 'C', 'Menjelaskan dengan agak kesal bahwa semua harus antre.', 3),
  ('33333333-3333-4333-8333-333333333307', 'D', 'Menolak dengan sopan dan memintanya mengambil nomor antrean.', 4),
  ('33333333-3333-4333-8333-333333333307', 'E', 'Menolak perlakuan istimewa secara ramah, menjelaskan asas keadilan bagi seluruh warga, lalu mengarahkannya mengikuti antrean sesuai prosedur.', 5),

  ('33333333-3333-4333-8333-333333333308', 'A', 'Membiarkan saja karena itu tanggung jawab rekan tersebut.', 1),
  ('33333333-3333-4333-8333-333333333308', 'B', 'Mengubah angkanya diam-diam tanpa memberi tahu siapa pun.', 2),
  ('33333333-3333-4333-8333-333333333308', 'C', 'Menyampaikan kesalahan rekan langsung di depan pimpinan.', 3),
  ('33333333-3333-4333-8333-333333333308', 'D', 'Memberi tahu rekan tersebut agar ia sendiri yang memperbaiki.', 4),
  ('33333333-3333-4333-8333-333333333308', 'E', 'Menyampaikan temuan secara sopan beserta buktinya, lalu membantu memperbaikinya bersama sebelum laporan dikirim.', 5),

  ('33333333-3333-4333-8333-333333333309', 'A', 'Ikut membagikan karena beritanya sedang ramai.', 1),
  ('33333333-3333-4333-8333-333333333309', 'B', 'Membaca dan menyimpannya sendiri tanpa komentar.', 2),
  ('33333333-3333-4333-8333-333333333309', 'C', 'Menolak membagikan tanpa menjelaskan alasannya.', 3),
  ('33333333-3333-4333-8333-333333333309', 'D', 'Mengingatkan rekan untuk memeriksa kebenaran berita terlebih dahulu.', 4),
  ('33333333-3333-4333-8333-333333333309', 'E', 'Menolak menyebarkan konten provokatif, mengajak cek fakta dari sumber resmi, serta mengedepankan narasi yang menjaga persatuan.', 5),

  -- Paket 3 TWK
  ('44444444-4444-4444-8444-444444444401', 'A', 'Melindungi kedaulatan digital dan kepercayaan warga', 5),
  ('44444444-4444-4444-8444-444444444401', 'B', 'Mengurangi anggaran perangkat keras', 0),
  ('44444444-4444-4444-8444-444444444401', 'C', 'Mempercepat promosi pegawai internal', 0),
  ('44444444-4444-4444-8444-444444444401', 'D', 'Membatasi akses internet bagi masyarakat', 0),
  ('44444444-4444-4444-8444-444444444401', 'E', 'Menggantikan sistem layanan tatap muka', 0),

  ('44444444-4444-4444-8444-444444444402', 'A', 'Sila ke-1', 0),
  ('44444444-4444-4444-8444-444444444402', 'B', 'Sila ke-2', 0),
  ('44444444-4444-4444-8444-444444444402', 'C', 'Sila ke-3', 0),
  ('44444444-4444-4444-8444-444444444402', 'D', 'Sila ke-4', 0),
  ('44444444-4444-4444-8444-444444444402', 'E', 'Sila ke-5', 5),

  ('44444444-4444-4444-8444-444444444403', 'A', 'Rapat dipimpin oleh gubernur Jawa Barat di Bandung.', 0),
  ('44444444-4444-4444-8444-444444444403', 'B', 'Rapat dipimpin oleh Gubernur Jawa Barat di Bandung.', 5),
  ('44444444-4444-4444-8444-444444444403', 'C', 'Rapat dipimpin oleh Gubernur jawa barat di bandung.', 0),
  ('44444444-4444-4444-8444-444444444403', 'D', 'Seorang Gubernur sedang melakukan kunjungan kerja.', 0),
  ('44444444-4444-4444-8444-444444444403', 'E', 'Ia menyeberangi sungai bengawan solo kemarin.', 0),

  -- Paket 3 TIU
  ('44444444-4444-4444-8444-444444444404', 'A', '0,5 menit', 0),
  ('44444444-4444-4444-8444-444444444404', 'B', '1 menit', 5),
  ('44444444-4444-4444-8444-444444444404', 'C', '1,5 menit', 0),
  ('44444444-4444-4444-8444-444444444404', 'D', '2 menit', 0),
  ('44444444-4444-4444-8444-444444444404', 'E', '3 menit', 0),

  ('44444444-4444-4444-8444-444444444405', 'A', '09.00', 0),
  ('44444444-4444-4444-8444-444444444405', 'B', '10.00', 0),
  ('44444444-4444-4444-8444-444444444405', 'C', '11.00', 5),
  ('44444444-4444-4444-8444-444444444405', 'D', '13.00', 0),
  ('44444444-4444-4444-8444-444444444405', 'E', 'Tidak dapat ditentukan', 0),

  ('44444444-4444-4444-8444-444444444406', 'A', 'Cermat : Teliti', 5),
  ('44444444-4444-4444-8444-444444444406', 'B', 'Gelap : Terang', 0),
  ('44444444-4444-4444-8444-444444444406', 'C', 'Panas : Dingin', 0),
  ('44444444-4444-4444-8444-444444444406', 'D', 'Roda : Mobil', 0),
  ('44444444-4444-4444-8444-444444444406', 'E', 'Air : Haus', 0),

  -- Paket 3 TKP
  ('44444444-4444-4444-8444-444444444407', 'A', 'Langsung mengunggah seluruh data sensitif agar cepat selesai.', 1),
  ('44444444-4444-4444-8444-444444444407', 'B', 'Menolak menggunakan teknologi digital apa pun.', 2),
  ('44444444-4444-4444-8444-444444444407', 'C', 'Menyalin hasil AI langsung ke laporan akhir tanpa memeriksa ulang.', 3),
  ('44444444-4444-4444-8444-444444444407', 'D', 'Menghapus sebagian data sensitif lalu mengecek kembali hasil ringkasan.', 4),
  ('44444444-4444-4444-8444-444444444407', 'E', 'Mematuhi kebijakan keamanan data dengan tidak mengunggah data sensitif, memanfaatkan alat yang disetujui, serta memverifikasi penuh akurasi hasilnya.', 5),

  ('44444444-4444-4444-8444-444444444408', 'A', 'Menghapus komentar keluhan agar citra instansi tetap baik.', 1),
  ('44444444-4444-4444-8444-444444444408', 'B', 'Membalas bahwa warga seharusnya membaca panduan dengan teliti.', 2),
  ('44444444-4444-4444-8444-444444444408', 'C', 'Mengabaikan komentar tersebut karena bukan kanal pengaduan resmi.', 3),
  ('44444444-4444-4444-8444-444444444408', 'D', 'Membalas sopan dengan langkah panduan layanan.', 4),
  ('44444444-4444-4444-8444-444444444408', 'E', 'Merespons cepat dengan empati, memberikan panduan jelas langkah demi langkah, dan meneruskan masukan untuk perbaikan alur layanan.', 5),

  ('44444444-4444-4444-8444-444444444409', 'A', 'Tetap mengirim format lama karena sudah telanjur dikerjakan.', 1),
  ('44444444-4444-4444-8444-444444444409', 'B', 'Mengeluh ke rekan kerja sehingga menunda penyesuaian.', 2),
  ('44444444-4444-4444-8444-444444444409', 'C', 'Meminta perpanjangan waktu sebelum mulai menyesuaikan.', 3),
  ('44444444-4444-4444-8444-444444444409', 'D', 'Langsung menyesuaikan sendiri semua dokumen semampunya.', 4),
  ('44444444-4444-4444-8444-444444444409', 'E', 'Tetap tenang, memetakan bagian yang berubah, berkoordinasi dengan tim untuk membagi penyesuaian, dan menyelesaikan sesuai format baru tepat waktu.', 5)
on conflict (question_id, label) do nothing;
