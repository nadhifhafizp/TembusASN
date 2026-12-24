-- =====================================================================
-- SEED 27: Penyelarasan Penuh Kisi-Kisi KepmenPANRB No. 674 Tahun 2026
-- (Ditetapkan 20 November 2026)
-- 1. Menyelaraskan penamaan sub-topik TWK ("Empat Konsensus Kebangsaan")
--    dan TKP ("Adaptasi TIK").
-- 2. Mengganti SELURUH 10 soal lama TIU "Analogi & Verbal" (yang resmi
--    ditiadakan di 674/2026) secara aman in-place menjadi soal baru TIU:
--    Penalaran Induktif, Perbandingan Kuantitatif (3 Data / Kecukupan Data),
--    dan Penalaran Matriks.
-- 3. Menambahkan 2 modul belajar lengkap 674/2026 + 6 soal baru 2026.
-- Bersifat idempoten & aman terhadap FK user_answers.
-- =====================================================================

-- 1. Penyelarasan nama sub-topik sesuai KepmenPANRB No. 674 Tahun 2026
update public.questions
set sub_topic = 'Empat Konsensus Kebangsaan'
where category = 'TWK' and sub_topic = 'Pilar Negara';

update public.materials
set sub_topic = 'Empat Konsensus Kebangsaan'
where category = 'TWK' and sub_topic = 'Pilar Negara';

update public.questions
set sub_topic = 'Adaptasi TIK'
where category = 'TKP' and sub_topic = 'TIK';

-- 2. Pembaruan in-place 10 soal TIU lama ("Analogi & Verbal") menjadi subtes baru 674/2026

-- [1/10] 88888888-8888-4888-8888-888888880031 -> Penalaran Induktif
update public.questions
set
  sub_topic = 'Penalaran Induktif',
  question_text = 'Pada lima instansi pemerintah yang menerapkan antrean daring dan tanda tangan elektronik sejak 2025, rata-rata waktu layanan berkurang 42% dan indeks kepuasan masyarakat naik dari 79 menjadi 91. Kesimpulan induktif yang paling tepat berdasarkan data tersebut adalah...',
  explanation = 'Penalaran induktif menarik generalisasi rasional dari pola kasus empiris tanpa melampaui bukti. Dari 5 instansi yang mendigitalisasi layanan, keduanya menunjukkan percepatan waktu dan kenaikan kepuasan, sehingga kesimpulan paling tepat adalah digitalisasi layanan publik cenderung mempercepat pelayanan dan meningkatkan kepuasan masyarakat.'
where id = '88888888-8888-4888-8888-888888880031';

update public.options set option_text = 'Seluruh instansi yang belum menggunakan antrean daring pasti tidak memuaskan masyarakat.', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880031' and label = 'A';
update public.options set option_text = 'Digitalisasi proses layanan publik cenderung mempercepat waktu pelayanan dan meningkatkan kepuasan masyarakat.', score_weight = 5 where question_id = '88888888-8888-4888-8888-888888880031' and label = 'B';
update public.options set option_text = 'Tanda tangan elektronik merupakan satu-satunya faktor yang menaikkan indeks kepuasan masyarakat.', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880031' and label = 'C';
update public.options set option_text = 'Pengurangan waktu layanan 42% akan selalu menghasilkan indeks kepuasan tepat 91 di semua daerah.', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880031' and label = 'D';
update public.options set option_text = 'Antrean tatap muka harus dihapus total di seluruh wilayah Indonesia tanpa pengecualian.', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880031' and label = 'E';

-- [2/10] 88888888-8888-4888-8888-888888880032 -> Penalaran Induktif
update public.questions
set
  sub_topic = 'Penalaran Induktif',
  question_text = 'Selama empat kuartal berturut-turut, unit kerja yang menjalankan rotasi tugas rutin dan rapat evaluasi mingguan mencatat penurunan tingkat kesalahan dokumen sebesar 15%, 22%, 28%, dan 35%. Kesimpulan induktif yang paling kuat adalah...',
  explanation = 'Tren penurunan kesalahan dokumen secara konsisten (15% -> 22% -> 28% -> 35%) pada unit yang menerapkan rotasi dan evaluasi rutin menunjukkan korelasi positif antara praktik tersebut dan ketelitian kerja tim.'
where id = '88888888-8888-4888-8888-888888880032';

