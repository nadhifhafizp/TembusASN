-- =====================================================================
-- Tambahan Modul Materi SKD CPNS 2026 (8 modul baru → total 24 modul)
-- Jalankan di Supabase Dashboard -> SQL Editor setelah seed.sql.
-- Komposisi total: TWK (9), TIU (9), TKP (6). Bersifat idempoten.
-- =====================================================================

insert into public.materials (
  category, sub_topic, title, slug, content_markdown,
  estimated_read_minutes, is_published
)
values
  -- ======================== TWK (+3 → total 9) ========================
  (
    'TWK',
    'NKRI & Pemerintahan',
    'NKRI, Otonomi Daerah, dan Sistem Pemerintahan Presidensial',
    'nkri-otonomi-daerah-sistem-pemerintahan',
    $md$## Bentuk Negara & Sistem Pemerintahan
Indonesia adalah **negara kesatuan** (NKRI) berbentuk **republik** dengan sistem pemerintahan **presidensial**.
- **Presiden** berkedudukan sebagai **kepala negara** sekaligus **kepala pemerintahan**.
- Menteri diangkat dan diberhentikan oleh Presiden, serta bertanggung jawab kepada Presiden (bukan kepada DPR).

## Asas Otonomi Daerah (UU Pemerintahan Daerah)
| Asas | Pengertian Singkat |
| --- | --- |
| **Desentralisasi** | Penyerahan urusan pemerintahan dari pusat ke daerah otonom |
| **Dekonsentrasi** | Pelimpahan sebagian urusan pusat kepada gubernur sebagai wakil pemerintah pusat |
| **Tugas Pembantuan** | Penugasan dari pemerintah pusat ke daerah/desa untuk melaksanakan urusan tertentu |

## 6 Urusan Pemerintahan Absolut (Hanya Pusat)
Politik luar negeri, pertahanan, keamanan, yustisi, moneter & fiskal nasional, serta agama. Di luar itu dapat menjadi urusan konkuren bersama daerah. $md$,
    5,
    true
  ),
  (
    'TWK',
    'Nasionalisme & Hubungan Internasional',
    'Politik Luar Negeri Bebas Aktif dan Peran Indonesia di ASEAN',
    'politik-luar-negeri-bebas-aktif',
    $md$## Makna Bebas Aktif
- **Bebas:** Indonesia tidak memihak kekuatan/blok mana pun dan bebas menentukan sikap sendiri berdasarkan kepentingan nasional.
- **Aktif:** Indonesia berperan nyata dalam menciptakan perdamaian dunia, kemerdekaan abadi, dan keadilan sosial (selaras Pembukaan UUD 1945 alinea ke-4).

## Tonggak Diplomasi Indonesia
- **Konferensi Asia-Afrika (KAA) 1955** di Bandung → melahirkan **Dasasila Bandung** dan cikal bakal Gerakan Non-Blok.
- **Gerakan Non-Blok (GNB) 1961** → wadah negara yang tidak memihak Blok Barat maupun Blok Timur.
- **ASEAN (8 Agustus 1967)** → Indonesia termasuk 5 negara pendiri bersama Malaysia, Singapura, Thailand, dan Filipina.
- **Misi Garuda** → pengiriman pasukan penjaga perdamaian di bawah mandat PBB.

## Kaitan dengan Soal Kasus TWK
Jika ada soal tentang konflik antarnegara atau isu kemanusiaan global, pilih jawaban yang mengutamakan **perdamaian, dialog diplomatik, bantuan kemanusiaan, dan kedaulatan hukum internasional**. $md$,
    5,
    true
  ),
  (
    'TWK',
    'UUD 1945',
    'Hierarki Peraturan Perundang-Undangan (UU No. 12/2011)',
    'tata-urutan-peraturan-perundang-undangan',
    $md$## Urutan Resmi dari Tertinggi ke Terendah
1. **UUD NRI Tahun 1945**
2. **Ketetapan MPR (Tap MPR)**
3. **Undang-Undang (UU) / Peraturan Pemerintah Pengganti UU (Perppu)**
4. **Peraturan Pemerintah (PP)**
5. **Peraturan Presiden (Perpres)**
6. **Peraturan Daerah (Perda) Provinsi**
7. **Peraturan Daerah (Perda) Kabupaten/Kota**

## Asas Hukum yang Wajib Dikenal
- **Lex superior derogat legi inferiori:** aturan lebih tinggi mengesampingkan aturan lebih rendah.
- **Lex specialis derogat legi generali:** aturan yang lebih khusus mengesampingkan aturan yang lebih umum.
- **Lex posterior derogat legi priori:** aturan terbaru mengesampingkan aturan lama yang sederajat.

## Siapa yang Menguji?
- **UU terhadap UUD 1945** → **Mahkamah Konstitusi (MK)**.
- **Peraturan di bawah UU terhadap UU** → **Mahkamah Agung (MA)**. $md$,
    4,
    true
  ),

  -- ======================== TIU (+3 → total 9) ========================
  (
    'TIU',
    'Numerik & Berhitung',
    'Pecahan, Pangkat, Akar, dan Trik Aljabar Cepat',
    'pecahan-pangkat-akar-aljabar-cepat',
    $md$## Sifat Pangkat yang Sering Keluar
- `a^m × a^n = a^(m + n)`
- `a^m ÷ a^n = a^(m - n)`
- `(a^m)^n = a^(m × n)`
- `a^0 = 1` (untuk `a ≠ 0`) dan `a^(-n) = 1 / a^n`.

## Identitas Aljabar Hemat Waktu
Jangan kalikan manual angka besar — gunakan pola selisih kuadrat:
- **`a² - b² = (a + b)(a - b)`**
  - Contoh: `53² - 47² = (53 + 47)(53 - 47) = 100 × 6 = 600`.
- `(a + b)² = a² + 2ab + b²`
- `(a - b)² = a² - 2ab + b²`

## Perkalian & Pembagian Pecahan Cepat
- Pembagian pecahan: ubah menjadi perkalian dengan **membalik pecahan pembagi** (`a/b ÷ c/d = a/b × d/c`).
- Untuk membandingkan dua pecahan `a/b` vs `c/d`: cukup bandingkan hasil kali silang **`a × d`** dengan **`b × c`**. $md$,
    5,
    true
  ),
  (
    'TIU',
    'Statistika & Peluang',
    'Rata-rata Gabungan, Permutasi, Kombinasi, dan Peluang',
    'peluang-kombinasi-rata-rata',
    $md$## Rata-rata (Mean) & Rata-rata Gabungan
- `Rata-rata = Jumlah seluruh data / Banyak data`
- **Rata-rata gabungan:** `(n1 × x1 + n2 × x2) / (n1 + n2)`.
- Jika 1 nilai baru masuk dan menaikkan rata-rata kelas, artinya nilai baru tersebut **lebih besar** dari rata-rata lama.

## Permutasi vs Kombinasi
| Konsep | Urutan Penting? | Contoh Soal |
| --- | --- | --- |
| **Permutasi (P)** | **Ya** | Menyusun ketua, sekretaris, bendahara; urutan duduk |
| **Kombinasi (C)** | **Tidak** | Memilih 3 perwakilan tim tanpa jabatan; jabat tangan |

- Banyak **jabat tangan** dari `n` orang: `n × (n - 1) / 2`.
- **Peluang kejadian A:** `P(A) = n(A) / n(S)` (nilai selalu antara `0` sampai `1`).
- **Peluang komplemen** (tidak terjadi A): `1 - P(A)`. $md$,
    5,
    true
  ),
  (
    'TIU',
    'Figural',
    'Strategi TIU Figural: Rotasi, Pencerminan, dan Seri Gambar',
    'strategi-tiu-figural-rotasi-seri',
    $md$## 4 Hal yang Dicek Pertama Kali
Saat melihat soal gambar (seri, analogi, atau ketidaksamaan), jangan melihat keseluruhan sekaligus — **lacak satu elemen kunci** terlebih dahulu:
1. **Arah rotasi:** searah jarum jam (*clockwise*) atau berlawanan, berapa derajat (45°, 90°, 180°)?
2. **Pencerminan (*mirroring*):** apakah elemen terbalik kiri-kanan atau atas-bawah?
3. **Perubahan jumlah:** apakah titik, garis, atau sisi bangun bertambah/berkurang konstan?
4. **Warna / arsiran:** apakah berganti hitam–putih–arsir secara bergiliran?

## Teknik Eliminasi Cepat
Bandingkan satu ciri paling mencolok (misalnya sudut panah atau posisi titik hitam), lalu langsung coret 2–3 opsi yang tidak cocok. Cara ini menghemat banyak waktu di 5–6 soal figural SKD. $md$,
    4,
    true
  ),

  -- ======================== TKP (+2 → total 6) ========================
  (
    'TKP',
    'Core Values ASN',
    'Panduan Praktis 7 Nilai Core Values ASN BerAKHLAK',
    'core-values-asn-berakhlak',
    $md$## Hafalan Cepat 7 Nilai BerAKHLAK
Banyak skenario TKP modern selaras langsung dengan nilai dasar ASN **BerAKHLAK**:

| Nilai | Fokus Utama Jawaban Skor 5 |
| --- | --- |
| **Berorientasi Pelayanan** | Ramah, cekatan, solutif, dapat diandalkan oleh warga |
| **Akuntabel** | Jujur, bertanggung jawab, cermat, tidak menyalahgunakan wewenang |
| **Kompeten** | Terus belajar, membantu orang lain belajar, kualitas kerja terbaik |
| **Harmonis** | Menghargai perbedaan, suka menolong, lingkungan kerja kondusif |
| **Loyal** | Menjaga nama baik ASN, setia pada Pancasila & UUD 1945, jaga rahasia jabatan |
| **Adaptif** | Cepat menyesuaikan diri, inovatif, proaktif menghadapi perubahan |
| **Kolaboratif** | Terbuka bekerja sama, memanfaatkan sumber daya bersama demi hasil terbaik |

## Trik Membedakan Skor 4 dan 5
- **Skor 4:** Sikap sudah baik dan benar, namun masih terbatas pada **diri sendiri** atau berhenti di langkah pertama.
- **Skor 5:** Baik, sesuai prosedur, **berdampak ke tim/warga**, sekaligus menawarkan solusi atau pencegahan agar lebih baik ke depan. $md$,
    5,
    true
  ),
  (
    'TKP',
    'Etika Digital & Layanan Inklusif',
    'Etika Digital, Keamanan Informasi, dan Layanan Ramah Disabilitas',
    'etika-digital-keamanan-informasi-tkp',
    $md$## 1. Keamanan Informasi & Privasi
- **Jangan pernah** membagikan kata sandi, kode OTP, atau data pribadi warga lewat kanal tidak resmi.
- Saat memanfaatkan alat digital/AI, pastikan **tidak mengunggah data rahasia atau data sensitif** ke layanan publik dan selalu lakukan verifikasi manual.

## 2. Etika Komunikasi Media Sosial ASN
- Tetap netral, santun, faktual, dan menghindari ujaran kebencian maupun komentar yang memicu polarisasi.
- Saat menerima keluhan warga di kanal resmi, tanggapi dengan **empati**, berikan panduan langkah jelas, dan tindak lanjuti ke unit terkait.

## 3. Pelayanan Inklusif & Ramah Disabilitas
- Skor 5 selalu memfasilitasi kebutuhan khusus **penyandang disabilitas, lansia, dan ibu hamil** secara bermartabat tanpa merendahkan, sambil tetap menjaga keadilan dan keteraturan antrean. $md$,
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
