-- =====================================================================
-- MODUL LENGKAP LANJUTAN (6 Modul Mendalam Penutup Celah Materi SKD & SKB)
-- Melengkapi topik penting yang sering keluar: Wawasan Nusantara/Asta Gatra,
-- HAM & Demokrasi, Aljabar/SPLDV/Geometri TIU, Pemahaman Bacaan TIU,
-- SKB Kesehatan (UU 17/2023 & JKN), serta SKB Pendidikan/Pedagogik.
-- Jalankan di Supabase Dashboard -> SQL Editor (idempoten).
-- =====================================================================

insert into public.materials (
  category, sub_topic, title, slug, content_markdown,
  estimated_read_minutes, is_published
)
values
  -- ======================== TWK (2 modul mendalam) ========================
  (
    'TWK',
    'NKRI & Wawasan Nusantara',
    'Modul Lengkap Wawasan Nusantara, Geopolitik, & Ketahanan Nasional (Asta Gatra)',
    'twk-lengkap-wawasan-nusantara-asta-gatra',
    $md$## 1. Hakikat Wawasan Nusantara & Deklarasi Djuanda
**Wawasan Nusantara** adalah cara pandang dan sikap bangsa Indonesia mengenai diri dan lingkungannya yang serba beragam dan bernilai strategis dengan mengutamakan **persatuan dan kesatuan bangsa serta kesatuan wilayah** dalam penyelenggaraan kehidupan bermasyarakat, berbangsa, dan bernegara.

### Tonggak Sejarah Wilayah Laut Indonesia
- **Deklarasi Djuanda (13 Desember 1957):** menyatakan bahwa segala perairan di sekitar, di antara, dan yang menghubungkan pulau-pulau Indonesia adalah bagian sah dari wilayah kedaulatan NKRI — laut bukan lagi pemisah, melainkan **pemersatu** (*Archipelagic State*).
- **UNCLOS 1982 (Konvensi Hukum Laut PBB):** mengakui secara internasional konsep Negara Kepulauan Indonesia.
- **3 Batas Laut Penting:**
  1. **Laut Teritorial:** **12 mil laut** dari garis pangkal (kedaulatan penuh NKRI).
  2. **Zona Tambahan:** **24 mil laut** dari garis pangkal (pengawasan bea cukai, fiskal, imigrasi, sanitasi).
  3. **Zona Ekonomi Eksklusif (ZEE):** **200 mil laut** dari garis pangkal (hak berdaulat eksplorasi & eksploitasi sumber daya alam hayati/nonhayati).

## 2. Ketahanan Nasional & Konsep Asta Gatra (8 Aspek)
Ketahanan Nasional adalah kondisi dinamik bangsa Indonesia yang berisi keuletan dan ketangguhan dalam menghadapi segala **ATHG** (*Ancaman, Tantangan, Hambatan, dan Gangguan*).

| Kelompok | Unsur (Gatra) | Penjelasan Singkat |
| --- | --- | --- |
| **Trigatra (3 Aspek Alamiah — statis)** | 1. Geografi · 2. Demografi (penduduk) · 3. Sumber Kekayaan Alam (SKA) | Kondisi fisik, letak silang (2 benua & 2 samudra), jumlah/sebaran penduduk, potensi SDA |
| **Pancagatra (5 Aspek Sosial — dinamis)** | 1. Ideologi · 2. Politik · 3. Ekonomi · 4. Sosial Budaya · 5. Pertahanan & Keamanan (*Ipoleksosbudhankam*) | Dapat dibina dan diperkuat melalui kebijakan negara & partisipasi warga |

## 3. Ancaman Militer vs Non-Militer
- **Ancaman Militer:** agresi, pelanggaran wilayah, spionase, sabotase, pemberontakan bersenjata.
- **Ancaman Non-Militer (Hibrida & Modern):** serangan siber (*cyber warfare*), disinformasi/hoaks pemecah belah, radikalisme ideologi, krisis ekonomi/pangan, peredaran narkoba, serta kerusakan lingkungan.

---

## 4. Contoh Soal & Pembahasan

> **Contoh 1:** Makna terpenting Deklarasi Djuanda 13 Desember 1957 bagi kedaulatan wilayah Indonesia adalah...
- **Pembahasan:** Deklarasi Djuanda menetapkan prinsip **Negara Kepulauan** bahwa laut di antara pulau-pulau Indonesia adalah bagian utuh wilayah NKRI (laut sebagai penghubung, bukan pemisah).

> **Contoh 2:** Di dalam konsep Asta Gatra, bonus demografi dan kualitas pendidikan penduduk termasuk kelompok...
- **Pembahasan:** Penduduk/demografi adalah bagian dari **Trigatra** (Geografi, Demografi, Sumber Kekayaan Alam). $md$,
    12,
    true
  ),
  (
    'TWK',
    'HAM & Demokrasi',
    'Modul Lengkap Hak Asasi Manusia (Pasal 28A–28J), Demokrasi Pancasila, & Asas Pemilu',
    'twk-lengkap-ham-demokrasi-pemilu',
    $md$## 1. Landasan Hukum HAM di Indonesia
- **UUD NRI Tahun 1945 Pasal 28A–28J** (hasil Amandemen II tahun 2000).
- **UU No. 39 Tahun 1999** tentang Hak Asasi Manusia.
- **UU No. 26 Tahun 2000** tentang Pengadilan HAM (mengadili pelanggaran HAM berat: **Genosida** dan **Kejahatan terhadap Kemanusiaan**).

### Hak yang Tidak Dapat Dikurangi dalam Keadaan Apa Pun (*Non-Derogable Rights* — Pasal 28I ayat 1)
Hak untuk hidup, hak tidak disiksa, hak kemerdekaan pikiran & hati nurani, hak beragama, hak tidak diperbudak, hak diakui sebagai pribadi di hadapan hukum, dan hak tidak dituntut atas dasar hukum yang berlaku surut (*retroaktif*).

### Pembatasan HAM (Pasal 28J ayat 2)
Kebebasan seseorang **dibatasi oleh hak asasi orang lain** serta aturan undang-undang demi menjamin ketertiban umum, nilai agama, moral, dan keamanan masyarakat demokratis.

## 2. Demokrasi Pancasila & Asas Pemilu (Pasal 22E UUD 1945)
Demokrasi Pancasila mengutamakan **musyawarah mufakat** (voting hanya jalan terakhir), keseimbangan hak dan kewajiban, serta menjunjung tinggi hukum (*negara hukum*, bukan kekuasaan semata).

| Asas Pemilu (**LUBER JURDIL**) | Arti Singkat |
| --- | --- |
| **Langsung** | Pemilih memberikan suara sendiri tanpa perantara |
| **Umum** | Seluruh warga negara yang memenuhi syarat berhak memilih tanpa diskriminasi |
| **Bebas** | Memilih sesuai hati nurani tanpa paksaan atau intimidasi |
| **Rahasia** | Pilihan pemilih dijamin tidak diketahui pihak mana pun |
| **Jujur** | Penyelenggara, peserta, dan pemilih menaati peraturan tanpa kecurangan |
| **Adil** | Perlakuan setara bagi setiap pemilih dan peserta pemilu |

## 3. Lembaga Penyelenggara Pemilu
- **KPU (Komisi Pemilihan Umum):** penyelenggara teknis pemilu bersifat nasional, tetap, dan mandiri.
- **Bawaslu:** mengawasi penyelenggaraan pemilu dan menindak pelanggaran administrasi/etika.
- **DKPP (Dewan Kehormatan Penyelenggara Pemilu):** menangani pelanggaran kode etik penyelenggara pemilu (KPU/Bawaslu).

---

## 4. Contoh Soal & Pembahasan

> **Contoh 1:** Hak untuk tidak diperbudak dan hak untuk tidak dituntut berdasarkan hukum yang berlaku surut termasuk kategori...
- **Pembahasan:** Sesuai Pasal 28I ayat (1) UUD 1945, hak tersebut merupakan ***non-derogable rights*** (tidak dapat dikurangi dalam keadaan apa pun).

> **Contoh 2:** Seorang warga memutar musik sangat keras tengah malam dengan alasan "kebebasan berekspresi". Alasan konstitusional mengapa tindakan itu keliru adalah...
- **Pembahasan:** Sesuai **Pasal 28J ayat (2) UUD 1945**, pelaksanaan kebebasan setiap orang wajib menghormati hak asasi orang lain dan tunduk pada ketertiban umum. $md$,
    12,
    true
  ),

  -- ======================== TIU (2 modul mendalam) ========================
  (
    'TIU',
    'Aljabar & Geometri',
    'Modul Lengkap Aljabar, Soal Umur (SPLDV), & Geometri Dasar (Luas, Volume, Pythagoras)',
    'tiu-lengkap-aljabar-spldv-geometri',
    $md$## 1. Menyelesaikan Soal Umur & SPLDV (2 Variabel) dalam 30 Detik
Tulis persamaan langsung sesuai kalimat:
- *"5 tahun yang lalu"* → kurangi `5` pada **kedua** orang (`A - 5`, `B - 5`).
- *"4 tahun yang akan datang"* → tambah `4` pada **kedua** orang (`A + 4`, `B + 4`).
- **Trik Rasio Umur:** Selisih umur dua orang **selalu tetap sepanjang masa!**

> **Contoh 1 (Soal Umur):** Perbandingan umur Kakak : Adik sekarang adalah `5 : 3`. Jika selisih umur mereka 8 tahun, berapakah umur Kakak **4 tahun yang akan datang**?
- Selisih rasio = `5 - 3 = 2` bagian = `8 tahun` → `1 bagian = 4 tahun`.
- Umur Kakak sekarang = `5 × 4 = 20 tahun`.
- Umur Kakak 4 tahun lagi = `20 + 4 =` **`24 tahun`** *(jangan lupa tambah 4!)*.

## 2. Tripel Pythagoras Wajib Hafal (Tanpa Menghitung Akar!)
Gunakan perbandingan dasar dan kelipatannya:
- **`3 – 4 – 5`** (kelipatan: `6–8–10`, `9–12–15`, `12–16–20`, `15–20–25`)
- **`5 – 12 – 13`** (kelipatan: `10–24–26`)
- **`7 – 24 – 25`**
- **`8 – 15 – 17`**

> **Contoh 2:** Sebuah tangga sepanjang 13 meter disandarkan ke dinding dengan jarak kaki tangga ke dinding 5 meter. Tinggi dinding yang dicapai ujung tangga adalah...
- Langsung kenali tripel **`5 – 12 – 13`** → jawabannya **`12 meter`** dalam 2 detik!

## 3. Rumus Cepat Bangun Datar & Bangun Ruang
| Bangun | Keliling / Luas Permukaan | Luas / Volume |
| --- | --- | --- |
| **Persegi (`s`)** | `K = 4s` | `L = s²` |
| **Persegi Panjang (`p, l`)** | `K = 2(p + l)` | `L = p × l` |
| **Segitiga (`a, t`)** | Jumlah 3 sisi | `L = 1/2 × a × t` |
| **Trapesium (`a, b, t`)** | Jumlah 4 sisi | `L = 1/2 × (a + b) × t` |
| **Lingkaran (`r`, `π = 22/7` atau `3,14`)** | `K = 2πr` | `L = πr²` |
| **Kubus (`s`)** | `LP = 6s²` | `V = s³` |
| **Balok (`p, l, t`)** | `LP = 2(pl + pt + lt)` | `V = p × l × t` |
| **Tabung (`r, t`)** | `LP = 2πr(r + t)` | `V = πr²t` |

## 4. Trik Perubahan Persentase Luas (Sering Keluar!)
> Jika panjang persegi panjang naik `20%` dan lebarnya turun `10%`, luasnya berubah berapa persen?
- Pakai faktor pengali `100` → `1,2 × 0,9 = 1,08` → luas **naik `8%`**! $md$,
    13,
    true
  ),
  (
    'TIU',
    'Verbal & Pemahaman Bacaan',
    'Modul Lengkap Pemahaman Bacaan TIU: Ide Pokok, Simpulan, Kalimat Sumbang, & Pernyataan Sesuai Teks',
    'tiu-lengkap-pemahaman-bacaan-kritis',
    $md$## 1. Empat Jenis Pertanyaan Bacaan yang Paling Sering Muncul
1. **Ide Pokok / Gagasan Utama:** inti bahasan keseluruhan paragraf (bukan rincian/contoh).
2. **Simpulan Paragraf:** pernyataan ringkas yang mencakup seluruh gagasan utama tanpa menambah fakta di luar teks.
3. **Kalimat Tidak Padu (Sumbang):** 1 kalimat yang topiknya melenceng dari kalimat utama paragraf.
4. **Pernyataan yang Sesuai / Tidak Sesuai Teks:** cek ketelitian angka, perbandingan, sebab-akibat, dan kata pembatas.

## 2. Teknik Skimming Cepat (Anti Membaca Ulang 3 Kali)
1. **Baca pertanyaannya dulu** sebelum membaca paragraf panjang.
2. Jika ditanya **Ide Pokok**: fokus pada **kalimat ke-1** (deduktif) dan **kalimat terakhir** (induktif).
3. Jika ditanya **Pernyataan Sesuai Teks**: cari kata kunci unik di opsi (tahun, angka, istilah khusus), lalu pindai cepat di teks untuk mencocokkannya.

## 3. Lima Jebakan Pengecoh Klasik di Soal Bacaan
- **Kata Ekstrem:** teks menulis *"sebagian besar"* atau *"cenderung"*, tetapi opsi menulis *"semua"*, *"selalu"*, *"pasti"*, atau *"satu-satunya"* → hampir pasti **SALAH**.
- **Terbalik Sebab–Akibat:** teks menyebut *A menyebabkan B*, opsi membalik *B menyebabkan A*.
- **Terlalu Sempit:** hanya mengambil 1 contoh kecil sebagai ide pokok seluruh paragraf.
- **Terlalu Luas / Asumsi Luar Teks:** terdengar benar di dunia nyata, tetapi **tidak pernah disebutkan** di dalam bacaan.
- **Perbandingan Terbalik:** teks menyebut *"lebih tinggi dari tahun lalu"*, opsi menulis *"tertinggi sepanjang sejarah"*.

---

## 4. Contoh Latihan Analisis Bacaan

> **Teks:** *(1) Transformasi layanan publik berbasis digital mempercepat waktu pengurusan dokumen warga secara signifikan. (2) Di beberapa kabupaten, pengurusan akta kini dapat diselesaikan dalam satu hari kerja melalui aplikasi resmi. (3) Selain itu, sistem daring turut mengurangi potensi pungutan liar karena seluruh biaya tercatat transparan. (4) Harga perangkat komputer di pasar global mengalami fluktuasi sepanjang kuartal terakhir. (5) Oleh karena itu, percepatan literasi digital bagi aparatur dan masyarakat menjadi kunci keberhasilan layanan modern.*

- **Kalimat tidak padu (sumbang):** **Kalimat (4)** — membicarakan fluktuasi harga komputer global, keluar dari topik manfaat layanan publik digital.
- **Ide pokok paragraf:** Manfaat dan kunci keberhasilan transformasi layanan publik berbasis digital. $md$,
    11,
    true
  ),

  -- ======================== SKB (2 modul rumpun besar) ========================
  (
    'SKB',
    'Kesehatan',
    'Modul Lengkap SKB Kesehatan: UU Kesehatan No. 17/2023, JKN/BPJS, Puskesmas, & 6 Pilar Transformasi',
    'skb-lengkap-kesehatan-uu-17-2023-jkn',
    $md$## 1. UU Nomor 17 Tahun 2023 tentang Kesehatan (Omnibus Law Kesehatan)
UU Kesehatan No. 17/2023 menyederhanakan dan mengintegrasikan berbagai UU kesehatan sebelumnya dengan fokus pada **penguatan layanan primer, ketahanan kesehatan, pembiayaan transparan, SDM kesehatan, serta teknologi kesehatan (SATUSEHAT)**.

## 2. Enam Pilar Transformasi Kesehatan (Kemenkes RI)
Wajib hafal untuk hampir semua formasi SKB Tenaga Kesehatan (Perawat, Bidan, Dokter, Apoteker, Kesmas, Nutrisionis):
1. **Transformasi Layanan Primer:** fokus promotif & preventif (imunisasi, skrining penyakit, revitalisasi Posyandu & Puskesmas — Integrasi Layanan Primer / ILP).
2. **Transformasi Layanan Rujukan:** peningkatan akses & mutu RS rujukan, terutama penyakit katastropik (jantung, stroke, kanker, uronefrologi).
3. **Transformasi Sistem Ketahanan Kesehatan:** kemandirian obat/alkes dalam negeri dan kesiapsiagaan pandemi.
4. **Transformasi Sistem Pembiayaan Kesehatan:** pembiayaan efisien, adil, dan berkelanjutan (JKN).
5. **Transformasi SDM Kesehatan:** pemerataan jumlah dan mutu tenaga medis/tenaga kesehatan hingga wilayah 3T.
6. **Transformasi Teknologi Kesehatan:** digitalisasi rekam medis elektronik terintegrasi (**SATUSEHAT**) dan bioteknologi.

## 3. Sistem Jaminan Kesehatan Nasional (JKN — BPJS Kesehatan)
- **Asas:** gotong royong, nirlaba, keterbukaan, kehati-hatian, akuntabilitas, portabilitas, kepesertaan bersifat wajib, dana amanat.
- **Kelompok Peserta:**
  - **PBI (Penerima Bantuan Iuran):** fakir miskin & orang tidak mampu (iuran dibayar pemerintah).
  - **Non-PBI:** PPU (Pekerja Penerima Upah — termasuk ASN/TNI/Polri), PBPU (Mandiri), dan BP (Bukan Pekerja).
- **Sistem Rujukan Berjenjang:** FKTP (Puskesmas/Klinik Pratama) → FKRTL (RS Kelas D/C/B/A), **kecuali kondisi gawat darurat (*emergency*)** yang boleh langsung ke IGD RS terdekat.

## 4. Peran Puskesmas & Upaya Kesehatan
- **UKM (Upaya Kesehatan Masyarakat):** fokus kelompok/masyarakat — promosi kesehatan, kesehatan lingkungan, KIA-KB, gizi masyarakat, pencegahan & pengendalian penyakit (P2P).
- **UKP (Upaya Kesehatan Perseorangan):** pelayanan medis langsung kepada individu pasien. $md$,
    13,
    true
  ),
  (
    'SKB',
    'Pendidikan & Pedagogik',
    'Modul Lengkap SKB Pendidikan (Guru/Dosen): Kurikulum Merdeka, Taksonomi Bloom, & Asesmen Pembelajaran',
    'skb-lengkap-pendidikan-pedagogik-kurikulum',
    $md$## 1. Empat Kompetensi Utama Guru (UU No. 14 Tahun 2005)
1. **Kompetensi Pedagogik:** memahami karakteristik peserta didik, merancang & melaksanakan pembelajaran, serta mengevaluasi hasil belajar.
2. **Kompetensi Kepribadian:** mantap, stabil, dewasa, arif, berwibawa, dan menjadi teladan berakhlak mulia.
3. **Kompetensi Sosial:** berkomunikasi dan bergaul secara efektif dengan peserta didik, sesama pendidik, orang tua, dan masyarakat.
4. **Kompetensi Profesional:** penguasaan materi pelajaran secara luas dan mendalam.

## 2. Taksonomi Bloom Revisi (Anderson & Krathwohl — C1 sampai C6)
| Level | Kategori | Contoh Kata Kerja Operasional (KKO) | Kelompok |
| --- | --- | --- | --- |
| **C1** | Mengingat (*Remember*) | Menyebutkan, mendaftar, mendefinisikan | LOTS |
| **C2** | Memahami (*Understand*) | Menjelaskan, merangkum, mengklasifikasikan | LOTS |
| **C3** | Menerapkan (*Apply*) | Menghitung, menggunakan, mendemonstrasikan | MOTS |
| **C4** | Menganalisis (*Analyze*) | Membandingkan, membedakan, menelaah, menguraikan | **HOTS** |
| **C5** | Mengevaluasi (*Evaluate*) | Menilai, mengkritik, memvalidasi, memutuskan | **HOTS** |
| **C6** | Mencipta (*Create*) | Merancang, menyusun, menciptakan, memodifikasi | **HOTS** |

## 3. Pokok Kurikulum Merdeka & Pembelajaran Berdiferensiasi
- **Pembelajaran Berdiferensiasi:** menyesuaikan **konten, proses, produk, atau lingkungan belajar** sesuai kesiapan, minat, dan profil belajar murid.
- **Profil Pelajar Pancasila (6 Dimensi):** (1) Beriman, bertakwa kepada Tuhan YME & berakhlak mulia; (2) Berkebinekaan global; (3) Bergotong royong; (4) Mandiri; (5) Bernalar kritis; (6) Kreatif.

## 4. Jenis Asesmen Pembelajaran
- **Asesmen Diagnostik (Awal):** memetakan kesiapan dan kebutuhan belajar murid sebelum materi dimulai.
- **Asesmen Formatif (*Assessment for/as Learning*):** dilakukan **selama proses** belajar untuk memberi umpan balik & memperbaiki pembelajaran (bukan semata angka rapor).
- **Asesmen Sumatif (*Assessment of Learning*):** dilakukan di akhir lingkup materi/semester untuk mengukur ketercapaian tujuan pembelajaran. $md$,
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
