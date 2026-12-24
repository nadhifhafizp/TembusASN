-- =====================================================================
-- PAKET 7: Arsip Pola Soal SKD 2023 (30 Soal: 10 TWK, 10 TIU, 10 TKP)
-- Mengacu pada pola soal SKD CPNS 2023. Jalankan di Supabase SQL Editor.
-- Bersifat idempoten (on conflict do nothing).
-- =====================================================================

insert into public.exams (
  id, title, description, batch_year, duration_minutes,
  passing_grade_twk, passing_grade_tiu, passing_grade_tkp, is_published
)
values (
  '11111111-1111-4111-8111-111111111117',
  'Arsip Pola Soal SKD 2023 (Paket 7)',
  'Latihan 30 soal pola SKD 2023 (10 TWK, 10 TIU, 10 TKP) dengan fokus penalaran pilar negara, hitung cepat, dan studi kasus TKP.',
  2023, 35, 65, 80, 166, true
)
on conflict (id) do nothing;

insert into public.questions (
  id, exam_id, batch_year, category, sub_topic,
  question_text, explanation, order_number
)
values
  -- TWK (10)
  ('99999999-2023-4999-8999-999999990001', '11111111-1111-4111-8111-111111111117', 2023, 'TWK', 'Pilar Negara',
   'Seorang dokter puskesmas tetap melayani pasien dari keluarga tidak mampu dengan ramah dan setara tanpa membeda-bedakan kelas sosial. Perilaku tersebut mencerminkan pengamalan sila ke...',
   'Memperlakukan setiap manusia secara setara sesuai harkat dan martabatnya tanpa diskriminasi merupakan pengamalan sila ke-2.', 1),
  ('99999999-2023-4999-8999-999999990002', '11111111-1111-4111-8111-111111111117', 2023, 'TWK', 'Pilar Negara',
   'Warga desa saling menghormati kebebasan tetangga yang sedang melaksanakan ibadah hari raya dengan menjaga ketenangan lingkungan. Sikap tersebut sesuai sila ke...',
   'Menjaga kerukunan hidup dan menghormati kebebasan beribadah antarpemeluk agama merupakan inti sila ke-1.', 2),
  ('99999999-2023-4999-8999-999999990003', '11111111-1111-4111-8111-111111111117', 2023, 'TWK', 'UUD 1945',
   'Kewenangan Presiden memberikan amnesti dan abolisi menurut Pasal 14 ayat (2) UUD 1945 dilaksanakan dengan memperhatikan pertimbangan...',
   'Pasal 14 ayat (2) UUD 1945 menetapkan bahwa Presiden memberi amnesti dan abolisi dengan memperhatikan pertimbangan DPR (sedangkan grasi & rehabilitasi dengan pertimbangan MA).', 3),
  ('99999999-2023-4999-8999-999999990004', '11111111-1111-4111-8111-111111111117', 2023, 'TWK', 'UUD 1945',
   'Menurut Pasal 1 ayat (3) UUD NRI Tahun 1945, Negara Indonesia adalah negara hukum. Makna utamanya adalah...',
   'Sebagai negara hukum (rechtsstaat), seluruh penyelenggaraan pemerintahan dan tindakan warga wajib berlandaskan hukum, bukan kekuasaan semata.', 4),
  ('99999999-2023-4999-8999-999999990005', '11111111-1111-4111-8111-111111111117', 2023, 'TWK', 'NKRI & Wawasan Nusantara',
   'Deklarasi Djuanda tanggal 13 Desember 1957 menegaskan prinsip penting bagi kedaulatan Indonesia, yaitu...',
   'Deklarasi Djuanda menyatakan bahwa laut di antara dan sekitar pulau-pulau Indonesia adalah bagian sah wilayah NKRI (konsep negara kepulauan).', 5),
  ('99999999-2023-4999-8999-999999990006', '11111111-1111-4111-8111-111111111117', 2023, 'TWK', 'NKRI & Wawasan Nusantara',
   'Batas Zona Ekonomi Eksklusif (ZEE) Indonesia yang memberi hak berdaulat atas pengelolaan sumber daya alam laut adalah sejauh...',
   'Berdasarkan UNCLOS 1982, ZEE ditetapkan sejauh 200 mil laut dari garis pangkal (laut teritorial 12 mil, zona tambahan 24 mil).', 6),
  ('99999999-2023-4999-8999-999999990007', '11111111-1111-4111-8111-111111111117', 2023, 'TWK', 'HAM & Demokrasi',
   'Asas pemilihan umum di Indonesia sebagaimana diamanatkan Pasal 22E ayat (1) UUD 1945 adalah...',
   'Pasal 22E ayat (1) menetapkan asas pemilu yaitu Langsung, Umum, Bebas, Rahasia, Jujur, dan Adil (LUBER JURDIL).', 7),
  ('99999999-2023-4999-8999-999999990008', '11111111-1111-4111-8111-111111111117', 2023, 'TWK', 'Nasionalisme & Bela Negara',
   'Penggunaan produk buatan UMKM dalam negeri untuk pengadaan suvenir kegiatan kantor merupakan wujud bela negara pada nilai...',
   'Bangga dan memilih produk dalam negeri serta memajukan perekonomian bangsa termasuk nilai Cinta Tanah Air.', 8),
  ('99999999-2023-4999-8999-999999990009', '11111111-1111-4111-8111-111111111117', 2023, 'TWK', 'Bahasa Indonesia',
   'Manakah penulisan kata serapan dan baku yang seluruhnya BENAR menurut KBBI?',
   'Bentuk baku KBBI adalah atlet (bukan atlit), karier (bukan karir), metode (bukan metoda), dan trotoar (bukan trotoir).', 9),
  ('99999999-2023-4999-8999-999999990010', '11111111-1111-4111-8111-111111111117', 2023, 'TWK', 'Bahasa Indonesia',
   'Kalimat berikut yang tidak mengandung pemborosan kata (pleonasme) adalah...',
   'Opsi B ringkas tanpa kata bermakna ganda seperti "agar supaya", "mundur ke belakang", "para hadirin sekalian", atau "saling tolong-menolong".', 10),

  -- TIU (10)
  ('99999999-2023-4999-8999-999999990011', '11111111-1111-4111-8111-111111111117', 2023, 'TIU', 'Analogi & Verbal',
   'KILOMETER : JARAK = ... : ...',
   'Kilometer adalah satuan untuk mengukur jarak. Pasangan sejajar yang tepat adalah Kilogram : Massa.', 11),
  ('99999999-2023-4999-8999-999999990012', '11111111-1111-4111-8111-111111111117', 2023, 'TIU', 'Silogisme & Logika',
   'Semua buku di rak A adalah buku sejarah. Sebagian buku di rak A bersampul keras. Kesimpulan yang sah adalah...',
   'Karena semua buku di rak A adalah buku sejarah, maka sebagian buku di rak A yang bersampul keras pasti merupakan buku sejarah.', 12),
  ('99999999-2023-4999-8999-999999990013', '11111111-1111-4111-8111-111111111117', 2023, 'TIU', 'Numerik & Berhitung',
   'Tentukan angka berikutnya pada deret: 80, 74, 68, 62, 56, ...',
   'Selisih konstan -6 di setiap suku: 56 - 6 = 50.', 13),
  ('99999999-2023-4999-8999-999999990014', '11111111-1111-4111-8111-111111111117', 2023, 'TIU', 'Numerik & Berhitung',
   'Tentukan dua angka berikutnya pada deret: 2, 4, 8, 16, 32, ...',
   'Rasio tetap ×2: 32 × 2 = 64, lalu 64 × 2 = 128.', 14),
  ('99999999-2023-4999-8999-999999990015', '11111111-1111-4111-8111-111111111117', 2023, 'TIU', 'Numerik & Berhitung',
   'Berapakah hasil dari 62,5% × 72?',
   'Pecahan istimewa 62,5% = 5/8. Maka 5/8 × 72 = 5 × 9 = 45.', 15),
  ('99999999-2023-4999-8999-999999990016', '11111111-1111-4111-8111-111111111117', 2023, 'TIU', 'Aljabar & Geometri',
   'Perbandingan umur Ayah dan Anak sekarang 4 : 1. Jika selisih umur mereka 30 tahun, berapakah umur Anak 5 tahun yang akan datang?',
   'Selisih rasio 4 - 1 = 3 bagian = 30 tahun → 1 bagian = 10 tahun (umur Anak sekarang). Lima tahun lagi: 10 + 5 = 15 tahun.', 16),
  ('99999999-2023-4999-8999-999999990017', '11111111-1111-4111-8111-111111111117', 2023, 'TIU', 'Aljabar & Geometri',
   'Sebuah segitiga siku-siku memiliki sisi miring 10 cm dan salah satu sisi tegak 6 cm. Berapakah luas segitiga tersebut?',
   'Tripel Pythagoras 6-8-10, sehingga sisi tegak lain = 8 cm. Luas = 1/2 × 6 × 8 = 24 cm².', 17),
  ('99999999-2023-4999-8999-999999990018', '11111111-1111-4111-8111-111111111117', 2023, 'TIU', 'Aritmetika Sosial',
   'Jika 6 mesin dapat mencetak 300 lembar brosur dalam 10 menit, berapa lembar yang dapat dicetak 9 mesin dalam 10 menit?',
   'Perbandingan senilai (waktu sama): (9/6) × 300 = 1,5 × 300 = 450 lembar.', 18),
  ('99999999-2023-4999-8999-999999990019', '11111111-1111-4111-8111-111111111117', 2023, 'TIU', 'Statistika & Peluang',
   'Rata-rata tinggi 5 orang adalah 164 cm. Jika 1 orang dengan tinggi 170 cm bergabung, berapa rata-rata barunya?',
   'Total awal = 5 × 164 = 820. Total baru = 820 + 170 = 990. Rata-rata baru = 990 / 6 = 165 cm.', 19),
  ('99999999-2023-4999-8999-999999990020', '11111111-1111-4111-8111-111111111117', 2023, 'TIU', 'Penalaran Analitis',
   'Lima peserta (P, Q, R, S, T) antre di loket. P berada tepat di depan Q. R berada paling belakang. S berada di depan T, dan T berada di depan P. Siapa yang berada di urutan pertama?',
   'Urutan dari depan ke belakang: S (1) → T (2) → P (3) → Q (4) → R (5). Urutan pertama adalah S.', 20),

  -- TKP (10)
  ('99999999-2023-4999-8999-999999990021', '11111111-1111-4111-8111-111111111117', 2023, 'TKP', 'Pelayanan Publik',
   'Seorang warga datang menanyakan status berkas yang sudah 5 hari belum keluar tanpa membawa tanda terima. Sikap terbaik Anda adalah...',
   'Skor 5 tetap ramah dan solutif: memverifikasi identitas pemohon sesuai prosedur, mengecek status berkas di sistem, dan memberi kejelasan tindak lanjut.', 21),
  ('99999999-2023-4999-8999-999999990022', '11111111-1111-4111-8111-111111111117', 2023, 'TKP', 'Pelayanan Publik',
   'Di ruang tunggu kantor pelayanan, beberapa kursi rusak sehingga lansia harus berdiri. Tindakan Anda sebagai staf adalah...',
   'Skor 5 segera menyediakan tempat duduk pengganti yang layak bagi lansia lalu melaporkan kerusakan kursi agar segera diperbaiki.', 22),
  ('99999999-2023-4999-8999-999999990023', '11111111-1111-4111-8111-111111111117', 2023, 'TKP', 'Jejaring Kerja',
   'Dalam kepanitiaan acara instansi, divisi perlengkapan kewalahan menjelang pembukaan sementara tugas divisi Anda sudah rampung. Sikap Anda adalah...',
   'Skor 5 proaktif menawarkan bantuan dan berkoordinasi dengan koordinator perlengkapan demi kelancaran acara bersama.', 23),
  ('99999999-2023-4999-8999-999999990024', '11111111-1111-4111-8111-111111111117', 2023, 'TKP', 'Jejaring Kerja',
   'Anda ditugaskan bekerja sama dengan rekan yang dikenal pendiam dan jarang menyampaikan pendapat di rapat. Langkah Anda adalah...',
   'Skor 5 proaktif membuka ruang komunikasi yang nyaman dan menanyakan pendapatnya secara personal agar idenya tetap terserap.', 24),
  ('99999999-2023-4999-8999-999999990025', '11111111-1111-4111-8111-111111111117', 2023, 'TKP', 'Sosial Budaya',
   'Saat dinas ke luar daerah, makanan yang disuguhkan tuan rumah terasa sangat asing bagi lidah Anda. Sikap yang paling tepat adalah...',
   'Skor 5 menghormati tuan rumah dengan mencicipinya secara sopan sebagai bentuk penghargaan terhadap budaya setempat.', 25),
  ('99999999-2023-4999-8999-999999990026', '11111111-1111-4111-8111-111111111117', 2023, 'TKP', 'Sosial Budaya',
   'Di tim kerja terdapat perbedaan cara menyapa antara staf senior dari daerah A dan staf muda dari daerah B yang sempat memicu salah paham. Sikap Anda adalah...',
   'Skor 5 menjelaskan latar budaya keduanya secara santun untuk mencairkan suasana dan membangun saling pengertian.', 26),
  ('99999999-2023-4999-8999-999999990027', '11111111-1111-4111-8111-111111111117', 2023, 'TKP', 'TIK',
   'Aplikasi pelaporan baru mengalami kendala kecil saat unggah lampiran. Tindakan Anda yang paling konstruktif adalah...',
   'Skor 5 mendokumentasikan detail kendala (tangkapan layar/pesan error) dan melaporkannya ke tim IT sambil mengikuti prosedur alternatif resmi.', 27),
  ('99999999-2023-4999-8999-999999990028', '11111111-1111-4111-8111-111111111117', 2023, 'TKP', 'Profesionalisme',
   'Anda mendapat umpan balik dari warga bahwa penjelasan petugas mengenai syarat dokumen sering berbeda-beda. Inisiatif terbaik Anda adalah...',
   'Skor 5 menyusun ringkasan daftar syarat yang seragam sesuai SOP untuk disepakati bersama tim agar informasi ke warga konsisten.', 28),
  ('99999999-2023-4999-8999-999999990029', '11111111-1111-4111-8111-111111111117', 2023, 'TKP', 'Anti Radikalisme',
   'Anda menemukan stiker bertuliskan ajakan memboikot warga dari kelompok tertentu ditempel di area publik dekat kantor. Tindakan Anda adalah...',
   'Skor 5 segera melapor ke petugas keamanan atau pengelola gedung untuk ditertibkan sesuai prosedur demi menjaga ruang publik yang rukun.', 29),
  ('99999999-2023-4999-8999-999999990030', '11111111-1111-4111-8111-111111111117', 2023, 'TKP', 'Anti Radikalisme',
   'Dalam diskusi komunitas hobi, seorang anggota mulai menyisipkan propaganda ekstrem yang merendahkan nilai kebangsaan. Sikap Anda adalah...',
   'Skor 5 menolak narasi tersebut dengan tenang dan faktual, mengembalikan diskusi ke tujuan positif, serta mengingatkan moderator komunitas.', 30)
