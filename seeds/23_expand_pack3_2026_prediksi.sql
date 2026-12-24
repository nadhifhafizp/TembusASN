-- =====================================================================
-- EKSPANSI PAKET 3 (Batch 2026 Prediksi: 9 -> 30 soal)
-- Tambahan +21 soal baru (7 TWK, 7 TIU, 7 TKP) + 105 opsi A-E. Idempoten.
-- =====================================================================

update public.exams
set duration_minutes = 35
where id = '11111111-1111-4111-8111-111111111113';

insert into public.questions (
  id, exam_id, batch_year, category, sub_topic,
  question_text, explanation, order_number
)
values
  -- TWK (7)
  ('44444444-2026-4444-8444-444444440010', '11111111-1111-4111-8111-111111111113', 2026, 'TWK', 'Pilar Negara',
   'Menurut UU No. 20 Tahun 2023, pegawai ASN memiliki tiga fungsi utama, yaitu pelaksana kebijakan publik, pelayan publik, dan...',
   'Tiga fungsi utama ASN dalam UU ASN No. 20 Tahun 2023 adalah pelaksana kebijakan publik, pelayan publik, serta perekat dan pemersatu bangsa.', 10),
  ('44444444-2026-4444-8444-444444440011', '11111111-1111-4111-8111-111111111113', 2026, 'TWK', 'UUD 1945',
   'Kewenangan memeriksa pengelolaan dan tanggung jawab keuangan negara secara bebas dan mandiri berada pada...',
   'Pasal 23E ayat (1) UUD 1945 menetapkan Badan Pemeriksa Keuangan (BPK) sebagai pemeriksa keuangan negara yang bebas dan mandiri.', 11),
  ('44444444-2026-4444-8444-444444440012', '11111111-1111-4111-8111-111111111113', 2026, 'TWK', 'HAM & Demokrasi',
   'Hak untuk hidup, hak tidak disiksa, dan hak tidak diperbudak dalam Pasal 28I ayat (1) UUD 1945 merupakan hak yang...',
   'Hak-hak dalam Pasal 28I ayat (1) adalah hak asasi yang tidak dapat dikurangi dalam keadaan apa pun (non-derogable rights).', 12),
  ('44444444-2026-4444-8444-444444440013', '11111111-1111-4111-8111-111111111113', 2026, 'TWK', 'NKRI & Pemerintahan',
   'Penugasan dari pemerintah pusat kepada daerah otonom atau desa untuk melaksanakan sebagian urusan pemerintahan tertentu disebut...',
   'Tugas Pembantuan adalah penugasan dari pemerintah pusat ke daerah otonom atau desa untuk melaksanakan sebagian urusan pemerintahan.', 13),
  ('44444444-2026-4444-8444-444444440014', '11111111-1111-4111-8111-111111111113', 2026, 'TWK', 'Bhinneka Tunggal Ika',
   'Semboyan Bhinneka Tunggal Ika mengajarkan sikap inklusif dalam masyarakat majemuk, yang berarti...',
   'Sikap inklusif berarti terbuka, menghargai perbedaan, dan tidak memandang kelompok sendiri paling benar.', 14),
  ('44444444-2026-4444-8444-444444440015', '11111111-1111-4111-8111-111111111113', 2026, 'TWK', 'Nasionalisme & Bela Negara',
   'Serangan siber terhadap pusat data layanan publik dan penyebaran disinformasi pemecah belah termasuk kategori ancaman...',
   'Serangan siber dan disinformasi merupakan bentuk ancaman non-militer di era modern yang mengganggu ketahanan nasional.', 15),
  ('44444444-2026-4444-8444-444444440016', '11111111-1111-4111-8111-111111111113', 2026, 'TWK', 'Bahasa Indonesia',
   'Penulisan unsur serapan dan gabungan kata yang benar menurut EYD Edisi V adalah...',
   'Bentuk baku: efektivitas (bukan efektifitas), objek (bukan obyek), dan "di antara" dipisah karena "di" adalah kata depan.', 16),

  -- TIU (7)
  ('44444444-2026-4444-8444-444444440017', '11111111-1111-4111-8111-111111111113', 2026, 'TIU', 'Numerik & Berhitung',
   'Tentukan huruf berikutnya dari deret: B, E, H, K, N, ...',
   'Konversi angka: B(2), E(5), H(8), K(11), N(14) dengan pola +3. Berikutnya huruf ke-17 yaitu Q.', 17),
  ('44444444-2026-4444-8444-444444440018', '11111111-1111-4111-8111-111111111113', 2026, 'TIU', 'Numerik & Berhitung',
   'Berapakah hasil dari (35² - 25²) / 20?',
   '(35 + 25)(35 - 25) / 20 = (60 × 10) / 20 = 600 / 20 = 30.', 18),
  ('44444444-2026-4444-8444-444444440019', '11111111-1111-4111-8111-111111111113', 2026, 'TIU', 'Aritmetika Sosial',
   'Harga sepasang sepatu setelah diskon 25% adalah Rp300.000. Berapakah harga awal sepatu sebelum diskon?',
   '75% × Harga Awal = 300.000 → Harga Awal = 300.000 / 0,75 = Rp400.000.', 19),
  ('44444444-2026-4444-8444-444444440020', '11111111-1111-4111-8111-111111111113', 2026, 'TIU', 'Aritmetika Sosial',
   'Pipa A mengisi bak penuh dalam 4 jam, sedangkan Pipa B dalam 12 jam. Jika keduanya dibuka bersamaan, berapa jam bak penuh?',
   'Rumus kerja bersama: (4 × 12) / (4 + 12) = 48 / 16 = 3 jam.', 20),
  ('44444444-2026-4444-8444-444444440021', '11111111-1111-4111-8111-111111111113', 2026, 'TIU', 'Aljabar & Geometri',
   'Sebuah tangga 17 meter disandarkan ke tembok dengan jarak kaki tangga ke tembok 8 meter. Tinggi tembok yang dicapai ujung tangga adalah...',
   'Tripel Pythagoras 8 - 15 - 17, sehingga tingginya tepat 15 meter.', 21),
  ('44444444-2026-4444-8444-444444440022', '11111111-1111-4111-8111-111111111113', 2026, 'TIU', 'Statistika & Peluang',
   'Dalam sebuah kotak terdapat 3 bola merah dan 5 bola biru. Jika diambil 1 bola secara acak, berapakah peluang terambil bola merah?',
   'Total bola = 3 + 5 = 8. Peluang bola merah = 3/8.', 22),
  ('44444444-2026-4444-8444-444444440023', '11111111-1111-4111-8111-111111111113', 2026, 'TIU', 'Silogisme & Logika',
   'Ingkaran dari pernyataan "Tidak ada peserta yang terlambat datang" adalah...',
   'Negasi dari "Tidak ada A yang B" adalah "Beberapa/Ada A yang B", yaitu "Beberapa peserta terlambat datang".', 23),

  -- TKP (7)
  ('44444444-2026-4444-8444-444444440024', '11111111-1111-4111-8111-111111111113', 2026, 'TKP', 'Pelayanan Publik',
   'Seorang warga menyandang disabilitas fisik kesulitan menjangkau meja formulir yang terlalu tinggi. Tindakan terbaik Anda adalah...',
   'Skor 5 segera mendatangi warga dengan ramah, membantu penyediaan alas tulis nyaman sesuai kebutuhan, dan mengusulkan penyesuaian meja ramah disabilitas.', 24),
  ('44444444-2026-4444-8444-444444440025', '11111111-1111-4111-8111-111111111113', 2026, 'TKP', 'Jejaring Kerja',
   'Unit Anda diminta berkolaborasi dengan dinas lain menggunakan aplikasi kerja bersama yang belum pernah Anda pakai. Sikap Anda adalah...',
   'Skor 5 segera mempelajari aplikasi bersama tersebut dan menyepakati alur koordinasi jelas agar kolaborasi berjalan mulus.', 25),
  ('44444444-2026-4444-8444-444444440026', '11111111-1111-4111-8111-111111111113', 2026, 'TKP', 'Sosial Budaya',
   'Saat menyusun poster kampanye layanan publik untuk wilayah multikultural, langkah paling tepat agar pesan diterima semua lapisan adalah...',
   'Skor 5 memakai bahasa Indonesia sederhana, visual inklusif yang menghargai keberagaman lokal, dan meminta masukan perwakilan warga.', 26),
  ('44444444-2026-4444-8444-444444440027', '11111111-1111-4111-8111-111111111113', 2026, 'TKP', 'TIK',
   'Akun surel dinas Anda baru saja mengaktifkan fitur autentikasi dua langkah (2FA), tetapi beberapa rekan merasa proses login jadi sedikit lebih lama. Sikap Anda adalah...',
   'Skor 5 segera mengaktifkan 2FA untuk keamanan data dan membantu menjelaskan manfaat serta cara pakainya kepada rekan.', 27),
  ('44444444-2026-4444-8444-444444440028', '11111111-1111-4111-8111-111111111113', 2026, 'TKP', 'Profesionalisme',
   'Anda menemukan duplikasi data penerima bantuan sosial pada basis data sebelum jadwal penyaluran. Tindakan Anda adalah...',
   'Skor 5 segera memverifikasi temuan dengan bukti valid dan melaporkannya ke koordinator agar penyaluran tepat sasaran.', 28),
  ('44444444-2026-4444-8444-444444440029', '11111111-1111-4111-8111-111111111113', 2026, 'TKP', 'Anti Radikalisme',
   'Seorang kenalan membagikan tautan penggalangan dana daring yang tidak jelas legalitasnya dan memakai narasi kebencian. Sikap Anda adalah...',
   'Skor 5 menolak menyumbang atau menyebarkan tautan, mengingatkan soal cek legalitas lembaga resmi, dan melaporkannya jika mencurigakan.', 29),
  ('44444444-2026-4444-8444-444444440030', '11111111-1111-4111-8111-111111111113', 2026, 'TKP', 'Pengambilan Keputusan & Manajemen Waktu',
   'Saat listrik kantor padam mendadak dan baterai laptop tinggal 20% sementara laporan penting hampir selesai, langkah pertama Anda adalah...',
   'Skor 5 segera menyimpan dan mencadangkan dokumen ke penyimpanan aman, mengaktifkan mode hemat daya, serta memberi tahu atasan mengenai status pengerjaan.', 30)
