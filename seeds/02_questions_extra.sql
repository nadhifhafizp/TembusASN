-- =====================================================================
-- Tambahan Bank Soal SKD CPNS 2026 (25 soal baru → total 30 soal)
-- Jalankan di Supabase Dashboard -> SQL Editor setelah seed.sql.
-- Komposisi total bersama seed.sql: 10 TWK, 10 TIU, 10 TKP.
-- Bersifat idempoten (on conflict do nothing).
-- =====================================================================

insert into public.questions (
  id, exam_id, batch_year, category, sub_topic,
  question_text, explanation, order_number
)
values
  -- ======================== TWK (8 baru → total 10) ========================
  ('22222222-2222-4222-8222-222222222206', '11111111-1111-4111-8111-111111111111', 2026, 'TWK', 'Pilar Negara',
   'Di lingkungan kerja yang beragam, seorang ASN tetap mendengarkan pendapat rekan yang berbeda pandangan lalu menerima hasil keputusan rapat secara lapang dada meski usulannya tidak terpilih. Perilaku tersebut mencerminkan pengamalan Pancasila sila ke...',
   'Menghargai pendapat orang lain dalam musyawarah serta menerima hasil keputusan bersama merupakan wujud pengamalan sila ke-4 (Kerakyatan).', 6),
  ('22222222-2222-4222-8222-222222222207', '11111111-1111-4111-8111-111111111111', 2026, 'TWK', 'UUD 1945',
   'Perubahan UUD 1945 yang menetapkan anggaran pendidikan sekurang-kurangnya 20% dari APBN dan APBD disahkan pada amandemen ke...',
   'Pasal 31 ayat (4) tentang anggaran pendidikan minimal 20% ditetapkan pada Amandemen IV UUD 1945 tahun 2002.', 7),
  ('22222222-2222-4222-8222-222222222208', '11111111-1111-4111-8111-111111111111', 2026, 'TWK', 'Nasionalisme & Bela Negara',
   'Sikap membanggakan bangsa dan produk dalam negeri secara wajar namun tetap menghormati bangsa lain disebut...',
   'Nasionalisme sehat adalah mencintai bangsa sendiri tanpa merendahkan bangsa lain. Sebaliknya, chauvinisme adalah kebanggaan berlebihan yang meremehkan bangsa lain.', 8),
  ('22222222-2222-4222-8222-222222222209', '11111111-1111-4111-8111-111111111111', 2026, 'TWK', 'Nasionalisme & Bela Negara',
   'Menurut UU No. 23 Tahun 2019, menjaga kesehatan jasmani dan rohani serta terus belajar meningkatkan kompetensi merupakan wujud nilai dasar bela negara yaitu...',
   'Kemampuan awal bela negara meliputi kesiapan fisik, mental, dan peningkatan kompetensi agar siap berkontribusi bagi bangsa.', 9),
  ('22222222-2222-4222-8222-222222222210', '11111111-1111-4111-8111-111111111111', 2026, 'TWK', 'Bhinneka Tunggal Ika',
   'Menilai tradisi atau kebiasaan rekan kerja dari daerah lain semata-mata menggunakan ukuran budaya daerah sendiri disebut...',
   'Etnosentrisme adalah sikap menilai kebudayaan lain berdasarkan standar dan nilai budaya sendiri.', 10),
  ('22222222-2222-4222-8222-222222222211', '11111111-1111-4111-8111-111111111111', 2026, 'TWK', 'Sejarah & Kebangsaan',
   'Pada sidang PPKI tanggal 18 Agustus 1945, perubahan frasa pada sila pertama Piagam Jakarta menjadi "Ketuhanan Yang Maha Esa" dilakukan terutama demi...',
   'Perubahan tersebut merupakan wujud jiwa besar para pendiri bangsa untuk menjaga persatuan dan keutuhan seluruh wilayah Indonesia yang majemuk.', 11),
  ('22222222-2222-4222-8222-222222222212', '11111111-1111-4111-8111-111111111111', 2026, 'TWK', 'Bahasa Indonesia',
   'Manakah penulisan kalimat efektif yang paling tepat sesuai kaidah Bahasa Indonesia?',
   'Opsi B bebas pleonasme, memiliki subjek dan predikat jelas, serta memakai kata baku "analisis" dan "praktik".', 12),
  ('22222222-2222-4222-8222-222222222213', '11111111-1111-4111-8111-111111111111', 2026, 'TWK', 'Bahasa Indonesia',
   'Kelompok kata baku yang seluruh penulisannya benar menurut KBBI adalah...',
   'Bentuk baku yang benar adalah risiko, apotek, jadwal, dan izin (bukan resiko, apotik, jadual, ijin).', 13),

  -- ======================== TIU (8 baru → total 10) ========================
  ('22222222-2222-4222-8222-222222222214', '11111111-1111-4111-8111-111111111111', 2026, 'TIU', 'Silogisme & Logika',
   'Ingkaran (negasi) yang tepat dari pernyataan "Semua peserta tryout membawa kartu ujian" adalah...',
   'Negasi dari pernyataan berkuantor universal "Semua A adalah B" adalah "Beberapa/Ada A yang bukan B".', 14),
  ('22222222-2222-4222-8222-222222222215', '11111111-1111-4111-8111-111111111111', 2026, 'TIU', 'Numerik & Berhitung',
   'Tentukan angka berikutnya dari deret berikut: 3, 6, 12, 24, 48, ...',
   'Pola deret adalah rasio tetap ×2 pada setiap suku berikutnya: 48 × 2 = 96.', 15),
  ('22222222-2222-4222-8222-222222222216', '11111111-1111-4111-8111-111111111111', 2026, 'TIU', 'Numerik & Berhitung',
   'Tentukan angka berikutnya dari deret bertingkat: 2, 5, 10, 17, 26, ...',
   'Selisih antar suku adalah +3, +5, +7, +9 (bilangan ganjil berurutan). Selisih berikutnya adalah +11, sehingga 26 + 11 = 37.', 16),
  ('22222222-2222-4222-8222-222222222217', '11111111-1111-4111-8111-111111111111', 2026, 'TIU', 'Aritmetika Sosial',
   'Sebuah jaket seharga Rp400.000 mendapat diskon bertingkat 20% + 10%. Harga akhir yang harus dibayar adalah...',
   'Diskon bertingkat dihitung berurutan: 400.000 × 0,8 = 320.000, lalu 320.000 × 0,9 = Rp288.000 (diskon efektif 28%, bukan 30%).', 17),
  ('22222222-2222-4222-8222-222222222218', '11111111-1111-4111-8111-111111111111', 2026, 'TIU', 'Aritmetika Sosial',
   'Berapakah hasil dari 15% dari 240 ditambah 25% dari 80?',
   '15% dari 240 = 24 + 12 = 36. 25% dari 80 = 1/4 × 80 = 20. Total: 36 + 20 = 56.', 18),
  ('22222222-2222-4222-8222-222222222219', '11111111-1111-4111-8111-111111111111', 2026, 'TIU', 'Analogi & Verbal',
   'TERMOMETER : SUHU = ... : ...',
   'Kalimat penghubung: Termometer adalah alat untuk mengukur suhu. Maka pasangan sejajar adalah Barometer : Tekanan udara.', 19),
  ('22222222-2222-4222-8222-222222222220', '11111111-1111-4111-8111-111111111111', 2026, 'TIU', 'Penalaran Analitis',
   'Lima peserta (A, B, C, D, E) duduk berurutan dari kiri ke kanan. A duduk paling kiri. C duduk tepat di sebelah kanan B. E duduk di antara D dan C. Urutan duduk dari kiri ke kanan yang memenuhi adalah...',
   'A di posisi 1. Pasangan BC harus berurutan (B lalu C). E di antara C dan D menghasilkan urutan A–B–C–E–D.', 20),
  ('22222222-2222-4222-8222-222222222221', '11111111-1111-4111-8111-111111111111', 2026, 'TIU', 'Numerik & Berhitung',
   'Dua sepeda motor berangkat bersamaan dari dua kota berjarak 180 km dan saling mendekat. Kecepatan motor pertama 40 km/jam dan motor kedua 50 km/jam. Setelah berapa jam mereka berpapasan?',
   'Rumus berpapasan (berangkat bersamaan): Waktu = Jarak / (V1 + V2) = 180 / (40 + 50) = 180 / 90 = 2 jam.', 21),

  -- ======================== TKP (9 baru → total 10) ========================
  ('22222222-2222-4222-8222-222222222222', '11111111-1111-4111-8111-111111111111', 2026, 'TKP', 'Pelayanan Publik',
   'Seorang warga lanjut usia tampak kebingungan menggunakan mesin antrean digital di kantor pelayanan Anda, sementara antrean mulai cukup panjang. Tindakan Anda adalah...',
   'Pelayanan publik optimal (skor 5) bersifat proaktif, ramah, membantu langsung dengan cepat tanpa membuat warga lansia merasa terasing.', 22),
  ('22222222-2222-4222-8222-222222222223', '11111111-1111-4111-8111-111111111111', 2026, 'TKP', 'Profesionalisme & Jejaring Kerja',
   'Anda diberi tugas baru yang tenggatnya ketat, bersamaan dengan rekan tim yang tiba-tiba jatuh sakit dan meninggalkan pekerjaannya setengah jalan. Sikap terbaik Anda adalah...',
   'Skor 5 menunjukkan tanggung jawab profesional sekaligus kemampuan berkoordinasi dengan atasan agar prioritas dan kualitas kerja tetap terjaga.', 23),
  ('22222222-2222-4222-8222-222222222224', '11111111-1111-4111-8111-111111111111', 2026, 'TKP', 'Profesionalisme & Jejaring Kerja',
   'Dalam rapat lintas divisi, usulan perbaikan proses kerja Anda mendapat kritik tajam dari divisi lain. Respons terbaik Anda adalah...',
   'Skor 5 pada Jejaring Kerja menunjukkan keterbukaan terhadap masukan, fokus pada solusi bersama, dan menjaga suasana kolaboratif.', 24),
  ('22222222-2222-4222-8222-222222222225', '11111111-1111-4111-8111-111111111111', 2026, 'TKP', 'Profesionalisme & Jejaring Kerja',
   'Instansi Anda mulai menerapkan aplikasi pelaporan digital baru yang belum Anda kuasai. Beberapa rekan senior juga mengeluhkan perubahan tersebut. Langkah Anda adalah...',
   'Skor 5 pada aspek TIK menampilkan sikap adaptif, proaktif belajar mandiri, dan mau membantu rekan agar transisi digital berhasil.', 25),
  ('22222222-2222-4222-8222-222222222226', '11111111-1111-4111-8111-111111111111', 2026, 'TKP', 'Profesionalisme & Jejaring Kerja',
   'Anda dipindahtugaskan ke daerah dengan budaya dan kebiasaan masyarakat yang jauh berbeda dari daerah asal Anda. Sikap yang paling tepat adalah...',
   'Skor 5 pada Sosial Budaya menunjukkan kemampuan beradaptasi, menghormati kearifan lokal, dan tetap menjalankan tugas secara objektif.', 26),
  ('22222222-2222-4222-8222-222222222227', '11111111-1111-4111-8111-111111111111', 2026, 'TKP', 'Anti Radikalisme',
   'Di grup pesan kantor tidak resmi, seorang anggota membagikan konten yang bernada intoleran dan mengajak memusuhi kelompok tertentu. Tindakan Anda yang paling tepat adalah...',
   'Skor 5 pada Anti Radikalisme tegas menolak intoleransi, tidak memperkeruh keadaan, menjaga kerukunan, dan melaporkan melalui jalur resmi bila berlanjut.', 27),
  ('22222222-2222-4222-8222-222222222228', '11111111-1111-4111-8111-111111111111', 2026, 'TKP', 'Anti Radikalisme',
   'Anda melihat rekan kerja baru menyebarkan pandangan yang bertentangan dengan dasar negara Pancasila saat jam istirahat. Langkah Anda adalah...',
   'Pendekatan dialog tenang dan pelaporan berjenjang ke atasan apabila indikasi serius adalah respons paling tepat (skor 5).', 28),
  ('22222222-2222-4222-8222-222222222229', '11111111-1111-4111-8111-111111111111', 2026, 'TKP', 'Pengambilan Keputusan & Manajemen Waktu',
   'Tiga tugas dengan tenggat hampir bersamaan masuk ke meja Anda pagi ini. Apa langkah pertama yang paling efektif?',
   'Memetakan urgensi dan dampak tiap tugas lalu mengonfirmasi prioritas dengan atasan bila perlu menunjukkan manajemen waktu dan pengambilan keputusan optimal (skor 5).', 29),
  ('22222222-2222-4222-8222-222222222230', '11111111-1111-4111-8111-111111111111', 2026, 'TKP', 'Pengambilan Keputusan & Manajemen Waktu',
   'Sistem layanan internal mengalami gangguan mendadak saat jam sibuk dan atasan sedang tidak berada di tempat. Tindakan Anda adalah...',
   'Menjalankan langkah darurat sesuai SOP, menginformasikan status ke pengguna secara transparan, serta melaporkan perkembangan ke atasan merupakan skor 5.', 30)
