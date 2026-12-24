-- =====================================================================
-- Paket 5: Drilling HOTS & Prediksi Lanjutan (Batch 2026) — 15 soal
-- Jalankan di Supabase Dashboard -> SQL Editor setelah seed.sql.
-- Komposisi: 5 TWK, 5 TIU, 5 TKP. Bersifat idempoten.
-- =====================================================================

insert into public.exams (
  id, title, description, batch_year, duration_minutes,
  passing_grade_twk, passing_grade_tiu, passing_grade_tkp, is_published
)
values (
  '11111111-1111-4111-8111-111111111115',
  'Drilling HOTS & Prediksi Lanjutan — Paket 5 (2026)',
  'Latihan penalaran tingkat lanjut untuk menguji ketelitian logika, hitung cepat, nilai dasar ASN, dan studi kasus TKP.',
  2026, 45, 65, 80, 166, true
)
on conflict (id) do nothing;

insert into public.questions (
  id, exam_id, batch_year, category, sub_topic,
  question_text, explanation, order_number
)
values
  -- TWK (5)
  ('66666666-6666-4666-8666-666666666601', '11111111-1111-4111-8111-111111111115', 2026, 'TWK', 'Pilar Negara',
   'Perilaku warga yang tidak melakukan pemborosan dan menghargai hasil kerja orang lain termasuk pengamalan Pancasila sila ke...',
   'Sikap hemat, tidak bergaya hidup mewah, dan menghargai hasil karya orang lain sesuai sila ke-5 (Keadilan Sosial).', 1),
  ('66666666-6666-4666-8666-666666666602', '11111111-1111-4111-8111-111111111115', 2026, 'TWK', 'UUD 1945',
   'Setelah amandemen UUD 1945, masa jabatan Presiden dan Wakil Presiden dibatasi paling banyak...',
   'Pasal 7 UUD 1945 hasil Amandemen I menetapkan masa jabatan 5 tahun dan dapat dipilih kembali dalam jabatan yang sama hanya untuk 1 kali masa jabatan (total maksimal 2 periode).', 2),
  ('66666666-6666-4666-8666-666666666603', '11111111-1111-4111-8111-111111111115', 2026, 'TWK', 'Nasionalisme & Bela Negara',
   'Seorang pegawai tetap melayani warga secara adil meski sedang diawasi maupun tidak diawasi atasan. Sikap ini mencerminkan...',
   'Integritas adalah keselarasan antara nilai, ucapan, dan tindakan nyata termasuk saat tidak berada di bawah pengawasan.', 3),
  ('66666666-6666-4666-8666-666666666604', '11111111-1111-4111-8111-111111111115', 2026, 'TWK', 'Sejarah & Kebangsaan',
   'Ikrar Sumpah Pemuda pada tanggal 28 Oktober 1928 dihasilkan dalam peristiwa...',
   'Sumpah Pemuda diikrarkan pada penutupan Kongres Pemuda II tanggal 28 Oktober 1928.', 4),
  ('66666666-6666-4666-8666-666666666605', '11111111-1111-4111-8111-111111111115', 2026, 'TWK', 'Bahasa Indonesia',
   'Kalimat berikut yang menunjukkan kesejajaran bentuk kata adalah...',
   'Ketiga kata kerja aktif memakai imbuhan me- secara sejajar: membaca, menulis, dan menyunting.', 5),

  -- TIU (5)
  ('66666666-6666-4666-8666-666666666606', '11111111-1111-4111-8111-111111111115', 2026, 'TIU', 'Numerik & Berhitung',
   'Jika 8 pekerja membutuhkan waktu 18 hari untuk mengecat gedung, berapa hari yang dibutuhkan jika pekerja ditambah menjadi 12 orang?',
   'Perbandingan berbalik nilai: 8 × 18 = 12 × H → 144 = 12H → H = 12 hari.', 6),
  ('66666666-6666-4666-8666-666666666607', '11111111-1111-4111-8111-111111111115', 2026, 'TIU', 'Aritmetika Sosial',
   'Satu karung beras memiliki bruto 50 kg dan tara 2%. Berat neto beras tersebut adalah...',
   'Tara = 2% × 50 kg = 1 kg. Neto = Bruto - Tara = 50 - 1 = 49 kg.', 7),
  ('66666666-6666-4666-8666-666666666608', '11111111-1111-4111-8111-111111111115', 2026, 'TIU', 'Silogisme & Logika',
   'Ingkaran (negasi) yang benar dari pernyataan "Hari ini hujan dan jalanan licin" adalah...',
   'Menurut Hukum De Morgan, negasi dari (P dan Q) adalah (tidak P atau tidak Q): "Hari ini tidak hujan atau jalanan tidak licin".', 8),
  ('66666666-6666-4666-8666-666666666609', '11111111-1111-4111-8111-111111111115', 2026, 'TIU', 'Numerik & Berhitung',
   'Berapa hasil dari 2/3 dari 90 dikurangi 1/8 dari 64?',
   '2/3 × 90 = 60. 1/8 × 64 = 8. Hasil: 60 - 8 = 52.', 9),
  ('66666666-6666-4666-8666-666666666610', '11111111-1111-4111-8111-111111111115', 2026, 'TIU', 'Verbal & Pemahaman Bacaan',
   'Paragraf yang kalimat utamanya terletak di akhir dan biasanya ditandai kata simpulan seperti "oleh karena itu" disebut paragraf...',
   'Paragraf dengan kalimat utama di akhir disebut paragraf induktif.', 10),

  -- TKP (5)
  ('66666666-6666-4666-8666-666666666611', '11111111-1111-4111-8111-111111111115', 2026, 'TKP', 'Pelayanan Publik',
   'Anda menyadari telah terjadi salah ketik kecil pada dokumen warga yang baru saja diserahkan. Warga tersebut masih berada di area parkir. Tindakan Anda adalah...',
   'Skor 5 menunjukkan tanggung jawab dan layanan tuntas: segera memanggil/menghampiri warga secara sopan, meminta maaf, dan mengganti dokumen yang benar.', 11),
  ('66666666-6666-4666-8666-666666666612', '11111111-1111-4111-8111-111111111115', 2026, 'TKP', 'Profesionalisme & Jejaring Kerja',
   'Hasil evaluasi menunjukkan kecepatan kerja tim Anda baik, namun tingkat ketelitian masih perlu ditingkatkan. Usulan terbaik Anda adalah...',
   'Skor 5 menghadirkan perbaikan proses konkret (misal checklist verifikasi) dan mengajak tim bersama-sama menerapkannya.', 12),
  ('66666666-6666-4666-8666-666666666613', '11111111-1111-4111-8111-111111111115', 2026, 'TKP', 'Profesionalisme & Jejaring Kerja',
   'Rekan kerja Anda secara tidak sengaja menghapus file bersama yang penting namun belum sempat dicadangkan ke server. Sikap Anda adalah...',
   'Skor 5 fokus mencari solusi pemulihan data bersama tanpa menyalahkan, lalu membangun kebiasaan backup rutin ke depannya.', 13),
  ('66666666-6666-4666-8666-666666666614', '11111111-1111-4111-8111-111111111115', 2026, 'TKP', 'Anti Radikalisme',
   'Sebuah komunitas mengajak Anda menandatangani petisi yang menolak pembangunan fasilitas umum bagi kelompok berbeda keyakinan. Sikap Anda adalah...',
   'Skor 5 menolak tegas ajakan diskriminatif tersebut serta menegaskan pentingnya toleransi dan hak setara warga negara sesuai konstitusi.', 14),
  ('66666666-6666-4666-8666-666666666615', '11111111-1111-4111-8111-111111111115', 2026, 'TKP', 'Pengambilan Keputusan & Manajemen Waktu',
   'Anda diminta menjadi pembawa acara internal mendadak padahal Anda memiliki jadwal pertemuan teknis di jam yang sama. Langkah terbaik Anda adalah...',
   'Skor 5 berkoordinasi cepat dengan atasan untuk menentukan prioritas atau mencari pengganti yang kompeten agar kedua agenda tetap berjalan lancar.', 15)
