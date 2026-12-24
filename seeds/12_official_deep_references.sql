-- =====================================================================
-- Referensi Resmi Lengkap Semua Jenis Materi Tes ASN
-- Sumber: UU No. 23/2019, Badan Bahasa Kemendikbudristek (EYD V),
--         KepmenPANRB No. 321/2024, KepmenPANRB No. 347/2024.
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
    'UU No. 23/2019 Pasal 7 ayat (3): 5 Nilai Dasar Bela Negara Resmi',
    'uu-23-2019-nilai-dasar-bela-negara',
    $md$## Bunyi Resmi Pasal 7 ayat (3) UU No. 23 Tahun 2019
Menurut **Undang-Undang Nomor 23 Tahun 2019** tentang Pengelolaan Sumber Daya Nasional untuk Pertahanan Negara (PSDN), nilai dasar Bela Negara meliputi:

1. **Cinta tanah air**
2. **Sadar berbangsa dan bernegara**
3. **Setia pada Pancasila sebagai ideologi negara**
4. **Rela berkorban untuk bangsa dan negara**
5. **Kemampuan awal Bela Negara**

## Contoh Penerapan di Soal TWK
| Nilai Dasar | Indikator Nyata Warga / ASN |
| --- | --- |
| **Cinta tanah air** | Menjaga kelestarian lingkungan, bangga menggunakan produk lokal |
| **Sadar berbangsa & bernegara** | Taat hukum, disiplin lalu lintas, ikut pemilu secara bertanggung jawab |
| **Setia pada Pancasila** | Mengamalkan sila 1–5, menolak paham yang bertentangan dengan Pancasila |
| **Rela berkorban** | Mengutamakan kepentingan umum/layanan warga di atas kenyamanan pribadi |
| **Kemampuan awal Bela Negara** | Menjaga kesehatan jasmani/rohani, disiplin, terus meningkatkan kompetensi |

