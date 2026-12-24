4-- =====================================================================
-- SEED 29: Perbaikan Kualitas, Logika, & Format Seluruh Soal TIU
-- Memperbaiki 6 soal TIU yang janggal/kurang tepat + merapikan format
-- multi-baris untuk Matriks 3x3, Kecukupan Data, dan notasi pangkat (²).
-- Bersifat idempoten dan aman terhadap FK user_answers.
-- =====================================================================

-- 1. Fix soal [60] (88888888-8888-4888-8888-888888880064):
--    Soal menanyakan "bangun berikutnya serta jumlah sudut dalamnya",
--    sebelumnya opsi tidak mencantumkan besar sudut dalamnya.
update public.questions
set
  sub_topic = 'Figural',
  question_text = 'Perhatikan seri bangun datar berurutan: Segitiga, Persegi, Segilima, Segienam, ... Bangun berikutnya serta jumlah besar seluruh sudut dalamnya adalah...',
  explanation = 'Jumlah sisi bertambah +1 setiap langkah (3, 4, 5, 6 -> 7 sisi, yaitu Segitujuh). Jumlah sudut dalam segi-n adalah (n - 2) × 180° = (7 - 2) × 180° = 5 × 180° = 900°.'
where id = '88888888-8888-4888-8888-888888880064';

update public.options set option_text = 'Segitujuh (900°)', score_weight = 5 where question_id = '88888888-8888-4888-8888-888888880064' and label = 'A';
update public.options set option_text = 'Segitujuh (720°)', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880064' and label = 'B';
update public.options set option_text = 'Segidelapan (1.080°)', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880064' and label = 'C';
update public.options set option_text = 'Segitujuh (1.080°)', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880064' and label = 'D';
update public.options set option_text = 'Segidelapan (900°)', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880064' and label = 'E';

-- 2. Fix soal [61] (88888888-8888-4888-8888-888888880065):
--    Sebelumnya menanyakan teori "ketidaksamaan gambar" (ditiadakan di 674/2026).
--    Diganti menjadi soal Penalaran Matriks / Serial Figural nyata sesuai 674/2026.
update public.questions
set
  sub_topic = 'Penalaran Matriks',
  question_text = E'Perhatikan matriks pola rotasi 3×3 berikut:\nBaris 1: [▲]  [▶]  [▼]\nBaris 2: [▶]  [▼]  [◀]\nBaris 3: [▼]  [◀]  [ ? ]\nArah segitiga yang tepat untuk mengisi tanda tanya (?) adalah...',
  explanation = 'Setiap bergeser 1 kolom ke kanan (maupun turun 1 baris), segitiga berputar 90° searah jarum jam: ▲ (atas) -> ▶ (kanan) -> ▼ (bawah) -> ◀ (kiri) -> ▲ (atas). Pada baris 3: ▼ -> ◀ -> ▲.'
where id = '88888888-8888-4888-8888-888888880065';

update public.options set option_text = '▶ (menunjuk kanan)', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880065' and label = 'A';
update public.options set option_text = '▲ (menunjuk atas)', score_weight = 5 where question_id = '88888888-8888-4888-8888-888888880065' and label = 'B';
update public.options set option_text = '▼ (menunjuk bawah)', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880065' and label = 'C';
update public.options set option_text = '◀ (menunjuk kiri)', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880065' and label = 'D';
update public.options set option_text = '■ (persegi penuh)', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880065' and label = 'E';

-- 3. Fix soal [34] (88888888-8888-4888-8888-888888880038):
--    Sebelumnya opsi C hanya mengulang premis kedua mentah-mentah.
update public.questions
set
  question_text = 'Hanya pelamar yang lolos seleksi administrasi yang berhak mengikuti SKD. Tidak ada pelamar yang belum mengunggah ijazah yang lolos seleksi administrasi. Kesimpulan yang sah adalah...',
  explanation = 'Karena syarat mutlak mengikuti SKD adalah lolos administrasi, sementara pelamar yang belum mengunggah ijazah tidak lolos administrasi, maka tidak ada pelamar yang belum mengunggah ijazah yang berhak mengikuti SKD.'
where id = '88888888-8888-4888-8888-888888880038';

update public.options set option_text = 'Sebagian yang belum mengunggah ijazah boleh ikut SKD.', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880038' and label = 'A';
update public.options set option_text = 'Semua yang sudah mengunggah ijazah pasti lolos SKD.', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880038' and label = 'B';
update public.options set option_text = 'Pelamar yang belum mengunggah ijazah tidak berhak mengikuti SKD.', score_weight = 5 where question_id = '88888888-8888-4888-8888-888888880038' and label = 'C';
update public.options set option_text = 'Peserta SKD tidak perlu mengunggah ijazah.', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880038' and label = 'D';
update public.options set option_text = 'Semua pelamar yang mengunggah ijazah tidak ikut SKD.', score_weight = 0 where question_id = '88888888-8888-4888-8888-888888880038' and label = 'E';

