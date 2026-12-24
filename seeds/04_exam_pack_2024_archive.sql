-- =====================================================================
-- Paket 4: Arsip Soal SKD Tahun Sebelumnya (Batch 2024) — 15 soal
-- Jalankan di Supabase Dashboard -> SQL Editor setelah seed.sql.
-- Komposisi: 5 TWK, 5 TIU, 5 TKP. Bersifat idempoten.
-- =====================================================================

insert into public.exams (
  id, title, description, batch_year, duration_minutes,
  passing_grade_twk, passing_grade_tiu, passing_grade_tkp, is_published
)
values (
  '11111111-1111-4111-8111-111111111114',
  'Arsip Soal SKD Tahun Sebelumnya — Paket 4 (2024)',
  'Kumpulan soal bertipe arsip SKD periode sebelumnya (Batch 2024) untuk mengenali pola dasar TWK, TIU, dan TKP.',
  2024, 45, 65, 80, 166, true
)
on conflict (id) do nothing;

insert into public.questions (
  id, exam_id, batch_year, category, sub_topic,
  question_text, explanation, order_number
)
values
  -- TWK (5)
  ('55555555-5555-4555-8555-555555555501', '11111111-1111-4111-8111-111111111114', 2024, 'TWK', 'Pilar Negara',
   'Semboyan Bhinneka Tunggal Ika diambil dari kitab kuno karya Mpu Tantular pada masa Kerajaan Majapahit, yaitu...',
   'Bhinneka Tunggal Ika berasal dari Kakawin Sutasoma karya Mpu Tantular.', 1),
  ('55555555-5555-4555-8555-555555555502', '11111111-1111-4111-8111-111111111114', 2024, 'TWK', 'UUD 1945',
   'Pembentukan Dewan Perwakilan Daerah (DPD) dan Mahkamah Konstitusi (MK) disahkan pada amandemen UUD 1945 ke...',
   'DPD dan MK dibentuk melalui Amandemen III UUD 1945 pada tahun 2001.', 2),
  ('55555555-5555-4555-8555-555555555503', '11111111-1111-4111-8111-111111111114', 2024, 'TWK', 'Sejarah & Kebangsaan',
   'Organisasi pergerakan nasional pertama yang menandai Kebangkitan Nasional pada tanggal 20 Mei 1908 adalah...',
   'Budi Utomo didirikan pada 20 Mei 1908 oleh dr. Soetomo dan para mahasiswa STOVIA.', 3),
  ('55555555-5555-4555-8555-555555555504', '11111111-1111-4111-8111-111111111114', 2024, 'TWK', 'UUD 1945',
   'Lembaga negara yang bertugas menjaga dan menegakkan kehormatan serta keluhuran martabat hakim adalah...',
   'Sesuai Pasal 24B UUD 1945, Komisi Yudisial (KY) berwenang mengusulkan pengangkatan hakim agung serta menjaga kehormatan hakim.', 4),
  ('55555555-5555-4555-8555-555555555505', '11111111-1111-4111-8111-111111111114', 2024, 'TWK', 'Bahasa Indonesia',
   'Manakah penulisan kata serapan yang baku menurut KBBI?',
   'Bentuk baku yang benar menurut KBBI adalah "aktivitas" (bukan "aktifitas").', 5),

  -- TIU (5)
  ('55555555-5555-4555-8555-555555555506', '11111111-1111-4111-8111-111111111114', 2024, 'TIU', 'Numerik & Berhitung',
   'Nilai dari 1/4 + 2/5 dalam bentuk desimal adalah...',
   '1/4 = 0,25 dan 2/5 = 0,40. Maka 0,25 + 0,40 = 0,65.', 6),
  ('55555555-5555-4555-8555-555555555507', '11111111-1111-4111-8111-111111111114', 2024, 'TIU', 'Numerik & Berhitung',
   'Tentukan angka berikutnya dari deret Fibonacci modifikasi: 1, 1, 2, 3, 5, 8, 13, ...',
   'Setiap suku merupakan jumlah dua suku sebelumnya: 8 + 13 = 21.', 7),
  ('55555555-5555-4555-8555-555555555508', '11111111-1111-4111-8111-111111111114', 2024, 'TIU', 'Aritmetika Sosial',
   'Seseorang menabung Rp2.000.000 di bank dengan bunga tunggal 6% per tahun. Besar bunga selama 6 bulan adalah...',
   'Bunga = 2.000.000 × 6% × (6/12) = 120.000 × 0,5 = Rp60.000.', 8),
  ('55555555-5555-4555-8555-555555555509', '11111111-1111-4111-8111-111111111114', 2024, 'TIU', 'Silogisme & Logika',
   'Semua mahasiswa teknik wajib mengikuti praktikum. Sebagian mahasiswa teknik adalah anggota himpunan. Kesimpulan yang paling tepat adalah...',
   'Karena seluruh mahasiswa teknik wajib praktikum, maka sebagian mahasiswa teknik yang merupakan anggota himpunan pasti wajib mengikuti praktikum.', 9),
  ('55555555-5555-4555-8555-555555555510', '11111111-1111-4111-8111-111111111114', 2024, 'TIU', 'Analogi & Verbal',
   'PENULIS : BUKU = ... : ...',
   'Kalimat penghubung: Penulis menghasilkan karya berupa buku. Pasangan sejajar adalah Pelukis : Lukisan.', 10),

  -- TKP (5)
  ('55555555-5555-4555-8555-555555555511', '11111111-1111-4111-8111-111111111114', 2024, 'TKP', 'Pelayanan Publik',
   'Jam operasional loket sudah hampir tutup ketika seorang warga datang dari desa jauh untuk mengurus dokumen penting yang sudah lengkap. Sikap Anda adalah...',
   'Skor 5 menunjukkan empati dan orientasi pelayanan prima dengan tetap melayani sesuai prosedur karena warga sudah tiba sebelum loket resmi ditutup.', 11),
  ('55555555-5555-4555-8555-555555555512', '11111111-1111-4111-8111-111111111114', 2024, 'TKP', 'Profesionalisme & Jejaring Kerja',
   'Atasan meminta laporan mendadak yang membutuhkan data dari tiga divisi berbeda. Salah satu divisi belum membalas pesan Anda. Langkah Anda adalah...',
   'Komunikasi proaktif dengan mendatangi/menghubungi ulang divisi terkait secara sopan sambil menyiapkan draf laporan menunjukkan profesionalisme (skor 5).', 12),
  ('55555555-5555-4555-8555-555555555513', '11111111-1111-4111-8111-111111111114', 2024, 'TKP', 'Profesionalisme & Jejaring Kerja',
   'Anda bekerja satu tim dengan rekan baru yang masih lambat memahami alur kerja sehingga progres tim tertinggal. Tindakan Anda adalah...',
   'Skor 5 membantu membimbing rekan baru secara sabar dan membagi tugas proporsional agar target tim tetap tercapai.', 13),
  ('55555555-5555-4555-8555-555555555514', '11111111-1111-4111-8111-111111111114', 2024, 'TKP', 'Anti Radikalisme',
   'Seorang warga menyebarkan brosur bernada kebencian terhadap kelompok tertentu di ruang tunggu kantor pelayanan. Tindakan Anda adalah...',
   'Menghentikan aktivitas secara tenang, menjelaskan aturan ruang publik yang netral, dan melapor ke petugas keamanan/atasan sesuai prosedur adalah skor 5.', 14),
  ('55555555-5555-4555-8555-555555555515', '11111111-1111-4111-8111-111111111114', 2024, 'TKP', 'Pengambilan Keputusan & Manajemen Waktu',
   'Saat rapat evaluasi, tim Anda tidak sepakat mengenai metode pelaksanaan kegiatan yang akan dimulai minggu depan. Sebagai anggota tim, sikap Anda adalah...',
   'Skor 5 mendorong diskusi berbasis data dan tujuan bersama sehingga keputusan cepat disepakati dan bisa langsung dijalankan.', 15)