on conflict (id) do nothing;

insert into public.options (question_id, label, option_text, score_weight)
values
  ('44444444-2026-4444-8444-444444440010','A','Perekat dan pemersatu bangsa',5),
  ('44444444-2026-4444-8444-444444440010','B','Pengawas partai politik',0),
  ('44444444-2026-4444-8444-444444440010','C','Pembuat undang-undang',0),
  ('44444444-2026-4444-8444-444444440010','D','Penentu kebijakan moneter',0),
  ('44444444-2026-4444-8444-444444440010','E','Pelaksana fungsi yudikatif',0),

  ('44444444-2026-4444-8444-444444440011','A','Bank Indonesia',0),
  ('44444444-2026-4444-8444-444444440011','B','Badan Pemeriksa Keuangan (BPK)',5),
  ('44444444-2026-4444-8444-444444440011','C','Otoritas Jasa Keuangan',0),
  ('44444444-2026-4444-8444-444444440011','D','Kementerian Dalam Negeri',0),
  ('44444444-2026-4444-8444-444444440011','E','Mahkamah Agung',0),

  ('44444444-2026-4444-8444-444444440012','A','Dapat dicabut sewaktu-waktu',0),
  ('44444444-2026-4444-8444-444444440012','B','Tidak dapat dikurangi dalam keadaan apa pun',5),
  ('44444444-2026-4444-8444-444444440012','C','Hanya berlaku di masa damai',0),
  ('44444444-2026-4444-8444-444444440012','D','Dibatasi oleh peraturan daerah',0),
  ('44444444-2026-4444-8444-444444440012','E','Berlaku hanya bagi pegawai negara',0),

  ('44444444-2026-4444-8444-444444440013','A','Desentralisasi',0),
  ('44444444-2026-4444-8444-444444440013','B','Dekonsentrasi',0),
  ('44444444-2026-4444-8444-444444440013','C','Tugas Pembantuan',5),
  ('44444444-2026-4444-8444-444444440013','D','Sentralisasi',0),
  ('44444444-2026-4444-8444-444444440013','E','Otonomi penuh',0),

  ('44444444-2026-4444-8444-444444440014','A','Menyeragamkan seluruh budaya daerah',0),
  ('44444444-2026-4444-8444-444444440014','B','Terbuka dan menghargai perbedaan tanpa merasa paling benar',5),
  ('44444444-2026-4444-8444-444444440014','C','Membatasi pergaulan hanya pada kelompok sendiri',0),
  ('44444444-2026-4444-8444-444444440014','D','Mengutamakan golongan mayoritas di atas aturan',0),
  ('44444444-2026-4444-8444-444444440014','E','Menolak kerja sama lintas wilayah',0),

  ('44444444-2026-4444-8444-444444440015','A','Ancaman militer klasik',0),
  ('44444444-2026-4444-8444-444444440015','B','Ancaman non-militer',5),
  ('44444444-2026-4444-8444-444444440015','C','Pelanggaran batas laut teritorial',0),
  ('44444444-2026-4444-8444-444444440015','D','Agresi bersenjata',0),
  ('44444444-2026-4444-8444-444444440015','E','Invasi udara',0),

  ('44444444-2026-4444-8444-444444440016','A','efektifitas, obyek, diantara',0),
  ('44444444-2026-4444-8444-444444440016','B','efektivitas, objek, di antara',5),
  ('44444444-2026-4444-8444-444444440016','C','efektivitas, obyek, di antara',0),
  ('44444444-2026-4444-8444-444444440016','D','efektifitas, objek, diantara',0),
  ('44444444-2026-4444-8444-444444440016','E','efektivitas, objek, diantara',0),

  ('44444444-2026-4444-8444-444444440017','A','O',0),
  ('44444444-2026-4444-8444-444444440017','B','P',0),
  ('44444444-2026-4444-8444-444444440017','C','Q',5),
  ('44444444-2026-4444-8444-444444440017','D','R',0),
  ('44444444-2026-4444-8444-444444440017','E','S',0),

  ('44444444-2026-4444-8444-444444440018','A','20',0),
  ('44444444-2026-4444-8444-444444440018','B','25',0),
  ('44444444-2026-4444-8444-444444440018','C','30',5),
  ('44444444-2026-4444-8444-444444440018','D','35',0),
  ('44444444-2026-4444-8444-444444440018','E','40',0),

  ('44444444-2026-4444-8444-444444440019','A','Rp360.000',0),
  ('44444444-2026-4444-8444-444444440019','B','Rp375.000',0),
  ('44444444-2026-4444-8444-444444440019','C','Rp400.000',5),
  ('44444444-2026-4444-8444-444444440019','D','Rp420.000',0),
  ('44444444-2026-4444-8444-444444440019','E','Rp450.000',0),

  ('44444444-2026-4444-8444-444444440020','A','2 jam',0),
  ('44444444-2026-4444-8444-444444440020','B','2,5 jam',0),
  ('44444444-2026-4444-8444-444444440020','C','3 jam',5),
  ('44444444-2026-4444-8444-444444440020','D','3,5 jam',0),
  ('44444444-2026-4444-8444-444444440020','E','4 jam',0),

  ('44444444-2026-4444-8444-444444440021','A','12 meter',0),
  ('44444444-2026-4444-8444-444444440021','B','13 meter',0),
  ('44444444-2026-4444-8444-444444440021','C','14 meter',0),
  ('44444444-2026-4444-8444-444444440021','D','15 meter',5),
  ('44444444-2026-4444-8444-444444440021','E','16 meter',0),

  ('44444444-2026-4444-8444-444444440022','A','1/4',0),
  ('44444444-2026-4444-8444-444444440022','B','3/8',5),
  ('44444444-2026-4444-8444-444444440022','C','1/2',0),
  ('44444444-2026-4444-8444-444444440022','D','5/8',0),
  ('44444444-2026-4444-8444-444444440022','E','3/5',0),

  ('44444444-2026-4444-8444-444444440023','A','Semua peserta terlambat datang.',0),
  ('44444444-2026-4444-8444-444444440023','B','Beberapa peserta terlambat datang.',5),
  ('44444444-2026-4444-8444-444444440023','C','Semua peserta datang tepat waktu.',0),
  ('44444444-2026-4444-8444-444444440023','D','Beberapa peserta tidak ikut ujian.',0),
  ('44444444-2026-4444-8444-444444440023','E','Tidak ada peserta yang datang.',0),

  ('44444444-2026-4444-8444-444444440024','A','Memintanya mengisi di rumah lalu kembali besok.',1),
  ('44444444-2026-4444-8444-444444440024','B','Membiarkannya berusaha sendiri di meja tersebut.',2),
  ('44444444-2026-4444-8444-444444440024','C','Menyuruh warga lain di sebelahnya membantu.',3),
  ('44444444-2026-4444-8444-444444440024','D','Membawakan papan alas tulis kepadanya.',4),
  ('44444444-2026-4444-8444-444444440024','E','Segera menghampiri dengan ramah, menyiapkan alas tulis yang nyaman, membantu prosesnya, dan mengusulkan meja ramah disabilitas.',5),

  ('44444444-2026-4444-8444-444444440025','A','Menolak kolaborasi karena tidak kenal aplikasinya.',1),
  ('44444444-2026-4444-8444-444444440025','B','Meminta dinas lain menyesuaikan dengan cara saya saja.',2),
  ('44444444-2026-4444-8444-444444440025','C','Menyerahkan seluruh input aplikasi ke rekan lain.',3),
  ('44444444-2026-4444-8444-444444440025','D','Mempelajari fitur dasarnya secukupnya.',4),
  ('44444444-2026-4444-8444-444444440025','E','Segera mempelajari aplikasi tersebut hingga lancar dan menyepakati alur kerja bersama agar kolaborasi efektif.',5),

  ('44444444-2026-4444-8444-444444440026','A','Hanya memakai bahasa daerah mayoritas saja.',1),
  ('44444444-2026-4444-8444-444444440026','B','Memakai istilah hukum yang rumit agar tampak resmi.',2),
  ('44444444-2026-4444-8444-444444440026','C','Menyalin poster lama tanpa penyesuaian.',3),
  ('44444444-2026-4444-8444-444444440026','D','Memakai bahasa Indonesia sederhana.',4),
  ('44444444-2026-4444-8444-444444440026','E','Memakai bahasa Indonesia jelas, visual inklusif yang menghargai keberagaman setempat, serta meminta masukan perwakilan warga.',5),

  ('44444444-2026-4444-8444-444444440027','A','Mencari cara mematikan fitur 2FA.',1),
  ('44444444-2026-4444-8444-444444440027','B','Ikut mengeluh dan menunda aktivasi.',2),
  ('44444444-2026-4444-8444-444444440027','C','Mengaktifkannya diam-diam tanpa peduli rekan.',3),
  ('44444444-2026-4444-8444-444444440027','D','Mengaktifkan 2FA sesuai tenggat waktu.',4),
  ('44444444-2026-4444-8444-444444440027','E','Segera mengaktifkan 2FA demi keamanan data instansi dan membantu memandu rekan yang masih bingung.',5),

  ('44444444-2026-4444-8444-444444440028','A','Membiarkannya agar penyaluran cepat selesai.',1),
  ('44444444-2026-4444-8444-444444440028','B','Menghapus data acak tanpa verifikasi.',2),
  ('44444444-2026-4444-8444-444444440028','C','Membicarakannya ke luar kantor.',3),
  ('44444444-2026-4444-8444-444444440028','D','Mencatat nama ganda untuk diperiksa nanti.',4),
  ('44444444-2026-4444-8444-444444440028','E','Segera memverifikasi data ganda dengan bukti sah dan melaporkannya ke koordinator sebelum penyaluran agar tepat sasaran.',5),

  ('44444444-2026-4444-8444-444444440029','A','Ikut menyebarkan karena tampak mendesak.',1),
  ('44444444-2026-4444-8444-444444440029','B','Langsung menyumbang tanpa memeriksa legalitas.',2),
  ('44444444-2026-4444-8444-444444440029','C','Mengabaikannya tanpa berkomentar.',3),
  ('44444444-2026-4444-8444-444444440029','D','Menolak menyebarkan tautan tersebut.',4),
  ('44444444-2026-4444-8444-444444440029','E','Menolak menyebarkan, mengingatkan untuk hanya berdonasi melalui lembaga resmi terverifikasi, dan melaporkan bila terindikasi pelanggaran.',5),

  ('44444444-2026-4444-8444-444444440030','A','Tetap mengetik tanpa menyimpan hingga laptop mati.',1),
  ('44444444-2026-4444-8444-444444440030','B','Langsung pulang tanpa memberi kabar.',2),
  ('44444444-2026-4444-8444-444444440030','C','Menutup laptop dan menunggu listrik menyala saja.',3),
  ('44444444-2026-4444-8444-444444440030','D','Menyimpan file lalu menunggu listrik menyala.',4),
  ('44444444-2026-4444-8444-444444440030','E','Segera menyimpan serta mencadangkan dokumen, mengaktifkan hemat daya, dan mengabari atasan mengenai progres serta rencana penyelesaian.',5)
on conflict (question_id, label) do nothing;