on conflict (id) do nothing;

-- ======================== OPTIONS A-E ========================
insert into public.options (question_id, label, option_text, score_weight)
values
  -- TWK 6-13
  ('22222222-2222-4222-8222-222222222206', 'A', 'Sila ke-1', 0),
  ('22222222-2222-4222-8222-222222222206', 'B', 'Sila ke-2', 0),
  ('22222222-2222-4222-8222-222222222206', 'C', 'Sila ke-3', 0),
  ('22222222-2222-4222-8222-222222222206', 'D', 'Sila ke-4', 5),
  ('22222222-2222-4222-8222-222222222206', 'E', 'Sila ke-5', 0),

  ('22222222-2222-4222-8222-222222222207', 'A', 'Amandemen I', 0),
  ('22222222-2222-4222-8222-222222222207', 'B', 'Amandemen II', 0),
  ('22222222-2222-4222-8222-222222222207', 'C', 'Amandemen III', 0),
  ('22222222-2222-4222-8222-222222222207', 'D', 'Amandemen IV', 5),
  ('22222222-2222-4222-8222-222222222207', 'E', 'Sebelum amandemen', 0),

  ('22222222-2222-4222-8222-222222222208', 'A', 'Chauvinisme', 0),
  ('22222222-2222-4222-8222-222222222208', 'B', 'Etnosentrisme', 0),
  ('22222222-2222-4222-8222-222222222208', 'C', 'Nasionalisme', 5),
  ('22222222-2222-4222-8222-222222222208', 'D', 'Primordialisme', 0),
  ('22222222-2222-4222-8222-222222222208', 'E', 'Separatisme', 0),

  ('22222222-2222-4222-8222-222222222209', 'A', 'Cinta tanah air', 0),
  ('22222222-2222-4222-8222-222222222209', 'B', 'Sadar berbangsa dan bernegara', 0),
  ('22222222-2222-4222-8222-222222222209', 'C', 'Rela berkorban', 0),
  ('22222222-2222-4222-8222-222222222209', 'D', 'Setia pada Pancasila', 0),
  ('22222222-2222-4222-8222-222222222209', 'E', 'Kemampuan awal bela negara', 5),

  ('22222222-2222-4222-8222-222222222210', 'A', 'Etnosentrisme', 5),
  ('22222222-2222-4222-8222-222222222210', 'B', 'Toleransi', 0),
  ('22222222-2222-4222-8222-222222222210', 'C', 'Akulturasi', 0),
  ('22222222-2222-4222-8222-222222222210', 'D', 'Asimilasi', 0),
  ('22222222-2222-4222-8222-222222222210', 'E', 'Integrasi', 0),

  ('22222222-2222-4222-8222-222222222211', 'A', 'Mempercepat pembentukan kabinet', 0),
  ('22222222-2222-4222-8222-222222222211', 'B', 'Menjaga persatuan dan keutuhan bangsa yang majemuk', 5),
  ('22222222-2222-4222-8222-222222222211', 'C', 'Menyesuaikan dengan sistem pemerintahan parlemen', 0),
  ('22222222-2222-4222-8222-222222222211', 'D', 'Memenuhi syarat pengakuan dari negara sekutu', 0),
  ('22222222-2222-4222-8222-222222222211', 'E', 'Mengikuti struktur konstitusi negara lain', 0),

  ('22222222-2222-4222-8222-222222222212', 'A', 'Para peserta-peserta diharapkan naik ke atas panggung.', 0),
  ('22222222-2222-4222-8222-222222222212', 'B', 'Tim melakukan analisis risiko sebelum menerapkan praktik baru.', 5),
  ('22222222-2222-4222-8222-222222222212', 'C', 'Bagi semua pegawai wajib mengisi daftar hadir.', 0),
  ('22222222-2222-4222-8222-222222222212', 'D', 'Waktu dan tempat kami persilakan kepada pembicara.', 0),
  ('22222222-2222-4222-8222-222222222212', 'E', 'Hasil analisa tersebut sangat baik sekali untuk dipraktekkan.', 0),

  ('22222222-2222-4222-8222-222222222213', 'A', 'resiko, apotik, jadual, ijin', 0),
  ('22222222-2222-4222-8222-222222222213', 'B', 'risiko, apotik, jadwal, ijin', 0),
  ('22222222-2222-4222-8222-222222222213', 'C', 'risiko, apotek, jadwal, izin', 5),
  ('22222222-2222-4222-8222-222222222213', 'D', 'resiko, apotek, jadwal, izin', 0),
  ('22222222-2222-4222-8222-222222222213', 'E', 'risiko, apotek, jadual, izin', 0),

  -- TIU 14-21
  ('22222222-2222-4222-8222-222222222214', 'A', 'Semua peserta tryout tidak membawa kartu ujian.', 0),
  ('22222222-2222-4222-8222-222222222214', 'B', 'Tidak ada peserta tryout yang membawa kartu ujian.', 0),
  ('22222222-2222-4222-8222-222222222214', 'C', 'Beberapa peserta tryout tidak membawa kartu ujian.', 5),
  ('22222222-2222-4222-8222-222222222214', 'D', 'Hanya peserta tertentu yang membawa kartu ujian.', 0),
  ('22222222-2222-4222-8222-222222222214', 'E', 'Semua yang membawa kartu ujian adalah peserta.', 0),

  ('22222222-2222-4222-8222-222222222215', 'A', '72', 0),
  ('22222222-2222-4222-8222-222222222215', 'B', '84', 0),
  ('22222222-2222-4222-8222-222222222215', 'C', '90', 0),
  ('22222222-2222-4222-8222-222222222215', 'D', '96', 5),
  ('22222222-2222-4222-8222-222222222215', 'E', '108', 0),

  ('22222222-2222-4222-8222-222222222216', 'A', '35', 0),
  ('22222222-2222-4222-8222-222222222216', 'B', '36', 0),
  ('22222222-2222-4222-8222-222222222216', 'C', '37', 5),
  ('22222222-2222-4222-8222-222222222216', 'D', '38', 0),
  ('22222222-2222-4222-8222-222222222216', 'E', '39', 0),

  ('22222222-2222-4222-8222-222222222217', 'A', 'Rp280.000', 0),
  ('22222222-2222-4222-8222-222222222217', 'B', 'Rp288.000', 5),
  ('22222222-2222-4222-8222-222222222217', 'C', 'Rp290.000', 0),
  ('22222222-2222-4222-8222-222222222217', 'D', 'Rp300.000', 0),
  ('22222222-2222-4222-8222-222222222217', 'E', 'Rp312.000', 0),

  ('22222222-2222-4222-8222-222222222218', 'A', '48', 0),
  ('22222222-2222-4222-8222-222222222218', 'B', '52', 0),
  ('22222222-2222-4222-8222-222222222218', 'C', '56', 5),
  ('22222222-2222-4222-8222-222222222218', 'D', '60', 0),
  ('22222222-2222-4222-8222-222222222218', 'E', '64', 0),

  ('22222222-2222-4222-8222-222222222219', 'A', 'Jam : Waktu tidur', 0),
  ('22222222-2222-4222-8222-222222222219', 'B', 'Barometer : Tekanan udara', 5),
  ('22222222-2222-4222-8222-222222222219', 'C', 'Suhu : Panas', 0),
  ('22222222-2222-4222-8222-222222222219', 'D', 'Panjang : Meteran', 0),
  ('22222222-2222-4222-8222-222222222219', 'E', 'Listrik : Kabel', 0),

  ('22222222-2222-4222-8222-222222222220', 'A', 'A – B – C – E – D', 5),
  ('22222222-2222-4222-8222-222222222220', 'B', 'A – C – B – E – D', 0),
  ('22222222-2222-4222-8222-222222222220', 'C', 'A – D – E – B – C', 0),
  ('22222222-2222-4222-8222-222222222220', 'D', 'B – A – C – E – D', 0),
  ('22222222-2222-4222-8222-222222222220', 'E', 'A – B – E – C – D', 0),

  ('22222222-2222-4222-8222-222222222221', 'A', '1,5 jam', 0),
  ('22222222-2222-4222-8222-222222222221', 'B', '2 jam', 5),
  ('22222222-2222-4222-8222-222222222221', 'C', '2,5 jam', 0),
  ('22222222-2222-4222-8222-222222222221', 'D', '3 jam', 0),
  ('22222222-2222-4222-8222-222222222221', 'E', '3,5 jam', 0),

  -- TKP 22-30 (bobot 1 sampai 5)
  ('22222222-2222-4222-8222-222222222222', 'A', 'Memintanya membaca petunjuk yang tertempel di dekat mesin.', 2),
  ('22222222-2222-4222-8222-222222222222', 'B', 'Membiarkannya karena khawatir antrean di loket makin lambat.', 1),
  ('22222222-2222-4222-8222-222222222222', 'C', 'Menghampiri dengan ramah dan langsung membantu mengambilkan nomor antrean.', 5),
  ('22222222-2222-4222-8222-222222222222', 'D', 'Meminta warga di belakangnya membantu.', 3),
  ('22222222-2222-4222-8222-222222222222', 'E', 'Memanggil petugas keamanan untuk membantu mengambilkan nomor.', 4),

  ('22222222-2222-4222-8222-222222222223', 'A', 'Menolak membantu karena tugas sendiri sudah menumpuk.', 1),
  ('22222222-2222-4222-8222-222222222223', 'B', 'Mengerjakan kedua tugas sebisanya tanpa memberi tahu atasan.', 3),
  ('22222222-2222-4222-8222-222222222223', 'C', 'Menunggu rekan tersebut sembuh baru melanjutkan pekerjaannya.', 2),
  ('22222222-2222-4222-8222-222222222223', 'D', 'Mengambil alih sementara bagian paling mendesak saja tanpa koordinasi.', 4),
  ('22222222-2222-4222-8222-222222222223', 'E', 'Melaporkan kondisi ke atasan, memetakan prioritas, dan membantu menyelesaikan bagian kritis sesuai kapasitas.', 5),

  ('22222222-2222-4222-8222-222222222224', 'A', 'Mempertahankan usulan saya dengan nada tegas karena sudah dipersiapkan.', 2),
  ('22222222-2222-4222-8222-222222222224', 'B', 'Tersinggung dan memilih diam sepanjang sisa rapat.', 1),
  ('22222222-2222-4222-8222-222222222224', 'C', 'Menerima semua kritik agar rapat cepat selesai.', 3),
  ('22222222-2222-4222-8222-222222222224', 'D', 'Mendengarkan poin kritik dengan tenang lalu mencatat untuk ditindaklanjuti.', 4),
  ('22222222-2222-4222-8222-222222222224', 'E', 'Mengapresiasi masukan, mendiskusikan titik temunya secara objektif, dan menyempurnakan usulan bersama.', 5),

  ('22222222-2222-4222-8222-222222222225', 'A', 'Tetap memakai cara lama sampai benar-benar diwajibkan.', 1),
  ('22222222-2222-4222-8222-222222222225', 'B', 'Ikut mengeluhkan aplikasi karena belum terbiasa.', 2),
  ('22222222-2222-4222-8222-222222222225', 'C', 'Mempelajari aplikasi secukupnya saat jam kerja saja.', 3),
  ('22222222-2222-4222-8222-222222222225', 'D', 'Berlatih mandiri hingga mahir menggunakannya.', 4),
  ('22222222-2222-4222-8222-222222222225', 'E', 'Mempelajari aplikasi hingga lancar lalu berbagi panduan singkat kepada rekan yang masih kesulitan.', 5),

  ('22222222-2222-4222-8222-222222222226', 'A', 'Tetap menjaga kebiasaan lama dan membatasi interaksi di luar jam kerja.', 2),
  ('22222222-2222-4222-8222-222222222226', 'B', 'Meminta pindah kembali karena sulit beradaptasi.', 1),
  ('22222222-2222-4222-8222-222222222226', 'C', 'Berinteraksi secukupnya hanya dengan rekan kerja.', 3),
  ('22222222-2222-4222-8222-222222222226', 'D', 'Berusaha menghormati kebiasaan setempat meski terasa asing.', 4),
  ('22222222-2222-4222-8222-222222222226', 'E', 'Aktif mempelajari dan menghormati adat setempat sambil tetap menjalankan tugas secara adil dan profesional.', 5),

  ('22222222-2222-4222-8222-222222222227', 'A', 'Ikut meneruskan pesan tersebut ke grup lain.', 1),
  ('22222222-2222-4222-8222-222222222227', 'B', 'Membiarkan saja agar tidak menimbulkan keributan.', 2),
  ('22222222-2222-4222-8222-222222222227', 'C', 'Langsung keluar dari grup tanpa berkomentar.', 3),
  ('22222222-2222-4222-8222-222222222227', 'D', 'Mengingatkan secara sopan agar grup tetap menjaga etika dan kerukunan.', 4),
  ('22222222-2222-4222-8222-222222222227', 'E', 'Menolak konten tersebut dengan tenang, mengajak menjaga persatuan, dan melaporkan melalui jalur resmi jika berulang.', 5),

  ('22222222-2222-4222-8222-222222222228', 'A', 'Mengabaikan karena terjadi di luar jam kerja.', 2),
  ('22222222-2222-4222-8222-222222222228', 'B', 'Mendukung diskusi tersebut demi kebebasan berpendapat.', 1),
  ('22222222-2222-4222-8222-222222222228', 'C', 'Menghindari berinteraksi dengannya di kantor.', 3),
  ('22222222-2222-4222-8222-222222222228', 'D', 'Mengajak berdialog secara tenang untuk meluruskan pemahaman.', 4),
  ('22222222-2222-4222-8222-222222222228', 'E', 'Mengklarifikasi dengan tenang, menegaskan komitmen kebangsaan, dan melapor ke atasan bila berpotensi membahayakan.', 5),

  ('22222222-2222-4222-8222-222222222229', 'A', 'Mengerjakan tugas yang paling mudah lebih dulu.', 2),
  ('22222222-2222-4222-8222-222222222229', 'B', 'Menunda semuanya sampai bingung mana yang dimulai.', 1),
  ('22222222-2222-4222-8222-222222222229', 'C', 'Mengerjakan ketiganya sekaligus secara bergantian tanpa jadwal.', 3),
  ('22222222-2222-4222-8222-222222222229', 'D', 'Menyusun urutan berdasarkan tenggat waktu terdekat.', 4),
  ('22222222-2222-4222-8222-222222222229', 'E', 'Memetakan urgensi serta dampaknya, membuat jadwal kerja jelas, dan mengonfirmasi prioritas dengan atasan.', 5),

  ('22222222-2222-4222-8222-222222222230', 'A', 'Menutup layanan dan menunggu sampai atasan kembali.', 1),
  ('22222222-2222-4222-8222-222222222230', 'B', 'Meminta warga pulang tanpa penjelasan perkiraan waktu.', 2),
  ('22222222-2222-4222-8222-222222222230', 'C', 'Melanjutkan pencatatan manual tanpa berkoordinasi dengan tim teknis.', 3),
  ('22222222-2222-4222-8222-222222222230', 'D', 'Menghubungi tim teknis dan memberi tahu warga agar menunggu.', 4),
  ('22222222-2222-4222-8222-222222222230', 'E', 'Menjalankan prosedur darurat sesuai SOP, memberi informasi transparan kepada warga, dan melaporkan progres ke atasan.', 5)
on conflict (question_id, label) do nothing;