update public.options set option_text = 'Pada kuartal kelima tingkat kesalahan dokumen pasti menjadi tepat 0%.', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880032' and label = 'A';
update public.options set option_text = 'Rapat evaluasi mingguan lebih penting daripada rotasi tugas rutin.', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880032' and label = 'B';
update public.options set option_text = 'Evaluasi rutin dan rotasi tugas berkorelasi positif dengan peningkatan ketelitian kerja tim.', score_weight = 5 where question_id = '88888888-8888-4888-8888-888888880032' and label = 'C';
update public.options set option_text = 'Unit kerja lain tidak mungkin memiliki tingkat kesalahan dokumen yang rendah.', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880032' and label = 'D';
update public.options set option_text = 'Kesalahan dokumen hanya disebabkan oleh kurangnya rapat mingguan.', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880032' and label = 'E';

-- [3/10] 88888888-8888-4888-8888-888888880033 -> Perbandingan Kuantitatif (3 Data)
update public.questions
set
  sub_topic = 'Perbandingan Kuantitatif',
  question_text = 'Diketahui tiga kuantitas berikut: P = 3/4 dari 80, Q = 40% dari 150, dan R = 25% dari 220. Hubungan yang paling tepat antara P, Q, dan R adalah...',
  explanation = 'Hitung masing-masing: P = (3/4) x 80 = 60; Q = 0,40 x 150 = 60; R = 0,25 x 220 = 55. Jadi hubungan yang benar adalah P = Q > R.'
where id = '88888888-8888-4888-8888-888888880033';

update public.options set option_text = 'P > Q > R', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880033' and label = 'A';
update public.options set option_text = 'Q > P > R', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880033' and label = 'B';
update public.options set option_text = 'P = R < Q', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880033' and label = 'C';
update public.options set option_text = 'P = Q > R', score_weight = 5 where question_id = '88888888-8888-4888-8888-888888880033' and label = 'D';
update public.options set option_text = 'R > P = Q', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880033' and label = 'E';

-- [4/10] 88888888-8888-4888-8888-888888880034 -> Perbandingan Kuantitatif (Kecukupan Data)
update public.questions
set
  sub_topic = 'Perbandingan Kuantitatif',
  question_text = 'Berapakah luas persegi panjang ABCD? Putuskan apakah pernyataan (1) dan (2) berikut cukup untuk menjawab pertanyaan tersebut. (1) Keliling persegi panjang ABCD adalah 36 cm. (2) Selisih panjang dan lebarnya adalah 4 cm.',
  explanation = 'Dari (1): 2(p + l) = 36 -> p + l = 18 (belum cukup sendiri). Dari (2): p - l = 4 (belum cukup sendiri). Jika digabungkan: 2p = 22 -> p = 11 cm dan l = 7 cm, sehingga Luas = 11 x 7 = 77 cm2. Jadi dua pernyataan bersama-sama cukup, tetapi satu saja tidak cukup.'
where id = '88888888-8888-4888-8888-888888880034';

update public.options set option_text = 'Pernyataan (1) SAJA cukup, tetapi pernyataan (2) SAJA tidak cukup.', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880034' and label = 'A';
update public.options set option_text = 'Pernyataan (2) SAJA cukup, tetapi pernyataan (1) SAJA tidak cukup.', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880034' and label = 'B';
update public.options set option_text = 'DUA pernyataan BERSAMA-SAMA cukup, tetapi SATU pernyataan SAJA tidak cukup.', score_weight = 5 where question_id = '88888888-8888-4888-8888-888888880034' and label = 'C';
update public.options set option_text = 'Pernyataan (1) SAJA cukup dan pernyataan (2) SAJA cukup.', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880034' and label = 'D';
update public.options set option_text = 'Pernyataan (1) dan pernyataan (2) tidak cukup untuk menjawab pertanyaan.', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880034' and label = 'E';