on conflict (id) do nothing;

insert into public.options (question_id, label, option_text, score_weight)
values
  ('66666666-6666-4666-8666-666666666601', 'A', 'Sila ke-1', 0),
  ('66666666-6666-4666-8666-666666666601', 'B', 'Sila ke-2', 0),
  ('66666666-6666-4666-8666-666666666601', 'C', 'Sila ke-3', 0),
  ('66666666-6666-4666-8666-666666666601', 'D', 'Sila ke-4', 0),
  ('66666666-6666-4666-8666-666666666601', 'E', 'Sila ke-5', 5),

  ('66666666-6666-4666-8666-666666666602', 'A', '1 periode', 0),
  ('66666666-6666-4666-8666-666666666602', 'B', '2 periode', 5),
  ('66666666-6666-4666-8666-666666666602', 'C', '3 periode', 0),
  ('66666666-6666-4666-8666-666666666602', 'D', '4 periode', 0),
  ('66666666-6666-4666-8666-666666666602', 'E', 'Tidak dibatasi', 0),

  ('66666666-6666-4666-8666-666666666603', 'A', 'Integritas', 5),
  ('66666666-6666-4666-8666-666666666603', 'B', 'Chauvinisme', 0),
  ('66666666-6666-4666-8666-666666666603', 'C', 'Primordialisme', 0),
  ('66666666-6666-4666-8666-666666666603', 'D', 'Individualisme', 0),
  ('66666666-6666-4666-8666-666666666603', 'E', 'Etnosentrisme', 0),

  ('66666666-6666-4666-8666-666666666604', 'A', 'Kongres Pemuda I', 0),
  ('66666666-6666-4666-8666-666666666604', 'B', 'Kongres Pemuda II', 5),
  ('66666666-6666-4666-8666-666666666604', 'C', 'Sidang BPUPKI I', 0),
  ('66666666-6666-4666-8666-666666666604', 'D', 'Sidang PPKI I', 0),
  ('66666666-6666-4666-8666-666666666604', 'E', 'Peristiwa Rengasdengklok', 0),

  ('66666666-6666-4666-8666-666666666605', 'A', 'Tahap kegiatan meliputi membaca, menulis, dan penyuntingan.', 0),
  ('66666666-6666-4666-8666-666666666605', 'B', 'Tahap kegiatan meliputi membaca, menulis, dan menyunting.', 5),
  ('66666666-6666-4666-8666-666666666605', 'C', 'Tahap kegiatan meliputi pembacaan, menulis, dan menyunting.', 0),
  ('66666666-6666-4666-8666-666666666605', 'D', 'Tahap kegiatan meliputi baca, menulis, dan disunting.', 0),
  ('66666666-6666-4666-8666-666666666605', 'E', 'Tahap kegiatan meliputi membaca, ditulis, dan penyuntingan.', 0),

  ('66666666-6666-4666-8666-666666666606', 'A', '9 hari', 0),
  ('66666666-6666-4666-8666-666666666606', 'B', '10 hari', 0),
  ('66666666-6666-4666-8666-666666666606', 'C', '12 hari', 5),
  ('66666666-6666-4666-8666-666666666606', 'D', '14 hari', 0),
  ('66666666-6666-4666-8666-666666666606', 'E', '15 hari', 0),

  ('66666666-6666-4666-8666-666666666607', 'A', '47 kg', 0),
  ('66666666-6666-4666-8666-666666666607', 'B', '48 kg', 0),
  ('66666666-6666-4666-8666-666666666607', 'C', '49 kg', 5),
  ('66666666-6666-4666-8666-666666666607', 'D', '49,5 kg', 0),
  ('66666666-6666-4666-8666-666666666607', 'E', '51 kg', 0),

  ('66666666-6666-4666-8666-666666666608', 'A', 'Hari ini tidak hujan dan jalanan tidak licin.', 0),
  ('66666666-6666-4666-8666-666666666608', 'B', 'Hari ini tidak hujan atau jalanan tidak licin.', 5),
  ('66666666-6666-4666-8666-666666666608', 'C', 'Hari ini hujan tetapi jalanan tidak licin.', 0),
  ('66666666-6666-4666-8666-666666666608', 'D', 'Jika tidak hujan maka jalanan licin.', 0),
  ('66666666-6666-4666-8666-666666666608', 'E', 'Hari ini pasti hujan.', 0),

  ('66666666-6666-4666-8666-666666666609', 'A', '48', 0),
  ('66666666-6666-4666-8666-666666666609', 'B', '50', 0),
  ('66666666-6666-4666-8666-666666666609', 'C', '52', 5),
  ('66666666-6666-4666-8666-666666666609', 'D', '54', 0),
  ('66666666-6666-4666-8666-666666666609', 'E', '56', 0),

  ('66666666-6666-4666-8666-666666666610', 'A', 'Deduktif', 0),
  ('66666666-6666-4666-8666-666666666610', 'B', 'Induktif', 5),
  ('66666666-6666-4666-8666-666666666610', 'C', 'Deskriptif', 0),
  ('66666666-6666-4666-8666-666666666610', 'D', 'Naratif', 0),
  ('66666666-6666-4666-8666-666666666610', 'E', 'Campuran', 0),

  ('66666666-6666-4666-8666-666666666611', 'A', 'Membiarkannya karena kesalahannya hanya kecil.', 1),
  ('66666666-6666-4666-8666-666666666611', 'B', 'Menunggu warga tersebut kembali sendiri suatu saat nanti.', 2),
  ('66666666-6666-4666-8666-666666666611', 'C', 'Mencetak ulang lalu menyimpannya di meja arsip.', 3),
  ('66666666-6666-4666-8666-666666666611', 'D', 'Meminta petugas parkir memanggil warga tersebut kembali.', 4),
  ('66666666-6666-4666-8666-666666666611', 'E', 'Segera mencetak dokumen revisi, menghampiri warga dengan sopan, meminta maaf, dan menyerahkan dokumen yang sudah benar.', 5),

  ('66666666-6666-4666-8666-666666666612', 'A', 'Membiarkannya selama pekerjaan selesai cepat.', 1),
  ('66666666-6666-4666-8666-666666666612', 'B', 'Menegur anggota tim yang sering salah di grup besar.', 2),
  ('66666666-6666-4666-8666-666666666612', 'C', 'Mengerjakan pengecekan ulang sendirian setiap hari.', 3),
  ('66666666-6666-4666-8666-666666666612', 'D', 'Mengingatkan tim untuk lebih berhati-hati.', 4),
  ('66666666-6666-4666-8666-666666666612', 'E', 'Mengusulkan daftar periksa (checklist) verifikasi sederhana dan menerapkannya bersama agar kecepatan serta ketelitian seimbang.', 5),

  ('66666666-6666-4666-8666-666666666613', 'A', 'Memarahinya karena ceroboh tidak membuat salinan cadangan.', 1),
  ('66666666-6666-4666-8666-666666666613', 'B', 'Langsung melaporkannya kepada pimpinan agar diberi sanksi.', 2),
  ('66666666-6666-4666-8666-666666666613', 'C', 'Menyuruhnya membuat ulang seluruh file sendirian.', 3),
  ('66666666-6666-4666-8666-666666666613', 'D', 'Membantu mencari kemungkinan riwayat file di komputer.', 4),
  ('66666666-6666-4666-8666-666666666613', 'E', 'Tetap tenang, bersama-sama mencoba memulihkan atau menyusun ulang data, lalu menetapkan jadwal backup rutin agar tidak terulang.', 5),

  ('66666666-6666-4666-8666-666666666614', 'A', 'Menandatangani petisi demi menjaga hubungan baik dengan tetangga.', 1),
  ('66666666-6666-4666-8666-666666666614', 'B', 'Diam saja dan tidak mengambil sikap apa pun.', 2),
  ('66666666-6666-4666-8666-666666666614', 'C', 'Menolak dengan singkat tanpa menjelaskan alasan.', 3),
  ('66666666-6666-4666-8666-666666666614', 'D', 'Menolak menandatangani dan menyarankan musyawarah warga.', 4),
  ('66666666-6666-4666-8666-666666666614', 'E', 'Menolak tegas ajakan diskriminatif tersebut secara santun serta menegaskan pentingnya toleransi dan hak setara sesuai konstitusi.', 5),

  ('66666666-6666-4666-8666-666666666615', 'A', 'Membatalkan pertemuan teknis tanpa memberi tahu rekan.', 1),
  ('66666666-6666-4666-8666-666666666615', 'B', 'Menolak permintaan atasan langsung tanpa alternatif solusi.', 2),
  ('66666666-6666-4666-8666-666666666615', 'C', 'Hadir di kedua acara bergantian meski tidak maksimal.', 3),
  ('66666666-6666-4666-8666-666666666615', 'D', 'Menjelaskan jadwal yang bentrok kepada atasan.', 4),
  ('66666666-6666-4666-8666-666666666615', 'E', 'Menyampaikan bentrok jadwal dengan sopan, mengonfirmasi prioritas dengan atasan, dan menyiapkan opsi pengganti agar kedua agenda berjalan lancar.', 5)
on conflict (question_id, label) do nothing;