*Sumber referensi: UU No. 23 Tahun 2019 tentang PSDN (Pasal 7 ayat 3).* $md$,
    5,
    true
  ),
  (
    'TWK',
    'Regulasi Resmi',
    'EYD Edisi V Resmi (Kemendikbudristek): Perubahan Utama dari PUEBI',
    'eyd-v-resmi-perubahan-utama-puebi',
    $md$## Status Pedoman
**EYD Edisi V** diterbitkan Badan Pengembangan dan Pembinaan Bahasa **Kemendikbudristek** (Agustus 2022) menggantikan PUEBI.

## Perubahan Utama yang Paling Sering Jadi Jebakan Soal
| Topik | PUEBI (Lama) | EYD Edisi V (Terbaru) |
| --- | --- | --- |
| **Monoftong** | Belum diatur | Ditambahkan **`eu`** (*eurih, seudati, sadeu*) |
| **Bentuk terikat *maha-*** (merujuk Tuhan) | Digabung (*Mahakuasa*) | **Ditulis terpisah** (*Maha Esa, Maha Kuasa, Maha Pengasih*) |
| **Judul film, buku, album, siniar** | Tanda petik (`"..."`) | **Huruf miring** (*italic*) |
| **Penulisan *Al-Qur'an*** | *Alquran* | **`Al-Qur'an`** (memakai tanda hubung) |
| **Huruf kapital julukan** | Bervariasi | Dipertegas **kapital** (*Jenderal Kancil*) |

## Catatan Penting
Kata *maha-* yang **bukan** merujuk sifat Tuhan tetap ditulis serangkai: *mahasiswa*, *mahaguru*, *maharaja*.

*Sumber referensi: Badan Bahasa Kemendikbudristek (`ejaan.kemdikbud.go.id`).* $md$,
    5,
    true
  ),
  (
    'TIU',
    'Peta Materi Lengkap',
    'Peta Lengkap Seluruh Rumus & Sub-Materi TIU (Sesuai Kisi-Kisi Resmi)',
    'peta-lengkap-rumus-submateri-tiu',
    $md$## 3 Kelompok Besar TIU (35 Soal — KepmenPANRB 321/2024)
| Kelompok | Sub-Materi Resmi | Kunci Cepat |
| --- | --- | --- |
| **Verbal** | Analogi kata, Silogisme, Penalaran Analitis | Buat kalimat penghubung spesifik; pakai Modus Ponens/Tollens; gambar slot urutan |
| **Numerik** | Berhitung cepat, Deret angka, Perbandingan kuantitatif, Soal cerita | Hafal pecahan istimewa (`1/8 = 12,5%`, `1/3 = 33,3%`), `a² - b² = (a+b)(a-b)` |
| **Figural** | Analogi gambar, Ketidaksamaan gambar, Serial gambar | Lacak 1 elemen kunci: rotasi (45°/90°/180°), pencerminan, jumlah titik/sisi, arsiran |

## Kumpulan Rumus Wajib Hafal
- **Kecepatan / Jarak / Waktu:** `J = K × W`
- **Berpapasan (berangkat bersamaan):** `W = J / (V1 + V2)`
- **Perbandingan senilai:** `A1 / B1 = A2 / B2`
- **Perbandingan berbalik nilai:** `A1 × B1 = A2 × B2`
- **Kerja bersama 2 orang:** `W = (A × B) / (A + B)`
- **Diskon bertingkat `d1%` lalu `d2%`:** kalikan sisa `(1 - d1) × (1 - d2)`
- **Bunga tunggal:** `Bunga = Modal × %bunga/tahun × (bulan / 12)`
- **Rata-rata gabungan:** `(n1×x1 + n2×x2) / (n1 + n2)`
- **Banyak jabat tangan (`n` orang):** `n × (n - 1) / 2` $md$,
    6,
    true
  ),
  (
    'TKP',
    'Peta Materi Lengkap',
    'Peta Lengkap 6 Aspek Resmi TKP (KepmenPANRB 321/2024) + Kata Kunci Skor 5',
    'peta-lengkap-6-aspek-resmi-tkp',
    $md$## 6 Aspek Resmi TKP (45 Soal · Target PG 166)
| No | Aspek Resmi | Fokus Nilai | Kata Kunci Jawaban Skor 5 |
| --- | --- | --- | --- |
| 1 | **Pelayanan Publik** | Keramahan & kepuasan warga | Ramah, empatik, solutif, adil, sesuai SOP |
| 2 | **Jejaring Kerja** | Kolaborasi & relasi kerja | Terbuka, koordinasi lintas unit, saling dukung |
| 3 | **Sosial Budaya** | Toleransi & adaptasi kemajemukan | Menghormati adat lokal, objektif, inklusif |
| 4 | **Teknologi Informasi & Komunikasi** | Pemanfaatan teknologi efektif | Adaptif belajar sistem baru, jaga keamanan data |
| 5 | **Profesionalisme** | Tanggung jawab & tuntas kerja | Prioritas tugas, jaga mutu, disiplin tenggat |
| 6 | **Anti Radikalisme** | Ketahanan ideologi & persatuan | Tolak intoleransi tegas, dialog tenang, lapor jalur resmi |

## Rumus Cepat Memilih Opsi Skor 5
Pastikan opsi tersebut memenuhi **3 syarat sekaligus**:
1. **Patuh aturan/prosedur** (tidak memotong jalan demi cepat).
2. **Aktif & kolaboratif** (bukan diam atau melempar tugas).
3. **Memberi solusi tuntas** (mencegah masalah terulang). $md$,
    5,
    true
  ),
  (
    'SKB',
    'Peta Materi Lengkap',
    'Peta Kisi-Kisi SKB Lintas Formasi (Umum, Hukum, Keuangan, IT, Kesehatan, Guru)',
    'peta-kisi-kisi-skb-lintas-formasi',
    $md$## Catatan Penting SKB
Materi SKB menyesuaikan **jabatan dan instansi** yang Anda lamar (bobot **60%** nilai akhir CPNS). Pelajari selalu kisi-kisi resmi KemenPANRB untuk kode formasi Anda.

## Ringkasan Fokus per Rumpun Formasi
| Rumpun Formasi | Materi Teknis yang Umum Diuji |
| --- | --- |
| **Teknologi Informasi / Pranata Komputer** | Basis data & SQL, jaringan, keamanan informasi (CIA Triad), SPBE, SDLC, API |
| **Hukum / Analis Hukum** | Hierarki UU (UU 12/2011), AUPB (UU 30/2014), hukum administrasi & tata negara |
| **Keuangan / Auditor / Akuntansi** | Siklus APBN/APBD, SAK/SAP, pengadaan barang & jasa, audit & peran BPK |
| **Administrasi / Kebijakan Publik** | UU ASN 20/2023, UU Pelayanan Publik 25/2009, UU KIP 14/2008, manajemen arsip |
| **Kesehatan** | Kebijakan kesehatan nasional, BPJS/JKN, etika profesi, SOP pelayanan pasien |
| **Pendidikan / Dosen / Guru** | Pedagogik, kurikulum terbaru, evaluasi pembelajaran, microteaching | $md$,
    5,
    true
  ),
  (
    'SKT',
    'Peta Materi Lengkap',
    'Peta Belajar Lengkap 4 Komponen Seleksi PPPK (145 Soal · 130 Menit)',
    'peta-belajar-lengkap-pppk',
    $md$## Urutan Prioritas Belajar PPPK (KepmenPANRB 347/2024)
1. **Kompetensi Teknis (90 soal · bobot +5 / 0):** porsi poin terbesar (`450` dari maks `670`). Kuasai regulasi, SOP, dan teori inti sesuai jabatan Anda.
2. **Kompetensi Manajerial (25 soal · bobot 1–4 / 0):** latih 8 indikator (integritas, kerja sama, komunikasi, orientasi hasil, pelayanan publik, pengembangan diri, mengelola perubahan, pengambilan keputusan).
3. **Kompetensi Sosial Kultural (20 soal · bobot 1–4 / 0):** latih skenario keberagaman dan peran ASN sebagai perekat bangsa.
4. **Wawancara CAT (10 soal · bobot 1–4 / 0):** fokus konsistensi integritas dan moralitas.

## Strategi Skor Maksimal
Karena PPPK memakai sistem **peringkat (*ranking*)** tanpa ambang batas mutlak, pastikan **seluruh 145 soal terisi** (jangan sampai ada skor `0` akibat kosong) dan maksimalkan akurasi pada **90 soal Kompetensi Teknis**. $md$,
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
