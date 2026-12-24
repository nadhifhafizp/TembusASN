-- =====================================================================
-- MODUL LENGKAP SKB & SKT/PPPK (4 Modul Mendalam Berbasis Regulasi Resmi)
-- Jalankan setelah migrations/001_add_skb_skt.sql (idempoten).
-- =====================================================================

insert into public.materials (
  category, sub_topic, title, slug, content_markdown,
  estimated_read_minutes, is_published
)
values
  (
    'SKB',
    'Hukum & Administrasi Negara',
    'Modul Lengkap SKB Pemerintahan: UU ASN 20/2023, UU Adm. Pemerintahan 30/2014, & UU Pelayanan Publik',
    'skb-lengkap-uu-asn-aupb-pelayanan',
    $md$## 1. UU Nomor 20 Tahun 2023 tentang Aparatur Sipil Negara (ASN)
Disahkan 31 Oktober 2023 menggantikan UU No. 5/2014. Poin krusial yang wajib dikuasai peserta SKB hampir semua formasi:
- **Pegawai ASN** terdiri atas **PNS** dan **PPPK** dengan hak kesejahteraan yang disetarakan.
- **3 Fungsi ASN:** (1) Pelaksana kebijakan publik, (2) Pelayan publik, (3) Perekat & pemersatu bangsa.
- **7 Komponen Penghargaan & Pengakuan ASN (Pasal 21):** Penghasilan, penghargaan motivasi, tunjangan & fasilitas, jaminan sosial (kesehatan, kecelakaan kerja, kematian, pensiun, hari tua), lingkungan kerja, pengembangan diri, dan bantuan hukum.
- **Sistem Merit:** pengelolaan ASN berdasarkan kualifikasi, kompetensi, dan kinerja secara adil tanpa diskriminasi politik/SARA.
- **Netralitas ASN:** dilarang menjadi anggota/pengurus partai politik atau memihak peserta pemilu/pilkada.

## 2. UU Nomor 30 Tahun 2014 tentang Administrasi Pemerintahan (AUPB)
Mengatur tata cara pejabat pemerintahan menerbitkan **Keputusan Tata Usaha Negara (KTUN)** dan menggunakan **Diskresi** (keputusan untuk mengatasi persoalan konkret yang belum diatur atau aturan tidak jelas, dengan syarat tetap sesuai tujuan, AUPB, dan kepentingan umum).

### 8 Asas Umum Pemerintahan yang Baik (AUPB)
| Asas | Penjelasan Praktis |
| --- | --- |
| **Kepastian Hukum** | Mengutamakan landasan peraturan perundang-undangan & keadilan |
| **Kemanfaatan** | Manfaat seimbang antara kepentingan individu, masyarakat, dan negara |
| **Ketidakberpihakan** | Mewajibkan pejabat tidak diskriminatif dalam mengambil keputusan |
| **Kecermatan** | Keputusan wajib didasarkan pada informasi & dokumen lengkap |
| **Tidak Menyalahgunakan Kewenangan** | Tidak melampaui, mencampuradukkan, atau sewenang-wenang atas wewenang |
| **Keterbukaan** | Akses informasi yang benar, jujur, dan tidak diskriminatif bagi warga |
| **Kepentingan Umum** | Mendahulukan kesejahteraan bersama secara aspiratif |
| **Pelayanan yang Baik** | Tepat waktu, prosedur jelas, biaya transparan sesuai standar layanan |

## 3. UU Pelayanan Publik (No. 25/2009) & UU KIP (No. 14/2008)
- **Standar Pelayanan (14 komponen):** mencakup dasar hukum, persyaratan, mekanisme/prosedur, jangka waktu, biaya/tarif, produk layanan, hingga pengelolaan pengaduan.
- **Maladministrasi (diawasi Ombudsman RI):** penundaan berlarut, tidak memberikan pelayanan, penyimpangan prosedur, pungli/permintaan imbalan, penyalahgunaan wewenang, dan diskriminasi.
- **Klasifikasi Informasi Publik (UU 14/2008):** Wajib Berkala, Wajib Serta-Merta (bencana/darurat), Tersedia Setiap Saat, dan Informasi Dikecualikan (rahasia negara/data pribadi sensitif).

---

## 4. Contoh Soal SKB & Pembahasan

> **Contoh 1:** Seorang pejabat menerbitkan izin proyek tanpa meneliti kelengkapan dokumen analisis dampak lingkungan yang menjadi syarat wajib. Asas AUPB yang paling jelas dilanggar adalah...
- **Pembahasan:** Keputusan wajib didasarkan pada penelitian dokumen & fakta lengkap — itu adalah **Asas Kecermatan**.

> **Contoh 2:** Pengaduan warga mengenai layanan perizinan yang dibiarkan berbulan-bulan tanpa kepastian termasuk bentuk maladministrasi yang dapat dilaporkan kepada...
- **Pembahasan:** Pengawas eksternal penyelenggaraan pelayanan publik terhadap dugaan maladministrasi adalah **Ombudsman RI**. $md$,
    14,
    true
  ),
  (
    'SKB',
    'Teknologi Informasi & SPBE',
    'Modul Lengkap SKB IT / Pranata Komputer: SPBE, Database, Jaringan, Keamanan Siber, & SDLC',
    'skb-lengkap-it-spbe-cyber-sdlc',
    $md$## 1. SPBE (Perpres No. 95 Tahun 2018)
**Sistem Pemerintahan Berbasis Elektronik (SPBE)** adalah penyelenggaraan pemerintahan yang memanfaatkan TIK untuk memberikan layanan kepada pengguna SPBE.
- **4 Domain Evaluasi SPBE:** Kebijakan Internal SPBE, Tata Kelola SPBE, Manajemen SPBE, dan Layanan SPBE (Layanan Administrasi Pemerintahan & Layanan Publik).
- **Arsitektur SPBE Nasional:** menyelaraskan Proses Bisnis, Data & Informasi, Infrastruktur, Aplikasi, dan Keamanan SPBE.

## 2. Basis Data Relasional & SQL
- **Primary Key (PK):** unik, tidak boleh `NULL`. **Foreign Key (FK):** menjaga integritas referensial antar tabel.
- **Normalisasi:**
  - **1NF:** setiap kolom bernilai atomik (tidak ada nilai majemuk dalam 1 sel).
  - **2NF:** sudah 1NF + semua atribut non-key bergantung penuh pada seluruh Primary Key.
  - **3NF:** sudah 2NF + tidak ada ketergantungan transitif antar kolom non-key.
- **Perintah SQL Utama:**
  - **DDL** (*Data Definition*): `CREATE`, `ALTER`, `DROP`.
  - **DML** (*Data Manipulation*): `SELECT`, `INSERT`, `UPDATE`, `DELETE`.
  - **DCL** (*Data Control*): `GRANT`, `REVOKE`.

## 3. Jaringan Komputer, Protokol, & HTTP
- **Model OSI (7 Layer — bawah ke atas):** Physical, Data Link, Network (IP/Router), Transport (TCP/UDP), Session, Presentation, Application (HTTP/DNS/SMTP).
- **TCP vs UDP:** TCP *connection-oriented* & andal (web, email, transfer file); UDP *connectionless* & cepat (streaming, VoIP, DNS).
- **HTTP Status Codes:** `200 OK`, `201 Created`, `301/302 Redirect`, `400 Bad Request`, `401 Unauthorized`, `403 Forbidden`, `404 Not Found`, `500 Internal Server Error`, `503 Service Unavailable`.

## 4. Keamanan Informasi (CIA Triad & OWASP Dasar)
- **Confidentiality** (enkripsi, RBAC, *least privilege*), **Integrity** (hash, digital signature, audit log), **Availability** (backup 3-2-1, failover, mitigasi DDoS).
- **Ancaman Web Umum:**
  - **SQL Injection:** menyisipkan query SQL berbahaya lewat input form → mitigasi dengan *parameterized query / prepared statement*.
  - **XSS (*Cross-Site Scripting*):** menyisipkan skrip jahat ke halaman web → mitigasi dengan *output encoding / sanitization*.
  - **Phishing & Social Engineering:** manipulasi psikologis untuk mencuri kredensial → mitigasi dengan MFA/2FA dan edukasi pengguna.

## 5. SDLC & Metodologi Pengembangan
- **Waterfall:** berurutan (*Requirements → Design → Implementation → Testing → Deployment → Maintenance*), cocok saat kebutuhan sangat stabil.
- **Agile / Scrum:** iteratif dalam *sprint* (1–4 minggu), adaptif terhadap perubahan, ada peran *Product Owner*, *Scrum Master*, dan *Development Team*.
- **Jenis Pengujian:** *Unit Testing* (fungsi kecil), *Integration Testing* (antar modul), *UAT / User Acceptance Testing* (validasi pengguna akhir). $md$,
    14,
    true
  ),
  (
    'SKB',
    'Tata Kelola & Keuangan Negara',
    'Modul Lengkap SKB Keuangan & Pengadaan: Siklus APBN, Audit BPK, & Perpres Pengadaan Barang/Jasa',
    'skb-lengkap-keuangan-apbn-pbj',
    $md$## 1. Dasar Hukum Keuangan Negara (UU No. 17/2003 & UU No. 1/2004)
- **Presiden** memegang kekuasaan pengelolaan keuangan negara, yang sebagian dikuasakan kepada:
  - **Menteri Keuangan** selaku pengelola fiskal (*Chief Financial Officer* / CFO).
  - **Menteri / Pimpinan Lembaga** selaku Pengguna Anggaran (*Chief Operational Officer* / COO).
  - **Gubernur / Bupati / Wali Kota** selaku pemegang kekuasaan pengelolaan keuangan daerah (APBD).

## 2. Siklus APBN / APBD
1. **Perencanaan & Penganggaran:** RKPD/RKP → KUA-PPAS → RKA-K/L → RAPBN dibahas bersama DPR.
2. **Penetapan:** disahkan menjadi **UU APBN** (atau Perda APBD).
3. **Pelaksanaan:** penerbitan **DIPA** (Dokumen Pelaksanaan Anggaran), pencairan dana (UP/GU/TU/LS), dan penatausahaan bendahara.
4. **Pengawasan & Pemeriksaan:**
   - **Internal:** APIP (Inspektorat Jenderal / Inspektorat Daerah / BPKP).
   - **Eksternal:** **BPK (Badan Pemeriksa Keuangan)** — opini audit: **WTP** (*Wajar Tanpa Pengecualian*), **WDP**, **TW** (*Tidak Wajar*), dan **TMP** (*Tidak Menyatakan Pendapat*).
5. **Pertanggungjawaban:** penyampaian LKPP/LKPD yang telah diaudit BPK kepada DPR/DPRD.

## 3. Pengadaan Barang & Jasa Pemerintah (Perpres 16/2018 jo. Perpres 12/2021)
- **7 Prinsip Pengadaan:** Efisien, Efektif, Transparan, Terbuka, Bersaing, Adil, dan Akuntabel.
- **Pelaku Pengadaan Utama:** PA (Pengguna Anggaran), KPA, **PPK (Pejabat Pembuat Komitmen)**, Pejabat Pengadaan, Pokja Pemilihan, dan Penyedia.
- **Metode Pemilihan Umum:** *E-Purchasing* (Katalog Elektronik), Pengadaan Langsung, Penunjukan Langsung, Tender Cepat, dan Tender. $md$,
    11,
    true
  ),
  (
    'SKT',
    'Kompetensi Manajerial',
    'Modul Lengkap Persiapan PPPK (SKT): 8 Manajerial, Sosial Kultural, & Wawancara Berbasis KepmenPANRB 347/2024',
    'skt-lengkap-panduan-pppk-347-2024',
    $md$## 1. Struktur Resmi Ujian PPPK (KepmenPANRB No. 347 Tahun 2024)
Berbeda dari SKD CPNS, seleksi PPPK dilaksanakan dalam 1 rangkaian CAT BKN selama **130 menit** (145 soal):
- **Kompetensi Teknis (90 soal):** Benar `+5`, Salah/Kosong `0` (maks `450`).
- **Kompetensi Manajerial (25 soal):** Skala `1–4`, Kosong `0` (maks `100`).
- **Kompetensi Sosial Kultural (20 soal):** Skala `1–4`, Kosong `0` (maks `80`).
- **Wawancara CAT (10 soal):** Skala `1–4`, Kosong `0` (maks `40`).
- **Total Nilai Maksimum:** **`670`** — penentuan kelulusan menggunakan **peringkat terbaik (*ranking*)** sesuai urutan prioritas.

## 2. Strategi Mendapatkan Skor 4 di 8 Kompetensi Manajerial
| Kompetensi | Indikator Skor Tertinggi (4) |
| --- | --- |
| **1. Integritas** | Konsisten patuh norma/etika, menolak gratifikasi, menegur penyimpangan secara konstruktif |
| **2. Kerja Sama** | Membangun sinergi lintas unit, menghargai kontribusi tim, menyelesaikan konflik secara objektif |
| **3. Komunikasi** | Menyampaikan pesan jelas & empatik, aktif mendengar, memastikan kesepahaman tertulis |
| **4. Orientasi pada Hasil** | Memenuhi bahkan melampaui standar mutu, mencari metode kerja lebih efisien tanpa melanggar SOP |
| **5. Pelayanan Publik** | Proaktif mengidentifikasi kebutuhan warga, melayani adil, menindaklanjuti keluhan tuntas |
| **6. Pengembangan Diri & Orang Lain** | Belajar mandiri, ikut pelatihan, serta membimbing/berbagi ilmu ke rekan kerja |
| **7. Mengelola Perubahan** | Antusias mengadopsi kebijakan/teknologi baru dan membantu tim beradaptasi |
| **8. Pengambilan Keputusan** | Menganalisis data & risiko, mempertimbangkan dampak jangka panjang, berani bertanggung jawab |

## 3. Strategi Skor 4 di Sosial Kultural (20 Soal)
Soal Sosial Kultural menguji peran ASN sebagai **perekat bangsa**.
- Selalu pilih opsi yang menunjukkan **empati tinggi, keterbukaan terhadap budaya/agama berbeda, netralitas saat mediasi konflik sosial, dan anti-diskriminasi**.
- Hindari opsi yang memihak satu kelompok, menjauhi lingkungan yang berbeda, atau menganggap budaya sendiri paling benar.

## 4. Strategi Skor 4 di Wawancara CAT (10 Soal)
Wawancara PPPK berbentuk **10 soal pilihan ganda komputer** yang berfokus pada **integritas dan moralitas**.
- Pastikan jawaban Anda **jujur, realistis, taat hukum, dan konsisten** (tidak kontradiktif antara soal nomor 1 dan nomor 10).
- Jika dihadapkan pada dilema antara **aturan resmi vs keuntungan pribadi/keluarga**, selalu pilih kepatuhan pada aturan resmi secara santun. $md$,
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