-- [5/10] 88888888-8888-4888-8888-888888880035 -> Penalaran Matriks
update public.questions
set
  sub_topic = 'Penalaran Matriks',
  question_text = 'Perhatikan matriks pola 3x3 berikut: Baris 1: [2▲] [4■] [6●] | Baris 2: [5■] [7●] [9▲] | Baris 3: [8●] [10▲] [ ? ]. Elemen yang tepat untuk menggantikan tanda tanya (?) adalah...',
  explanation = 'Pola angka: setiap geser ke kanan bertambah +2 (8 -> 10 -> 12) dan setiap turun satu baris bertambah +3 (6 -> 9 -> 12). Pola simbol: tiap baris dan tiap kolom memuat tepat satu ▲, satu ■, dan satu ●. Karena baris 3 dan kolom 3 sudah memuat ● dan ▲, simbol yang tersisa adalah ■. Jadi jawabannya 12■.'
where id = '88888888-8888-4888-8888-888888880035';

update public.options set option_text = '12▲', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880035' and label = 'A';
update public.options set option_text = '12■', score_weight = 5 where question_id = '88888888-8888-4888-8888-888888880035' and label = 'B';
update public.options set option_text = '12●', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880035' and label = 'C';
update public.options set option_text = '11■', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880035' and label = 'D';
update public.options set option_text = '13●', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880035' and label = 'E';

-- [6/10] 22222222-2222-4222-8222-222222222219 -> Penalaran Induktif
update public.questions
set
  sub_topic = 'Penalaran Induktif',
  question_text = 'Setiap kali simulasi keamanan siber dilaksanakan secara berkala di Kementerian A, B, dan C, persentase pegawai yang mengklik tautan phishing turun dari 24% menjadi di bawah 4% dalam tiga bulan. Kesimpulan induktif yang paling tepat adalah...',
  explanation = 'Hasil seragam di tiga kementerian menunjukkan pola bahwa edukasi dan simulasi keamanan siber berkala efektif menekan risiko kebocoran akibat phishing pada pegawai instansi pemerintah.'
where id = '22222222-2222-4222-8222-222222222219';

update public.options set option_text = 'Edukasi keamanan siber berkala efektif menekan risiko pegawai terjebak tautan phishing.', score_weight = 5 where question_id = '22222222-2222-4222-8222-222222222219' and label = 'A';
update public.options set option_text = 'Setelah tiga bulan pelatihan, instansi pemerintah tidak lagi memerlukan firewall.', score_weight = 0 where question_id = '22222222-2222-4222-8222-222222222219' and label = 'B';
update public.options set option_text = 'Sebanyak 4% pegawai di semua instansi pasti tetap mengklik tautan phishing.', score_weight = 0 where question_id = '22222222-2222-4222-8222-222222222219' and label = 'C';
update public.options set option_text = 'Serangan phishing hanya menargetkan Kementerian A, B, dan C.', score_weight = 0 where question_id = '22222222-2222-4222-8222-222222222219' and label = 'D';
update public.options set option_text = 'Pegawai yang tidak ikut simulasi pasti menjadi pelaku kebocoran data.', score_weight = 0 where question_id = '22222222-2222-4222-8222-222222222219' and label = 'E';

-- [7/10] 44444444-4444-4444-8444-444444444406 -> Perbandingan Kuantitatif (3 Data)
update public.questions
set
  sub_topic = 'Perbandingan Kuantitatif',
  question_text = 'Diketahui x = 6 dan y = 4. Jika A = x^2 - y^2, B = (x - y)^2, dan C = 2xy - 28, maka perbandingan yang tepat adalah...',
  explanation = 'Hitung tiap nilai: A = 36 - 16 = 20; B = (6 - 4)^2 = 4; C = 2(6)(4) - 28 = 48 - 28 = 20. Maka hubungan yang benar adalah A = C > B.'
where id = '44444444-4444-4444-8444-444444444406';

update public.options set option_text = 'A > C > B', score_weight = 0 where question_id = '44444444-4444-4444-8444-444444444406' and label = 'A';
update public.options set option_text = 'C > A > B', score_weight = 0 where question_id = '44444444-4444-4444-8444-444444444406' and label = 'B';
update public.options set option_text = 'A = B < C', score_weight = 0 where question_id = '44444444-4444-4444-8444-444444444406' and label = 'C';
update public.options set option_text = 'B > A = C', score_weight = 0 where question_id = '44444444-4444-4444-8444-444444444406' and label = 'D';
update public.options set option_text = 'A = C > B', score_weight = 5 where question_id = '44444444-4444-4444-8444-444444444406' and label = 'E';

