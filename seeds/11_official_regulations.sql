  -- =====================================================================
  -- Referensi Resmi Seleksi ASN (berdasarkan regulasi resmi Pemerintah)
  -- Sumber:
  --   1. KepmenPANRB Nomor 321 Tahun 2024 (SKD CPNS)
  --   2. KepmenPANRB Nomor 347 Tahun 2024 (Mekanisme Seleksi PPPK)
  --   3. UU Nomor 20 Tahun 2023 tentang Aparatur Sipil Negara (ASN)
  -- Jalankan di Supabase Dashboard -> SQL Editor (idempoten).
  -- =====================================================================

  insert into public.materials (
    category, sub_topic, title, slug, content_markdown,
    estimated_read_minutes, is_published
  )
  values
    (
      'TWK',
      'Regulasi Resmi',
      'KepmenPANRB No. 321/2024: Passing Grade & Kisi-Kisi Resmi SKD CPNS',
      'kepmenpanrb-321-2024-skd-cpns',
      $md$## Dasar Hukum
  Disusun berdasarkan **Keputusan Menteri PANRB Nomor 321 Tahun 2024** tentang Nilai Ambang Batas Seleksi Kompetensi Dasar Pengadaan PNS.

  ## Format & Komposisi Resmi (CAT BKN)
  - **Durasi:** 100 menit
  - **Total soal:** 110 butir (30 TWK, 35 TIU, 45 TKP)
  - **Bobot:** TWK & TIU benar `+5` / salah atau kosong `0`; TKP `1–5` / kosong `0`
  - **Nilai kumulatif maksimum:** **550** (TWK `150`, TIU `175`, TKP `225`)

  ## Tabel Nilai Ambang Batas (*Passing Grade*) Resmi
  | Jalur Kebutuhan | Syarat Minimum |
  | --- | --- |
  | **Umum (Reguler)** | TWK **65** · TIU **80** · TKP **166** |
  | **Cumlaude & Diaspora** | Kumulatif **≥ 311** · TIU **≥ 85** |
  | **Disabilitas, Putra/Putri Papua, & Daerah Tertinggal** | Kumulatif **≥ 286** · TIU **≥ 60** |

  ## Kisi-Kisi Resmi KemenPANRB
  - **TWK (5 aspek):** Nasionalisme, Integritas, Bela Negara, Pilar Negara (Pancasila, UUD 1945, NKRI, Bhinneka Tunggal Ika), dan Bahasa Indonesia.
  - **TIU (3 kemampuan):** Verbal (analogi, silogisme, analitis), Numerik (berhitung, deret angka, perbandingan kuantitatif, soal cerita), dan Figural (analogi, ketidaksamaan, serial gambar).
  - **TKP (6 aspek):** Pelayanan Publik, Jejaring Kerja, Sosial Budaya, Teknologi Informasi & Komunikasi, Profesionalisme, dan Anti Radikalisme.

  *Sumber referensi: KemenPANRB & BKN (KepmenPANRB No. 321 Tahun 2024).* $md$,
      6,
      true
    ),
    (
      'SKT',
      'Regulasi Resmi',
      'KepmenPANRB No. 347/2024: Mekanisme, Komposisi, & Penilaian PPPK',
      'kepmenpanrb-347-2024-seleksi-pppk',
      $md$## Dasar Hukum
  Disusun berdasarkan **Keputusan Menteri PANRB Nomor 347 Tahun 2024** tentang Mekanisme Seleksi Pegawai Pemerintah dengan Perjanjian Kerja (PPPK).

  ## Tahapan & Durasi Ujian (CAT BKN)
  1. **Seleksi Administrasi**
  2. **Seleksi Kompetensi** (berbasis komputer) — total **145 butir soal** dalam **130 menit** (penyesuaian waktu khusus bagi penyandang disabilitas sensorik netra: 165 menit kompetensi + 15 menit wawancara).

  ## Komposisi Soal & Bobot Nilai Resmi PPPK
  | Komponen | Jumlah Soal | Bobot Jawaban |
  | --- | --- | --- |
  | **Kompetensi Teknis** | 90 soal *(umum)* | Benar **5**, salah/kosong **0** |
  | **Kompetensi Manajerial** | 25 soal | Skala bertingkat **1–4**, kosong **0** |
  | **Kompetensi Sosial Kultural** | 20 soal | Skala bertingkat **1–4**, kosong **0** |
  | **Wawancara (CAT)** | 10 soal | Skala bertingkat **1–4**, kosong **0** |

  ## Aspek yang Diuji
  - **Manajerial (8 aspek):** Integritas, kerja sama, komunikasi, orientasi pada hasil, pelayanan publik, pengembangan diri & orang lain, mengelola perubahan, pengambilan keputusan.
  - **Sosial Kultural:** pengalaman berinteraksi dengan masyarakat majemuk sebagai **perekat bangsa**.
  - **Wawancara:** menggali aspek **integritas dan moralitas**.

  ## Sistem Kelulusan (Berbeda dari CPNS!)
  Kelulusan PPPK menurut KepmenPANRB 347/2024 **tidak menggunakan ambang batas mutlak**, melainkan **peringkat terbaik (*ranking*)** sesuai urutan prioritas pelamar (misal Eks THK-II dan Tenaga Non-ASN terdata di *database* BKN).

  *Sumber referensi: KemenPANRB (KepmenPANRB No. 347 Tahun 2024).* $md$,
      6,
      true
    ),
    (
      'SKB',
      'Regulasi Resmi',
      'UU No. 20/2023 tentang ASN: Hak (Pasal 21), Kewajiban, & Panduan BerAKHLAK',
      'uu-20-2023-asn-pasal-21-berakhlak',
      $md$## Dasar Hukum
  **Undang-Undang Nomor 20 Tahun 2023 tentang Aparatur Sipil Negara** (disahkan 31 Oktober 2023, menggantikan UU No. 5 Tahun 2014).

  ## 3 Fungsi Utama Pegawai ASN
  1. **Pelaksana kebijakan publik**
  2. **Pelayan publik**
  3. **Perekat dan pemersatu bangsa**

  ## 7 Komponen Hak / Penghargaan Pegawai ASN (Pasal 21)
  PNS dan PPPK memperoleh hak penghargaan materiel dan/atau nonmateriel yang meliputi:
  1. **Penghasilan** (gaji atau upah)
  2. **Penghargaan yang bersifat motivasi** (finansial dan/atau nonfinansial)
  3. **Tunjangan dan fasilitas**
  4. **Jaminan sosial** (kesehatan, kecelakaan kerja, kematian, pensiun, dan hari tua)
  5. **Lingkungan kerja** (fisik maupun nonfisik)
  6. **Pengembangan diri** (talenta, karier, dan kompetensi)
  7. **Bantuan hukum**

  ## Panduan Perilaku Resmi *Core Values* BerAKHLAK (Pasal 3 ayat 2)
  | Nilai | Panduan Perilaku Resmi |
  | --- | --- |
  | **Berorientasi Pelayanan** | Memahami & memenuhi kebutuhan warga; ramah, cekatan, solutif, dapat diandalkan; perbaikan tiada henti |
  | **Akuntabel** | Jujur, bertanggung jawab, cermat, disiplin; kelola BMN efektif/efisien; tidak menyalahgunakan wewenang |
  | **Kompeten** | Tingkatkan kompetensi diri; bantu orang lain belajar; kualitas kerja terbaik |
  | **Harmonis** | Hargai setiap orang apa pun latar belakangnya; suka menolong; lingkungan kondusif |
  | **Loyal** | Pegang teguh Pancasila, UUD 1945, NKRI; jaga nama baik ASN/instansi/negara; jaga rahasia jabatan |
  | **Adaptif** | Cepat menyesuaikan diri; terus berinovasi; bertindak proaktif |
  | **Kolaboratif** | Beri kesempatan berbagai pihak berkontribusi; terbuka bekerja sama; manfaatkan sumber daya bersama |

  ## Cakupan Manajemen ASN
  Perencanaan kebutuhan, pengadaan, pengembangan karier & promosi, kinerja, gaji/tunjangan/penghargaan, disiplin & pemberhentian, pelindungan/bantuan hukum, serta **digitalisasi manajemen ASN** berbasis **Sistem Merit**.

  *Sumber referensi: JDIH BPK RI / KemenPANRB (UU No. 20 Tahun 2023).* $md$,
      7,
      true
    )
  on conflict (slug) do update set
    category = excluded.category,
    sub_topic = excluded.sub_topic,
    title = excluded.title,
    content_markdown = excluded.content_markdown,
    estimated_read_minutes = excluded.estimated_read_minutes,
    is_published = excluded.is_published;
