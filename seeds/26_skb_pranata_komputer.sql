-- =====================================================================
-- SEED 26: Modul & Bank Soal SKB Pranata Komputer (PermenPANRB 32/2020)
-- Pembina Jabatan Fungsional Pranata Komputer: Badan Pusat Statistik (BPS)
-- Mencakup: Tata Kelola TI, Infrastruktur & Jaringan, Basis Data & SQL,
-- Rekayasa Perangkat Lunak, Keamanan Informasi, dan SPBE.
-- Bersifat idempoten (on conflict do nothing).
-- =====================================================================

insert into public.materials (
  id, category, sub_topic, title, slug, content_markdown,
  estimated_read_minutes, is_published
)
values
  (
    '55555555-5555-4555-8555-555555555510',
    'SKB',
    'Pranata Komputer',
    'SKB Pranata Komputer: Kisi-Kisi PermenPANRB 32/2020, SQL, Jaringan & Keamanan TI',
    'skb-pranata-komputer-permenpanrb-32-2020',
    '## 1. Dasar Hukum & Ruang Lingkup Pranata Komputer
Jabatan Fungsional **Pranata Komputer** diatur dalam **PermenPANRB No. 32 Tahun 2020** dengan **Badan Pusat Statistik (BPS)** sebagai instansi pembina. Terbagi atas kategori **Keterampilan** (Terampil, Mahir, Penyelia) dan **Keahlian** (Ahli Pertama, Ahli Muda, Ahli Madya, Ahli Utama).

Tiga unsur utama tugas Pranata Komputer:
1. **Tata Kelola & Tata Laksana TI:** perencanaan strategis TI, arsitektur SPBE, manajemen risiko TI, audit TI, dan manajemen layanan TI (ITIL/COBIT).
2. **Infrastruktur TI:** jaringan komputer (LAN/WAN, routing, VLAN, subnetting), server, virtualisasi, dan *cloud computing*.
3. **Sistem Informasi & Multimedia:** analisis kebutuhan, pemodelan UML, basis data (ERD, normalisasi, SQL), pengembangan aplikasi, pengujian, dan keamanan informasi.

## 2. Basis Data & Normalisasi (Sering Keluar di SKB)
- **1NF (First Normal Form):** setiap kolom bernilai atomik (tidak ada nilai majemuk/berulang dalam satu sel).
- **2NF:** memenuhi 1NF dan tidak ada *partial dependency* (atribut non-kunci bergantung penuh pada seluruh *composite primary key*).
- **3NF:** memenuhi 2NF dan tidak ada *transitive dependency* (atribut non-kunci tidak bergantung pada atribut non-kunci lain).
- **Perintah SQL Utama:**
  - **DDL:** `CREATE`, `ALTER`, `DROP`, `TRUNCATE`
  - **DML:** `SELECT`, `INSERT`, `UPDATE`, `DELETE`
  - **DCL:** `GRANT`, `REVOKE`
  - **TCL:** `COMMIT`, `ROLLBACK`, `SAVEPOINT`

## 3. Jaringan Komputer (Model OSI 7 Layer & Subnetting)
| Layer | Nama | Protokol / Perangkat Kunci |
|---:|---|---|
| 7 | Application | HTTP/HTTPS, DNS, SMTP, FTP, SSH |
| 6 | Presentation | Enkripsi TLS/SSL, kompresi, encoding |
| 5 | Session | Manajemen sesi koneksi |
| 4 | Transport | TCP (andal, *connection-oriented*), UDP (cepat, *connectionless*) |
| 3 | Network | IP, ICMP, Router (routing paket) |
| 2 | Data Link | Ethernet, MAC Address, Switch, VLAN |
| 1 | Physical | Kabel UTP/Fiber, Hub, Repeater, sinyal bit |

## 4. Keamanan Informasi & SPBE
- **Triad CIA:** *Confidentiality* (kerahasiaan, misal enkripsi), *Integrity* (keutuhan data, misal hashing SHA-256 & tanda tangan digital), dan *Availability* (ketersediaan layanan, misal redundansi & mitigasi DDoS).
- **OWASP Top 10:** SQL Injection (cegah dengan *prepared statement* / parameterized query), XSS (cegah dengan *output encoding* & CSP), Broken Access Control (cegah dengan otorisasi di sisi server).',
    12,
    true
  )