-- [8/10] 55555555-5555-4555-8555-555555555510 -> Perbandingan Kuantitatif (Kecukupan Data)
update public.questions
set
  sub_topic = 'Perbandingan Kuantitatif',
  question_text = 'Apakah bilangan bulat positif n habis dibagi 6? Putuskan kecukupan pernyataan berikut: (1) n habis dibagi 12. (2) n adalah bilangan genap yang lebih besar dari 4.',
  explanation = 'Pernyataan (1): setiap kelipatan 12 pasti habis dibagi 6 (karena 12 = 2 x 6), sehingga (1) SAJA sudah cukup memastikan jawaban "Ya". Pernyataan (2): bilangan genap > 4 bisa 6 (habis dibagi 6) atau 8 (tidak habis dibagi 6), sehingga (2) SAJA tidak cukup.'
where id = '55555555-5555-4555-8555-555555555510';

update public.options set option_text = 'Pernyataan (1) SAJA cukup, tetapi pernyataan (2) SAJA tidak cukup.', score_weight = 5 where question_id = '55555555-5555-4555-8555-555555555510' and label = 'A';
update public.options set option_text = 'Pernyataan (2) SAJA cukup, tetapi pernyataan (1) SAJA tidak cukup.', score_weight = 0 where question_id = '55555555-5555-4555-8555-555555555510' and label = 'B';
update public.options set option_text = 'DUA pernyataan BERSAMA-SAMA cukup, tetapi SATU pernyataan SAJA tidak cukup.', score_weight = 0 where question_id = '55555555-5555-4555-8555-555555555510' and label = 'C';
update public.options set option_text = 'Pernyataan (1) SAJA cukup dan pernyataan (2) SAJA cukup.', score_weight = 0 where question_id = '55555555-5555-4555-8555-555555555510' and label = 'D';
update public.options set option_text = 'Pernyataan (1) dan pernyataan (2) tidak cukup untuk menjawab pertanyaan.', score_weight = 0 where question_id = '55555555-5555-4555-8555-555555555510' and label = 'E';

-- [9/10] 99999999-2023-4999-8999-999999990011 -> Penalaran Matriks
update public.questions
set
  sub_topic = 'Penalaran Matriks',
  question_text = 'Perhatikan matriks bilangan 3x3 berikut: Baris 1: [3] [5] [8] | Baris 2: [4] [7] [11] | Baris 3: [6] [9] [ ? ]. Bilangan yang tepat untuk mengisi tanda tanya (?) adalah...',
  explanation = 'Pada setiap baris, kolom ke-3 merupakan hasil penjumlahan kolom ke-1 dan kolom ke-2: 3 + 5 = 8, 4 + 7 = 11, sehingga pada baris ke-3 nilainya adalah 6 + 9 = 15.'
where id = '99999999-2023-4999-8999-999999990011';

update public.options set option_text = '12', score_weight = 0 where question_id = '99999999-2023-4999-8999-999999990011' and label = 'A';
update public.options set option_text = '13', score_weight = 0 where question_id = '99999999-2023-4999-8999-999999990011' and label = 'B';
update public.options set option_text = '14', score_weight = 0 where question_id = '99999999-2023-4999-8999-999999990011' and label = 'C';
update public.options set option_text = '15', score_weight = 5 where question_id = '99999999-2023-4999-8999-999999990011' and label = 'D';
update public.options set option_text = '16', score_weight = 0 where question_id = '99999999-2023-4999-8999-999999990011' and label = 'E';

-- [10/10] 33333333-2025-4333-8333-333333330017 -> Penalaran Induktif
update public.questions
set
  sub_topic = 'Penalaran Induktif',
  question_text = 'Tiga daerah percontohan yang menerapkan pemantauan stok pangan berbasis data real-time berhasil menjaga fluktuasi harga beras di bawah 3%, sementara daerah pembanding tanpa sistem tersebut mengalami fluktuasi 11% hingga 16%. Kesimpulan induktif yang paling tepat adalah...',
  explanation = 'Berdasarkan perbandingan konsisten antara tiga daerah percontohan dan daerah pembanding, sistem pemantauan stok pangan real-time berpotensi besar membantu menjaga stabilitas harga pangan di daerah lain.'
where id = '33333333-2025-4333-8333-333333330017';

