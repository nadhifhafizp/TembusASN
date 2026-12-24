-- =====================================================================
-- Konten Lengkap Kategori SKB (CPNS) & SKT (PPPK)
-- Jalankan migrations/001_add_skb_skt.sql TERLEBIH DAHULU di Supabase.
-- Berisi: 6 modul materi baru + 12 soal baru beserta 60 opsi A-E.
-- Bersifat idempoten.
-- =====================================================================

insert into public.materials (
  category, sub_topic, title, slug, content_markdown,
  estimated_read_minutes, is_published
)
values
  -- ======================== SKB (3 modul) ========================
  (
    'SKB',
    'Teknologi Informasi & SPBE',
    'Dasar SPBE, Keamanan Siber, dan Tata Kelola Data ASN',
    'skb-spbe-keamanan-siber-data',
    $md$## Sistem Pemerintahan Berbasis Elektronik (SPBE)
SPBE bertujuan mewujudkan tata kelola pemerintahan yang **bersih, efektif, transparan, dan akuntabel** melalui pemanfaatan teknologi digital secara terintegrasi.

## 3 Pilar Keamanan Informasi (CIA Triad)
| Prinsip | Arti Singkat | Contoh Penerapan |
| --- | --- | --- |
| **Confidentiality (Kerahasiaan)** | Data hanya diakses pihak berwenang | Enkripsi, hak akses berbasis peran (RBAC) |
| **Integrity (Keutuhan)** | Data akurat dan tidak diubah tanpa izin | *Audit log*, checksum, *digital signature* |
| **Availability (Ketersediaan)** | Sistem & data tersedia saat dibutuhkan | *Backup* rutin, server cadangan (*failover*) |

## Ancaman Umum yang Sering Diuji
- **Phishing:** penipuan lewat email/pesan palsu untuk mencuri kredensial.
- **Ransomware:** perangkat lunak jahat yang mengunci data lalu meminta tebusan.
- **Prinsip Least Privilege:** beri akses pengguna **seminimal mungkin** sesuai kebutuhan kerjanya. $md$,
    5,
    true
  ),
  (
    'SKB',
    'Hukum & Administrasi Negara',
    'Asas-Asas Umum Pemerintahan yang Baik (AUPB) & Administrasi Publik',
    'skb-aupb-administrasi-publik',
    $md$## Pengertian AUPB
Sesuai **UU No. 30 Tahun 2014 tentang Administrasi Pemerintahan**, AUPB adalah prinsip yang menjadi acuan bagi pejabat pemerintahan dalam mengambil keputusan atau tindakan.

## 8 Asas Utama AUPB
1. **Kepastian hukum** — berlandaskan aturan perundang-undangan.
2. **Kemanfaatan** — memberi manfaat seimbang bagi masyarakat.
3. **Ketidakberpihakan** — objektif, tidak diskriminatif.
4. **Kecermatan** — didasarkan pada informasi dan dokumen lengkap.
5. **Tidak menyalahgunakan kewenangan** — tidak melampaui atau mencampuradukkan wewenang.
6. **Keterbukaan** — akses informasi jujur dan tepat bagi warga.
7. **Kepentingan umum** — mendahulukan kesejahteraan bersama.
8. **Pelayanan yang baik** — tepat waktu, prosedur jelas, biaya transparan. $md$,
    5,
    true
  ),
  (
    'SKB',
    'Tata Kelola & Keuangan Negara',
    'Pengelolaan APBN/APBD dan Prinsip Pengadaan Barang/Jasa',
    'skb-apbn-pengadaan-barang-jasa',
    $md$## Siklus Anggaran Negara
1. **Perencanaan & Penganggaran** (RKA-K/L, pembahasan DPR).
2. **Penetapan** (UU APBN / Perda APBD).
3. **Pelaksanaan** (DIPA, pencairan sesuai peruntukan).
4. **Pengawasan & Pemeriksaan** (APIP internal dan **BPK** secara eksternal).
5. **Pertanggungjawaban** (Laporan Keuangan Pemerintah Pusat/Daerah).

## Prinsip Pengadaan Barang & Jasa Pemerintah
- **Efisien & Efektif** — tepat mutu, tepat waktu, tepat guna.
- **Transparan & Terbuka** — informasi tersedia untuk penyedia yang memenuhi syarat.
- **Bersaing & Adil** — tanpa diskriminasi antar penyedia.
- **Akuntabel** — dapat dipertanggungjawabkan secara hukum dan administrasi. $md$,
    5,
    true
  ),

  -- ======================== SKT / PPPK (3 modul) ========================
  (
    'SKT',
    'Kompetensi Manajerial',
    'Kompetensi Manajerial PPPK: 8 Indikator Utama',
    'skt-kompetensi-manajerial-pppk',
    $md$## 8 Kompetensi Manajerial Resmi PPPK
1. **Integritas** — jujur, patuh aturan, konsisten antara ucapan dan perbuatan.
2. **Kerja Sama** — membangun hubungan kerja efektif lintas tim/unit.
3. **Komunikasi** — menyampaikan informasi jelas, aktif mendengarkan, terbuka menerima masukan.
4. **Orientasi pada Hasil** — bekerja efektif mencapai target mutu dan tenggat waktu.
5. **Pelayanan Publik** — responsif, objektif, dan tidak diskriminatif.
6. **Pengembangan Diri dan Orang Lain** — terus belajar dan membimbing rekan kerja.
7. **Mengelola Perubahan** — adaptif menghadapi kebijakan, teknologi, atau proses baru.
8. **Pengambilan Keputusan** — berbasis data, menganalisis risiko, dan bertanggung jawab atas pilihan.

## Pola Pilihan Skor Tertinggi
Pilih jawaban yang **proaktif, berbasis data, melibatkan koordinasi tim, dan berorientasi solusi berkelanjutan**. $md$,
    5,
    true
  ),
  (
    'SKT',
    'Sosial Kultural',
    'Kompetensi Sosial Kultural PPPK: Perekat Bangsa',
    'skt-sosial-kultural-perekat-bangsa',
    $md$## Fokus Penilaian Sosial Kultural
Menilai kemampuan ASN menjadi **perekat bangsa** di tengah masyarakat yang beragam suku, agama, ras, budaya, dan pandangan politik.

## Indikator Utama
- **Peka terhadap perbedaan budaya** dan menghormati adat setempat.
- **Mampu berinteraksi terbuka** tanpa prasangka atau stereotip.
- **Menjadi mediator yang netral** saat terjadi konflik kepentingan atau kesalahpahaman sosial.
- **Mengedepankan empati** dalam melayani masyarakat dengan latar belakang rentan.

## Poin Kunci
Hindari jawaban yang bersikap **menghakimi, memihak satu golongan, atau menghindar dari tanggung jawab mediasi**. $md$,
    4,
    true
  ),
  (
    'SKT',
    'Wawancara ASN',
    'Persiapan Wawancara PPPK/CPNS: Integritas & Metode STAR',
    'skt-persiapan-wawancara-star',
    $md$## Apa yang Dinilai pada Wawancara ASN?
- **Integritas:** kejujuran, kepatuhan pada kode etik, penolakan terhadap konflik kepentingan.
- **Moralitas & Komitmen:** kesetiaan pada Pancasila, UUD 1945, NKRI, dan profesionalisme layanan.
- **Pengalaman Nyata:** bagaimana Anda menghadapi masalah kerja secara konkret.

## Struktur Jawaban Metode STAR
| Huruf | Arti | Contoh Singkat |
| --- | --- | --- |
| **S** | *Situation* | Jelaskan konteks/masalah yang dihadapi secara singkat |
| **T** | *Task* | Peran dan tanggung jawab Anda saat itu |
| **A** | *Action* | Langkah spesifik yang Anda ambil secara mandiri/tim |
| **R** | *Result* | Dampak terukur atau pembelajaran positif dari tindakan tersebut |

## Tips Praktis
Jawab secara **tenang, jujur, runtut, dan spesifik** — jangan hanya menggunakan kalimat normatif tanpa contoh. $md$,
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

-- ======================== SOAL SKB (6) & SKT (6) ========================
insert into public.questions (
  id, exam_id, batch_year, category, sub_topic,
  question_text, explanation, order_number
)
values
  -- SKB
  ('77777777-7777-4777-8777-777777777701', null, 2026, 'SKB', 'Teknologi Informasi & SPBE',
   'Dalam prinsip CIA Triad keamanan informasi, memastikan data hanya dapat dibaca oleh pengguna yang memiliki otorisasi disebut...',
   'Confidentiality (kerahasiaan) menjaga agar data tidak diakses oleh pihak yang tidak berwenang, misalnya melalui enkripsi dan kontrol akses.', 1),
  ('77777777-7777-4777-8777-777777777702', null, 2026, 'SKB', 'Teknologi Informasi & SPBE',
   'Seorang pegawai menerima email mengatasnamakan admin IT yang memintanya segera memasukkan password melalui tautan mencurigakan. Jenis serangan ini adalah...',
   'Phishing adalah upaya penipuan dengan menyamar sebagai pihak tepercaya untuk mencuri kredensial atau data sensitif pengguna.', 2),
  ('77777777-7777-4777-8777-777777777703', null, 2026, 'SKB', 'Teknologi Informasi & SPBE',
   'Prinsip memberikan hak akses sistem kepada pegawai seminimal mungkin sesuai kebutuhan tugasnya dikenal sebagai...',
   'Principle of Least Privilege membatasi akses guna mengurangi risiko kebocoran atau penyalahgunaan data.', 3),
  ('77777777-7777-4777-8777-777777777704', null, 2026, 'SKB', 'Hukum & Administrasi Negara',
   'Dalam UU No. 30 Tahun 2014, asas yang mengharuskan setiap keputusan pejabat pemerintahan didasarkan pada informasi dan dokumen yang lengkap disebut...',
   'Asas kecermatan mewajibkan pejabat meneliti seluruh fakta dan dokumen sebelum menetapkan keputusan.', 4),
  ('77777777-7777-4777-8777-777777777705', null, 2026, 'SKB', 'Tata Kelola & Keuangan Negara',
   'Lembaga negara yang bertugas memeriksa pengelolaan dan tanggung jawab keuangan negara secara eksternal adalah...',
   'Sesuai UUD 1945 Pasal 23E, Badan Pemeriksa Keuangan (BPK) bertugas memeriksa pengelolaan dan tanggung jawab keuangan negara.', 5),
  ('77777777-7777-4777-8777-777777777706', null, 2026, 'SKB', 'Tata Kelola & Keuangan Negara',
   'Tujuan utama penerapan SPBE di instansi pemerintah adalah...',
   'SPBE mendorong tata kelola pemerintahan yang bersih, efektif, transparan, dan akuntabel serta pelayanan publik yang berkualitas.', 6),

  -- SKT / PPPK
  ('77777777-7777-4777-8777-777777777707', null, 2026, 'SKT', 'Kompetensi Manajerial',
   'Sebagai koordinator kegiatan, Anda melihat dua anggota tim saling berbeda pendapat mengenai pembagian tugas sehingga menghambat persiapan. Langkah terbaik Anda adalah...',
   'Skor 5 menunjukkan kompetensi kerja sama dan pengambilan keputusan: memfasilitasi dialog objektif untuk mencapai pembagian tugas adil dan menjaga target tim.', 1),
  ('77777777-7777-4777-8777-777777777708', null, 2026, 'SKT', 'Kompetensi Manajerial',
   'Instansi Anda memperbarui SOP layanan sehingga banyak staf merasa belum siap. Sebagai staf senior, tindakan Anda adalah...',
   'Mengelola perubahan secara positif (skor 5): mempelajari SOP baru, memberi contoh penerapan, dan mendampingi rekan yang masih kesulitan.', 2),
  ('77777777-7777-4777-8777-777777777709', null, 2026, 'SKT', 'Sosial Kultural',
   'Di lingkungan kerja baru, terdapat tradisi makan bersama yang tidak seluruhnya sesuai dengan kebiasaan Anda. Sikap yang paling mencerminkan perekat bangsa adalah...',
   'Skor 5 menghargai tradisi setempat secara terbuka, tetap hadir untuk menjalin kebersamaan, serta menghormati perbedaan preferensi pribadi tanpa menyinggung.', 3),
  ('77777777-7777-4777-8777-777777777710', null, 2026, 'SKT', 'Sosial Kultural',
   'Saat melayani masyarakat dari kelompok minoritas yang kurang fasih berbahasa Indonesia, tindakan terbaik Anda adalah...',
   'Skor 5 menampilkan kepekaan sosial kultural dan pelayanan inklusif dengan berbicara pelan, ramah, jelas, dan membantu memastikan informasi dipahami.', 4),
  ('77777777-7777-4777-8777-777777777711', null, 2026, 'SKT', 'Wawancara ASN',
   'Dalam wawancara ASN, saat ditanya mengenai pengalaman mengatasi masalah sulit di pekerjaan sebelumnya, struktur jawaban yang paling efektif adalah...',
   'Metode STAR (Situation, Task, Action, Result) membantu jawaban tetap terstruktur, jujur, konkret, dan menunjukkan dampak nyata.', 5),
  ('77777777-7777-4777-8777-777777777712', null, 2026, 'SKT', 'Wawancara ASN',
   'Jika Anda menemukan konflik kepentingan antara aturan kantor dan permintaan keluarga dekat, nilai utama yang harus Anda pegang adalah...',
   'Integritas dan netralitas mengharuskan ASN mendahulukan kepentingan publik dan aturan resmi di atas kepentingan pribadi atau keluarga.', 6)
on conflict (id) do nothing;

insert into public.options (question_id, label, option_text, score_weight)
values
  -- SKB options
  ('77777777-7777-4777-8777-777777777701', 'A', 'Availability', 0),
  ('77777777-7777-4777-8777-777777777701', 'B', 'Confidentiality', 5),
  ('77777777-7777-4777-8777-777777777701', 'C', 'Integrity', 0),
  ('77777777-7777-4777-8777-777777777701', 'D', 'Redundancy', 0),
  ('77777777-7777-4777-8777-777777777701', 'E', 'Scalability', 0),

  ('77777777-7777-4777-8777-777777777702', 'A', 'Phishing', 5),
  ('77777777-7777-4777-8777-777777777702', 'B', 'DDoS', 0),
  ('77777777-7777-4777-8777-777777777702', 'C', 'SQL Injection', 0),
  ('77777777-7777-4777-8777-777777777702', 'D', 'Ransomware', 0),
  ('77777777-7777-4777-8777-777777777702', 'E', 'Defacement', 0),

  ('77777777-7777-4777-8777-777777777703', 'A', 'Zero Latency', 0),
  ('77777777-7777-4777-8777-777777777703', 'B', 'Open Access', 0),
  ('77777777-7777-4777-8777-777777777703', 'C', 'Least Privilege', 5),
  ('77777777-7777-4777-8777-777777777703', 'D', 'Full Trust', 0),
  ('77777777-7777-4777-8777-777777777703', 'E', 'Single Sign-On', 0),

  ('77777777-7777-4777-8777-777777777704', 'A', 'Asas Keterbukaan', 0),
  ('77777777-7777-4777-8777-777777777704', 'B', 'Asas Kecermatan', 5),
  ('77777777-7777-4777-8777-777777777704', 'C', 'Asas Kemanfaatan', 0),
  ('77777777-7777-4777-8777-777777777704', 'D', 'Asas Kepastian Hukum', 0),
  ('77777777-7777-4777-8777-777777777704', 'E', 'Asas Pelayanan Baik', 0),

  ('77777777-7777-4777-8777-777777777705', 'A', 'Kementerian Keuangan', 0),
  ('77777777-7777-4777-8777-777777777705', 'B', 'Ombudsman RI', 0),
  ('77777777-7777-4777-8777-777777777705', 'C', 'Badan Pemeriksa Keuangan (BPK)', 5),
  ('77777777-7777-4777-8777-777777777705', 'D', 'Bank Indonesia', 0),
  ('77777777-7777-4777-8777-777777777705', 'E', 'KPK', 0),

  ('77777777-7777-4777-8777-777777777706', 'A', 'Menghapus peran seluruh pegawai layanan', 0),
  ('77777777-7777-4777-8777-777777777706', 'B', 'Mewujudkan tata kelola pemerintahan yang bersih, efektif, transparan, dan akuntabel', 5),
  ('77777777-7777-4777-8777-777777777706', 'C', 'Menambah jumlah aplikasi berbeda di tiap divisi', 0),
  ('77777777-7777-4777-8777-777777777706', 'D', 'Menutup akses informasi publik', 0),
  ('77777777-7777-4777-8777-777777777706', 'E', 'Memperbanyak dokumen cetak arsip', 0),

  -- SKT options
  ('77777777-7777-4777-8777-777777777707', 'A', 'Membiarkan mereka menyelesaikan konflik sendiri.', 1),
  ('77777777-7777-4777-8777-777777777707', 'B', 'Langsung mengganti salah satu anggota tim.', 2),
  ('77777777-7777-4777-8777-777777777707', 'C', 'Membagi tugas secara sepihak tanpa diskusi.', 3),
  ('77777777-7777-4777-8777-777777777707', 'D', 'Mendengarkan kedua pihak secara terpisah.', 4),
  ('77777777-7777-4777-8777-777777777707', 'E', 'Memfasilitasi diskusi objektif berfokus pada target bersama hingga tercapai pembagian tugas yang adil.', 5),

  ('77777777-7777-4777-8777-777777777708', 'A', 'Menunggu sampai staf lain lebih dulu menerapkannya.', 1),
  ('77777777-7777-4777-8777-777777777708', 'B', 'Menolak SOP baru karena dianggap merepotkan.', 2),
  ('77777777-7777-4777-8777-777777777708', 'C', 'Menerapkan SOP baru hanya untuk pekerjaan pribadi.', 3),
  ('77777777-7777-4777-8777-777777777708', 'D', 'Mempelajari SOP baru dan mengingatkan tim melalui pesan singkat.', 4),
  ('77777777-7777-4777-8777-777777777708', 'E', 'Mempelajari SOP baru hingga tuntas, memberi teladan penerapan, dan mendampingi rekan yang kesulitan.', 5),

  ('77777777-7777-4777-8777-777777777709', 'A', 'Menghindari semua acara bersama di kantor.', 1),
  ('77777777-7777-4777-8777-777777777709', 'B', 'Mengkritik tradisi tersebut karena berbeda dengan kebiasaan pribadi.', 2),
  ('77777777-7777-4777-8777-777777777709', 'C', 'Hadir sebentar lalu segera pulang.', 3),
  ('77777777-7777-4777-8777-777777777709', 'D', 'Menghargai acara tersebut meski memilih tidak ikut.', 4),
  ('77777777-7777-4777-8777-777777777709', 'E', 'Hadir dengan ramah untuk menjaga kebersamaan sambil menyesuaikan pilihan pribadi secara santun.', 5),

  ('77777777-7777-4777-8777-777777777710', 'A', 'Menyuruhnya kembali bersama penerjemah.', 2),
  ('77777777-7777-4777-8777-777777777710', 'B', 'Melayaninya dengan terburu-buru agar antrean cepat selesai.', 1),
  ('77777777-7777-4777-8777-777777777710', 'C', 'Memberikan brosur tertulis saja.', 3),
  ('77777777-7777-4777-8777-777777777710', 'D', 'Berbicara lebih pelan agar mudah dipahami.', 4),
  ('77777777-7777-4777-8777-777777777710', 'E', 'Berbicara pelan, ramah, memakai bahasa sederhana atau alat bantu visual, dan memastikan warga benar-benar paham.', 5),

  ('77777777-7777-4777-8777-777777777711', 'A', 'Menjawab dengan satu kalimat umum tanpa contoh.', 0),
  ('77777777-7777-4777-8777-777777777711', 'B', 'Metode STAR (Situation, Task, Action, Result)', 5),
  ('77777777-7777-4777-8777-777777777711', 'C', 'Menyalahkan rekan kerja sebelumnya', 0),
  ('77777777-7777-4777-8777-777777777711', 'D', 'Hanya membaca isi CV tanpa penjelasan', 0),
  ('77777777-7777-4777-8777-777777777711', 'E', 'Menghindari pertanyaan dengan topik lain', 0),

  ('77777777-7777-4777-8777-777777777712', 'A', 'Integritas dan kepatuhan pada aturan resmi', 5),
  ('77777777-7777-4777-8777-777777777712', 'B', 'Loyalitas pribadi terhadap keluarga', 0),
  ('77777777-7777-4777-8777-777777777712', 'C', 'Menghindari risiko dengan diam saja', 0),
  ('77777777-7777-4777-8777-777777777712', 'D', 'Memberi kelonggaran diam-diam', 0),
  ('77777777-7777-4777-8777-777777777712', 'E', 'Mengutamakan kepentingan golongan terdekat', 0)
on conflict (question_id, label) do nothing;