-- 4. Fix soal [26] (66666666-6666-4666-8666-666666666610):
--    Sebelumnya definisi paragraf Bahasa Indonesia (TWK) masuk ke TIU.
--    Diubah menjadi soal TIU Penalaran Induktif murni sesuai KepmenPANRB 674/2026.
update public.questions
set
  sub_topic = 'Penalaran Induktif',
  question_text = 'Dari hasil pemantauan enam bulan di lima sekolah yang menyediakan perpustakaan digital dan jam baca 15 menit tiap pagi, skor literasi siswa meningkat rata-rata 18% dibanding semester sebelumnya. Kesimpulan induktif yang paling tepat adalah...',
  explanation = 'Data dari lima sekolah menunjukkan pola peningkatan skor literasi setelah penyediaan akses bacaan dan pembiasaan membaca rutin, sehingga kesimpulan induktif paling proporsional adalah akses bacaan dan pembiasaan membaca rutin cenderung meningkatkan kemampuan literasi siswa.'
where id = '66666666-6666-4666-8666-666666666610';

update public.options set option_text = 'Seluruh siswa di lima sekolah tersebut pasti mendapat nilai sempurna.', score_weight = 0 where question_id = '66666666-6666-4666-8666-666666666610' and label = 'A';
update public.options set option_text = 'Akses bacaan dan pembiasaan membaca rutin cenderung meningkatkan kemampuan literasi siswa.', score_weight = 5 where question_id = '66666666-6666-4666-8666-666666666610' and label = 'B';
update public.options set option_text = 'Perpustakaan cetak sudah tidak dibutuhkan lagi di sekolah mana pun.', score_weight = 0 where question_id = '66666666-6666-4666-8666-666666666610' and label = 'C';
update public.options set option_text = 'Skor literasi siswa hanya dipengaruhi oleh jam baca 15 menit.', score_weight = 0 where question_id = '66666666-6666-4666-8666-666666666610' and label = 'D';
update public.options set option_text = 'Sekolah tanpa perpustakaan digital pasti mengalami penurunan nilai.', score_weight = 0 where question_id = '66666666-6666-4666-8666-666666666610' and label = 'E';

-- 5. Fix soal [73] (33333333-2025-4333-8333-333333330018):
--    Mempertegas syarat logika agar penarikan kesimpulan 100% sah secara deduktif.
update public.questions
set
  question_text = 'Syarat memenuhi dua ambang batas awal adalah nilai TIU minimal 80 dan TWK minimal 65. Budi memperoleh nilai TIU 90 dan TWK 60. Kesimpulan yang sah adalah...'
where id = '33333333-2025-4333-8333-333333330018';

-- 6. Rapikan notasi pangkat (² / ⁵) & tata letak multi-baris untuk soal Matriks & Kecukupan Data
update public.questions
set
  question_text = 'Berapakah hasil dari (2⁵ × 2³) / 2⁴?',
  explanation = 'Hukum pangkat: 2^(5 + 3 - 4) = 2⁴ = 16.'
where id = '88888888-8888-4888-8888-888888880053';

update public.questions
set
  question_text = E'Berapakah luas persegi panjang ABCD? Putuskan kecukupan pernyataan berikut:\n(1) Keliling persegi panjang ABCD adalah 36 cm.\n(2) Selisih panjang dan lebarnya adalah 4 cm.'
where id = '88888888-8888-4888-8888-888888880034';

update public.questions
set
  question_text = E'Perhatikan matriks pola 3×3 berikut:\nBaris 1: [2▲]  [4■]  [6●]\nBaris 2: [5■]  [7●]  [9▲]\nBaris 3: [8●]  [10▲]  [ ? ]\nElemen yang tepat untuk menggantikan tanda tanya (?) adalah...'
where id = '88888888-8888-4888-8888-888888880035';

update public.questions
set
  question_text = E'Diketahui x = 6 dan y = 4.\nA = x² - y²\nB = (x - y)²\nC = 2xy - 28\nPerbandingan yang tepat antara A, B, dan C adalah...'
where id = '44444444-4444-4444-8444-444444444406';

update public.questions
set
  question_text = E'Apakah bilangan bulat positif n habis dibagi 6? Putuskan kecukupan pernyataan berikut:\n(1) n habis dibagi 12.\n(2) n adalah bilangan genap yang lebih besar dari 4.'
where id = '55555555-5555-4555-8555-555555555510';

update public.questions
set
  question_text = E'Perhatikan matriks bilangan 3×3 berikut:\nBaris 1: [3]  [5]  [8]\nBaris 2: [4]  [7]  [11]\nBaris 3: [6]  [9]  [ ? ]\nBilangan yang tepat untuk mengisi tanda tanya (?) adalah...'
where id = '99999999-2023-4999-8999-999999990011';

update public.questions
set
  question_text = E'Berapakah harga 1 buah buku tulis? Putuskan kecukupan pernyataan berikut:\n(1) Harga 3 buku tulis dan 2 pulpen adalah Rp50.000.\n(2) Harga 1 buku tulis sama dengan harga 2 pulpen.'
where id = '67400000-1111-4674-8674-000000000002';

update public.questions
set
  question_text = E'Diketahui tiga kuantitas berikut:\nP = 0,25 × 160\nQ = (2/5) × 105\nR = 6² + 3\nUrutan dari yang terbesar ke yang terkecil adalah...'
where id = '67400000-1111-4674-8674-000000000003';

update public.questions
set
  question_text = E'Perhatikan matriks 3×3 berikut:\nBaris 1: [↑ 1]  [→ 2]  [↓ 3]\nBaris 2: [→ 2]  [↓ 3]  [← 4]\nBaris 3: [↓ 3]  [← 4]  [ ? ]\nElemen yang tepat untuk menggantikan tanda tanya (?) adalah...'
where id = '67400000-1111-4674-8674-000000000004';