update public.options set option_text = 'Fluktuasi harga beras di semua provinsi tidak dipengaruhi faktor cuaca.', score_weight = 0 where question_id = '33333333-2025-4333-8333-333333330017' and label = 'A';
update public.options set option_text = 'Daerah tanpa sistem real-time pasti mengalami kelangkaan pangan total.', score_weight = 0 where question_id = '33333333-2025-4333-8333-333333330017' and label = 'B';
update public.options set option_text = 'Pemantauan stok pangan real-time berpotensi besar mendukung stabilitas harga pangan di daerah lain.', score_weight = 5 where question_id = '33333333-2025-4333-8333-333333330017' and label = 'C';
update public.options set option_text = 'Harga beras di tiga daerah percontohan selalu sama sepanjang tahun.', score_weight = 0 where question_id = '33333333-2025-4333-8333-333333330017' and label = 'D';
update public.options set option_text = 'Hanya komoditas beras yang dapat dipantau menggunakan data real-time.', score_weight = 0 where question_id = '33333333-2025-4333-8333-333333330017' and label = 'E';

-- 3. Tambah 2 Modul Belajar Resmi KepmenPANRB No. 674 Tahun 2026
insert into public.materials (
  id, category, sub_topic, title, slug, content_markdown,
  estimated_read_minutes, is_published
)
values
  (
    '67400000-0000-4674-8674-000000000001',
    'TWK',
    'Empat Konsensus Kebangsaan',
    'Panduan Resmi SKD CPNS 2026 (KepmenPANRB No. 674 Tahun 2026): Kisi-Kisi & Perubahan Baru',
    'panduan-resmi-skd-kepmenpanrb-674-2026',
    '## 1. Ringkasan KepmenPANRB No. 674 Tahun 2026
Ditetapkan pada **20 November 2026**, **Keputusan Menteri PANRB Nomor 674 Tahun 2026** mengatur mekanisme seleksi CPNS dan Nilai Ambang Batas SKD Tahun Anggaran 2026:
- **Jumlah Soal:** 110 soal (30 TWK, 35 TIU, 45 TKP).
- **Durasi:** 100 menit (130 menit khusus disabilitas sensorik netra jalur khusus disabilitas).
- **Nilai Ambang Batas Umum:** TWK >= **65**, TIU >= **80**, TKP >= **166**.
- **Jalur Khusus:** Cumlaude & Diaspora (Total >= **311**, TIU >= **85**); Disabilitas & Putra/Putri Papua (Total >= **286**, TIU >= **60**).

## 2. Perubahan Kisi-Kisi Penting di 2026
| Subtes | Perubahan Utama pada KepmenPANRB 674/2026 |
|---|---|
| **TWK** | Penguatan **Empat Konsensus Kebangsaan** (Pancasila, UUD 1945, NKRI, Bhinneka Tunggal Ika), Nasionalisme, Integritas, Bela Negara, dan Bahasa Indonesia resmi. |
| **TIU** | **Analogi Kata & Ketidaksamaan Gambar DITIADAKAN.** Diganti dan diperluas ke **Penalaran Induktif**, **Perbandingan Kuantitatif (2-3 data & Kecukupan Data)**, serta **Penalaran Matriks**. |
| **TKP** | Penekanan khusus pada **Adaptasi Perkembangan TIK** selain Pelayanan Publik, Jejaring Kerja, Sosial Budaya, Profesionalisme, dan Anti-Radikalisme (ASN BerAKHLAK). |

## 3. Strategi Manajemen Waktu 100 Menit
- **TWK (30 soal):** targetkan 22-25 menit (fokus studi kasus implementasi nilai, bukan hafalan tanggal).
- **TIU (35 soal):** targetkan 40-45 menit (kerjakan berhitung/deret cepat dulu, baru kecukupan data, analitis, dan matriks).
- **TKP (45 soal):** targetkan 30-35 menit (jangan pernah mengosongkan soal TKP karena semua opsi bernilai 1-5).',
    10,
    true
  ),
  (
    '67400000-0000-4674-8674-000000000002',
    'TIU',
    'Penalaran Induktif',
    'Modul Lengkap TIU Baru 2026: Penalaran Induktif, Kecukupan Data & Penalaran Matriks',
    'tiu-baru-2026-induktif-kecukupan-data-matriks',
    '## 1. Penalaran Induktif (Subtes Baru Verbal 674/2026)
Berbeda dengan **silogisme deduktif** (umum -> khusus yang pasti 100%), **penalaran induktif** menarik kesimpulan paling masuk akal dari **kumpulan data, tren, atau kasus spesifik**.

**Aturan Emas Menjawab Soal Penalaran Induktif:**
1. **Hindari kata ekstrem** seperti *"pasti"*, *"seluruh"*, *"satu-satunya"*, atau *"tidak mungkin"* jika data hanya berasal dari sampel beberapa kasus.
2. **Pilih kalimat yang proporsional** seperti *"cenderung"*, *"berkorelasi positif"*, atau *"berpotensi besar"*.
3. **Jangan menambah asumsi di luar teks** (faktor penyebab yang tidak disebut dalam premis).

## 2. Perbandingan Kuantitatif 3 Data & Kecukupan Data (Numerik 674/2026)
Pada format **Kecukupan Data (Data Sufficiency)**, kamu TIDAK selalu perlu menyelesaikan perhitungan sampai tuntas, cukup cek apakah informasinya **menghasilkan tepat 1 jawaban pasti**:
- **Cek Pernyataan (1) saja:** tutup pernyataan (2). Apakah sudah cukup?
- **Cek Pernyataan (2) saja:** tutup pernyataan (1). Apakah sudah cukup?
- **Gabungkan (1) dan (2):** hanya dilakukan jika masing-masing pernyataan saja belum cukup.
- **Waspada jebakan kuadrat:** `x^2 = 16` punya DUA nilai (`4` dan `-4`), jadi belum cukup untuk menentukan nilai `x` kecuali ada syarat `x > 0`.

## 3. Penalaran Matriks (Figural 674/2026)
Pola matriks 3x3 biasanya menggabungkan **2 aturan serentak** (cek horizontal baris per baris DAN vertikal kolom per kolom):
- **Aturan Bentuk/Simbol:** prinsip *Latin Square* (tiap baris & kolom berisi 3 simbol berbeda tanpa pengulangan) atau rotasi sudut (`+45°` / `+90°`).
- **Aturan Jumlah/Angka:** penjumlahan (`kolom 1 + kolom 2 = kolom 3`), selisih tetap, atau penambahan elemen (`+1` titik tiap langkah).',
    12,
    true
  )