on conflict (id) do nothing;

insert into public.questions (
  id, exam_id, batch_year, category, sub_topic, question_text, explanation, order_number
)
values
  (
    '55555555-6666-4555-8555-555555555511',
    null, 2026, 'SKB', 'Pranata Komputer',
    'Sebuah tabel basis data sudah memenuhi 2NF, tetapi kolom "nama_departemen" bergantung pada kolom "kode_departemen" yang bukan merupakan primary key tabel tersebut. Agar tabel memenuhi 3NF, anomali ketergantungan yang harus dihilangkan disebut...',
    'Syarat Third Normal Form (3NF) adalah memenuhi 2NF dan menghilangkan transitive dependency, yaitu kondisi ketika atribut non-kunci bergantung pada atribut non-kunci lainnya.',
    11
  ),
  (
    '55555555-6666-4555-8555-555555555512',
    null, 2026, 'SKB', 'Pranata Komputer',
    'Dalam jaringan IPv4 dengan prefix /26 (subnet mask 255.255.255.192), berapakah jumlah alamat IP host yang valid dan dapat digunakan oleh perangkat pada setiap subnet?',
    'Prefix /26 menyisakan 32 - 26 = 6 bit host. Jumlah total alamat per subnet adalah 2^6 = 64. Setelah dikurangi 1 network address dan 1 broadcast address, jumlah host valid adalah 64 - 2 = 62 host.',
    12
  ),
  (
    '55555555-6666-4555-8555-555555555513',
    null, 2026, 'SKB', 'Pranata Komputer',
    'Untuk mencegah serangan SQL Injection pada aplikasi web layanan publik instansi pemerintah, langkah mitigasi paling efektif di lapisan kode aplikasi adalah...',
    'Parameterized query (prepared statements) memisahkan struktur perintah SQL dari data input pengguna sehingga karakter khusus dalam input tidak pernah dieksekusi sebagai sintaks SQL.',
    13
  ),
  (
    '55555555-6666-4555-8555-555555555514',
    null, 2026, 'SKB', 'Pranata Komputer',
    'Pada model referensi OSI 7 Layer, perangkat router yang bertugas menentukan jalur pengiriman paket antar jaringan berdasarkan alamat logis IP beroperasi utama pada lapisan...',
    'Router bekerja pada Layer 3 (Network Layer) untuk melakukan pengalamatan logis (IP) dan routing paket antar jaringan yang berbeda, sedangkan Switch bekerja di Layer 2 (Data Link).',
    14
  ),
  (
    '55555555-6666-4555-8555-555555555515',
    null, 2026, 'SKB', 'Pranata Komputer',
    'Berdasarkan PermenPANRB No. 32 Tahun 2020 tentang Jabatan Fungsional Pranata Komputer, instansi pembina resmi Jabatan Fungsional Pranata Komputer di Indonesia adalah...',
    'Sesuai PermenPANRB No. 32 Tahun 2020, Badan Pusat Statistik (BPS) adalah instansi pembina resmi Jabatan Fungsional Pranata Komputer di seluruh instansi pemerintah pusat maupun daerah.',
    15
  )
on conflict (id) do nothing;

