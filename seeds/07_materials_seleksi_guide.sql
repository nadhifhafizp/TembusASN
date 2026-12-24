-- =====================================================================
-- Panduan Tahapan Seleksi: SKD, SKB, & SKT/PPPK (3 modul baru → total 27)
-- Jalankan di Supabase Dashboard -> SQL Editor setelah seed.sql.
-- Tetap kompatibel dengan constraint kategori (TWK/TIU/TKP) di schema.sql.
-- Bersifat idempoten (on conflict slug do update).
-- =====================================================================

insert into public.materials (
  category, sub_topic, title, slug, content_markdown,
  estimated_read_minutes, is_published
)
values
  (
    'TWK',
    'Panduan Seleksi',
    'Mengenal Tahapan Seleksi: SKD, SKB, dan SKT (PPPK)',
    'panduan-skd-skb-skt',
    $md$## Perbedaan Istilah yang Sering Tertukar
Dalam seleksi ASN di Indonesia, ada beberapa tahap ujian dengan nama berbeda tergantung jalur (CPNS vs PPPK):

| Istilah | Jalur | Penjelasan Singkat |
| --- | --- | --- |
| **SKD** | CPNS | **Seleksi Kompetensi Dasar** — 110 soal (30 TWK, 35 TIU, 45 TKP) dalam 100 menit |
| **SKB** | CPNS | **Seleksi Kompetensi Bidang** — menguji kemampuan spesifik sesuai jabatan/formasi yang dilamar |
| **SKT** | PPPK (istilah umum) | Biasanya merujuk pada **Seleksi Kompetensi Teknis** di jalur PPPK (bersama Manajerial, Sosial Kultural, & Wawancara) |

## Urutan Resmi Seleksi CPNS
1. **Seleksi Administrasi** — verifikasi kesesuaian ijazah, akreditasi, dan dokumen syarat instansi.
2. **SKD (CAT BKN)** — wajib memenuhi *passing grade* dan masuk **3 besar peringkat per formasi** untuk lanjut ke SKB.
3. **SKB** — menguji kompetensi bidang jabatan (CAT dan/atau non-CAT tergantung instansi).
4. **Integrasi Nilai & Pemberkasan** — nilai akhir = **40% SKD + 60% SKB**.

## Kenapa SKD Tetap Krusial?
Meskipun bobot SKB lebih besar (60%), peserta **tidak bisa masuk ke tahap SKB** apabila tidak lolos ambang batas (*passing grade*) atau kalah peringkat di tahap SKD. $md$,
    5,
    true
  ),
  (
    'TKP',
    'Panduan Seleksi',
    'Strategi Menghadapi SKB: CAT, Wawancara, dan Praktik Kerja',
    'strategi-lolos-skb-cat-non-cat',
    $md$## Jenis Ujian SKB di Instansi
Tidak semua formasi hanya diuji lewat soal pilihan ganda. Cek selalu pengumuman resmi instansi Anda:
- **SKB CAT BKN:** Ujian komputer berisi materi teknis bidang jabatan (contoh: IT, Hukum, Keuangan, Kesehatan, Pendidikan) dan regulasi terkait.
- **Psikotes:** Mengukur kecocokan profil kepribadian dan ketahanan kerja dengan jabatan.
- **Wawancara:** Menguji motivasi, integritas, komitmen kebangsaan, dan pengalaman relevan.
- **Tes Praktik / Microteaching / Kesamaptaan:** Umumnya untuk formasi dosen/guru, analis teknis, atau instansi tertentu.

## Strategi Persiapan Efektif
1. **Pahami kisi-kisi resmi KemenPANRB** sesuai kode jabatan yang Anda lamar.
2. **Pelajari undang-undang & tupoksi** kementerian/instansi tujuan.
3. **Siapkan cerita pengalaman nyata** dengan metode **STAR** (*Situation, Task, Action, Result*) untuk menghadapi tahap wawancara.
4. **Jaga konsistensi nilai** antara jawaban tertulis (TKP/SKB) dan sikap saat wawancara. $md$,
    5,
    true
  ),
  (
    'TKP',
    'Panduan Seleksi',
    'Strategi Perankingan SKD–SKB (Bobot 40:60) dan Seleksi Administrasi',
    'pembobotan-skd-skb-administrasi',
    $md$## Cara Kerja Pembobotan Nilai Akhir CPNS
Nilai akhir yang menentukan kelulusan akhir adalah gabungan:
- **40% × Skor SKD** (skala dikonversi ke 100)
- **60% × Skor SKB** (skala dikonversi ke 100)

Artinya, selisih poin tinggi di **SKD** memberi keunggulan awal yang aman, tetapi performa **SKB** tetap menjadi penentu terbesar.

## Checklist Sebelum Mendaftar (Administrasi)
- Pastikan **kualifikasi pendidikan** pada pengumuman cocok persis dengan nama program studi di ijazah.
- Periksa **format, ukuran file, dan jenis meterai** (e-meterai) sesuai ketentuan resmi.
- Gunakan **pasfoto terbaru berlatar belakang sesuai instruksi** (umumnya merah untuk CPNS).
- Hindari mendaftar di jam-jam terakhir penutupan portal agar tidak terkendala gangguan server.

## Ringkasan Komponen Kompetensi PPPK (Sebagai Perbandingan)
Jika Anda juga mempertimbangkan jalur PPPK:
- **Kompetensi Teknis (SKT):** pengetahuan dan keterampilan sesuai bidang jabatan.
- **Kompetensi Manajerial:** integritas, kerja sama, komunikasi, orientasi pada hasil, pelayanan publik.
- **Sosial Kultural:** kepekaan terhadap keberagaman dan perekat bangsa.
- **Wawancara:** integritas dan moralitas. $md$,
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