on conflict (id) do nothing;

-- 4. Tambah 6 Soal Baru Ekstra Sesuai Kisi-Kisi KepmenPANRB 674/2026
insert into public.questions (
  id, exam_id, batch_year, category, sub_topic, question_text, explanation, order_number
)
values
  (
    '67400000-1111-4674-8674-000000000001',
    null, 2026, 'TIU', 'Penalaran Induktif',
    'Di empat kota besar yang mengintegrasikan tarif bus dan kereta komuter dengan satu kartu elektronik, jumlah penumpang transportasi umum meningkat 28% sampai 36% dalam setahun. Kesimpulan induktif yang paling tepat adalah...',
    'Integrasi tarif dan kemudahan pembayaran di empat kota menunjukkan pola kenaikan jumlah penumpang secara konsisten, sehingga kesimpulan induktif paling proporsional adalah integrasi tarif dan pembayaran cenderung mendorong minat warga menggunakan transportasi umum.',
    101
  ),
  (
    '67400000-1111-4674-8674-000000000002',
    null, 2026, 'TIU', 'Perbandingan Kuantitatif',
    'Berapakah harga 1 buah buku tulis? Putuskan kecukupan pernyataan berikut: (1) Harga 3 buku tulis dan 2 pulpen adalah Rp50.000. (2) Harga 1 buku tulis sama dengan harga 2 pulpen.',
    'Dari (1): 3b + 2p = 50.000 (2 variabel, 1 persamaan -> belum cukup). Dari (2): b = 2p (belum ada nilai rupiah -> belum cukup). Bersama-sama: 3(2p) + 2p = 8p = 50.000 -> p = Rp6.250 dan b = Rp12.500. Jadi dua pernyataan bersama-sama cukup.',
    102
  ),
  (
    '67400000-1111-4674-8674-000000000003',
    null, 2026, 'TIU', 'Perbandingan Kuantitatif',
    'Diketahui P = 0,25 x 160, Q = (2/5) x 105, dan R = 6^2 + 3. Urutan dari yang terbesar ke yang terkecil adalah...',
    'Hitung masing-masing: P = 0,25 x 160 = 40; Q = (2/5) x 105 = 42; R = 36 + 3 = 39. Maka urutan dari terbesar ke terkecil adalah Q > P > R.',
    103
  ),
  (
    '67400000-1111-4674-8674-000000000004',
    null, 2026, 'TIU', 'Penalaran Matriks',
    'Perhatikan matriks 3x3 berikut: Baris 1: [↑ 1] [→ 2] [↓ 3] | Baris 2: [→ 2] [↓ 3] [← 4] | Baris 3: [↓ 3] [← 4] [ ? ]. Elemen yang tepat untuk menggantikan tanda tanya (?) adalah...',
    'Setiap bergeser ke kanan satu kolom, panah berputar 90 derajat searah jarum jam (↓ -> ← -> ↑) dan angkanya bertambah +1 (3 -> 4 -> 5). Jadi elemen yang tepat adalah ↑ 5.',
    104
  ),
  (
    '67400000-1111-4674-8674-000000000005',
    null, 2026, 'TWK', 'Empat Konsensus Kebangsaan',
    'Dalam rapat penyusunan standar layanan publik daerah, seorang ASN mengusulkan penyediaan panduan layanan dalam bahasa Indonesia baku disertai petugas bantu bahasa daerah bagi warga lansia setempat. Sikap ini paling mencerminkan perwujudan konsensus kebangsaan...',
    'Mengutamakan bahasa Indonesia sebagai bahasa persatuan sekaligus menghormati keragaman bahasa daerah agar semua warga terlayani setara merupakan pengamalan Bhinneka Tunggal Ika dalam kerangka Empat Konsensus Kebangsaan.',
    105
  ),
  (
    '67400000-1111-4674-8674-000000000006',
    null, 2026, 'TKP', 'Adaptasi TIK',
    'Instansi tempatmu bekerja baru saja memigrasikan sistem persuratan ke platform digital terintegrasi berbasis cloud, tetapi beberapa rekan senior merasa kewalahan dengan antarmuka barunya. Tindakan yang paling tepat kamu lakukan adalah...',
    'Adaptasi perkembangan TIK dalam TKP menuntut ASN proaktif menguasai sistem baru sekaligus membimbing rekan kerja agar transformasi digital tim berjalan lancar tanpa menghambat pelayanan.',
    106
  )