insert into public.options (id, question_id, label, option_text, score_weight)
values
  -- Q11 Normalisasi 3NF (C = 5)
  ('55555555-7777-4555-8555-555555555531', '55555555-6666-4555-8555-555555555511', 'A', 'Partial dependency', 0),
  ('55555555-7777-4555-8555-555555555532', '55555555-6666-4555-8555-555555555511', 'B', 'Multivalued dependency', 0),
  ('55555555-7777-4555-8555-555555555533', '55555555-6666-4555-8555-555555555511', 'C', 'Transitive dependency', 5),
  ('55555555-7777-4555-8555-555555555534', '55555555-6666-4555-8555-555555555511', 'D', 'Cyclic dependency', 0),
  ('55555555-7777-4555-8555-555555555535', '55555555-6666-4555-8555-555555555511', 'E', 'Redundant key dependency', 0),

  -- Q12 Subnetting /26 (B = 5)
  ('55555555-7777-4555-8555-555555555536', '55555555-6666-4555-8555-555555555512', 'A', '30 host', 0),
  ('55555555-7777-4555-8555-555555555537', '55555555-6666-4555-8555-555555555512', 'B', '62 host', 5),
  ('55555555-7777-4555-8555-555555555538', '55555555-6666-4555-8555-555555555512', 'C', '64 host', 0),
  ('55555555-7777-4555-8555-555555555539', '55555555-6666-4555-8555-555555555512', 'D', '126 host', 0),
  ('55555555-7777-4555-8555-555555555540', '55555555-6666-4555-8555-555555555512', 'E', '254 host', 0),

  -- Q13 SQL Injection (D = 5)
  ('55555555-7777-4555-8555-555555555541', '55555555-6666-4555-8555-555555555513', 'A', 'Menyembunyikan kolom input menggunakan CSS display:none', 0),
  ('55555555-7777-4555-8555-555555555542', '55555555-6666-4555-8555-555555555513', 'B', 'Mengganti nama tabel database secara berkala setiap hari', 0),
  ('55555555-7777-4555-8555-555555555543', '55555555-6666-4555-8555-555555555513', 'C', 'Mengandalkan validasi maxlength di HTML klien saja', 0),
  ('55555555-7777-4555-8555-555555555544', '55555555-6666-4555-8555-555555555513', 'D', 'Menggunakan prepared statements / parameterized queries', 5),
  ('55555555-7777-4555-8555-555555555545', '55555555-6666-4555-8555-555555555513', 'E', 'Menonaktifkan protokol HTTPS pada server web', 0),

  -- Q14 OSI Layer Router (C = 5)
  ('55555555-7777-4555-8555-555555555546', '55555555-6666-4555-8555-555555555514', 'A', 'Layer 1 (Physical)', 0),
  ('55555555-7777-4555-8555-555555555547', '55555555-6666-4555-8555-555555555514', 'B', 'Layer 2 (Data Link)', 0),
  ('55555555-7777-4555-8555-555555555548', '55555555-6666-4555-8555-555555555514', 'C', 'Layer 3 (Network)', 5),
  ('55555555-7777-4555-8555-555555555549', '55555555-6666-4555-8555-555555555514', 'D', 'Layer 4 (Transport)', 0),
  ('55555555-7777-4555-8555-555555555550', '55555555-6666-4555-8555-555555555514', 'E', 'Layer 5 (Session)', 0),

  -- Q15 Instansi Pembina Prakom (A = 5)
  ('55555555-7777-4555-8555-555555555551', '55555555-6666-4555-8555-555555555515', 'A', 'Badan Pusat Statistik (BPS)', 5),
  ('55555555-7777-4555-8555-555555555552', '55555555-6666-4555-8555-555555555515', 'B', 'Badan Siber dan Sandi Negara (BSSN)', 0),
  ('55555555-7777-4555-8555-555555555553', '55555555-6666-4555-8555-555555555515', 'C', 'Kementerian Komunikasi dan Digital', 0),
  ('55555555-7777-4555-8555-555555555554', '55555555-6666-4555-8555-555555555515', 'D', 'Badan Kepegawaian Negara (BKN)', 0),
  ('55555555-7777-4555-8555-555555555555', '55555555-6666-4555-8555-555555555515', 'E', 'Lembaga Administrasi Negara (LAN)', 0)
on conflict (id) do nothing;
