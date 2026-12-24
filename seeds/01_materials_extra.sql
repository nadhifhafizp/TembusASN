-- =====================================================================
-- Tambahan Materi SKD CPNS 2026 (7 modul baru → total 16 modul)
-- Jalankan di Supabase Dashboard -> SQL Editor setelah seed.sql.
-- Bersifat idempoten (on conflict slug do update).
-- =====================================================================

insert into public.materials (
  category, sub_topic, title, slug, content_markdown,
  estimated_read_minutes, is_published
)
values
  -- ======================== TWK ========================
  (
    'TWK',
    'Bhinneka Tunggal Ika',
    'Bhinneka Tunggal Ika dan Ancaman Integrasi Nasional',
    'bhinneka-tunggal-ika-integrasi-nasional',
    $md$## Makna Dasar
Semboyan **Bhinneka Tunggal Ika** berasal dari *Kakawin Sutasoma* karya **Mpu Tantular**. Maknanya: berbeda-beda tetapi tetap satu jua — keberagaman suku, agama, ras, dan budaya bukan penghalang persatuan, melainkan kekayaan bangsa.

## Prinsip Utama dalam Penerapan
- **Inklusif:** Tidak memandang kelompok sendiri paling benar dan mau merangkul perbedaan.
- **Tidak Sektarian:** Tidak mengutamakan golongan, daerah, atau etnis tertentu di atas kepentingan bangsa.
- **Formalitas / Konvergen:** Perbedaan disikapi untuk mencari titik temu, bukan mempertentangkan.

## Ancaman terhadap Integrasi Nasional
| Jenis Ancaman | Contoh |
| --- | --- |
| **Primordialisme** | Fanatisme berlebihan terhadap daerah/suku/golongan sendiri |
| **Etnosentrisme** | Menganggap budaya sendiri lebih unggul dari budaya lain |
| **Suku, Agama, Ras, Antargolongan (SARA)** | Ujaran kebencian atau diskriminasi berbasis identitas |
| **Disintegrasi / Separatisme** | Upaya memisahkan diri dari NKRI |

## Cara Menjawab Soal Kasus
Jika soal menampilkan konflik budaya atau bahasa di instansi kerja, pilih jawaban yang **menghormati keberagaman, mencari jalan tengah yang adil, dan menjaga profesionalisme layanan publik**. $md$,
    5,
    true
  ),
  (
    'TWK',
    'Sejarah & Kebangsaan',
    'Tonggak Sejarah Pergerakan Nasional dan Kemerdekaan',
    'tonggak-sejarah-pergerakan-nasional',
    $md$## Garis Waktu Penting
| Tahun | Peristiwa | Signifikansi |
| --- | --- | --- |
| **1908** | Berdirinya Budi Utomo (20 Mei) | Kebangkitan Nasional; perjuangan beralih ke organisasi modern |
| **1928** | Sumpah Pemuda (28 Oktober) | Ikrar satu tanah air, satu bangsa, satu bahasa: Indonesia |
| **1945 (29 Mei–1 Juni)** | Sidang BPUPKI I | Perumusan dasar negara (pidato Soekarno 1 Juni) |
| **1945 (22 Juni)** | Piagam Jakarta | Kesepakatan awal Panitia Sembilan sebelum penyempurnaan 18 Agustus |
| **1945 (17 Agustus)** | Proklamasi Kemerdekaan | Lahirnya negara Indonesia merdeka |
| **1945 (18 Agustus)** | Sidang PPKI I | Pengesahan UUD 1945, pemilihan Soekarno–Hatta sebagai Presiden & Wapres |

## Perubahan Penting 18 Agustus 1945
Atas pertimbangan persatuan bangsa, frasa *"dengan kewajiban menjalankan syariat Islam bagi pemeluk-pemeluknya"* pada sila pertama Piagam Jakarta diubah menjadi **"Ketuhanan Yang Maha Esa"**.

## Poin Favorit Soal TWK
Perhatikan nilai keteladanan para pendiri bangsa: **rela berkorban**, **berjiwa besar demi persatuan**, serta **diplomasi & musyawarah**. $md$,
    5,
    true
  ),
  (
    'TWK',
    'Bahasa Indonesia',
    'Kalimat Efektif, EYD V, dan Huruf Kapital',
    'kalimat-efektif-eyd-v',
    $md$## Syarat Kalimat Efektif
1. **Kesepadanan:** Memiliki subjek dan predikat yang jelas (hindari menaruh kata depan seperti *di*, *dalam*, *bagi* tepat di depan subjek).
2. **Kehematan:** Hindari kata bermakna ganda (*pleonasme*), misalnya *"naik ke atas"*, *"para bapak-bapak"*, atau *"sangat indah sekali"*.
3. **Kesejajaran:** Bentuk kata yang sejajar harus sama (contoh: *"membaca, menulis, dan menyunting"*, bukan *"membaca, menulis, dan penyuntingan"*).
4. **Kelogisan:** Makna kalimat masuk akal (*"Waktu dan tempat kami persilakan"* tidak logis; yang tepat: *"Bapak Ketua kami persilakan menyampaikan sambutan"*).

## Aturan Huruf Kapital yang Sering Keluar
- Nama **jabatan yang diikuti nama orang/instansi** → Kapital (*Gubernur Jawa Barat*, *Presiden Soekarno*).
- Nama **jabatan tanpa diikuti nama/instansi** → huruf kecil (*seorang gubernur sedang rapat*).
- Nama **geografi yang menjadi bagian nama diri** → Kapital (*Sungai Bengawan Solo*, *Pulau Bali*).
- **Kata sapaan** dalam dialog → Kapital (*"Silakan duduk, Pak."*).

## Bentuk Baku yang Sering Tertukar
- *risiko* (bukan *resiko*), *apotek* (bukan *apotik*), *analisis* (bukan *analisa*), *praktik* (bukan *praktek*), *izin* (bukan *ijin*), *jadwal* (bukan *jadual*), *respons* (bukan *respon*). $md$,
    6,
    true
  ),

  -- ======================== TIU ========================
  (
    'TIU',
    'Penalaran Analitis',
    'Menyelesaikan Soal Urutan dan Posisi Duduk Cepat',
    'penalaran-analitis-urutan-posisi',
    $md$## Teknik Coret-Coret Terstruktur
Untuk soal antrean, jadwal, atau posisi duduk, jangan mencoba menghafal di kepala. Gunakan **sketsa garis/slot** agar kesalahan hampir nol.

## Langkah 4 Tahap
1. **Buat slot tetap** (misal `1 – 2 – 3 – 4 – 5` untuk urutan, atau lingkaran untuk meja bundar).
2. **Isi petunjuk pasti dulu** (contoh: *"A duduk paling kiri"*, *"C tepat di sebelah B"*).
3. **Tulis petunjuk relatif sebagai pasangan** (misal `D < E`, `B–C` berdekatan).
4. **Eliminasi opsi** langsung dengan mengecek satu per satu syarat dari soal.

## Trik Meja Bundar
- Jika **N orang** duduk melingkar, perhatikan posisi **berhadapan** (`idx` dan `idx + N/2`).
- Catat selalu apakah arah *"kiri/kanan"* diukur **menghadap pusat meja**. $md$,
    4,
    true
  ),
  (
    'TIU',
    'Aritmetika Sosial',
    'Untung, Rugi, Diskon, dan Bunga Tunggal',
    'aritmetika-sosial-diskon-bunga',
    $md$## Rumus Inti yang Wajib Dikuasai
- **Persentase Untung:** `(Untung / Harga Beli) × 100%`
- **Persentase Rugi:** `(Rugi / Harga Beli) × 100%`
- **Diskon Bertingkat** (*misal 20% + 10%*): **TIDAK** sama dengan 30%!
  - Kalikan sisa harga: `0,8 × 0,9 = 0,72` → total diskon efektif = **28%**.
- **Bruto, Neto, Tara:**
  - `Bruto` = berat kotor (isi + kemasan)
  - `Neto` = berat bersih (isi)
  - `Tara` = berat kemasan → `Bruto = Neto + Tara`

## Bunga Tunggal Sederhana
`Bunga = Modal × Persentase Bunga per Tahun × Lama (tahun)`.
Jika lama dalam bulan, bagi dengan `12`: `Lama = n / 12`.

## Tip Cepat Berhitung
Untuk menghitung `15% dari 240`, pecah jadi `10% + 5%` = `24 + 12 = 36`. Jauh lebih cepat daripada perkalian panjang. $md$,
    5,
    true
  ),
  (
    'TIU',
    'Verbal & Pemahaman Bacaan',
    'Menentukan Ide Pokok dan Makna Tersirat Paragraf',
    'ide-pokok-makna-tersirat',
    $md$## Lokasi Ide Pokok
- **Deduktif:** Di kalimat pertama (paling umum dalam teks resmi).
- **Induktif:** Di kalimat terakhir (biasanya ditandai kata simpulan: *jadi*, *oleh karena itu*, *dengan demikian*).
- **Campuran:** Kalimat utama di awal dan ditegaskan kembali di akhir.

## Cara Membedakan Kalimat Utama vs Kalimat Penjelas
- **Kalimat utama** berdiri sendiri, maknanya umum, tidak diawali kata rujukan seperti *hal itu*, *selain itu*, *bahkan*, *contohnya*.
- **Kalimat penjelas** memerinci, memberi contoh, data angka, atau alasan.

## Jebakan Opsi Pengecoh
Waspadai opsi yang menggunakan kata ekstrem seperti **selalu**, **semua**, **satu-satunya**, atau **tidak pernah** apabila teks aslinya tidak menyatakan secara mutlak. $md$,
    4,
    true
  ),

  -- ======================== TKP ========================
  (
    'TKP',
    'Pengambilan Keputusan & Manajemen Waktu',
    'Prioritas Tugas dan Pengambilan Keputusan Cepat',
    'prioritas-tugas-pengambilan-keputusan-tkp',
    $md$## Matriks Prioritas Sederhana
Saat dihadapkan pada beberapa tugas yang bentrok dalam soal TKP, urutkan dengan prinsip:
1. **Mendesak & Penting** (tenggat hari ini, berdampak langsung ke layanan publik) → kerjakan segera.
2. **Penting tapi Tidak Mendesak** (perencanaan, perbaikan sistem) → jadwalkan terukur.
3. **Delegasikan** pekerjaan teknis bila Anda memimpin tim, tetap pantau hasilnya.

## Ciri Jawaban Skor 5
- **Tetap tenang**, memetakan masalah secara objektif sebelum bertindak.
- **Mengambil keputusan terukur** sesuai kewenangan dan aturan (tidak menunda tanpa alasan, tidak pula ceroboh).
- **Berkoordinasi dengan atasan atau tim** bila dampak keputusan lintas unit atau di luar kewenangan.
- **Mencari solusi jangka panjang** agar masalah serupa tidak berulang. $md$,
    4,
    true
  )
on conflict (slug) do update set
  category = excluded.category,
  sub_topic = excluded.sub_topic,
  title = excluded.title,
  content_markdown = excluded.content_markdown,
  estimated_read_minutes = excluded.estimated_read_minutes,
  is_published = excluded.is_published;