on conflict (id) do nothing;

insert into public.options (id, question_id, label, option_text, score_weight)
values
  -- Q101 Penalaran Induktif (B = 5)
  ('67400000-2222-4674-8674-000000000001', '67400000-1111-4674-8674-000000000001', 'A', 'Kemacetan di keempat kota tersebut sudah hilang sepenuhnya.', 0),
  ('67400000-2222-4674-8674-000000000002', '67400000-1111-4674-8674-000000000001', 'B', 'Integrasi tarif dan kartu elektronik cenderung mendorong masyarakat beralih ke transportasi umum.', 5),
  ('67400000-2222-4674-8674-000000000003', '67400000-1111-4674-8674-000000000001', 'C', 'Semua kota di Indonesia wajib menaikkan harga BBM agar warga naik bus.', 0),
  ('67400000-2222-4674-8674-000000000004', '67400000-1111-4674-8674-000000000001', 'D', 'Kereta komuter selalu lebih diminati daripada bus di setiap kota.', 0),
  ('67400000-2222-4674-8674-000000000005', '67400000-1111-4674-8674-000000000001', 'E', 'Kartu elektronik pasti meningkatkan penumpang tepat 36% di semua daerah.', 0),

  -- Q102 Kecukupan Data (C = 5)
  ('67400000-2222-4674-8674-000000000006', '67400000-1111-4674-8674-000000000002', 'A', 'Pernyataan (1) SAJA cukup, tetapi pernyataan (2) SAJA tidak cukup.', 0),
  ('67400000-2222-4674-8674-000000000007', '67400000-1111-4674-8674-000000000002', 'B', 'Pernyataan (2) SAJA cukup, tetapi pernyataan (1) SAJA tidak cukup.', 0),
  ('67400000-2222-4674-8674-000000000008', '67400000-1111-4674-8674-000000000002', 'C', 'DUA pernyataan BERSAMA-SAMA cukup, tetapi SATU pernyataan SAJA tidak cukup.', 5),
  ('67400000-2222-4674-8674-000000000009', '67400000-1111-4674-8674-000000000002', 'D', 'Pernyataan (1) SAJA cukup dan pernyataan (2) SAJA cukup.', 0),
  ('67400000-2222-4674-8674-000000000010', '67400000-1111-4674-8674-000000000002', 'E', 'Pernyataan (1) dan pernyataan (2) tidak cukup untuk menjawab pertanyaan.', 0),

  -- Q103 Perbandingan 3 Data (A = 5)
  ('67400000-2222-4674-8674-000000000011', '67400000-1111-4674-8674-000000000003', 'A', 'Q > P > R', 5),
  ('67400000-2222-4674-8674-000000000012', '67400000-1111-4674-8674-000000000003', 'B', 'P > Q > R', 0),
  ('67400000-2222-4674-8674-000000000013', '67400000-1111-4674-8674-000000000003', 'C', 'Q > R > P', 0),
  ('67400000-2222-4674-8674-000000000014', '67400000-1111-4674-8674-000000000003', 'D', 'R > Q > P', 0),
  ('67400000-2222-4674-8674-000000000015', '67400000-1111-4674-8674-000000000003', 'E', 'P = Q > R', 0),

  -- Q104 Penalaran Matriks (D = 5)
  ('67400000-2222-4674-8674-000000000016', '67400000-1111-4674-8674-000000000004', 'A', '→ 5', 0),
  ('67400000-2222-4674-8674-000000000017', '67400000-1111-4674-8674-000000000004', 'B', '↓ 5', 0),
  ('67400000-2222-4674-8674-000000000018', '67400000-1111-4674-8674-000000000004', 'C', '← 5', 0),
  ('67400000-2222-4674-8674-000000000019', '67400000-1111-4674-8674-000000000004', 'D', '↑ 5', 5),
  ('67400000-2222-4674-8674-000000000020', '67400000-1111-4674-8674-000000000004', 'E', '↑ 4', 0),

  -- Q105 TWK Empat Konsensus Kebangsaan (C = 5)
  ('67400000-2222-4674-8674-000000000021', '67400000-1111-4674-8674-000000000005', 'A', 'Sentralisasi penuh bahasa daerah sebagai pengganti bahasa negara', 0),
  ('67400000-2222-4674-8674-000000000022', '67400000-1111-4674-8674-000000000005', 'B', 'Otonomi khusus di bidang legislasi daerah', 0),
  ('67400000-2222-4674-8674-000000000023', '67400000-1111-4674-8674-000000000005', 'C', 'Bhinneka Tunggal Ika dalam bingkai persatuan bahasa Indonesia', 5),
  ('67400000-2222-4674-8674-000000000024', '67400000-1111-4674-8674-000000000005', 'D', 'Primordialisme untuk memprioritaskan penduduk asli daerah saja', 0),
  ('67400000-2222-4674-8674-000000000025', '67400000-1111-4674-8674-000000000005', 'E', 'Pembatasan akses layanan bagi pendatang dari luar provinsi', 0),

  -- Q106 TKP Adaptasi TIK (1..5)
  ('67400000-2222-4674-8674-000000000026', '67400000-1111-4674-8674-000000000006', 'A', 'Mempelajari panduan platform baru lebih dulu, membuat ringkasan langkah praktis, lalu mendampingi rekan senior saat jam luang agar seluruh tim cepat beradaptasi.', 5),
  ('67400000-2222-4674-8674-000000000027', '67400000-1111-4674-8674-000000000006', 'B', 'Membantu rekan senior yang bertanya secara langsung meskipun belum sempat membuat panduan tertulis.', 4),
  ('67400000-2222-4674-8674-000000000028', '67400000-1111-4674-8674-000000000006', 'C', 'Fokus menyelesaikan pekerjaan sendiri di platform baru dan menyarankan rekan senior mengikuti pelatihan resmi bagian TI.', 3),
  ('67400000-2222-4674-8674-000000000029', '67400000-1111-4674-8674-000000000006', 'D', 'Mengusulkan kepada pimpinan agar sistem manual berbasis kertas tetap dipakai paralel tanpa batas waktu.', 2),
  ('67400000-2222-4674-8674-000000000030', '67400000-1111-4674-8674-000000000006', 'E', 'Menunggu sampai seluruh rekan senior terbiasa dulu baru ikut menggunakan platform baru tersebut.', 1)
on conflict (id) do nothing;
