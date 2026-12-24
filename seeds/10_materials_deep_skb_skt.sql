-- =====================================================================
-- Pendalaman Materi SKB & SKT/PPPK (6 modul lengkap)
-- Jalankan setelah migrations/001_add_skb_skt.sql (idempoten).
-- =====================================================================

insert into public.materials (
  category, sub_topic, title, slug, content_markdown,
  estimated_read_minutes, is_published
)
values
  -- ======================== SKB (3 modul mendalam) ========================
  (
    'SKB',
    'Hukum & Administrasi Negara',
    'Ringkasan UU ASN No. 20 Tahun 2023 (Hak, Kewajiban, & Nilai Dasar)',
    'skb-uu-asn-20-2023',
    $md$## Pokok Perubahan UU No. 20 Tahun 2023
UU ASN terbaru menggantikan UU No. 5 Tahun 2014 untuk menyempurnakan tata kelola kepegawaian, digitalisasi manajemen ASN, serta memperkuat sistem merit.

## Jenis Pegawai ASN
- **PNS (Pegawai Negeri Sipil):** diangkat sebagai pegawai tetap.
- **PPPK (Pegawai Pemerintah dengan Perjanjian Kerja):** diangkat dengan perjanjian kerja sesuai kebutuhan instansi.

## Kewajiban Utama ASN
- Setia dan taat pada **Pancasila, UUD 1945, NKRI**, dan pemerintahan yang sah.
- Menjaga **netralitas** (tidak memihak partai/peserta pemilu).
- Menaati ketentuan peraturan perundang-undangan dan melaksanakan kebijakan pimpinan yang sah.
- Bersedia ditempatkan di seluruh wilayah NKRI.

## Sistem Merit
Kebijakan dan manajemen ASN yang didasarkan pada **kualifikasi, kompetensi, dan kinerja** secara adil tanpa membedakan latar belakang politik, ras, warna kulit, agama, asal usul, jenis kelamin, atau kondisi disabilitas.

## 7 Nilai Dasar ASN (BerAKHLAK)
Berorientasi Pelayanan, Akuntabel, Kompeten, Harmonis, Loyal, Adaptif, dan Kolaboratif. $md$,
    6,
    true
  ),
  (
    'SKB',
    'Teknologi Informasi & SPBE',
    'SKB IT: Basis Data, Jaringan Dasar, API, dan Tahapan SDLC',
    'skb-it-database-jaringan-sdlc',
    $md$## 1. Basis Data & Normalisasi
- **Primary Key:** pengenal unik tiap baris tabel (tidak boleh duplikat atau `NULL`).
- **Foreign Key:** penghubung relasi antar tabel.
- **Normalisasi (1NF → 3NF):** mengurangi duplikasi data (*redundancy*) dan mencegah anomali *insert/update/delete*.
- **SQL Dasar:** `SELECT` (ambil), `INSERT` (tambah), `UPDATE` (ubah), `DELETE` (hapus).

## 2. Jaringan & Web Dasar
- **HTTP Status Code Favorit:**
  - `200 OK` (berhasil), `201 Created` (data baru dibuat)
  - `400 Bad Request` (input salah), `401 Unauthorized` (belum login), `403 Forbidden` (tidak punya akses), `404 Not Found` (tidak ditemukan)
  - `500 Internal Server Error` (kesalahan server)
- **HTTPS** = HTTP + enkripsi **TLS** untuk melindungi data saat transit.

## 3. SDLC (Software Development Life Cycle)
Urutan umum: **Perencanaan → Analisis Kebutuhan → Desain Sistem → Implementasi/Coding → Pengujian (Testing) → Deployment → Pemeliharaan (Maintenance)**.
- **Waterfall:** berurutan kaku, cocok untuk kebutuhan stabil.
- **Agile / Scrum:** iteratif dalam *sprint* pendek, fleksibel terhadap perubahan. $md$,
    6,
    true
  ),
  (
    'SKB',
    'Pelayanan Publik',
    'UU Pelayanan Publik (25/2009) & Keterbukaan Informasi Publik (14/2008)',
    'skb-uu-pelayanan-publik-kip',
    $md$## 1. Asas Pelayanan Publik (UU No. 25/2009)
Kepentingan umum, kepastian hukum, kesamaan hak, keseimbangan hak & kewajiban, keprofesionalan, partisipatif, persamaan perlakuan/tidak diskriminatif, keterbukaan, akuntabilitas, fasilitas & perlakuan khusus kelompok rentan, ketepatan waktu, serta kecepatan/kemudahan/keterjangkauan.

## 2. Pengawasan Pelayanan Publik
- **Ombudsman RI:** lembaga negara pengawas penyelenggaraan pelayanan publik yang menerima laporan masyarakat atas dugaan **maladministrasi** (misal penundaan berlarut, pungli, penyalahgunaan wewenang, diskriminasi).

## 3. Kategori Informasi Publik (UU KIP No. 14/2008)
| Kategori | Penjelasan Singkat |
| --- | --- |
| **Wajib Berkala** | Diumumkan rutin tanpa diminta (profil instansi, laporan keuangan) |
| **Serta-Merta** | Mengancam hajat hidup orang banyak/ketertiban umum (peringatan bencana) |
| **Tersedia Setiap Saat** | Daftar informasi publik, SOP, hasil penelitian |
| **Dikecualikan** | Rahasia negara, data pribadi sensitif, rahasia jabatan | $md$,
    5,
    true
  ),

  -- ======================== SKT / PPPK (3 modul mendalam) ========================
  (
    'SKT',
    'Kompetensi Manajerial',
    'Bank Pola Kasus Manajerial PPPK: Kerja Sama, Komunikasi, & Hasil',
    'skt-kasus-manajerial-level',
    $md$## Cara Menilai Level Kompetensi Manajerial
Pada soal Manajerial PPPK, opsi terbaik (skor 4 pada skala 1–4 atau skor 5 pada skala 1–5) selalu menunjukkan **tingkat tanggung jawab dan dampak yang paling tinggi**.

## 3 Pola Soal yang Paling Sering Keluar
1. **Target Terancam Meleset (Orientasi pada Hasil):**
   - Hindari menurunkan standar kualitas secara diam-diam.
   - Pilih: *memetakan bottleneck, mengatur ulang prioritas, berkoordinasi dengan tim/atasan, dan tetap menjaga standar mutu*.
2. **Miskomunikasi Antar Unit (Komunikasi & Kerja Sama):**
   - Hindari saling menyalahkan lewat email CC ke pimpinan.
   - Pilih: *ajak diskusi langsung secara objektif, konfirmasi kesepakatan tertulis, dan fokus pada target bersama*.
3. **Konflik Aturan vs Permintaan Cepat (Integritas):**
   - Pilih: *tetap patuhi prosedur resmi sambil memberi penjelasan transparan dan membantu menyiapkan kelengkapan secepat mungkin*.

## Kata Kunci Positif untuk Diutamakan
`proaktif`, `berbasis data`, `sesuai prosedur`, `kolaboratif`, `evaluasi bersama`, `solusi jangka panjang`. $md$,
    5,
    true
  ),
  (
    'SKT',
    'Sosial Kultural',
    'Studi Kasus Konflik Keberagaman & Peran Mediator ASN',
    'skt-studi-kasus-sosial-kultural',
    $md$## Peran ASN sebagai Perekat Bangsa
Saat masyarakat terpecah karena isu suku, agama, adat, atau perbedaan pandangan, ASN wajib hadir sebagai **pihak netral, penenang, dan jembatan dialog**.

## Langkah Mediasi 4 Tahap
1. **Dengar kedua pihak tanpa memihak** (tahan penilaian pribadi).
2. **Pisahkan fakta dari asumsi/emosi** yang memicu kesalahpahaman.
3. **Tekankan kepentingan bersama** (keamanan lingkungan, layanan adil, kerukunan).
4. **Arahkan ke kesepakatan atau jalur resmi** bila menyangkut pelanggaran hukum.

## Contoh Kasus
> Dua kelompok warga berselisih karena perbedaan jadwal penggunaan balai desa untuk kegiatan adat dan kegiatan keagamaan.
- **Jawaban optimal:** memfasilitasi musyawarah kedua perwakilan dengan sikap netral untuk menyusun jadwal bergilir yang adil dan disepakati bersama. $md$,
    5,
    true
  ),
  (
    'SKT',
    'Wawancara ASN',
    'Kumpulan Pertanyaan Wawancara ASN Paling Umum + Contoh Kerangka STAR',
    'skt-bank-pertanyaan-wawancara-star',
    $md$## 5 Pertanyaan Wajib Dipersiapkan
1. **Motivasi melamar sebagai ASN / PPPK?**
   - Hindari jawaban "karena gaji stabil". Fokus pada kontribusi ke layanan publik, kecocokan kompetensi, dan semangat mengabdi.
2. **Ceritakan pengalaman saat menghadapi konflik di tim.**
   - Gunakan **STAR**: konteks singkat → peran Anda → langkah dialog objektif → hasil & pelajaran.
3. **Bagaimana sikap Anda jika diminta atasan melakukan hal yang melanggar aturan?**
   - Tolak secara sopan dan profesional, tunjukkan dasar aturan resmi, dan tawarkan alternatif yang patuh prosedur.
4. **Apa kelebihan dan kekurangan Anda?**
   - Sebutkan kelebihan yang relevan dengan formasi + kekurangan wajar yang **sedang Anda perbaiki secara konkret**.
5. **Bagaimana Anda menghadapi perubahan teknologi atau penempatan di daerah baru?**
   - Tekankan sikap adaptif, mau belajar cepat, dan menghormati budaya setempat.

## Pantangan Saat Wawancara
- Menjelekkan tempat kerja/atasan sebelumnya.
- Menjawab berbelit-belit tanpa contoh nyata.
- Bersikap terlalu kaku atau tidak konsisten dengan jawaban tertulis. $md$,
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
