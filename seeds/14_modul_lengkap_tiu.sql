-- =====================================================================
-- MODUL LENGKAP TIU (5 Modul Mendalam — Rumus, Trik, & Contoh Terpecahkan)
-- Jalankan di Supabase Dashboard -> SQL Editor (idempoten).
-- =====================================================================

insert into public.materials (
  category, sub_topic, title, slug, content_markdown,
  estimated_read_minutes, is_published
)
values
  (
    'TIU',
    'Silogisme & Logika',
    'Modul Lengkap TIU Verbal: Analogi, Silogisme, Ekuivalensi, & Negasi',
    'tiu-lengkap-verbal-silogisme-analogi',
    $md$## 1. Teknik Presisi Analogi Kata
Kunci analogi bukan menebak kata yang "terasa mirip", melainkan membuat **kalimat penghubung tunggal yang spesifik** dan mengecek **arah kiri ke kanan**.

| Jenis Hubungan | Contoh Soal | Kalimat Penghubung |
| --- | --- | --- |
| **Alat – Fungsi** | `Stetoskop : Detak jantung` | Stetoskop adalah alat untuk memeriksa detak jantung |
| **Sebab – Akibat** | `Gempa : Tsunami` | Gempa bawah laut dapat memicu tsunami |
| **Bagian – Keseluruhan** | `Halaman : Buku` | Halaman merupakan bagian penyusun buku |
| **Profesi – Hasil** | `Arsitek : Rancangan bangunan` | Arsitek menghasilkan rancangan bangunan |
| **Intensitas / Tingkatan** | `Gerimis : Hujan deras` | Hujan deras intensitasnya lebih kuat dari gerimis |
| **Sinonim / Antonim** | `Cermat : Teliti` / `Fana : Abadi` | Kata pertama bersinonim / berlawanan makna dengan kata kedua |

*Jebakan paling sering:* urutan terbalik! Jika soal `Bahan : Produk` (*Kayu : Meja*), maka `Roti : Tepung` adalah salah arah.

## 2. Hukum Baku Penarikan Kesimpulan (Silogisme)
Jangan pernah memasukkan "pengetahuan umum pribadi" — simpulkan **hanya dari premis yang tertulis**.

1. **Modus Ponens:** `Jika P → Q` dan `P terjadi` ⇒ **`Q`**.
2. **Modus Tollens:** `Jika P → Q` dan `~Q terjadi` ⇒ **`~P`**.
3. **Silogisme Hipotetik (Rantai):** `P → Q` dan `Q → R` ⇒ **`P → R`** (dan kontraposisinya `~R → ~P`).
4. **Silogisme Kuantor:**
   - `Semua A adalah B` + `Semua B adalah C` ⇒ **`Semua A adalah C`**.
   - `Semua A adalah B` + `Sebagian A adalah C` ⇒ **`Sebagian C adalah B`** (atau `Sebagian B adalah C`).
   - `Semua A adalah B` + `Tidak ada B yang C` ⇒ **`Tidak ada A yang C`**.
   - `Sebagian A adalah B` + `Sebagian B adalah C` ⇒ **Tidak dapat ditarik kesimpulan pasti**.

## 3. Tabel Ekuivalensi & Negasi (Wajib Hafal!)
| Pernyataan Asal | Ekuivalen (Sama Makna) | Negasi / Ingkaran (Lawan Makna) |
| --- | --- | --- |
| `Semua A adalah B` | `Tidak ada A yang bukan B` | **`Beberapa/Ada A yang bukan B`** |
| `Tidak ada A yang B` | `Semua A bukan B` | **`Beberapa/Ada A yang B`** |
| `P dan Q` | `Q dan P` | **`~P atau ~Q`** *(De Morgan)* |
| `P atau Q` | `Q atau P` | **`~P dan ~Q`** *(De Morgan)* |
| `Jika P maka Q` (`P → Q`) | **`~Q → ~P`** atau **`~P atau Q`** | **`P dan ~Q`** *(BUKAN ~P → ~Q!)* |

---

## 4. Contoh Soal & Pembahasan Langkah demi Langkah

> **Contoh 1:** Jika permintaan tinggi maka harga naik. Jika harga naik maka daya beli menurun. Hari ini daya beli tidak menurun. Kesimpulan yang sah adalah...
- **Langkah 1:** Rantai implikasi: `Permintaan tinggi (P) → Harga naik (Q) → Daya beli menurun (R)`, sehingga `P → R`.
- **Langkah 2:** Fakta adalah `~R` (daya beli tidak menurun).
- **Langkah 3:** Dengan Modus Tollens (`P → R` dan `~R`), simpulkan **`~P`**: **Hari ini permintaan tidak tinggi**.

> **Contoh 2:** Ingkaran dari pernyataan *"Jika hujan turun, maka jalanan macet"* adalah...
- **Langkah:** Ingat rumus negasi implikasi `~(P → Q) ≡ P dan ~Q`.
- **Jawaban:** **Hujan turun dan jalanan tidak macet** (atau *"Hujan turun tetapi jalanan tidak macet"*).

> **Contoh 3:** Semua pegawai dinas X wajib memakai seragam putih pada hari Senin. Sebagian pegawai dinas X adalah tenaga IT. Kesimpulan yang tepat adalah...
- **Langkah:** Karena **semua** pegawai dinas X wajib seragam putih, maka kelompok bagiannya (tenaga IT di dinas X) otomatis wajib juga.
- **Jawaban:** **Sebagian pegawai dinas X yang merupakan tenaga IT wajib memakai seragam putih pada hari Senin.** $md$,
    13,
    true
  ),
  (
    'TIU',
    'Penalaran Analitis',
    'Modul Lengkap Penalaran Analitis: Urutan, Jadwal, Meja Bundar, & Pemilihan Tim',
    'tiu-lengkap-penalaran-analitis',
    $md$## 1. Empat Tipe Soal Penalaran Analitis
1. **Urutan Linier (Kiri–Kanan / Atas–Bawah / Ranking):** gunakan slot garis `1 — 2 — 3 — 4 — 5`.
2. **Jadwal Hari / Jam:** buat tabel singkat hari (Senin–Jumat) atau jam (09.00–13.00).
3. **Meja Bundar (Melingkar):** gambar lingkaran dengan titik berhadapan (untuk 6 orang: posisi 1 berhadapan 4, 2 dengan 5, 3 dengan 6).
4. **Pemilihan Tim / Syarat "Jika–Maka":** tulis aturan sebagai panah: `A ikut → B ikut`, `C ikut → D tidak ikut`.

## 2. Metode Cepat 4 Langkah (Anti Salah Baca!)
1. **Tulis simbol huruf pertama saja** (Ani = A, Budi = B, Citra = C) agar coret-coret selesai dalam 15 detik.
2. **Kunci petunjuk absolut lebih dulu** (*"D duduk paling kanan"*, *"Rapat R pukul 13.00"*).
3. **Gabungkan blok menempel** (*"B tepat di sebelah kiri C"* → tulis satu blok `[B C]`).
4. **Uji opsi dengan eliminasi cepat:** daripada mencari semua kemungkinan secara manual, langsung coret opsi yang melanggar 1 saja syarat!

## 3. Jebakan Kata Kunci di Soal Analitis
- **"Di sebelah kanan"** vs **"Tepat di sebelah kanan"**: *di sebelah kanan* bisa berjarak 1–3 kursi; *tepat di sebelah kanan* wajib langsung menempel!
- **"Di antara A dan B"**: tidak harus menempel kecuali disebut *"tepat di antara"*, dan urutan bisa `A — X — B` atau `B — X — A`.
- **"Kiri / kanan pada meja bundar"**: selalu diasumsikan **menghadap ke pusat meja** (searah jarum jam = ke kiri orang yang duduk; berlawanan jarum jam = ke kanan).

---

## 4. Contoh Soal & Pembahasan Langkah demi Langkah

> **Contoh 1 (Urutan Linier):** Enam pelamar (A, B, C, D, E, F) mendapat nomor urut wawancara 1–6.
> - C tepat sebelum A (`[C A]`).
> - F di urutan ke-6.
> - D lebih awal dari B, tetapi sesudah E (`E < D < B`).
> - E di urutan ke-1.
> Tentukan siapa yang mungkin berada di urutan ke-4!
- **Langkah 1:** Kunci pasti: `1: E`, `6: F`. Tersisa slot `2, 3, 4, 5` untuk `D, B, [C A]`.
- **Langkah 2:** Karena `[C A]` satu blok berdempet dan `D < B`, kemungkinan slot `2–5`:
  - Pola 1: `E(1), C(2), A(3), D(4), B(5), F(6)`
  - Pola 2: `E(1), D(2), C(3), A(4), B(5), F(6)`
  - Pola 3: `E(1), D(2), B(3), C(4), A(5), F(6)`
- **Hasil:** Yang mungkin di urutan ke-4 adalah **D, A, atau C** (B dan E tidak mungkin).

> **Contoh 2 (Pemilihan Tim):** Dari 5 staf (P, Q, R, S, T) akan dipilih 3 orang.
> - Jika P dipilih, Q harus dipilih (`P → Q`).
> - R dan S tidak boleh dipilih bersamaan.
> - T wajib dipilih.
> Jika R dipilih, siapa 2 anggota lain yang pasti/mungkin mendampingi T?
- **Langkah:** `T` dan `R` sudah 2 orang (tersisa 1 kursi). Karena `R` dipilih, `S` gugur. Jika memilih `P`, `Q` harus ikut (butuh 2 kursi, tidak cukup!). Maka kursi terakhir **wajib Q**.
- **Jawaban:** Tim yang sah satu-satunya adalah **T, R, dan Q**. $md$,
    12,
    true
  ),
  (
    'TIU',
    'Numerik & Berhitung',
    'Modul Lengkap Numerik: 8 Pola Deret, Pecahan Istimewa, Pangkat, & Aljabar Cepat',
    'tiu-lengkap-numerik-deret-aljabar',
    $md$## 1. Tabel Hafalan Pecahan Istimewa (Menghemat 50% Waktu Hitung!)
| Pecahan | Desimal | Persen | Pecahan | Desimal | Persen |
| --- | --- | --- | --- | --- | --- |
| `1/2` | `0,5` | `50%` | `1/8` | `0,125` | `12,5%` |
| `1/3` | `0,333` | `33,33%` | `3/8` | `0,375` | `37,5%` |
| `2/3` | `0,667` | `66,67%` | `5/8` | `0,625` | `62,5%` |
| `1/4` | `0,25` | `25%` | `7/8` | `0,875` | `87,5%` |
| `3/4` | `0,75` | `75%` | `1/6` | `0,167` | `16,67%` |
| `1/5` | `0,2` | `20%` | `1/9` | `0,111` | `11,11%` |

*Contoh manfaat:* `37,5% × 64` langsung ubah jadi `3/8 × 64 = 3 × 8 =` **`24`** dalam 3 detik!

## 2. Identitas Aljabar & Pangkat Cepat
- **Selisih Kuadrat:** `a² - b² = (a + b)(a - b)`
  - Contoh: `67² - 33² = (67 + 33)(67 - 33) = 100 × 34 =` **`3.400`**.
- **Kuadrat Jumlah / Selisih:** `(a + b)² = a² + 2ab + b²`, `(a - b)² = a² - 2ab + b²`.
- **Hukum Eksponen:** `a^m × a^n = a^(m+n)`, `a^m ÷ a^n = a^(m-n)`, `(a^m)^n = a^(m×n)`, `a^(-n) = 1/a^n`.
- **Cek Digit Terakhir (Approximation):** jika pilihan ganda punya digit satuan berbeda semua, cukup hitung digit terakhirnya! Contoh: `247 × 13` pasti berakhiran `7 × 3 = 21` → angka satuan **`1`**.

## 3. 8 Pola Deret Angka & Huruf yang Wajib Dikenali
1. **Selisih tetap:** `+k` atau `-k`.
2. **Rasio tetap:** `×r` atau `÷r`.
3. **Deret bertingkat (tingkat 2):** selisihnya membentuk pola baru (`+2, +4, +6, +8...`).
4. **Kombinasi operasi bergantian:** `×2, +1, ×2, +1...` atau `+3, ×2, +3, ×2...`.
5. **Lompat 2 (dua deret menyatu):** cek indeks `1, 3, 5, 7` terpisah dari `2, 4, 6, 8`.
6. **Lompat 3 (tiga deret menyatu):** sering muncul jika deret sangat panjang (≥ 9 suku).
7. **Fibonacci:** suku ke-n = jumlah 2 suku sebelumnya (`a + b = c`).
8. **Deret Huruf:** pakai jangkar **E(5) – J(10) – O(15) – T(20) – Y(25)**.

## 4. Perbandingan Kuantitatif (`X` vs `Y`)
Jangan selalu menghitung sampai selesai — cukup **sederhanakan kedua ruas** secara seimbang!
> Contoh: `X = 1/3 + 1/4` dan `Y = 1/2 + 1/5`.
> Samakan atau ubah desimal cepat: `X = 0,33 + 0,25 = 0,58`; `Y = 0,50 + 0,20 = 0,70`. Jelas **`X < Y`**.

---

## 5. Contoh Soal & Pembahasan Langkah demi Langkah

> **Contoh 1:** Hitung nilai dari `(45² - 35²) / 16`!
- **Langkah:** Gunakan `a² - b² = (a+b)(a-b)` → `(45 + 35)(45 - 35) / 16 = (80 × 10) / 16 = 5 × 10 =` **`50`**.

> **Contoh 2:** Tentukan dua angka berikutnya dari deret: `4, 5, 8, 10, 12, 15, 16, ... , ...`
- **Langkah:** Pola lompat 2:
  - Ganjil: `4, 8, 12, 16` (+4) → berikutnya **`20`**.
  - Genap: `5, 10, 15` (+5) → berikutnya **`20`**.
- **Jawaban:** **`20, 20`**.

> **Contoh 3:** Berapa `62,5%` dari `48` ditambah `1/3` dari `36`?
- **Langkah:** `62,5% = 5/8`, maka `5/8 × 48 = 5 × 6 = 30`. Lalu `1/3 × 36 = 12`. Total: `30 + 12 =` **`42`**. $md$,
    14,
    true
  ),
  (
    'TIU',
    'Aritmetika Sosial',
    'Modul Lengkap Soal Cerita TIU: Perbandingan, Kecepatan, Diskon, Statistika, & Peluang',
    'tiu-lengkap-soal-cerita-aritmetika',
    $md$## 1. Perbandingan Senilai vs Berbalik Nilai (Anti Tertukar!)
- **Senilai:** Jika variabel 1 naik, variabel 2 ikut naik (misal: bensin & jarak tempuh, barang & harga). Rumus: `A1 / B1 = A2 / B2`.
- **Berbalik Nilai:** Jika variabel 1 naik, variabel 2 turun (misal: jumlah pekerja & lama hari, kecepatan & waktu tempuh, jumlah ternak & lama habis pakan). Rumus: **`A1 × B1 = A2 × B2`**.
- **Kasus Proyek Terhenti (Favorit SKD!):**
  > Proyek 20 hari oleh 15 pekerja. Setelah bekerja 8 hari, proyek berhenti 2 hari. Agar selesai tepat waktu, berapa **tambahan** pekerja?
  - Sisa hari normal = `20 - 8 = 12 hari` (oleh 15 pekerja).
  - Sisa hari aktual = `12 - 2 = 10 hari` (oleh `P` pekerja).
  - `12 × 15 = 10 × P` → `180 = 10P` → `P = 18` pekerja.
  - **Tambahan pekerja** = `18 - 15 =` **`3 orang`** *(hati-hati: baca apakah soal tanya "total" atau "tambahan"!)*.

## 2. Kecepatan, Berpapasan, & Menyusul
- **Dasar:** `J = V × W` (pastikan satuan seragam: km/jam dengan jam, atau m/detik dengan detik).
- **Berpapasan (berangkat bersamaan):** `W = Jarak / (V1 + V2)`.
- **Berpapasan (berangkat beda waktu):** hitung jarak tempuh pihak pertama dulu (`J_awal = V1 × selisih_waktu`), lalu `W = (Jarak - J_awal) / (V1 + V2)`.
- **Menyusul:** `W = Jarak_selisih_awal / (V_cepat - V_lambat)`.

## 3. Aritmetika Sosial (Untung, Rugi, Diskon, Bruto-Neto, Bunga)
- `Untung = Jual - Beli` | `%Untung = (Untung / Beli) × 100%` *(pembagi SELALU Harga Beli!)*.
- `Harga Jual = Beli × (100% + %Untung)` atau `Beli × (100% - %Rugi)`.
- **Diskon bertingkat `a% + b%`:** kalikan faktor bayar `(1 - a/100) × (1 - b/100)`.
- `Bruto = Neto + Tara`.
- **Bunga Tunggal:** `B = Modal × (%bunga/tahun) × (bulan / 12)`.

## 4. Statistika & Peluang Dasar
- **Rata-rata gabungan:** `X_gab = (n1·x1 + n2·x2) / (n1 + n2)`.
- **Trik Cepat Perbandingan Banyak Orang dari Rata-rata Gabungan:**
  - Jika kelas A rata-rata `70`, kelas B `85`, gabungan `75`, maka selisih: `|70-75| = 5` dan `|85-75| = 10`.
  - Perbandingan jumlah siswa terbalik: `nA : nB = 10 : 5 =` **`2 : 1`**.
- **Permutasi (urutan penting):** `P(n, r) = n! / (n - r)!` (contoh: pilih Ketua & Sekretaris).
- **Kombinasi (urutan bebas):** `C(n, r) = n! / (r! (n - r)!)` (contoh: pilih 2 perwakilan tim, jabat tangan).
- **Peluang:** `P(A) = n(A) / n(S)`. Peluang tidak terjadi = `1 - P(A)`.

---

## 5. Contoh Soal & Pembahasan

> **Contoh 1 (Menyusul):** Motor A berangkat pukul 08.00 dengan kecepatan 40 km/jam. Pukul 08.30 Motor B menyusul dari titik yang sama dengan kecepatan 60 km/jam. Pukul berapa B menyusul A?
- **Langkah 1:** Selama 30 menit (0,5 jam), A sudah menempuh `40 × 0,5 = 20 km`.
- **Langkah 2:** `W = 20 / (60 - 40) = 20 / 20 = 1 jam`.
- **Jawaban:** `08.30 + 1 jam =` **`09.30`**.

> **Contoh 2 (Kombinasi):** Di ruang rapat ada 8 orang dan semuanya saling berjabat tangan tepat satu kali. Total jabat tangan adalah...
- **Langkah:** `C(8, 2) = 8 × 7 / 2 =` **`28 kali`**. $md$,
    14,
    true
  ),
  (
    'TIU',
    'Figural',
    'Modul Lengkap TIU Figural: Rotasi, Pencerminan, Serial, & Ketidaksamaan Gambar',
    'tiu-lengkap-figural-spasial',
    $md$## 1. Tiga Sub-Materi Resmi TIU Figural (KepmenPANRB 321/2024)
1. **Analogi Gambar:** menemukan hubungan perubahan dari Gambar 1 → Gambar 2, lalu menerapkan aturan persis sama ke Gambar 3 → Gambar 4.
2. **Ketidaksamaan Gambar (Cari 1 yang Berbeda):** dari 5 gambar (A–E), 4 gambar memiliki pola identik (sering kali hanya dirotasi), sementara 1 gambar berbeda (biasanya **dicerminkan** atau beda jumlah elemen).
3. **Serial Gambar (Lanjutan Pola):** menentukan gambar ke-4 atau ke-5 berdasarkan perubahan teratur per langkah.

## 2. Checklist 5 Elemen Kunci (Lacak Satu per Satu!)
Jangan mencoba memproses seluruh gambar sekaligus. Lacak **1 elemen paling menonjol** terlebih dahulu untuk langsung mengeliminasi 2–3 opsi salah:
1. **Arah & Sudut Rotasi:**
   - Searah jarum jam (*clockwise*) vs berlawanan (*counter-clockwise*).
   - Sudut umum: `45°` (1/8 putaran), `90°` (1/4 putaran), `135°`, `180°` (terbalik).
2. **Pencerminan (*Mirroring*):**
   - Horizontal (kiri ↔ kanan) atau vertikal (atas ↔ bawah).
   - *Ingat:* bangun asimetris (seperti huruf `L`, `F`, panah bengkok) **tidak pernah bisa** berubah jadi cerminannya hanya lewat rotasi datar! Ini trik emas soal **Ketidaksamaan Gambar**.
3. **Jumlah & Penambahan Elemen:**
   - Jumlah sisi bangun (segitiga 3 → persegi 4 → segilima 5 → segienam 6).
   - Jumlah titik/garis bertambah `+1` atau `+2` tiap langkah.
4. **Warna / Arsiran / Isi:**
   - Bergantian hitam → putih → hitam, atau bergeser posisi arsiran per kotak.
5. **Posisi Pergerakan dalam Bingkai:**
   - Elemen kecil bergerak mengelilingi sudut (kiri-atas → kanan-atas → kanan-bawah → kiri-bawah).

## 3. Strategi Cepat di Ruang CAT
- Soal figural adalah **lumbung poin tercepat** di TIU (target **25–35 detik per soal**).
- Jika gambar terlihat rumit, fokus pada **1 titik kecil atau 1 garis panah** → cek gerakannya di tiap kotak → coret opsi yang posisi titiknya tidak cocok.
- Untuk soal **Ketidaksamaan**, putar gambar di pikiran mengikuti satu patokan (misal arah ujung panah ke atas), lalu cek apakah ekor/titiknya berada di sisi kiri atau kanan. Yang berbeda sisi pasti jawabannya! $md$,
    10,
    true
  )
on conflict (slug) do update set
  category = excluded.category,
  sub_topic = excluded.sub_topic,
  title = excluded.title,
  content_markdown = excluded.content_markdown,
  estimated_read_minutes = excluded.estimated_read_minutes,
  is_published = excluded.is_published;
