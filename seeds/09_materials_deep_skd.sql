-- =====================================================================
-- Pendalaman Materi SKD (10 modul lengkap + contoh soal & pembahasan)
-- Jalankan di Supabase Dashboard -> SQL Editor (idempoten).
-- =====================================================================

insert into public.materials (
  category, sub_topic, title, slug, content_markdown,
  estimated_read_minutes, is_published
)
values
  -- ======================== TWK (4 modul mendalam) ========================
  (
    'TWK',
    'Pilar Negara',
    'Panduan Lengkap Butir Pengamalan Sila 1–5 Pancasila + Pembeda Kasus',
    'butir-pengamalan-sila-1-5-pancasila',
    $md$## Kenapa Banyak Peserta Terkecoh?
Di soal TWK terbaru, penguji jarang menanyakan hafalan bunyi butir. Yang diuji adalah **membedakan sila yang sekilas mirip** — terutama **Sila ke-2 vs Sila ke-5** dan **Sila ke-3 vs Sila ke-4**.

## Ringkasan Inti Tiap Sila
| Sila | Kata Kunci Utama | Contoh Kasus di Dunia Kerja ASN |
| --- | --- | --- |
| **1 — Ketuhanan** | Toleransi beragama, tidak memaksakan keyakinan, kebebasan beribadah | Memberi kesempatan rekan beribadah saat rapat penting |
| **2 — Kemanusiaan** | Martabat manusia, HAM, empati, anti-diskriminasi, tolong-menolong | Membantu korban bencana tanpa memandang latar belakang |
| **3 — Persatuan** | Cinta tanah air, rela berkorban, kepentingan bangsa di atas golongan | Mengutamakan kepentingan layanan nasional meski berbeda suku |
| **4 — Kerakyatan** | Musyawarah, mufakat, menghargai suara minoritas, menerima hasil rapat | Melaksanakan keputusan tim secara ikhlas meski usulan ditolak |
| **5 — Keadilan Sosial** | Pemerataan hak/kewajiban, hemat, menghargai karya orang, gotong royong | Membagi anggaran layanan merata ke daerah terpencil |

## Duel Paling Sering Muncul: Sila ke-2 vs Sila ke-5
- **Sila ke-2** fokus pada **hubungan antarindividu & martabat manusia** (kesetaraan derajat, tidak merundung, kepedulian kemanusiaan).
- **Sila ke-5** fokus pada **hak bersama, distribusi sumber daya, & keseimbangan sosial** (akses pendidikan/kesehatan merata, hidup hemat, kerja keras, menghargai karya).

## Duel Kedua: Sila ke-3 vs Sila ke-4
- **Sila ke-3** tentang **menyatukan perbedaan & kesetiaan pada NKRI** (bela negara, bangga produk lokal, bahasa persatuan).
- **Sila ke-4** tentang **proses pengambilan keputusan** (diskusi, mendengar pendapat berbeda, tidak memaksakan kehendak).

## Contoh Mini
> Seorang pejabat menolak membelanjakan anggaran kantor untuk acara seremonial mewah agar bisa dialihkan ke perbaikan fasilitas warga.
- **Jawaban:** **Sila ke-5** (tidak bergaya hidup mewah/pemborosan dan mengutamakan kesejahteraan bersama). $md$,
    7,
    true
  ),
  (
    'TWK',
    'UUD 1945',
    'Pasal-Pasal Favorit UUD 1945 yang Paling Sering Keluar di SKD',
    'pasal-favorit-uud-1945-skd',
    $md$## Daftar Pasal Wajib Kuasai
Tidak perlu menghafal seluruh pasal — prioritaskan pasal yang berulang kali dijadikan dasar soal penalaran:

| Pasal | Isi Pokok | Catatan Ujian |
| --- | --- | --- |
| **Pasal 1 (1–3)** | NKRI berbentuk republik; kedaulatan rakyat; negara hukum | Indonesia = *rechtsstaat* (negara hukum) |
| **Pasal 7** | Masa jabatan Presiden/Wapres 5 tahun, maks 2 periode | Hasil Amandemen I (1999) |
| **Pasal 18** | Pemerintahan daerah & otonomi daerah seluas-luasnya | Kecuali urusan absolut pusat |
| **Pasal 23E** | BPK memeriksa pengelolaan keuangan negara | Laporan diserahkan ke DPR, DPD, DPRD |
| **Pasal 24A / 24B / 24C** | Kewenangan MA, KY, dan MK | MA uji di bawah UU; MK uji UU vs UUD |
| **Pasal 27 (3)** | Hak dan kewajiban warga dalam pembelaan negara | Dasar konstitusional Bela Negara |
| **Pasal 28A–28J** | Hak Asasi Manusia (HAM) | Pasal 28J: pembatasan HAM oleh UU |
| **Pasal 30** | Usaha pertahanan (TNI) dan keamanan (Polri) | Sistem hankamrata |
| **Pasal 31 (4)** | Anggaran pendidikan minimal 20% APBN/APBD | Hasil Amandemen IV (2002) |
| **Pasal 33** | Perekonomian disusun berdasar asas kekeluargaan | Cabang produksi penting dikuasai negara |
| **Pasal 34** | Fakir miskin & anak terlantar dipelihara negara | Jaminan sosial & fasilitas kesehatan |

## Trik Menghafal Cepat
Kelompokkan per tema: **23 = Keuangan**, **24 = Peradilan**, **27–28 = Hak Warga & HAM**, **30 = Hankam**, **31–32 = Pendidikan & Budaya**, **33–34 = Ekonomi & Kesejahteraan**. $md$,
    6,
    true
  ),
  (
    'TWK',
    'Nasionalisme & Bela Negara',
    'Cara Menganalisis Soal Penalaran TWK (Integritas, Anti-Korupsi, & Studi Kasus)',
    'strategi-penalaran-kasus-twk',
    $md$## Kenapa Soal TWK Terasa Seperti TKP?
Soal TWK modern sering berbentuk **paragraf cerita** panjang. Kunci menjawabnya: temukan **nilai inti** yang sedang diuji sebelum membaca opsi!

## Pemetaan Nilai Inti ke Jawaban
1. **Jika soal membahas suap, gratifikasi, atau laporan dimanipulasi** → cari kata kunci **Integritas** (menolak tegas, jujur, patuh prosedur, lapor melalui jalur resmi).
2. **Jika soal membahas konflik kepentingan keluarga/teman** → pilih opsi yang **profesional & netral** (memperlakukan sama rata).
3. **Jika soal membahas pelestarian budaya atau produk lokal** → arahkan ke **Nasionalisme / Cinta Tanah Air**.
4. **Jika soal membahas penegakan hukum atau aturan negara** → arahkan ke **Sadar Berbangsa dan Bernegara**.

## 3 Ciri Opsi Pengecoh di TWK
- Terlihat baik secara emosional, tetapi **melanggar aturan hukum/SOP** (misal memalsukan tanda tangan agar warga cepat terbantu).
- Terlalu **pasif** (diam saja demi menghindari konflik).
- Mengandung **sikap ekstrem / menyalahkan pihak lain tanpa solusi**.

## Latihan Cepat Analisis
> Saat mengaudit dana kegiatan, Anda menemukan selisih kecil yang ternyata dipakai rekan untuk kebutuhan mendadak pribadi dengan janji akan dikembalikan besok.
- Menutupi karena nilainya kecil → **Salah** (melanggar integritas).
- Melaporkan secara objektif dan meminta pengembalian sesuai prosedur → **Benar**. $md$,
    6,
    true
  ),
  (
    'TWK',
    'Bahasa Indonesia',
    'EYD V Lengkap: Tanda Baca, Kata Depan, dan Huruf Miring/Kapital',
    'eyd-v-tanda-baca-kata-depan',
    $md$## 1. Membedakan "di-" Imbuhan vs "di" Kata Depan
- **Digabung (imbuhan pasif):** dapat diubah menjadi bentuk aktif *me-*: `dibaca` (membaca), `ditulis` (menulis), `diproses` (memproses).
- **Dipisah (kata depan tempat/arah):** `di kantor`, `di atas`, `di luar`, `ke rumah`, `dari Bandung`.

## 2. Koma Sebelum Kata Hubung
- **Wajib pakai koma sebelum:** `tetapi`, `melainkan`, `sedangkan`, `namun` (di awal kalimat: *Namun,*).
- **Tidak perlu koma sebelum:** `dan`, `atau` jika hanya menghubungkan 2 hal; **pakai koma** pada rincian ≥3 hal (*kopi, teh, dan susu*).
- **Koma wajib** setelah konjungsi antarkalimat di awal kalimat: *Oleh karena itu,*, *Selain itu,*, *Dengan demikian,*.

## 3. Kesalahan Huruf Kapital Paling Umum
- *Bahasa Indonesia* (kapital pada **Indonesia**, kecil pada **bahasa**).
- *Garam Inggris / pisang ambon* (nama daerah yang menjadi jenis barang → **huruf kecil**).
- *Perang Diponegoro*, *Hari Pendidikan Nasional*, *Selat Sunda* → **kapital**.
- *Kementerian Keuangan*, *Rapat Paripurna* → **kapital**.

## 4. Kata Baku Tambahan yang Sering Muncul
`aktif`–`aktivitas`, `efektif`–`efektivitas`, `kualitas`, `kuantitas`, `kuitansi`, `metode`, `nasihat`, `objek`, `subjek`, `sistem`, `teknik`, `trotoar`, `ubah` (bukan *rubah*). $md$,
    6,
    true
  ),

  -- ======================== TIU (4 modul mendalam) ========================
  (
    'TIU',
    'Numerik & Berhitung',
    'Bedah Lengkap 6 Pola Deret Angka & Deret Huruf + Contoh',
    'bedah-6-pola-deret-angka-huruf',
    $md$## 6 Pola Deret yang Mencakup 95% Soal TIU
1. **Aritmetika (selisih tetap):** `4, 9, 14, 19, 24` (+5) → berikutnya **`29`**.
2. **Geometri (rasio tetap):** `2, 6, 18, 54` (×3) → berikutnya **`162`**.
3. **Deret Bertingkat:** `3, 5, 9, 15, 23`
   - Selisih 1: `+2, +4, +6, +8` → selisih berikutnya `+10` → **`33`**.
4. **Deret Lompat 2 (dua deret disisipkan):** `10, 2, 12, 5, 14, 8, ...`
   - Ganjil: `10, 12, 14` (+2) → **`16`**.
   - Genap: `2, 5, 8` (+3).
5. **Fibonacci (jumlah 2 suku sebelumnya):** `2, 3, 5, 8, 13` → `8 + 13 =` **`21`**.
6. **Kuadrat / Kubik:** `1, 4, 9, 16, 25` (`n²`) atau `1, 8, 27, 64` (`n³`).

## Trik Deret Huruf
Konversi huruf ke angka **hanya titik patokan utama** (tidak perlu tulis semua!):
- **E = 5**, **J = 10**, **O = 15**, **T = 20**, **Y = 25** (*hafalan "EJOTY"*).
- Contoh: `C, F, I, L, ...` → `3, 6, 9, 12` (+3) → `15` = **`O`**.

## Manajemen Waktu
Jika dalam **40 detik** pola belum terlihat, tandai **Ragu-ragu** dan lanjut ke soal berikutnya. Kembali lagi di akhir sesi dengan pikiran segar. $md$,
    6,
    true
  ),
  (
    'TIU',
    'Aritmetika Sosial',
    'Trik Hitung Cepat Persen, Pecahan, Rasio, dan Soal Cerita',
    'trik-hitung-cepat-persen-rasio',
    $md$## Pecah Persentase Jadi Blok Mudah
Jangan mengalikan desimal panjang. Gunakan blok **`10%`**, **`5%`**, dan **`1%`**:
- `10%` → geser koma 1 digit ke kiri (`10% × 360 = 36`).
- `5%` → setengah dari `10%` (`5% × 360 = 18`).
- `1%` → geser koma 2 digit ke kiri (`1% × 360 = 3,6`).
- Maka `16% × 360` = `36 + 18 + 3,6` = **`57,6`**.

## Mencari Harga Awal Sebelum Diskon
Jika harga setelah diskon 20% adalah Rp160.000, jangan ditambah 20%!
- `80% × Harga Awal = 160.000`
- `Harga Awal = 160.000 / 0,8 =` **`Rp200.000`**.

## Rasio / Perbandingan Berjumlah
> Perbandingan uang Ani : Budi = `3 : 5`, jumlah total Rp400.000. Berapa selisih uang mereka?
- Total bagian = `3 + 5 = 8`.
- 1 bagian = `400.000 / 8 = Rp50.000`.
- Selisih bagian = `5 - 3 = 2` → `2 × 50.000 =` **`Rp100.000`**.

## Kerja Bersama (Pipa / Pekerja)
- Rumus 2 pihak: `Waktu Bersama = (A × B) / (A + B)`.
- Contoh: Ali selesai dalam 6 jam, Budi dalam 3 jam → `(6 × 3) / (6 + 3) = 18 / 9 =` **`2 jam`**. $md$,
    6,
    true
  ),
  (
    'TIU',
    'Silogisme & Logika',
    'Panduan Lengkap Silogisme, Ekuivalensi, dan Negasi (Dengan Contoh)',
    'panduan-silogisme-ekuivalensi-negasi',
    $md$## 1. Ekuivalensi Pernyataan "Jika P, maka Q"
Sering diuji karena bentuk kalimatnya diubah meski maknanya sama:
- **`P → Q`** ekuivalen dengan **`~Q → ~P`** (*kontraposisi*).
- **`P → Q`** ekuivalen dengan **`~P atau Q`**.

> Contoh: "Jika peserta terlambat, maka tidak boleh masuk ruangan."
- Ekuivalen: "Jika peserta boleh masuk ruangan, maka peserta tidak terlambat."
- Ekuivalen lain: "Peserta tidak terlambat **atau** tidak boleh masuk ruangan."

## 2. Negasi dari "Jika P, maka Q"
- **Ingat:** negasi dari `P → Q` **bukan** `Jika ~P maka ~Q`!
- Yang benar: **`P dan ~Q`**.
- Contoh: Negasi "Jika rajin belajar maka lulus" → **"Rajin belajar tetapi (dan) tidak lulus"**.

## 3. Aturan Kuantor (Semua / Sebagian / Tidak Ada)
- `Semua A adalah B` + `Semua B adalah C` → **`Semua A adalah C`**.
- `Semua A adalah B` + `Sebagian C adalah A` → **`Sebagian C adalah B`**.
- `Sebagian A adalah B` + `Sebagian B adalah C` → **Tidak dapat ditarik kesimpulan pasti**.

## 4. Trik Cepat Diagram Venn
Bila ragu, gambar 2 lingkaran sederhana di kertas buram untuk mengecek apakah pernyataan di opsi **wajib benar** di semua kondisi atau hanya *mungkin benar*. $md$,
    6,
    true
  ),
  (
    'TIU',
    'Penalaran Analitis',
    'Contoh Terpecahkan: Soal Antrean, Jadwal, dan Meja Bundar',
    'contoh-terpecahkan-penalaran-analitis',
    $md$## Studi Kasus 1: Urutan Antrean / Gedung
> Lima divisi (P, Q, R, S, T) berada di lantai 1–5. R di lantai 5. Q tepat di atas P. T berada di lantai yang lebih rendah dari P. S di lantai 4.

**Langkah Penyelesaian:**
1. Isi slot pasti: `_ , _ , _ , S , R` (lantai 1–5).
2. Tersisa lantai 1, 2, 3 untuk P, Q, T.
3. Syarat `T < P < Q` hanya mungkin: **`T (1), P (2), Q (3), S (4), R (5)`**.

## Studi Kasus 2: Syarat "Tidak Boleh Bersebelahan"
Jika soal menyebut *"A tidak boleh bersebelahan dengan B"*, langsung **eliminasi opsi** yang menampilkan pasangan `AB` atau `BA` terlebih dahulu sebelum mengecek syarat lainnya.

## Strategi Ujian
Satu teks bacaan penalaran analitis biasanya dipakai untuk **1–3 soal berturut-turut**. Luangkan **30 detik ekstra** untuk menggambar sketsa rapi sekali saja, lalu jawab semua soal terkait dalam hitungan detik. $md$,
    5,
    true
  ),

  -- ======================== TKP (2 modul mendalam) ========================
  (
    'TKP',
    'Pelayanan Publik',
    'Membedakan Jawaban Skor 3 vs 4 vs 5 di Soal TKP (Studi Kasus Nyata)',
    'membedakan-skor-3-4-5-tkp',
    $md$## Kenapa Banyak Peserta Mentok di Skor 155–165?
Rata-rata peserta sudah berhasil menghindari skor 1–2. Yang menentukan lolos PG `166` (bahkan tembus `190+`) adalah **konsisten memilih skor 5 dibanding skor 3 atau 4**.

## Pola Pembeda Skor 3, 4, dan 5
| Skor | Ciri Utama Jawaban |
| --- | --- |
| **Skor 1–2** | Defensif, melanggar aturan, menyalahkan pihak lain, acuh tak acuh |
| **Skor 3** | Pasif-normatif, melakukan standar minimum saja atau sekadar melempar ke pihak lain |
| **Skor 4** | Sudah benar & proaktif, **tetapi** berhenti pada tindakan tunggal / untuk diri sendiri |
| **Skor 5** | Benar sesuai prosedur, **empatik**, **berkoordinasi**, dan memberi **solusi menyeluruh / pencegahan** |

## Contoh Perbandingan Langsung
> Rekan kerja lupa melampirkan dokumen penting pada laporan yang akan dikirim sore ini.
- *(Skor 3)* Memberitahunya agar ia segera memperbaikinya.
- *(Skor 4)* Mengingatkan dan mengecek kembali dokumen miliknya.
- *(Skor 5)* Mengingatkan secara sopan, membantu melengkapi agar tepat waktu, serta mengusulkan *checklist* bersama agar tidak terulang.

## Checklist 2 Detik Sebelum Klik
Tanyakan: *"Apakah opsi ini taat aturan + aktif membantu + memberi dampak paling tuntas?"* Jika ya, besar kemungkinan itu **skor 5**. $md$,
    6,
    true
  ),
  (
    'TKP',
    'Pengambilan Keputusan & Manajemen Waktu',
    'Strategi Pembagian Waktu 100 Menit untuk 110 Soal SKD Asli',
    'strategi-waktu-100-menit-110-soal',
    $md$## Target Rata-Rata per Soal
Total waktu **100 menit = 6.000 detik** untuk **110 soal** → rata-rata **±54 detik per soal**.

## Pembagian Waktu yang Terbukti Efektif
| Sesi | Jumlah Soal | Target Waktu | Alasan |
| --- | --- | --- | --- |
| **TKP** (kerjakan dulu/terakhir sesuai kenyamanan) | 45 soal | **35 menit** (±45 dtk/soal) | Tanpa hitung-hitungan; baca tenang selagi fokus segar |
| **TWK** | 30 soal | **20 menit** (±40 dtk/soal) | Fokus tangkap kata kunci nilai & pilar negara |
| **TIU** | 35 soal | **35 menit** (±60 dtk/soal) | Paling butuh waktu untuk numerik & penalaran |
| **Review Ragu-ragu** | Sisa soal | **10 menit** | Selesaikan soal ditandai & pastikan **0 soal kosong** |

## Aturan Emas di Ruang CAT
1. **Jangan pernah membiarkan soal TKP kosong!** Skor terendah TKP adalah `1`, sedangkan kosong = `0`.
2. Jika buntu lebih dari **60 detik**, pilih jawaban terbaik sementara, klik **Ragu-ragu (F)**, lalu lanjut.
3. Jaga ritme — jangan habiskan 15 menit hanya untuk 3 soal hitung-hitungan sulit. $md$,
    5,
    true
  )
on conflict (slug) do update set
  category = excluded.category,
  sub_topic = excluded.sub_topic,
  title = excluded.title,
  content_markdown = excluded.content_markdown,
  estimated_read_minutes = excluded.estimated_read_minutes,
  is_published = excluded.is_published;
