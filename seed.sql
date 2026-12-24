  -- =====================================================================
  -- Seed Data SKD CPNS 2026
  -- Jalankan di Supabase Dashboard -> SQL Editor setelah schema.sql
  -- Bersifat idempoten: aman dijalankan ulang tanpa menduplikasi data.
  -- =====================================================================

  -- 1. Paket Tryout Contoh (Exams)
  insert into public.exams (
    id, title, description, batch_year, duration_minutes,
    passing_grade_twk, passing_grade_tiu, passing_grade_tkp, is_published
  )
  values (
    '11111111-1111-4111-8111-111111111111',
    'Simulasi SKD CPNS Batch 2026 — Paket 1',
    'Paket latihan awal untuk mencoba alur ruang ujian CAT, timer sinkron server, serta penilaian otomatis TWK, TIU, dan TKP.',
    2026, 100, 65, 80, 166, true
  )
  on conflict (id) do nothing;

  -- 2. Materi Belajar Berkualitas (Materials) — TWK, TIU, TKP
  insert into public.materials (
    category, sub_topic, title, slug, content_markdown,
    estimated_read_minutes, is_published
  )
  values
    -- ======================== TWK ========================
    (
      'TWK',
      'Pilar Negara',
      'Pancasila: Nilai Dasar, Instrumental, dan Praksis',
      'pancasila-nilai-dasar-instrumental-praksis',
      $md$## Ringkasan Inti
  Pancasila berkedudukan sebagai **dasar negara** (*philosophische grondslag*) sekaligus **ideologi terbuka**. Sebagai ideologi terbuka, Pancasila memiliki tiga dimensi nilai yang sering diuji pada soal penalaran TWK.

  ## 3 Dimensi Nilai Pancasila
  | Dimensi | Sifat | Contoh Nyata |
  | --- | --- | --- |
  | **Nilai Dasar** | Tetap, tidak berubah | Ketuhanan, Kemanusiaan, Persatuan, Kerakyatan, Keadilan |
  | **Nilai Instrumental** | Penjabaran kontekstual (dapat disesuaikan) | UUD 1945, Undang-Undang, Peraturan Pemerintah |
  | **Nilai Praksis** | Realisasi dalam kehidupan sehari-hari | Toleransi antarumat beragama, musyawarah RT, antre tertib |

  ## Pembeda Cepat di Soal
  - Jika soal menyebut **perubahan UU/kebijakan** yang tetap berlandaskan sila → **Nilai Instrumental**.
  - Jika soal menyebut **perilaku/tindakan sehari-hari warga atau ASN** → **Nilai Praksis**.
  - Jika soal menyebut **prinsip universal yang tidak boleh diganti** → **Nilai Dasar**.

  ## Tips Mengerjakan Soal TWK
  1. Bedakan antara **mengamalkan sila ke-2** (martabat, kemanusiaan, anti-perundungan, HAM) dengan **sila ke-5** (keadilan sosial, hak bersama, pemerataan ekonomi, tidak boros).
  2. Jika ada opsi tentang keputusan bersama yang menghargai pendapat minoritas → arahkan ke **sila ke-4**.
  3. Hindari jawaban yang bernada diskriminatif, memaksakan keyakinan, atau mengutamakan kepentingan golongan.$md$,
      6,
      true
    ),
    (
      'TWK',
      'UUD 1945',
      'Struktur & Amandemen UUD 1945 untuk SKD',
      'struktur-amandemen-uud-1945',
      $md$## Gambaran Umum
  UUD 1945 telah mengalami **4 kali amandemen** (1999, 2000, 2001, 2002). Setelah amandemen, MPR tidak lagi menjadi lembaga tertinggi negara — semua lembaga tinggi negara berkedudukan sejajar (*checks and balances*).

  ## Poin Amandemen yang Paling Sering Keluar
  - **Amandemen I (1999):** Pembatasan masa jabatan Presiden maksimal 2 periode (Pasal 7) dan penguatan peran legislatif DPR.
  - **Amandemen II (2000):** Otonomi daerah (Pasal 18), HAM (Pasal 28A–28J), serta pemisahan TNI dan Polri.
  - **Amandemen III (2001):** Kedaulatan rakyat dilaksanakan menurut UUD, pembentukan DPD dan Mahkamah Konstitusi (MK), pemilihan Presiden langsung.
  - **Amandemen IV (2002):** Penghapusan DPA, pembentukan Bank Sentral, anggaran pendidikan minimal 20% (Pasal 31 ayat 4).

  ## Tugas Utama Lembaga Yudikatif
  - **Mahkamah Agung (MA):** Kasasi, menguji peraturan perundang-undangan *di bawah UU* terhadap UU.
  - **Mahkamah Konstitusi (MK):** Menguji **UU terhadap UUD 1945**, memutus sengketa kewenangan lembaga negara, pembubaran parpol, dan perselisihan hasil pemilu.
  - **Komisi Yudisial (KY):** Menjaga dan menegakkan kehormatan serta perilaku hakim (mengusulkan pengangkatan hakim agung).

  ## Catatan Penting
  Bagian **Pembukaan UUD 1945** tidak boleh diubah karena memuat cita-cita kemerdekaan dan Pancasila sebagai dasar negara.$md$,
      6,
      true
    ),
    (
      'TWK',
      'Nasionalisme & Bela Negara',
      'Integritas, Nasionalisme, dan 5 Nilai Dasar Bela Negara',
      'integritas-nasionalisme-bela-negara',
      $md$## 5 Nilai Dasar Bela Negara
  Bela negara tidak hanya berbentuk angkat senjata. Sesuai UU No. 23 Tahun 2019, terdapat 5 nilai dasar bela negara:

  1. **Cinta tanah air** — menjaga kelestarian lingkungan, bangga produk dalam negeri.
  2. **Sadar berbangsa dan bernegara** — taat hukum, aktif berpartisipasi secara demokratis.
  3. **Setia pada Pancasila sebagai ideologi negara** — mengamalkan nilai-nilai Pancasila dalam pekerjaan.
  4. **Rela berkorban untuk bangsa dan negara** — mendahulukan kepentingan umum di atas kepentingan pribadi.
  5. **Kemampuan awal bela negara** — menjaga kesehatan jasmani/rohani, terus belajar meningkatkan kompetensi.

  ## Nasionalisme vs Chauvinisme
  - **Nasionalisme:** Mencintai bangsa sendiri **tanpa** merendahkan bangsa lain (terbuka dan setara).
  - **Chauvinisme:** Menganggap bangsa sendiri paling unggul dan meremehkan bangsa lain (ekstrem & negatif).
  - **Etnosentrisme:** Menilai budaya lain dengan kacamata budaya sendiri.

  ## Integritas ASN
  Inti soal integritas adalah **keselarasan antara ucapan, nilai, dan tindakan**, terutama saat tidak diawasi. Pilih jawaban yang menolak gratifikasi, mematuhi SOP, transparan, dan berani melaporkan penyimpangan melalui jalur resmi.$md$,
      5,
      true
    ),

    -- ======================== TIU ========================
    (
      'TIU',
      'Silogisme & Logika',
      'Trik Cepat Silogisme dan Penarikan Kesimpulan',
      'trik-cepat-silogisme-logika',
      $md$## 3 Aturan Emas Silogisme
  Untuk menghemat waktu di TIU, gunakan pola deduktif baku — jangan menebak berdasarkan "fakta di dunia nyata".

  1. **Modus Ponens:** Jika P → Q, dan P terjadi, maka **Q**.
  2. **Modus Tollens:** Jika P → Q, dan **tidak Q**, maka **tidak P**.
  3. **Silogisme Hipotetik:** Jika P → Q, dan Q → R, maka **P → R**.

  ## Ingkaran (Negasi) Pernyataan Kuantor
  - Ingkaran **"Semua A adalah B"** → **"Beberapa/Ada A yang bukan B"**.
  - Ingkaran **"Tidak ada A yang B"** → **"Beberapa/Ada A yang B"**.
  - Ingkaran **"P dan Q"** → **"tidak P atau tidak Q"** (*Hukum De Morgan*).
  - Ingkaran **"P atau Q"** → **"tidak P dan tidak Q"**.

  ## Jebakan Umum di Soal
  - Jika premis pertama **Semua A adalah B**, kita **tidak bisa** menyimpulkan *Semua B adalah A*.
  - Kata **"Sebagian"** dalam logika matematika berarti **ada minimal satu** (boleh saja sebenarnya semua).
  - Jika dua premis sama-sama menggunakan kata **"sebagian/beberapa"**, biasanya **tidak dapat ditarik kesimpulan yang pasti**.$md$,
      5,
      true
    ),
    (
      'TIU',
      'Numerik & Berhitung',
      'Deret Angka, Persentase, dan Perbandingan Cepat',
      'deret-angka-persentase-perbandingan',
      $md$## Strategi Pola Deret Angka
  Cek pola secara berurutan agar tidak membuang waktu lebih dari 45 detik per soal:
  1. **Selisih tetap** (+k atau -k) atau rasio tetap (×r atau ÷r).
  2. **Deret bertingkat** (cek selisih dari selisih).
  3. **Deret lompat 2** (pisahkan indeks ganjil dan genap).
  4. **Fibonacci** (suku berikutnya = jumlah dua suku sebelumnya).

  ## Pecahan Istimewa yang Wajib Hafal
  | Pecahan | Persen | Desimal |
  | --- | --- | --- |
  | 1/4 | 25% | 0,25 |
  | 1/5 | 20% | 0,20 |
  | 1/8 | 12,5% | 0,125 |
  | 1/3 | 33,33% | 0,333 |
  | 2/3 | 66,67% | 0,667 |

  ## Perbandingan Senilai vs Berbalik Nilai
  - **Senilai:** Jika A naik maka B naik (contoh: jumlah barang dan harga). Gunakan perkalian silang: `A1 / B1 = A2 / B2`.
  - **Berbalik Nilai:** Jika A naik maka B turun (contoh: jumlah pekerja dan waktu selesai, atau kecepatan dan waktu tempuh). Gunakan perkalian sejajar: `A1 × B1 = A2 × B2`.

  ## Rumus Cepat Kecepatan
  `Jarak = Kecepatan × Waktu`. Untuk kasus **berpapasan** dari arah berlawanan (berangkat bersamaan): `Waktu = Jarak / (V1 + V2)`.$md$,
      6,
      true
    ),
    (
      'TIU',
      'Analogi & Verbal',
      'Cara Menjawab Analogi Kata dengan Presisi',
      'analogi-kata-presisi',
      $md$## Prinsip Kalimat Penghubung
  Jangan mencocokkan makna kata secara longgar. Buat **satu kalimat spesifik** yang menghubungkan kata pertama dan kedua di soal, lalu uji setiap opsi dengan kalimat yang **persis sama arahnya**.

  ## Pola Hubungan yang Sering Muncul
  - **Fungsi / Alat:** *Termometer : Suhu* → "Termometer adalah alat untuk mengukur suhu."
  - **Bagian – Keseluruhan:** *Roda : Sepeda* → "Roda adalah bagian utama dari sepeda."
  - **Sebab – Akibat:** *Kemarau : Kekeringan* → "Kemarau berkepanjangan menyebabkan kekeringan."
  - **Tingkatan / Intensitas:** *Senang : Gembira* → "Gembira tingkatannya lebih tinggi dari senang."
  - **Profesi – Tempat / Hasil:** *Koki : Restoran* atau *Penulis : Buku*.

  ## Cek Urutan Kiri–Kanan
  Pastikan posisi kata di jawaban tidak terbalik. Jika soal berpola *Bahan → Produk*, maka opsi *Produk → Bahan* adalah pengecoh.$md$,
      4,
      true
    ),

    -- ======================== TKP ========================
    (
      'TKP',
      'Pelayanan Publik',
      'Strategi Skor 5 pada Soal Pelayanan Publik TKP',
      'strategi-skor-5-pelayanan-publik',
      $md$## Pola Penilaian TKP
  Di TKP tidak ada jawaban benar mutlak — setiap opsi memiliki bobot **1 sampai 5** (dan 0 hanya jika kosong). Untuk mencapai passing grade `166` dari 45 soal, target rata-rata aman adalah minimal **3,7 poin per soal**.

  ## Ciri Jawaban Skor 5 — Pelayanan Publik
  Pilih opsi yang menunjukkan sikap:
  - **Responsif dan solutif** terhadap kebutuhan masyarakat tanpa berbelit-belit.
  - **Ramah, empatik, dan tenang** menghadapi keluhan warga yang emosi.
  - **Taat prosedur namun membantu** (jelaskan alur dengan bahasa mudah, arahkan ke layanan tepat).
  - **Tidak membedakan latar belakang** (adil dan nondiskriminatif).

  ## Ciri Pengecoh (Skor Rendah 1–2)
  - Menyuruh warga mencari tahu sendiri atau langsung melempar ke rekan lain tanpa mendampingi.
  - Mengambil jalan pintas yang **melanggar aturan** hanya agar cepat selesai.
  - Membalas keluhan pelanggan dengan nada defensif atau emosional.$md$,
      5,
      true
    ),
    (
      'TKP',
      'Profesionalisme & Jejaring Kerja',
      'Profesionalisme, Jejaring Kerja, dan Sosial Budaya',
      'profesionalisme-jejaring-kerja-sosial-budaya',
      $md$## 1. Profesionalisme
  Fokus pada **tanggung jawab, kualitas kerja, dan penyelesaian masalah**.
  - Jika ada konflik antara kepentingan pribadi dan tenggat tugas mendesak, pilih opsi yang **menyelesaikan tugas utama dengan baik** sambil mencari solusi komunikasi yang wajar untuk urusan pribadi.

  ## 2. Jejaring Kerja
  Fokus pada **kolaborasi, komunikasi terbuka, dan saling percaya**.
  - Skor 5 biasanya: aktif mendengar pendapat anggota tim, berbagi informasi yang relevan, dan membangun kesepakatan bersama untuk target organisasi.

  ## 3. Sosial Budaya
  Fokus pada **toleransi, adaptasi, dan keterbukaan**.
  - Di lingkungan kerja baru dengan budaya berbeda, skor 5 selalu menunjukkan sikap **menghormati adat setempat, mau belajar, dan tetap objektif** dalam mengambil keputusan.

  ## 4. Teknologi Informasi & Komunikasi (TIK)
  - Skor 5 menunjukkan kemauan **mengadopsi teknologi baru secara proaktif**, mempelajari sistem kerja digital, serta tetap menjaga etika dan keamanan data.$md$,
      5,
      true
    ),
    (
      'TKP',
      'Anti Radikalisme',
      'Mengenali Indikator Skor 5 pada Anti Radikalisme',
      'strategi-anti-radikalisme-tkp',
      $md$## Prinsip Utama
  Soal Anti Radikalisme menilai komitmen ASN terhadap **Pancasila, UUD 1945, NKRI, dan Bhinneka Tunggal Ika**, serta kewaspadaan terhadap penyebaran paham ekstrem tanpa bersikap main hakim sendiri.

  ## Ciri Jawaban Skor 5
  - **Tegas menolak** ajakan atau konten yang mengarah pada intoleransi, kekerasan, atau penggantian ideologi negara.
  - **Mengedepankan dialog & klarifikasi** secara tenang bila masih bersifat salah paham atau informasi belum terverifikasi.
  - **Melaporkan melalui jalur resmi** (atasan, HR/kepegawaian, atau pihak berwenang) apabila menemukan indikasi pelanggaran serius.
  - **Aktif menjaga kerukunan** dengan menjadi penengah yang objektif dan inklusif.

  ## Hindari Opsi Skor Rendah
  - Bersikap **pasif/masa bodoh** ("biarkan saja selama tidak mengganggu saya").
  - Ikut **menyebarkan informasi provokatif** yang belum jelas kebenarannya.
  - **Menghakimi atau melakukan kekerasan** sendiri di luar prosedur hukum.$md$,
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

  -- 3. Soal & Opsi Contoh (Questions & Options A-E)
  insert into public.questions (
    id, exam_id, batch_year, category, sub_topic,
    question_text, explanation, order_number
  )
  values
    (
      '22222222-2222-4222-8222-222222222201',
      '11111111-1111-4111-8111-111111111111',
      2026, 'TWK', 'Pilar Negara',
      'Pemerintah mengesahkan undang-undang baru tentang perlindungan data pribadi sebagai bentuk penyesuaian terhadap perkembangan era digital yang berlandaskan nilai kemanusiaan dan keadilan. Dalam kedudukan Pancasila sebagai ideologi terbuka, kebijakan tersebut termasuk dalam dimensi nilai...',
      'Undang-Undang merupakan penjabaran kontekstual dari nilai dasar Pancasila yang dapat disesuaikan mengikuti perkembangan zaman, sehingga termasuk dimensi Nilai Instrumental.',
      1
    ),
    (
      '22222222-2222-4222-8222-222222222202',
      '11111111-1111-4111-8111-111111111111',
      2026, 'TWK', 'UUD 1945',
      'Apabila sebuah Undang-Undang dinilai bertentangan dengan UUD NRI Tahun 1945, lembaga negara yang berwenang melakukan pengujian (judicial review) adalah...',
      'Sesuai Pasal 24C UUD 1945, Mahkamah Konstitusi (MK) berwenang menguji Undang-Undang terhadap UUD 1945. Mahkamah Agung menguji peraturan di bawah Undang-Undang terhadap Undang-Undang.',
      2
    ),
    (
      '22222222-2222-4222-8222-222222222203',
      '11111111-1111-4111-8111-111111111111',
      2026, 'TIU', 'Silogisme & Logika',
      'Semua peserta seleksi yang lulus tahap akhir mengikuti pelatihan dasar. Raka tidak mengikuti pelatihan dasar. Kesimpulan yang paling tepat adalah...',
      'Dengan aturan Modus Tollens (Jika P → Q, dan tidak Q, maka tidak P): karena Raka tidak mengikuti pelatihan dasar, maka Raka tidak lulus tahap akhir.',
      3
    ),
    (
      '22222222-2222-4222-8222-222222222204',
      '11111111-1111-4111-8111-111111111111',
      2026, 'TIU', 'Numerik & Berhitung',
      'Sebuah proyek renovasi dapat diselesaikan oleh 12 pekerja dalam waktu 20 hari. Jika proyek tersebut ingin diselesaikan dalam waktu 15 hari dengan laju kerja yang sama, berapa jumlah pekerja yang dibutuhkan?',
      'Ini adalah perbandingan berbalik nilai: 12 × 20 = P × 15 → 240 = 15P → P = 16 pekerja.',
      4
    ),
    (
      '22222222-2222-4222-8222-222222222205',
      '11111111-1111-4111-8111-111111111111',
      2026, 'TKP', 'Pelayanan Publik',
      'Saat Anda bertugas di loket pelayanan, seorang warga datang dengan nada tinggi karena berkas permohonannya ditolak akibat kurang satu dokumen persyaratan. Sikap Anda yang paling tepat adalah...',
      'Skor tertinggi (5) pada Pelayanan Publik menunjukkan empati, ketenangan, penjelasan prosedur yang jelas, dan bantuan solutif tanpa melanggar aturan.',
      5
    )
  on conflict (id) do nothing;

  insert into public.options (question_id, label, option_text, score_weight)
  values
    -- Soal 1 (TWK)
    ('22222222-2222-4222-8222-222222222201', 'A', 'Nilai dasar', 0),
    ('22222222-2222-4222-8222-222222222201', 'B', 'Nilai instrumental', 5),
    ('22222222-2222-4222-8222-222222222201', 'C', 'Nilai praksis', 0),
    ('22222222-2222-4222-8222-222222222201', 'D', 'Nilai filosofis', 0),
    ('22222222-2222-4222-8222-222222222201', 'E', 'Nilai sosiologis', 0),

    -- Soal 2 (TWK)
    ('22222222-2222-4222-8222-222222222202', 'A', 'Mahkamah Agung', 0),
    ('22222222-2222-4222-8222-222222222202', 'B', 'Komisi Yudisial', 0),
    ('22222222-2222-4222-8222-222222222202', 'C', 'Dewan Perwakilan Rakyat', 0),
    ('22222222-2222-4222-8222-222222222202', 'D', 'Mahkamah Konstitusi', 5),
    ('22222222-2222-4222-8222-222222222202', 'E', 'Majelis Permusyawaratan Rakyat', 0),

    -- Soal 3 (TIU)
    ('22222222-2222-4222-8222-222222222203', 'A', 'Raka sedang menunda pelatihan dasar.', 0),
    ('22222222-2222-4222-8222-222222222203', 'B', 'Raka bukan peserta seleksi.', 0),
    ('22222222-2222-4222-8222-222222222203', 'C', 'Raka tidak lulus tahap akhir.', 5),
    ('22222222-2222-4222-8222-222222222203', 'D', 'Sebagian peserta tidak mengikuti pelatihan.', 0),
    ('22222222-2222-4222-8222-222222222203', 'E', 'Tidak dapat ditarik kesimpulan.', 0),

    -- Soal 4 (TIU)
    ('22222222-2222-4222-8222-222222222204', 'A', '14 pekerja', 0),
    ('22222222-2222-4222-8222-222222222204', 'B', '15 pekerja', 0),
    ('22222222-2222-4222-8222-222222222204', 'C', '16 pekerja', 5),
    ('22222222-2222-4222-8222-222222222204', 'D', '18 pekerja', 0),
    ('22222222-2222-4222-8222-222222222204', 'E', '20 pekerja', 0),

    -- Soal 5 (TKP — bobot 1 sampai 5)
    ('22222222-2222-4222-8222-222222222205', 'A', 'Memintanya berhenti berteriak lalu memanggil keamanan sebelum mendengarkan masalahnya.', 1),
    ('22222222-2222-4222-8222-222222222205', 'B', 'Tetap memproses berkasnya agar ia cepat pergi meski dokumen belum lengkap.', 2),
    ('22222222-2222-4222-8222-222222222205', 'C', 'Menyerahkan daftar persyaratan tertulis dan menyuruhnya kembali besok.', 3),
    ('22222222-2222-4222-8222-222222222205', 'D', 'Mendengarkan keluhannya dengan tenang lalu menunjukkan dokumen mana yang kurang.', 4),
    ('22222222-2222-4222-8222-222222222205', 'E', 'Menenangkan warga dengan empati, menjelaskan alasan secara jelas, serta membantu mengecek alternatif pengiriman dokumen sesuai prosedur.', 5)
  on conflict (question_id, label) do nothing;
