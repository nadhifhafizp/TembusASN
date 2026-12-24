-- =====================================================================
-- MODUL LENGKAP TWK (5 Modul Mendalam — Standar Buku Persiapan SKD)
-- Berisi materi mendalam, dasar hukum, tabel perbandingan, jebakan soal,
-- dan contoh soal + pembahasan langkah demi langkah.
-- Jalankan di Supabase Dashboard -> SQL Editor (idempoten).
-- =====================================================================

insert into public.materials (
  category, sub_topic, title, slug, content_markdown,
  estimated_read_minutes, is_published
)
values
  (
    'TWK',
    'Pilar Negara',
    'Modul Lengkap Pancasila: Sejarah Perumusan, Ideologi Terbuka, & Pengamalan Sila 1–5',
    'twk-lengkap-pancasila-45-butir',
    $md$## 1. Kedudukan dan Fungsi Pancasila
Dalam sistem ketatanegaraan Indonesia, Pancasila memiliki beberapa kedudukan utama yang sering dibedakan dalam soal TWK:
- **Dasar Negara (*Philosophische Grondslag*):** sumber dari segala sumber hukum di Indonesia (UU No. 12 Tahun 2011 Pasal 2). Seluruh peraturan mulai dari UUD 1945 hingga Perda tidak boleh bertentangan dengan nilai Pancasila.
- **Pandangan Hidup Bangsa (*Weltanschauung*):** pedoman sikap, etika, dan perilaku masyarakat Indonesia sehari-hari.
- **Ideologi Terbuka:** nilai dasarnya tetap, tetapi penjabaran operasionalnya dapat berkembang mengikuti dinamika zaman tanpa kehilangan jati diri.
- **Perjanjian Luhur Bangsa:** kesepakatan bersama para pendiri bangsa pada 18 Agustus 1945 demi menyatukan seluruh wilayah Indonesia yang majemuk.

## 2. Kronologi Perumusan Pancasila (Sering Jadi Soal Fakta & Nilai)
1. **Sidang BPUPKI I (29 Mei – 1 Juni 1945):** pembahasan dasar negara oleh Moh. Yamin (29 Mei), Soepomo (31 Mei), dan Ir. Soekarno (1 Juni — memperkenalkan nama **Pancasila**, sehingga 1 Juni diperingati sebagai Hari Lahir Pancasila).
2. **Panitia Sembilan & Piagam Jakarta (22 Juni 1945):** menghasilkan rumusan kompromi awal (*Jakarta Charter*).
3. **Sidang PPKI I (18 Agustus 1945):** mengesahkan UUD 1945 beserta rumusan resmi Pancasila dalam Pembukaan alinea ke-4. Perubahan krusial pada sila pertama menjadi **"Ketuhanan Yang Maha Esa"** merupakan teladan jiwa besar demi persatuan bangsa (terutama mengakomodasi aspirasi masyarakat Indonesia bagian timur).

## 3. Tiga Dimensi Nilai Pancasila sebagai Ideologi Terbuka
| Dimensi | Sifat | Bentuk Konkret | Kata Kunci di Soal |
| --- | --- | --- | --- |
| **Nilai Dasar** | Universal, tetap, tidak berubah | Kelima sila Pancasila itu sendiri | Asas filosofis, prinsip tetap, tidak dapat diubah |
| **Nilai Instrumental** | Dinamis, kontekstual, penjabaran | UUD 1945, Tap MPR, UU, PP, Perpres, Perda, kebijakan publik | Pengesahan UU baru, revisi peraturan, program pemerintah |
| **Nilai Praksis** | Nyata dalam keseharian | Sikap warga & ASN (toleransi, antre, musyawarah, jujur) | Tindakan individu/masyarakat, perilaku sehari-hari |

## 4. Peta Pengamalan Sila 1–5 (Acuan Tap MPR No. I/MPR/2003)
- **Sila 1 (Ketuhanan Yang Maha Esa):** percaya & takwa kepada Tuhan YME; hormat-menghormati & bekerja sama antarpemeluk agama; membina kerukunan hidup; agama adalah urusan pribadi dengan Tuhan; **tidak memaksakan suatu agama/kepercayaan kepada orang lain**.
- **Sila 2 (Kemanusiaan yang Adil dan Beradab):** mengakui persamaan derajat, hak, dan kewajiban asasi tanpa membedakan suku, keturunan, agama, jenis kelamin, atau kedudukan sosial; saling mencintai sesama manusia; tenggang rasa; tidak semena-mena; menjunjung tinggi nilai kemanusiaan & membela kebenaran/keadilan; gemar melakukan kegiatan kemanusiaan.
- **Sila 3 (Persatuan Indonesia):** menempatkan persatuan, kesatuan, serta kepentingan bangsa dan negara di atas kepentingan pribadi/golongan; sanggup & rela berkorban untuk negara; cinta tanah air & bangsa; bangga berkebangsaan dan bertanah air Indonesia; memajukan pergaulan demi persatuan dan kesatuan yang ber-Bhinneka Tunggal Ika.
- **Sila 4 (Kerakyatan yang Dipimpin oleh Hikmat Kebijaksanaan dalam Permusyawaratan/Perwakilan):** setiap warga punya kedudukan/hak/kewajiban sama; tidak memaksakan kehendak kepada orang lain; mengutamakan musyawarah dalam mengambil keputusan bersama; musyawarah untuk mufakat diliputi semangat kekeluargaan; **menghormati dan melaksanakan setiap keputusan yang dicapai dengan itikad baik dan rasa tanggung jawab**; keputusan harus dapat dipertanggungjawabkan secara moral kepada Tuhan YME.
- **Sila 5 (Keadilan Sosial bagi Seluruh Rakyat Indonesia):** mengembangkan perbuatan luhur/kekeluargaan/gotong royong; bersikap adil; menjaga keseimbangan antara hak dan kewajiban; menghormati hak orang lain; suka memberi pertolongan agar orang lain dapat berdiri sendiri; **tidak menggunakan hak milik untuk pemerasan, pemborosan, atau gaya hidup mewah**; suka bekerja keras; menghargai hasil karya orang lain.

## 5. Cara Membongkar Jebakan Paling Sering Muncul
- **Menolong korban bencana vs Menolong agar mandiri:** simpati/kemanusiaan murni (donor darah, evakuasi bencana) → **Sila 2**. Pemberdayaan ekonomi, koperasi, pemerataan fasilitas umum, hemat anggaran, tidak boros, menghargai hak cipta/karya → **Sila 5**.
- **Kerukunan umat beragama vs Kerukunan antar suku:** terkait ibadah/keyakinan → **Sila 1**. Terkait suku/bahasa/persatuan wilayah NKRI → **Sila 3**.

---

## 6. Contoh Soal & Pembahasan Langkah demi Langkah

> **Contoh 1:** Pemerintah menerbitkan Undang-Undang Perlindungan Data Pribadi agar keamanan warga di ruang digital tetap terjaga sesuai nilai keadilan dan kemanusiaan. Kebijakan ini merupakan wujud Pancasila pada dimensi...
- **Analisis:** Fokus pada frasa *"menerbitkan Undang-Undang"* (aturan hukum tertulis sebagai penjabaran kontekstual sesuai perkembangan zaman).
- **Jawaban:** **Nilai Instrumental**.

> **Contoh 2:** Saat rapat RT membahas jadwal kerja bakti, Pak Andi berbeda pendapat dengan mayoritas warga. Setelah musyawarah mencapai mufakat, Pak Andi tetap hadir dan bekerja penuh semangat. Sikap Pak Andi mencerminkan sila ke...
- **Analisis:** Kata kunci: *musyawarah, menerima hasil keputusan bersama, melaksanakan dengan itikad baik dan tanggung jawab*.
- **Jawaban:** **Sila ke-4**.

> **Contoh 3:** Seorang aparatur memilih tidak membeli perangkat kantor mewah di luar kebutuhan dan mengalihkan anggaran untuk menambah akses layanan bagi warga pedalaman. Nilai yang paling dominan adalah...
- **Analisis:** Kata kunci: *tidak boros/gaya hidup mewah* serta *pemerataan layanan bagi warga*.
- **Jawaban:** **Sila ke-5**. $md$,
    14,
    true
  ),
  (
    'TWK',
    'UUD 1945',
    'Modul Lengkap UUD NRI Tahun 1945: 4 Alinea Pembukaan, 4 Amandemen, & Lembaga Negara',
    'twk-lengkap-uud-1945-lembaga-negara',
    $md$## 1. Makna 4 Alinea Pembukaan UUD 1945 (Sangat Sering Diuji!)
Pembukaan UUD 1945 memiliki kedudukan tetap dan **tidak dapat diubah** karena mengubah Pembukaan berarti membubarkan negara proklamasi 17 Agustus 1945.
1. **Alinea ke-1:** Dalil objektif (penjajahan tidak sesuai perikemanusiaan dan perikeadilan) dan dalil subjektif (aspirasi bangsa Indonesia untuk merdeka) — dasar politik luar negeri anti-kolonialisme.
2. **Alinea ke-2:** Penghargaan terhadap perjuangan pergerakan kemerdekaan serta cita-cita negara yang **merdeka, bersatu, berdaulat, adil, dan makmur**.
3. **Alinea ke-3:** Pengakuan religius (*"Atas berkat rahmat Allah Yang Maha Kuasa"*) sekaligus pernyataan proklamasi kemerdekaan.
4. **Alinea ke-4:** Memuat **4 tujuan negara** (melindungi segenap bangsa dan seluruh tumpah darah Indonesia, memajukan kesejahteraan umum, mencerdaskan kehidupan bangsa, ikut melaksanakan ketertiban dunia), bentuk negara Republik berkedaulatan rakyat, serta **rumusan sah Pancasila**.

## 2. Ringkasan Lengkap 4 Kali Amandemen UUD 1945
| Amandemen | Tanggal Pengesahan | Perubahan Kunci yang Wajib Hafal |
| --- | --- | --- |
| **Amandemen I** | 19 Oktober 1999 | Pembatasan masa jabatan Presiden & Wapres maks 2 periode (Pasal 7); penguatan fungsi legislasi DPR (mengurangi *executive heavy*) |
| **Amandemen II** | 18 Agustus 2000 | Otonomi daerah (Pasal 18), bab lengkap **HAM (Pasal 28A–28J)**, pemisahan fungsi TNI (pertahanan) dan Polri (keamanan), identitas bendera/bahasa/lambang/lagu |
| **Amandemen III** | 9 November 2001 | Kedaulatan rakyat dilaksanakan menurut UUD (MPR bukan lagi lembaga tertinggi); pemilihan Presiden langsung oleh rakyat; pembentukan **DPD**, **MK**, dan **KY** |
| **Amandemen IV** | 10 Agustus 2002 | Penghapusan DPA; pengaturan mata uang & Bank Sentral; **anggaran pendidikan minimal 20% APBN/APBD (Pasal 31 ayat 4)**; Pasal 33 & 34 tentang perekonomian dan jaminan sosial |

## 3. Kewenangan Lembaga Negara Pasca-Amandemen (*Checks and Balances*)
- **MPR (Pasal 3):** Mengubah & menetapkan UUD; melantik Presiden & Wapres; memberhentikan Presiden/Wapres dalam masa jabatan menurut UUD (setelah putusan MK).
- **DPR (Pasal 20–20A):** Memiliki 3 fungsi utama (**Legislasi**, **Anggaran**, **Pengawasan**) dan 3 hak utama (**Interpelasi** = meminta keterangan pemerintah, **Angket** = menyelidiki dugaan pelanggaran UU, **Menyatakan Pendapat**).
- **DPD (Pasal 22D):** Mengajukan dan ikut membahas RUU yang berkaitan dengan otonomi daerah, hubungan pusat–daerah, pemekaran wilayah, serta perimbangan keuangan pusat–daerah.
- **Presiden (Pasal 4–15):** Kepala negara sekaligus kepala pemerintahan; memegang kekuasaan membentuk UU bersama DPR; menetapkan PP; mengangkat menteri; memberi grasi & rehabilitasi (dengan pertimbangan MA); memberi amnesti & abolisi (dengan pertimbangan DPR).
- **BPK (Pasal 23E):** Lembaga bebas dan mandiri untuk memeriksa pengelolaan & tanggung jawab keuangan negara.
- **Mahkamah Agung / MA (Pasal 24A):** Mengadili pada tingkat **kasasi** dan menguji **peraturan di bawah UU terhadap UU** (misal PP, Perpres, Perda vs UU).
- **Mahkamah Konstitusi / MK (Pasal 24C):** Mengadili pada tingkat pertama dan terakhir yang putusannya bersifat final untuk: (1) menguji **UU terhadap UUD 1945**, (2) memutus sengketa kewenangan lembaga negara, (3) memutus pembubaran partai politik, (4) memutus perselisihan hasil pemilu, serta memutus pendapat DPR terkait dugaan pelanggaran Presiden/Wapres.
- **Komisi Yudisial / KY (Pasal 24B):** Mengusulkan pengangkatan hakim agung serta menjaga dan menegakkan kehormatan, keluhuran martabat, dan perilaku hakim.

## 4. Pembeda Hak Prerogatif Presiden (Jebakan Klasik!)
- **Pertimbangan MA:** **Grasi** (pengampunan/pengurangan hukuman) & **Rehabilitasi** (pemulihan nama baik) → *hafalan: **MA = G-R** ("MaGaR")*.
- **Pertimbangan DPR:** **Amnesti** (pengampunan massal/pidana politik) & **Abolisi** (penghentian proses penuntutan pidana) → *hafalan: **DPR = A-A***.

---

## 5. Contoh Soal & Pembahasan

> **Contoh 1:** Sebuah Peraturan Daerah Provinsi dinilai bertentangan dengan Undang-Undang tentang Pemerintahan Daerah. Lembaga yang berwenang melakukan uji materiil atas Perda tersebut adalah...
- **Analisis:** Perda berada **di bawah UU**. Pengujian peraturan di bawah UU terhadap UU adalah kewenangan **Mahkamah Agung** (bukan MK).
- **Jawaban:** **Mahkamah Agung (MA)**.

> **Contoh 2:** DPR mencurigai adanya pelanggaran peraturan perundang-undangan dalam kebijakan strategis pemerintah dan membentuk panitia khusus untuk melakukan penyelidikan mendalam. Hak DPR yang sedang digunakan adalah...
- **Analisis:** Meminta keterangan = Interpelasi; **Menyelidiki** pelaksanaan UU/kebijakan yang diduga bertentangan dengan peraturan = **Hak Angket**.
- **Jawaban:** **Hak Angket**.

> **Contoh 3:** Program pengiriman pasukan perdamaian Kontingen Garuda di bawah mandat PBB merupakan perwujudan tujuan negara dalam Pembukaan UUD 1945 alinea ke-4, yaitu...
- **Analisis:** Alinea ke-4 menyebut *"ikut melaksanakan ketertiban dunia yang berdasarkan kemerdekaan, perdamaian abadi, dan keadilan sosial"*.
- **Jawaban:** **Ikut melaksanakan ketertiban dunia berdasarkan kemerdekaan, perdamaian abadi, dan keadilan sosial**. $md$,
    14,
    true
  ),
  (
    'TWK',
    'NKRI & Pemerintahan',
    'Modul Lengkap NKRI, Otonomi Daerah, & Hierarki Peraturan Perundang-Undangan',
    'twk-lengkap-nkri-otonomi-ketatanegaraan',
    $md$## 1. Konsep NKRI & Sistem Presidensial
Sesuai **Pasal 1 ayat (1) UUD 1945**, Indonesia adalah negara kesatuan yang berbentuk republik. Ciri sistem presidensial Indonesia:
- Presiden dan Wakil Presiden dipilih langsung oleh rakyat untuk masa jabatan 5 tahun (maksimal 2 periode).
- Presiden **tidak dapat membubarkan DPR**, dan DPR tidak dapat menjatuhkan Presiden hanya karena alasan politik (harus melalui mekanisme *impeachment* konstitusional via MK dan MPR).
- Menteri diangkat, diberhentikan, dan bertanggung jawab kepada Presiden.

## 2. Otonomi Daerah & Pembagian Urusan Pemerintahan (UU No. 23/2014)
Otonomi daerah adalah hak, wewenang, dan kewajiban daerah otonom untuk mengatur dan mengurus sendiri urusan pemerintahan dan kepentingan masyarakat setempat dalam sistem NKRI.

### A. Tiga Asas Penyelenggaraan Pemerintahan Daerah
| Asas | Pelaksana | Ciri Utama |
| --- | --- | --- |
| **Desentralisasi** | Daerah otonom (Pemda) | Penyerahan urusan dari pusat ke daerah; menjadi urusan rumah tangga daerah |
| **Dekonsentrasi** | Gubernur sebagai wakil pusat / instansi vertikal | Pelimpahan sebagian urusan pemerintahan pusat kepada perangkat di daerah |
| **Tugas Pembantuan** | Daerah / Desa atas penugasan pusat/provinsi | Penugasan melaksanakan urusan tertentu disertai pembiayaan & sarana |

### B. Pembagian Urusan Pemerintahan
1. **Urusan Absolut (Mutlak Milik Pemerintah Pusat — 6 bidang):**
   - Politik luar negeri, Pertahanan, Keamanan, Yustisi (peradilan), Moneter & fiskal nasional, dan Agama.
   - *Trik hafal:* **"Pol-Per-Ke-Yu-Mo-Ag"**.
2. **Urusan Konkuren (Dibagi antara Pusat, Provinsi, & Kab/Kota):** terdiri dari urusan wajib pelayanan dasar (pendidikan, kesehatan, PU, perumahan rakyat, trantibumlinmas, sosial), wajib non-pelayanan dasar, dan urusan pilihan (pariwisata, pertanian, kelautan, dll.).
3. **Urusan Pemerintahan Umum:** menjadi kewenangan Presiden sebagai kepala pemerintahan (pembinaan wawasan kebangsaan, kerukunan antarumat, koordinasi Forkopimda).

## 3. Hierarki Peraturan Perundang-Undangan (UU No. 12/2011)
Urutan resmi dari tertinggi ke terendah:
1. UUD NRI Tahun 1945
2. Ketetapan MPR (Tap MPR)
3. Undang-Undang (UU) / Peraturan Pemerintah Pengganti Undang-Undang (Perppu)
4. Peraturan Pemerintah (PP)
5. Peraturan Presiden (Perpres)
6. Peraturan Daerah (Perda) Provinsi
7. Peraturan Daerah (Perda) Kabupaten/Kota

### Tiga Asas Penyelesaian Konflik Norma Hukum
- ***Lex superior derogat legi inferiori*:** aturan lebih tinggi mengesampingkan aturan lebih rendah (misal UU mengalahkan Perda).
- ***Lex specialis derogat legi generali*:** aturan yang lebih khusus mengesampingkan aturan yang lebih umum (misal UU Tipikor mengesampingkan KUHP umum untuk kasus korupsi).
- ***Lex posterior derogat legi priori*:** aturan baru mengesampingkan aturan lama yang **sederajat** (misal UU No. 20/2023 menggantikan UU No. 5/2014).

---

## 4. Contoh Soal & Pembahasan

> **Contoh 1:** Pemerintah Kabupaten X berencana menerbitkan mata uang lokal sendiri untuk meningkatkan transaksi pariwisata daerah. Secara konstitusional kebijakan tersebut tidak diperbolehkan karena urusan moneter termasuk...
- **Analisis:** Moneter dan fiskal nasional adalah 1 dari 6 **urusan pemerintahan absolut** yang hanya menjadi kewenangan Pemerintah Pusat.
- **Jawaban:** **Urusan pemerintahan absolut milik Pemerintah Pusat**.

> **Contoh 2:** Ketika terjadi tindak pidana korupsi oleh pejabat publik, penegak hukum menggunakan UU Pemberantasan Tindak Pidana Korupsi dibanding pasal umum dalam KUHP. Asas hukum yang diterapkan adalah...
- **Analisis:** UU Tipikor bersifat lebih khusus (*specialis*) dibanding KUHP yang bersifat umum (*generalis*).
- **Jawaban:** ***Lex specialis derogat legi generali***. $md$,
    12,
    true
  ),
  (
    'TWK',
    'Nasionalisme & Bela Negara',
    'Modul Lengkap Nasionalisme, Bela Negara, Integritas, & Sejarah Kebangsaan',
    'twk-lengkap-nasionalisme-bela-negara-sejarah',
    $md$## 1. Nasionalisme Sehat vs Penyimpangan Sempit
- **Nasionalisme:** paham yang menempatkan kesetiaan tertinggi individu pada bangsa dan negara secara terbuka, demokratis, serta tetap menghormati bangsa lain.
- **Patriotisme:** sikap rela berkorban, berani, dan pantang menyerah demi membela serta memajukan tanah air.
- **Penyimpangan yang sering dijadikan pengecoh:**
  - **Chauvinisme:** rasa cinta tanah air berlebihan yang merendahkan dan memusuhi bangsa lain.
  - **Primordialisme:** keterikatan sempit pada ikatan asal (suku, daerah, golongan) di atas kepentingan nasional.
  - **Etnosentrisme:** menilai budaya lain semata-mata menggunakan standar budaya sendiri.
  - **Sukuisme / Sektarianisme:** mengutamakan kepentingan suku atau kelompok tertentu secara eksklusif.

## 2. Bela Negara Resmi (UUD 1945 Pasal 27 ayat 3 & UU No. 23 Tahun 2019)
Sesuai **Pasal 7 ayat (3) UU No. 23/2019**, terdapat **5 Nilai Dasar Bela Negara**:
1. **Cinta tanah air** — mengenal wilayah nusantara, melestarikan lingkungan, bangga produk dalam negeri.
2. **Sadar berbangsa dan bernegara** — taat hukum, disiplin, ikut berpartisipasi dalam demokrasi.
3. **Setia pada Pancasila sebagai ideologi negara** — mengamalkan nilai Pancasila & menolak ideologi transnasional yang bertentangan dengan NKRI.
4. **Rela berkorban untuk bangsa dan negara** — mendahulukan kepentingan umum di atas kepentingan pribadi/golongan.
5. **Kemampuan awal Bela Negara** — menjaga kesehatan fisik/mental, terus meningkatkan kompetensi profesi, tanggap darurat.

*Catatan penting:* Bela negara bagi warga sipil & ASN tidak hanya berbentuk militer (Komponen Cadangan), melainkan terutama melalui **pengabdian sesuai profesi** (dokter melayani pasien di daerah terpencil, guru mengajar dengan tulus, ASN IT menjaga keamanan data publik).

## 3. Integritas & 9 Nilai Anti-Korupsi (KPK)
Integritas adalah kesesuaian antara **hati, ucapan, dan perbuatan** secara konsisten — terutama ketika tidak ada pengawasan.
Sembilan nilai anti-korupsi yang sering dipakai di soal studi kasus TWK (*hafalan: **"Ju-Pe-Man-Di-Tang-Ker-Se-Be-Ad"**)*:
1. **Jujur** (tidak memanipulasi data/laporan)
2. **Peduli** (peka terhadap kebutuhan warga & rekan)
3. **Mandiri** (tidak bergantung pada perlakuan istimewa)
4. **Disiplin** (patuh jam kerja & SOP)
5. **Tanggung jawab** (menuntaskan pekerjaan & berani mengakui salah)
6. **Kerja keras** (tidak mencari jalan pintas ilegal)
7. **Sederhana** (tidak pamer/hedonisme/pemborosan)
8. **Berani** (berani menolak gratifikasi & melapor pelanggaran)
9. **Adil** (tidak memihak dan tidak nepotisme)

## 4. Garis Waktu Sejarah Kebangsaan yang Sering Keluar
| Periode / Tanggal | Peristiwa | Makna Kebangsaan |
| --- | --- | --- |
| **20 Mei 1908** | Budi Utomo (dr. Soetomo & mahasiswa STOVIA) | Kebangkitan Nasional; perjuangan beralih dari fisik kedaerahan ke organisasi modern |
| **1912** | Indische Partij (Tiga Serangkai: Douwes Dekker, Cipto Mangunkusumo, Ki Hajar Dewantara) | Partai politik pertama yang secara tegas menuntut kemerdekaan Hindia |
| **28 Oktober 1928** | Kongres Pemuda II — **Sumpah Pemuda** | Ikrar satu tanah air, satu bangsa, satu bahasa; lagu *Indonesia Raya* pertama kali diperdengarkan |
| **16 Agustus 1945** | Peristiwa Rengasdengklok | Golongan muda mendesak Soekarno–Hatta segera memproklamasikan kemerdekaan tanpa campur tangan Jepang |
| **17–18 Agustus 1945** | Proklamasi & Sidang PPKI I | Lahirnya negara merdeka; pengesahan UUD 1945 & pemilihan Presiden–Wapres |
| **1955** | Konferensi Asia-Afrika (Bandung) | Melahirkan Dasasila Bandung; fondasi politik luar negeri **Bebas Aktif** |

---

## 5. Contoh Soal & Pembahasan

> **Contoh 1:** Seorang guru ASN tetap mengajar dengan penuh dedikasi di wilayah 3T meski fasilitas terbatas dan ia berpeluang pindah ke kota besar. Tindakan tersebut paling tepat dikategorikan sebagai wujud bela negara berupa...
- **Analisis:** Mengutamakan pengabdian bagi bangsa sesuai profesi dan bersedia mengorbankan kenyamanan pribadi.
- **Jawaban:** **Rela berkorban untuk bangsa dan negara** (pengabdian sesuai profesi).

> **Contoh 2:** Seorang bendahara proyek menolak tawaran *cashback* dari penyedia barang meski rekan-rekan lain menganggapnya lumrah. Nilai inti yang ditunjukkan adalah...
- **Analisis:** Konsisten berpegang pada kejujuran dan menolak gratifikasi meski dalam tekanan lingkungan.
- **Jawaban:** **Integritas** (nilai jujur dan berani). $md$,
    13,
    true
  ),
  (
    'TWK',
    'Bahasa Indonesia',
    'Modul Lengkap Bahasa Indonesia SKD: EYD V, Kalimat Efektif, Paragraf, & Kata Baku',
    'twk-lengkap-bahasa-indonesia-eyd-v',
    $md$## 1. Kaidah Penting EYD Edisi V (Badan Bahasa Kemendikbudristek)
1. **Penulisan `di-` (imbuhan) vs `di` (kata depan):**
   - Imbuhan pasif (bisa diubah jadi `me-`) → **digabung**: *dibaca, ditulis, dipublikasikan, dikelola*.
   - Kata depan tempat/arah → **dipisah**: *di kantor, di atas meja, di antara, ke luar negeri, dari sekolah*.
2. **Pembaruan Resmi EYD V (Sering Jadi Pengecoh!):**
   - Monoftong **`eu`** diakui secara resmi (*eurih, seudati, sadeu*).
   - Bentuk terikat **`maha-`** yang merujuk Tuhan **ditulis terpisah**: *Maha Esa, Maha Kuasa, Maha Pengasih* (kecuali *mahasiswa, mahaguru*).
   - Judul buku, film, album, siniar, dan media cetak ditulis **huruf miring**, bukan tanda petik.
   - Penulisan resmi kitab suci: **`Al-Qur'an`** (dengan tanda hubung).
3. **Huruf Kapital yang Paling Sering Diuji:**
   - Jabatan + nama orang/wilayah → **Kapital** (*Presiden Soekarno, Gubernur Jawa Barat*).
   - Jabatan berdiri sendiri → **huruf kecil** (*seorang gubernur menghadiri acara*).
   - Geografi sebagai nama diri → **Kapital** (*Sungai Musi, Selat Bali*); sebagai jenis barang/bukan nama diri → **kecil** (*gula jawa, jeruk bali, menyeberangi sungai*).
   - Nama bangsa/suku/bahasa → **Kapital pada nama dirinya saja** (*bahasa Indonesia, suku Bugis, bangsa Melayu*).

## 2. Lima Syarat Kalimat Efektif
1. **Kesepadanan (S–P jelas):** Jangan meletakkan preposisi (*bagi, dalam, untuk, pada, di*) di depan subjek!
   - *Salah:* *"Bagi seluruh peserta wajib membawa kartu ujian."* (tidak punya subjek).
   - *Benar:* *"Seluruh peserta wajib membawa kartu ujian."*
2. **Kehematan (bebas pleonasme):** Hindari kata bermakna ganda seperti *naik ke atas, turun ke bawah, mundur ke belakang, agar supaya, para hadirin sekalian, sangat indah sekali, saling tolong-menolong*.
3. **Kesejajaran (paralelisme):** Bentuk imbuhan unsur rincian harus seragam.
   - *Salah:* *"Tahap seleksi meliputi pendaftaran, verifikasi berkas, dan menguji kompetensi."*
   - *Benar:* *"Tahap seleksi meliputi pendaftaran, verifikasi berkas, dan pengujian kompetensi."*
4. **Kelogisan:** Makna kalimat masuk akal.
   - *Salah:* *"Waktu dan tempat kami persilakan."*
   - *Benar:* *"Bapak Kepala Dinas kami persilakan menyampaikan sambutan."*
5. **Ketepatan Tanda Baca:**
   - Koma **wajib** sebelum `tetapi`, `melainkan`, `sedangkan`.
   - Koma **wajib** setelah konjungsi antarkalimat: *Oleh karena itu,*, *Namun,*, *Selain itu,*, *Dengan demikian,*.

## 3. Bank 30 Kata Baku Paling Sering Muncul di SKD
| Tidak Baku (Salah) | Baku (Benar — KBBI) | Tidak Baku (Salah) | Baku (Benar — KBBI) |
| --- | --- | --- | --- |
| aktifitas | **aktivitas** | kwitansi | **kuitansi** |
| analisa | **analisis** | metoda | **metode** |
| apotik | **apotek** | nasehat | **nasihat** |
| atlit | **atlet** | obyek / subyek | **objek / subjek** |
| diagnosa | **diagnosis** | praktek | **praktik** |
| efektifitas | **efektivitas** | resiko | **risiko** |
| fikir | **pikir** | respon | **respons** |
| ijin | **izin** | rubah (mengubah) | **ubah** |
| jadual | **jadwal** | sekedar | **sekadar** |
| karir | **karier** | sistim | **sistem** |
| komplek | **kompleks** | tehnik | **teknik** |
| konggres | **kongres** | terimakasih | **terima kasih** |
| kreatifitas | **kreativitas** | trotoir | **trotoar** |
| kwalitas | **kualitas** | zaman / jaman | **zaman** |

---

## 4. Contoh Soal & Pembahasan

> **Contoh 1:** Manakah kalimat efektif yang paling tepat?
> A. Dalam rapat itu membahas efisiensi anggaran.
> B. Para pegawai-pegawai diharapkan hadir tepat waktu.
> C. Rapat itu membahas efisiensi anggaran instansi.
- **Analisis:** Opsi A tidak punya subjek karena kata *"Dalam"*. Opsi B pleonasme (*para* + kata ulang). Opsi C memiliki subjek (*Rapat itu*) dan predikat (*membahas*) yang lugas.
- **Jawaban:** **C**.

> **Contoh 2:** Penulisan yang sesuai EYD Edisi V adalah...
> A. Ia membeli Gula Jawa di pasar.
> B. Kita harus berdoa kepada Tuhan Yang Maha Kuasa.
> C. Mereka sedang rapat di kantor gubernur Jawa Barat.
- **Analisis:** A salah (*gula jawa* huruf kecil). C salah (*Gubernur Jawa Barat* kapital). B benar karena menurut EYD V bentuk terikat *maha-* untuk Tuhan ditulis terpisah (*Maha Kuasa*).
- **Jawaban:** **B**. $md$,
    13,
    true
  )
on conflict (slug) do update set
  category = excluded.category,
  sub_topic = excluded.sub_topic,
  title = excluded.title,
  content_markdown = excluded.content_markdown,
  estimated_read_minutes = excluded.estimated_read_minutes,
  is_published = excluded.is_published;