on conflict (id) do nothing;

insert into public.options (question_id, label, option_text, score_weight)
values
  ('99999999-2023-4999-8999-999999990001','A','Sila ke-1',0),
  ('99999999-2023-4999-8999-999999990001','B','Sila ke-2',5),
  ('99999999-2023-4999-8999-999999990001','C','Sila ke-3',0),
  ('99999999-2023-4999-8999-999999990001','D','Sila ke-4',0),
  ('99999999-2023-4999-8999-999999990001','E','Sila ke-5',0),

  ('99999999-2023-4999-8999-999999990002','A','Sila ke-1',5),
  ('99999999-2023-4999-8999-999999990002','B','Sila ke-2',0),
  ('99999999-2023-4999-8999-999999990002','C','Sila ke-3',0),
  ('99999999-2023-4999-8999-999999990002','D','Sila ke-4',0),
  ('99999999-2023-4999-8999-999999990002','E','Sila ke-5',0),

  ('99999999-2023-4999-8999-999999990003','A','Mahkamah Agung',0),
  ('99999999-2023-4999-8999-999999990003','B','Mahkamah Konstitusi',0),
  ('99999999-2023-4999-8999-999999990003','C','Dewan Perwakilan Rakyat',5),
  ('99999999-2023-4999-8999-999999990003','D','Komisi Yudisial',0),
  ('99999999-2023-4999-8999-999999990003','E','Majelis Permusyawaratan Rakyat',0),

  ('99999999-2023-4999-8999-999999990004','A','Kekuasaan pejabat lebih tinggi daripada undang-undang',0),
  ('99999999-2023-4999-8999-999999990004','B','Setiap penyelenggaraan negara wajib berlandaskan hukum',5),
  ('99999999-2023-4999-8999-999999990004','C','Hukum hanya berlaku untuk masyarakat umum',0),
  ('99999999-2023-4999-8999-999999990004','D','Peraturan daerah dapat membatalkan undang-undang',0),
  ('99999999-2023-4999-8999-999999990004','E','Pengadilan berada di bawah perintah eksekutif',0),

  ('99999999-2023-4999-8999-999999990005','A','Laut di antara pulau Indonesia adalah bagian utuh wilayah NKRI',5),
  ('99999999-2023-4999-8999-999999990005','B','Pembentukan sistem negara federal di Nusantara',0),
  ('99999999-2023-4999-8999-999999990005','C','Penetapan batas laut hanya sejauh 3 mil dari pantai',0),
  ('99999999-2023-4999-8999-999999990005','D','Penghapusan seluruh pelabuhan perdagangan asing',0),
  ('99999999-2023-4999-8999-999999990005','E','Pemindahan ibu kota negara ke luar Jawa',0),

  ('99999999-2023-4999-8999-999999990006','A','12 mil laut',0),
  ('99999999-2023-4999-8999-999999990006','B','24 mil laut',0),
  ('99999999-2023-4999-8999-999999990006','C','100 mil laut',0),
  ('99999999-2023-4999-8999-999999990006','D','200 mil laut',5),
  ('99999999-2023-4999-8999-999999990006','E','350 mil laut',0),

  ('99999999-2023-4999-8999-999999990007','A','Langsung, Umum, Bebas, Rahasia, Jujur, dan Adil',5),
  ('99999999-2023-4999-8999-999999990007','B','Tertutup, Terpusat, Terbuka, dan Cepat',0),
  ('99999999-2023-4999-8999-999999990007','C','Bebas, Aktif, Mandiri, dan Terbuka',0),
  ('99999999-2023-4999-8999-999999990007','D','Langsung, Terbuka, Wajib, dan Serentak',0),
  ('99999999-2023-4999-8999-999999990007','E','Umum, Cepat, Hemat, dan Rahasia',0),

  ('99999999-2023-4999-8999-999999990008','A','Cinta tanah air',5),
  ('99999999-2023-4999-8999-999999990008','B','Chauvinisme',0),
  ('99999999-2023-4999-8999-999999990008','C','Etnosentrisme',0),
  ('99999999-2023-4999-8999-999999990008','D','Primordialisme',0),
  ('99999999-2023-4999-8999-999999990008','E','Individualisme',0),

  ('99999999-2023-4999-8999-999999990009','A','atlit, karir, metoda, trotoir',0),
  ('99999999-2023-4999-8999-999999990009','B','atlet, karier, metode, trotoar',5),
  ('99999999-2023-4999-8999-999999990009','C','atlet, karir, metode, trotoir',0),
  ('99999999-2023-4999-8999-999999990009','D','atlit, karier, metode, trotoar',0),
  ('99999999-2023-4999-8999-999999990009','E','atlet, karier, metoda, trotoar',0),

  ('99999999-2023-4999-8999-999999990010','A','Para hadirin sekalian dimohon berdiri.',0),
  ('99999999-2023-4999-8999-999999990010','B','Peserta ujian harus membaca petunjuk sebelum mulai.',5),
  ('99999999-2023-4999-8999-999999990010','C','Ia belajar giat agar supaya lulus seleksi.',0),
  ('99999999-2023-4999-8999-999999990010','D','Warga saling tolong-menolong saat kerja bakti.',0),
  ('99999999-2023-4999-8999-999999990010','E','Kendaraan itu mundur ke belakang perlahan.',0),

  ('99999999-2023-4999-8999-999999990011','A','Kilogram : Massa',5),
  ('99999999-2023-4999-8999-999999990011','B','Jam : Jarum',0),
  ('99999999-2023-4999-8999-999999990011','C','Meter : Penggaris',0),
  ('99999999-2023-4999-8999-999999990011','D','Suhu : Panas',0),
  ('99999999-2023-4999-8999-999999990011','E','Mobil : Jalan',0),

  ('99999999-2023-4999-8999-999999990012','A','Semua buku sejarah bersampul keras.',0),
  ('99999999-2023-4999-8999-999999990012','B','Sebagian buku di rak A yang bersampul keras adalah buku sejarah.',5),
  ('99999999-2023-4999-8999-999999990012','C','Buku bersampul lunak bukan buku sejarah.',0),
  ('99999999-2023-4999-8999-999999990012','D','Tidak ada buku sejarah yang bersampul keras.',0),
  ('99999999-2023-4999-8999-999999990012','E','Semua buku bersampul keras berada di rak A.',0),

  ('99999999-2023-4999-8999-999999990013','A','48',0),
  ('99999999-2023-4999-8999-999999990013','B','50',5),
  ('99999999-2023-4999-8999-999999990013','C','51',0),
  ('99999999-2023-4999-8999-999999990013','D','52',0),
  ('99999999-2023-4999-8999-999999990013','E','54',0),

  ('99999999-2023-4999-8999-999999990014','A','48 dan 96',0),
  ('99999999-2023-4999-8999-999999990014','B','60 dan 120',0),
  ('99999999-2023-4999-8999-999999990014','C','64 dan 128',5),
  ('99999999-2023-4999-8999-999999990014','D','64 dan 96',0),
  ('99999999-2023-4999-8999-999999990014','E','72 dan 144',0),

  ('99999999-2023-4999-8999-999999990015','A','36',0),
  ('99999999-2023-4999-8999-999999990015','B','40',0),
  ('99999999-2023-4999-8999-999999990015','C','42',0),
  ('99999999-2023-4999-8999-999999990015','D','45',5),
  ('99999999-2023-4999-8999-999999990015','E','48',0),

  ('99999999-2023-4999-8999-999999990016','A','10 tahun',0),
  ('99999999-2023-4999-8999-999999990016','B','12 tahun',0),
  ('99999999-2023-4999-8999-999999990016','C','15 tahun',5),
  ('99999999-2023-4999-8999-999999990016','D','18 tahun',0),
  ('99999999-2023-4999-8999-999999990016','E','20 tahun',0),

  ('99999999-2023-4999-8999-999999990017','A','18 cm²',0),
  ('99999999-2023-4999-8999-999999990017','B','24 cm²',5),
  ('99999999-2023-4999-8999-999999990017','C','30 cm²',0),
  ('99999999-2023-4999-8999-999999990017','D','40 cm²',0),
  ('99999999-2023-4999-8999-999999990017','E','48 cm²',0),

  ('99999999-2023-4999-8999-999999990018','A','360 lembar',0),
  ('99999999-2023-4999-8999-999999990018','B','400 lembar',0),
  ('99999999-2023-4999-8999-999999990018','C','450 lembar',5),
  ('99999999-2023-4999-8999-999999990018','D','500 lembar',0),
  ('99999999-2023-4999-8999-999999990018','E','540 lembar',0),

  ('99999999-2023-4999-8999-999999990019','A','164,5 cm',0),
  ('99999999-2023-4999-8999-999999990019','B','165 cm',5),
  ('99999999-2023-4999-8999-999999990019','C','165,5 cm',0),
  ('99999999-2023-4999-8999-999999990019','D','166 cm',0),
  ('99999999-2023-4999-8999-999999990019','E','167 cm',0),

  ('99999999-2023-4999-8999-999999990020','A','P',0),
  ('99999999-2023-4999-8999-999999990020','B','Q',0),
  ('99999999-2023-4999-8999-999999990020','C','S',5),
  ('99999999-2023-4999-8999-999999990020','D','T',0),
  ('99999999-2023-4999-8999-999999990020','E','R',0),

  -- TKP 21-30
  ('99999999-2023-4999-8999-999999990021','A','Menolak mengecek sebelum ia pulang mengambil tanda terima.',1),
  ('99999999-2023-4999-8999-999999990021','B','Memarahinya karena lalai menyimpan bukti.',2),
  ('99999999-2023-4999-8999-999999990021','C','Menyuruhnya mengajukan permohonan ulang dari awal.',3),
  ('99999999-2023-4999-8999-999999990021','D','Mengecek namanya sekilas di buku catatan.',4),
  ('99999999-2023-4999-8999-999999990021','E','Tetap ramah, memverifikasi identitas sesuai prosedur, mengecek status di sistem, dan menjelaskan tahap pengambilan yang benar.',5),

  ('99999999-2023-4999-8999-999999990022','A','Membiarkannya karena bukan tugas saya memperbaiki kursi.',1),
  ('99999999-2023-4999-8999-999999990022','B','Meminta warga lain mengalah tanpa membantu mencarikan kursi.',2),
  ('99999999-2023-4999-8999-999999990022','C','Menulis catatan pengaduan saja untuk akhir bulan.',3),
  ('99999999-2023-4999-8999-999999990022','D','Mengambilkan kursi cadangan untuk lansia tersebut.',4),
  ('99999999-2023-4999-8999-999999990022','E','Segera menyiapkan kursi pengganti yang nyaman bagi lansia dan melaporkan kursi rusak ke bagian umum agar segera diganti.',5),

  ('99999999-2023-4999-8999-999999990023','A','Langsung bersantai karena tugas divisi saya sudah selesai.',1),
  ('99999999-2023-4999-8999-999999990023','B','Menertawakan divisi lain yang tampak sibuk.',2),
  ('99999999-2023-4999-8999-999999990023','C','Menunggu sampai ketua panitia meminta bantuan.',3),
  ('99999999-2023-4999-8999-999999990023','D','Membantu mengangkat barang yang terlihat saja.',4),
  ('99999999-2023-4999-8999-999999990023','E','Proaktif menawarkan bantuan dan berkoordinasi dengan koordinator perlengkapan untuk menuntaskan bagian prioritas.',5),

  ('99999999-2023-4999-8999-999999990024','A','Mengabaikannya dan mengambil semua keputusan sendiri.',1),
  ('99999999-2023-4999-8999-999999990024','B','Menegurnya keras di depan rapat agar mau bicara.',2),
  ('99999999-2023-4999-8999-999999990024','C','Membiarkannya diam sepanjang proyek berlangsung.',3),
  ('99999999-2023-4999-8999-999999990024','D','Memintanya mengirim masukan lewat email jika mau.',4),
  ('99999999-2023-4999-8999-999999990024','E','Membangun suasana diskusi nyaman dan menanyakan pandangannya secara santun agar kontribusinya terserap optimal.',5),

  ('99999999-2023-4999-8999-999999990025','A','Menolak keras sambil mengomentari rasanya aneh.',1),
  ('99999999-2023-4999-8999-999999990025','B','Langsung membeli makanan lain di depan tuan rumah.',2),
  ('99999999-2023-4999-8999-999999990025','C','Hanya meminum air putih tanpa menyentuh hidangan.',3),
  ('99999999-2023-4999-8999-999999990025','D','Mencicipi sedikit lalu mengucapkan terima kasih.',4),
  ('99999999-2023-4999-8999-999999990025','E','Menghormati tuan rumah dengan mencicipi hidangan secara ramah sambil mengapresiasi kekayaan kuliner lokal.',5),

  ('99999999-2023-4999-8999-999999990026','A','Menyalahkan staf muda karena dianggap tidak sopan.',1),
  ('99999999-2023-4999-8999-999999990026','B','Menyalahkan staf senior karena dianggap terlalu kaku.',2),
  ('99999999-2023-4999-8999-999999990026','C','Membiarkan mereka saling menjauh.',3),
  ('99999999-2023-4999-8999-999999990026','D','Meminta keduanya melupakan kejadian tersebut.',4),
  ('99999999-2023-4999-8999-999999990026','E','Menjelaskan perbedaan kebiasaan sapaan budaya secara santun agar keduanya saling memahami dan tetap kompak.',5),

  ('99999999-2023-4999-8999-999999990027','A','Berhenti melapor sampai aplikasi normal sendiri.',1),
  ('99999999-2023-4999-8999-999999990027','B','Mengeluh di media sosial tentang buruknya aplikasi.',2),
  ('99999999-2023-4999-8999-999999990027','C','Menyuruh rekan lain yang mencoba mengunggah.',3),
  ('99999999-2023-4999-8999-999999990027','D','Mengabari tim IT bahwa aplikasi bermasalah.',4),
  ('99999999-2023-4999-8999-999999990027','E','Mendokumentasikan pesan error secara jelas untuk tim IT sambil menjalankan prosedur pelaporan alternatif sesuai SOP.',5),

  ('99999999-2023-4999-8999-999999990028','A','Menyalahkan petugas lain di depan warga.',1),
  ('99999999-2023-4999-8999-999999990028','B','Menganggap wajar karena tiap petugas punya cara sendiri.',2),
  ('99999999-2023-4999-8999-999999990028','C','Hanya memastikan penjelasan pribadi saya sudah benar.',3),
  ('99999999-2023-4999-8999-999999990028','D','Mengingatkan rekan secara lisan saat istirahat.',4),
  ('99999999-2023-4999-8999-999999990028','E','Mengusulkan panduan singkat syarat layanan yang seragam sesuai SOP untuk disepakati bersama seluruh tim loket.',5),

  ('99999999-2023-4999-8999-999999990029','A','Memotret lalu menyebarkannya di media sosial tanpa konteks.',1),
  ('99999999-2023-4999-8999-999999990029','B','Membiarkannya saja karena di luar pintu kantor.',2),
  ('99999999-2023-4999-8999-999999990029','C','Membicarakannya dengan rekan tanpa melapor.',3),
  ('99999999-2023-4999-8999-999999990029','D','Melepasnya sendiri lalu langsung pergi.',4),
  ('99999999-2023-4999-8999-999999990029','E','Segera melaporkan temuan tersebut ke petugas keamanan atau pengelola gedung agar ditertibkan sesuai prosedur.',5),

  ('99999999-2023-4999-8999-999999990030','A','Mendukung pernyataannya demi solidaritas komunitas.',1),
  ('99999999-2023-4999-8999-999999990030','B','Membalas dengan makian kasar di grup.',2),
  ('99999999-2023-4999-8999-999999990030','C','Diam saja dan keluar dari komunitas.',3),
  ('99999999-2023-4999-8999-999999990030','D','Mengingatkannya agar tidak membawa topik tersebut.',4),
  ('99999999-2023-4999-8999-999999990030','E','Menolak narasi ekstrem dengan tenang dan faktual, mengembalikan diskusi ke tujuan komunitas, serta melapor ke moderator.',5)
on conflict (question_id, label) do nothing;