on conflict (id) do nothing;

insert into public.options (question_id, label, option_text, score_weight)
values
  ('55555555-5555-4555-8555-555555555501', 'A', 'Negarakertagama', 0),
  ('55555555-5555-4555-8555-555555555501', 'B', 'Kakawin Sutasoma', 5),
  ('55555555-5555-4555-8555-555555555501', 'C', 'Pararaton', 0),
  ('55555555-5555-4555-8555-555555555501', 'D', 'Arjunawiwaha', 0),
  ('55555555-5555-4555-8555-555555555501', 'E', 'Bharatayuddha', 0),

  ('55555555-5555-4555-8555-555555555502', 'A', 'Amandemen I', 0),
  ('55555555-5555-4555-8555-555555555502', 'B', 'Amandemen II', 0),
  ('55555555-5555-4555-8555-555555555502', 'C', 'Amandemen III', 5),
  ('55555555-5555-4555-8555-555555555502', 'D', 'Amandemen IV', 0),
  ('55555555-5555-4555-8555-555555555502', 'E', 'Dekret Presiden 1959', 0),

  ('55555555-5555-4555-8555-555555555503', 'A', 'Sarekat Islam', 0),
  ('55555555-5555-4555-8555-555555555503', 'B', 'Indische Partij', 0),
  ('55555555-5555-4555-8555-555555555503', 'C', 'Budi Utomo', 5),
  ('55555555-5555-4555-8555-555555555503', 'D', 'Perhimpunan Indonesia', 0),
  ('55555555-5555-4555-8555-555555555503', 'E', 'Jong Java', 0),

  ('55555555-5555-4555-8555-555555555504', 'A', 'Mahkamah Agung', 0),
  ('55555555-5555-4555-8555-555555555504', 'B', 'Mahkamah Konstitusi', 0),
  ('55555555-5555-4555-8555-555555555504', 'C', 'Komisi Yudisial', 5),
  ('55555555-5555-4555-8555-555555555504', 'D', 'Ombudsman', 0),
  ('55555555-5555-4555-8555-555555555504', 'E', 'Kejaksaan Agung', 0),

  ('55555555-5555-4555-8555-555555555505', 'A', 'aktifitas', 0),
  ('55555555-5555-4555-8555-555555555505', 'B', 'aktivitas', 5),
  ('55555555-5555-4555-8555-555555555505', 'C', 'kreatifitas', 0),
  ('55555555-5555-4555-8555-555555555505', 'D', 'produktifitas', 0),
  ('55555555-5555-4555-8555-555555555505', 'E', 'kwalitas', 0),

  ('55555555-5555-4555-8555-555555555506', 'A', '0,55', 0),
  ('55555555-5555-4555-8555-555555555506', 'B', '0,60', 0),
  ('55555555-5555-4555-8555-555555555506', 'C', '0,65', 5),
  ('55555555-5555-4555-8555-555555555506', 'D', '0,70', 0),
  ('55555555-5555-4555-8555-555555555506', 'E', '0,75', 0),

  ('55555555-5555-4555-8555-555555555507', 'A', '18', 0),
  ('55555555-5555-4555-8555-555555555507', 'B', '20', 0),
  ('55555555-5555-4555-8555-555555555507', 'C', '21', 5),
  ('55555555-5555-4555-8555-555555555507', 'D', '22', 0),
  ('55555555-5555-4555-8555-555555555507', 'E', '24', 0),

  ('55555555-5555-4555-8555-555555555508', 'A', 'Rp40.000', 0),
  ('55555555-5555-4555-8555-555555555508', 'B', 'Rp50.000', 0),
  ('55555555-5555-4555-8555-555555555508', 'C', 'Rp60.000', 5),
  ('55555555-5555-4555-8555-555555555508', 'D', 'Rp90.000', 0),
  ('55555555-5555-4555-8555-555555555508', 'E', 'Rp120.000', 0),

  ('55555555-5555-4555-8555-555555555509', 'A', 'Semua anggota himpunan adalah mahasiswa teknik.', 0),
  ('55555555-5555-4555-8555-555555555509', 'B', 'Sebagian mahasiswa teknik yang menjadi anggota himpunan wajib mengikuti praktikum.', 5),
  ('55555555-5555-4555-8555-555555555509', 'C', 'Mahasiswa bukan teknik wajib mengikuti praktikum.', 0),
  ('55555555-5555-4555-8555-555555555509', 'D', 'Tidak ada anggota himpunan yang mengikuti praktikum.', 0),
  ('55555555-5555-4555-8555-555555555509', 'E', 'Semua yang ikut praktikum adalah anggota himpunan.', 0),

  ('55555555-5555-4555-8555-555555555510', 'A', 'Pelukis : Lukisan', 5),
  ('55555555-5555-4555-8555-555555555510', 'B', 'Kuas : Kanvas', 0),
  ('55555555-5555-4555-8555-555555555510', 'C', 'Membaca : Perpustakaan', 0),
  ('55555555-5555-4555-8555-555555555510', 'D', 'Gitar : Senar', 0),
  ('55555555-5555-4555-8555-555555555510', 'E', 'Pena : Kertas', 0),

  ('55555555-5555-4555-8555-555555555511', 'A', 'Menutup loket segera karena sudah mendekati jam pulang.', 1),
  ('55555555-5555-4555-8555-555555555511', 'B', 'Meminta warga datang kembali besok pagi.', 2),
  ('55555555-5555-4555-8555-555555555511', 'C', 'Menerima berkasnya saja untuk diproses minggu depan.', 3),
  ('55555555-5555-4555-8555-555555555511', 'D', 'Melayaninya dengan cepat namun terlihat terburu-buru.', 4),
  ('55555555-5555-4555-8555-555555555511', 'E', 'Tetap melayani dengan ramah dan tuntas sesuai prosedur karena warga tiba sebelum jam tutup resmi.', 5),

  ('55555555-5555-4555-8555-555555555512', 'A', 'Mengirim laporan kosong untuk divisi yang belum membalas.', 1),
  ('55555555-5555-4555-8555-555555555512', 'B', 'Menunggu saja sampai divisi tersebut menghubungi balik.', 2),
  ('55555555-5555-4555-8555-555555555512', 'C', 'Menyalahkan divisi tersebut kepada atasan.', 3),
  ('55555555-5555-4555-8555-555555555512', 'D', 'Menghubungi ulang divisi tersebut melalui telepon.', 4),
  ('55555555-5555-4555-8555-555555555512', 'E', 'Menindaklanjuti secara sopan melalui telepon atau tatap muka sambil menyiapkan kerangka laporan agar selesai tepat waktu.', 5),

  ('55555555-5555-4555-8555-555555555513', 'A', 'Mengambil alih seluruh tugasnya tanpa memberi kesempatan belajar.', 2),
  ('55555555-5555-4555-8555-555555555513', 'B', 'Meminta ketua tim menggantinya dengan orang lain.', 1),
  ('55555555-5555-4555-8555-555555555513', 'C', 'Membiarkannya bekerja sendiri hingga terbiasa.', 3),
  ('55555555-5555-4555-8555-555555555513', 'D', 'Memberi contoh singkat cara mengerjakan tugasnya.', 4),
  ('55555555-5555-4555-8555-555555555513', 'E', 'Membimbing alur kerja secara sabar, berbagi catatan praktis, dan membagi tugas secara proporsional demi target tim.', 5),

  ('55555555-5555-4555-8555-555555555514', 'A', 'Membiarkannya karena bukan tugas utama saya.', 2),
  ('55555555-5555-4555-8555-555555555514', 'B', 'Ikut mengambil brosur tersebut agar tidak ada keributan.', 1),
  ('55555555-5555-4555-8555-555555555514', 'C', 'Memarahinya langsung di hadapan banyak warga.', 3),
  ('55555555-5555-4555-8555-555555555514', 'D', 'Meminta petugas keamanan menegurnya.', 4),
  ('55555555-5555-4555-8555-555555555514', 'E', 'Menghentikan dengan tenang, menjelaskan aturan netralitas ruang pelayanan, serta melapor ke petugas keamanan atau atasan.', 5),

  ('55555555-5555-4555-8555-555555555515', 'A', 'Memaksakan metode pribadi saya agar cepat diputuskan.', 2),
  ('55555555-5555-4555-8555-555555555515', 'B', 'Mengalah dan diam saja meski ragu pada hasilnya.', 1),
  ('55555555-5555-4555-8555-555555555515', 'C', 'Menunda rapat hingga minggu depan.', 3),
  ('55555555-5555-4555-8555-555555555515', 'D', 'Mengusulkan pemungutan suara sederhana.', 4),
  ('55555555-5555-4555-8555-555555555515', 'E', 'Mengajak tim membandingkan kelebihan tiap opsi berdasarkan data dan tenggat waktu agar tercapai keputusan terbaik bersama.', 5)
on conflict (question_id, label) do nothing;
