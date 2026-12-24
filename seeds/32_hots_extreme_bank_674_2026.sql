-- =====================================================================
-- SEED 32: Bank Soal HOTS Ekstrem (C4-C6) Sesuai KepmenPANRB 674/2026
-- 30 soal HOTS baru (10 TWK + 12 TIU + 8 TKP) dengan pengecoh setara,
-- penalaran berlapis, dan studi kasus dilematis setara CAT BKN tersulit.
-- Otomatis diprioritaskan pada Tryout 3 (Level 3: HOTS) dan Tryout 2.
-- Bersifat idempoten (on conflict do nothing).
-- =====================================================================

insert into public.questions (
  id, exam_id, batch_year, category, sub_topic, question_text, explanation, order_number
)
values
  -- ======================== 10 TWK HOTS ========================
  (
    '77770001-0001-4777-8777-000000000001', null, 2026, 'TWK', 'Integritas',
    'Saat terjadi bencana banjir bandang, kepala dinas meminta PPK segera mencairkan dana bantuan darurat ke satu penyedia logistik kenalan lama tanpa dokumentasi survei harga pasar agar warga cepat tertolong. Keputusan yang paling tepat dan berintegritas sesuai tata kelola pengadaan darurat adalah...',
    'Pengadaan dalam keadaan darurat memang dipercepat (penunjukan langsung), tetapi tetap wajib akuntabel: mencatat kewajaran harga/dokumen pertanggungjawaban secara paralel dan menghindari konflik kepentingan dengan penyedia kenalan pribadi.',
    301
  ),
  (
    '77770001-0001-4777-8777-000000000002', null, 2026, 'TWK', 'Integritas',
    'Sebuah asosiasi industri yang izin lingkungannya sedang kamu evaluasi mengundangmu menjadi narasumber seminar nasional di luar kota dengan menanggung penuh tiket pesawat kelas bisnis, hotel berbintang, dan honorarium. Sikap yang paling menjaga integritas dan objektivitas adalah...',
    'Meskipun undangan bersifat resmi, menerima fasilitas mewah dan honorarium dari pihak yang berkas izinnya sedang dievaluasi menimbulkan benturan kepentingan langsung. ASN wajib menolak fasilitas dari pemohon izin atau hadir hanya atas penugasan resmi dengan biaya dinas instansi sendiri.',
    302
  ),
  (
    '77770001-0001-4777-8777-000000000003', null, 2026, 'TWK', 'Nasionalisme & Bela Negara',
    'Dalam pengadaan alat kesehatan rumah sakit daerah, produk buatan dalam negeri memenuhi standar mutu klinis dan ketentuan TKDN, tetapi harganya 8% lebih mahal daripada produk impor sejenis sementara pagu anggaran masih mencukupi. Kebijakan yang paling mencerminkan nasionalisme ekonomi adalah...',
    'Preferensi harga bagi produk dalam negeri ber-TKDN yang memenuhi standar mutu dan pagu anggaran merupakan amanat penguatan kemandirian industri nasional sekaligus wujud nyata bela negara di bidang ekonomi.',
    303
  ),
  (
    '77770001-0001-4777-8777-000000000004', null, 2026, 'TWK', 'Nasionalisme & Bela Negara',
    'Menjelang agenda nasional, beredar video rekayasa AI (deepfake) yang memelintir pernyataan pejabat publik sehingga memicu polarisasi tajam di grup pesan warga. Peran bela negara non-militer yang paling strategis bagi seorang ASN sesuai UU No. 23 Tahun 2019 adalah...',
    'Ancaman non-militer berupa disinformasi digital mengancam persatuan bangsa. ASN berperan aktif melakukan verifikasi fakta dari kanal resmi, menyampaikan klarifikasi edukatif secara tenang, dan melaporkan konten hoaks melalui saluran resmi tanpa ikut memprovokasi.',
    304
  ),
  (
    '77770001-0001-4777-8777-000000000005', null, 2026, 'TWK', 'Empat Konsensus Kebangsaan',
    'Sebuah Peraturan Daerah (Perda) tentang retribusi dinilai pelaku usaha bertentangan dengan Undang-Undang Cipta Kerja sehingga menghambat arus barang antarprovinsi. Upaya hukum konstitusional yang paling tepat untuk menguji dan membatalkan Perda tersebut adalah...',
    'Sesuai Pasal 24A ayat (1) UUD NRI Tahun 1945, kewenangan menguji peraturan perundang-undangan di bawah undang-undang (termasuk Perda) terhadap undang-undang berada pada Mahkamah Agung (bukan Mahkamah Konstitusi yang menguji UU terhadap UUD).',
    305
  ),
  (
    '77770001-0001-4777-8777-000000000006', null, 2026, 'TWK', 'Empat Konsensus Kebangsaan',
    'Sekelompok warga berpendapat bahwa kebebasan berekspresi di ruang digital bersifat mutlak sehingga tidak boleh dibatasi dalam kondisi apa pun, termasuk ketika menyebarkan ujaran kebencian berbasis SARA. Pandangan tersebut keliru menurut UUD NRI Tahun 1945 karena...',
    'Pasal 28J ayat (2) UUD NRI Tahun 1945 menegaskan bahwa dalam menjalankan hak dan kebebasannya, setiap orang wajib tunduk pada pembatasan yang ditetapkan undang-undang demi menghormati hak orang lain, moral, nilai agama, keamanan, dan ketertiban umum.',
    306
  ),
  (
    '77770001-0001-4777-8777-000000000007', null, 2026, 'TWK', 'Empat Konsensus Kebangsaan',
    'Sebuah Rancangan Undang-Undang (RUU) telah dibahas dan mendapat persetujuan bersama antara DPR dan Presiden. Namun hingga hari ke-32 setelah persetujuan bersama, Presiden belum juga menandatangani pengesahannya. Status hukum RUU tersebut menurut UUD NRI Tahun 1945 adalah...',
    'Pasal 20 ayat (5) UUD NRI Tahun 1945 menyatakan apabila RUU yang telah disetujui bersama tidak disahkan Presiden dalam waktu 30 hari sejak disetujui, RUU tersebut sah menjadi undang-undang dan wajib diundangkan.',
    307
  ),
  (
    '77770001-0001-4777-8777-000000000008', null, 2026, 'TWK', 'Empat Konsensus Kebangsaan',
    'Pembangunan bendungan strategis nasional berpotensi merelokasi sebagian tanah ulayat masyarakat adat setempat yang selama ini menopang mata pencaharian mereka. Penyelesaian yang paling mencerminkan perpaduan Sila ke-4 dan Sila ke-5 Pancasila adalah...',
    'Perpaduan Sila ke-4 (kerakyatan/musyawarah bermakna) dan Sila ke-5 (keadilan sosial) diwujudkan melalui dialog partisipatif yang setara bersama tokoh adat, skema ganti untung dan pemulihan penghidupan yang adil, serta menjaga manfaat publik secara berkelanjutan.',
    308
  ),
  (
    '77770001-0001-4777-8777-000000000009', null, 2026, 'TWK', 'Bahasa Indonesia',
    'Manakah di antara kalimat resmi laporan dinas berikut yang paling memenuhi syarat kalimat efektif (bebas preposisi rancu, bebas pleonasme, dan paralel)?',
    'Kalimat "Laporan itu memuat evaluasi anggaran, perbaikan layanan, dan percepatan digitalisasi" memiliki subjek jelas (tanpa preposisi "dalam/bagi"), bebas pleonasme ("agar supaya", "para hadirin sekalian"), dan unsur objek paralel seluruhnya berbentuk nomina berimbuhan.',
    309
  ),
  (
    '77770001-0001-4777-8777-000000000010', null, 2026, 'TWK', 'Bahasa Indonesia',
    'Bacalah paragraf berikut: "Realisasi belanja modal daerah hingga triwulan III baru mencapai 48%, padahal rata-rata belanja pegawai sudah menyentuh 74%. Keterlambatan ini umumnya dipicu proses revisi dokumen perencanaan yang berlarut di awal tahun anggaran. Akibatnya, penumpukan pencairan proyek fisik di bulan Desember sering menurunkan kualitas pengawasan lapangan." Simpulan yang paling tepat dan tidak melampaui isi paragraf adalah...',
    'Paragraf secara langsung menghubungkan keterlambatan perencanaan awal tahun dengan rendahnya serapan belanja modal di triwulan III dan penumpukan proyek di akhir tahun yang berisiko menurunkan mutu pengawasan.',
    310
  ),

  -- ======================== 12 TIU HOTS ========================
  (
    '77770001-0002-4777-8777-000000000011', null, 2026, 'TIU', 'Silogisme',
    'Semua analis yang memperoleh sertifikasi kompetensi diundang menjadi narasumber rakornas. Sebagian pegawai Unit X adalah analis yang memperoleh sertifikasi kompetensi. Tidak ada narasumber rakornas yang tidak menyerahkan makalah ringkas. Kesimpulan yang PASTI BENAR adalah...',
    'Dari premis 1 dan 3: semua analis bersertifikasi adalah narasumber rakornas, dan semua narasumber menyerahkan makalah ringkas. Karena sebagian pegawai Unit X adalah analis bersertifikasi, maka sebagian pegawai Unit X pasti menyerahkan makalah ringkas.',
    311
  ),
  (
    '77770001-0002-4777-8777-000000000012', null, 2026, 'TIU', 'Silogisme',
    'Jika anggaran disetujui dan lelang selesai tepat waktu, maka gedung layanan dibuka tahun ini. Ternyata, gedung layanan tidak dibuka tahun ini. Kesimpulan yang PASTI SAH secara logika adalah...',
    'Bentuk premis: (P ∧ Q) → R. Fakta: ~R. Dengan Modus Tollens diperoleh ~(P ∧ Q). Menurut Hukum De Morgan, ~(P ∧ Q) ekuivalen dengan (~P ∨ ~Q), yaitu "Anggaran tidak disetujui atau lelang tidak selesai tepat waktu."',
    312
  ),
  (
    '77770001-0002-4777-8777-000000000013', null, 2026, 'TIU', 'Penalaran Analitis',
    'Enam pejabat (A, B, C, D, E, F) duduk mengelilingi meja bundar dengan 6 kursi berjarak sama. Diketahui: (1) A duduk tepat berhadapan dengan D; (2) B duduk tepat satu kursi searah jarum jam dari A; (3) E tidak boleh duduk bersebelahan dengan A maupun B; (4) F duduk bersebelahan dengan B dan D. Siapakah yang duduk tepat berhadapan dengan B?',
    'Beri nomor kursi searah jarum jam 1 sampai 6. Misal A = 1, maka D = 4 (berhadapan), B = 2. Kursi yang bersebelahan dengan A(1) atau B(2) adalah kursi 6 dan kursi 3, sehingga E hanya bisa menempati kursi 5. Karena kursi 2 (B) berhadapan langsung dengan kursi 5, maka yang duduk tepat berhadapan dengan B adalah E.',
    313
  ),
  (
    '77770001-0002-4777-8777-000000000014', null, 2026, 'TIU', 'Penalaran Analitis',
    'Lima agenda audit (P, Q, R, S, T) dijadwalkan dari Senin sampai Jumat (satu agenda per hari). Syarat: (1) R dilaksanakan tepat 2 hari sebelum T; (2) P dilaksanakan pada hari Selasa; (3) Q tidak boleh dilaksanakan pada hari Senin maupun hari Jumat. Agenda manakah yang PASTI dilaksanakan pada hari Kamis?',
    'Selasa (2) = P. Pasangan (R, T) dengan selisih 2 hari selain hari 2 hanya (Senin=1, Rabu=3) atau (Rabu=3, Jumat=5). Jika (R, T)=(1, 3), tersisa Kamis(4) & Jumat(5); karena Q ≠ Jumat, maka Q = Kamis. Jika (R, T)=(3, 5), tersisa Senin(1) & Kamis(4); karena Q ≠ Senin, maka Q = Kamis. Di semua kemungkinan valid, Q pasti hari Kamis.',
    314
  ),
  (
    '77770001-0002-4777-8777-000000000015', null, 2026, 'TIU', 'Penalaran Induktif',
    'Selama tiga tahun terakhir, delapan kabupaten yang membangun taman kota baru mencatat kenaikan pajak restoran sebesar 14% hingga 19%. Namun, data BPS menunjukkan pada periode yang sama, pertumbuhan kunjungan wisata dan belanja rumah tangga di kedelapan kabupaten tersebut juga naik 15% hingga 21%. Kesimpulan induktif yang paling tepat dan kritis adalah...',
    'Dalam penalaran induktif HOTS, keberadaan variabel perancu (pertumbuhan wisata dan belanja rumah tangga yang terjadi bersamaan) membuat kita tidak boleh menyimpulkan kausalitas tunggal. Kesimpulan paling sah adalah kenaikan pajak restoran belum tentu semata-mata disebabkan pembangunan taman kota.',
    315
  ),
  (
    '77770001-0002-4777-8777-000000000016', null, 2026, 'TIU', 'Deret Angka',
    'Tentukan bilangan berikutnya pada deret berikut: 4, 7, 13, 25, 49, ...',
    'Pola operasi (×2 - 1) atau selisih berlipat dua (+3, +6, +12, +24, berikutnya +48): 49 × 2 - 1 = 97 (atau 49 + 48 = 97).',
    316
  ),
  (
    '77770001-0002-4777-8777-000000000017', null, 2026, 'TIU', 'Deret Angka',
    'Tentukan bilangan selanjutnya pada deret tingkat tiga berikut: 2, 10, 30, 68, 130, ...',
    'Pola suku ke-n adalah n³ + n: 1³+1=2, 2³+2=10, 3³+3=30, 4³+4=68, 5³+5=130, maka suku ke-6 = 6³ + 6 = 216 + 6 = 222. (Cara selisih: +8, +20, +38, +62; beda tingkat 2: +12, +18, +24, +30 → 62+30=92 → 130+92=222).',
    317
  ),
  (
    '77770001-0002-4777-8777-000000000018', null, 2026, 'TIU', 'Berhitung',
    'Jika diketahui a + b = 14 dan a × b = 45, berapakah nilai dari a² + b²?',
    'Gunakan identitas kuadrat: (a + b)² = a² + 2ab + b², sehingga a² + b² = (a + b)² - 2ab = 14² - 2(45) = 196 - 90 = 106.',
    318
  ),
  (
    '77770001-0002-4777-8777-000000000019', null, 2026, 'TIU', 'Perbandingan Kuantitatif',
    E'Berapakah nilai dari x - y? Putuskan kecukupan pernyataan berikut:\n(1) 2x - 2y = 18\n(2) x² - y² = 90',
    'Dari (1): bagi kedua ruas dengan 2 diperoleh x - y = 9 (langsung tunggal, pernyataan 1 SAJA cukup). Dari (2): (x - y)(x + y) = 90, tanpa mengetahui (x + y) nilai (x - y) tidak bisa ditentukan (pernyataan 2 SAJA tidak cukup).',
    319
  ),
  (
    '77770001-0002-4777-8777-000000000020', null, 2026, 'TIU', 'Perbandingan Kuantitatif',
    E'Diketahui tiga kuantitas berikut:\nP = (2/3) × 37,5% × 480\nQ = √14.400 + 5\nR = 11² - 1\nHubungan yang tepat antara P, Q, dan R adalah...',
    'Hitung masing-masing: 37,5% = 3/8, maka P = (2/3) × (3/8) × 480 = (1/4) × 480 = 120; Q = 120 + 5 = 125; R = 121 - 1 = 120. Maka hubungan yang tepat adalah Q > P = R.',
    320
  ),
  (
    '77770001-0002-4777-8777-000000000021', null, 2026, 'TIU', 'Soal Cerita',
    'Peluang kandidat A lulus ujian kompetensi adalah 0,6 dan peluang kandidat B lulus adalah 0,7 secara saling bebas. Berapakah peluang MINIMAL SATU di antara mereka lulus ujian tersebut?',
    'Gunakan peluang komplemen: P(A gagal) = 0,4 dan P(B gagal) = 0,3. P(keduanya gagal) = 0,4 × 0,3 = 0,12. Maka P(minimal satu lulus) = 1 - 0,12 = 0,88.',
    321
  ),
  (
    '77770001-0002-4777-8777-000000000022', null, 2026, 'TIU', 'Figural: Penalaran Matriks',
    E'Perhatikan matriks 3×3 dua aturan berikut:\nBaris 1: [3 ▲] [4 ■] [10 ●]\nBaris 2: [5 ■] [2 ●] [12 ▲]\nBaris 3: [6 ●] [7 ▲] [?]\nElemen yang tepat untuk menggantikan tanda tanya (?) adalah...',
    'Aturan 1 (angka): kolom ke-3 = (2 × kolom ke-1) + kolom ke-2. Cek baris 1: 2(3)+4 = 10; baris 2: 2(5)+2 = 12; baris 3: 2(6)+7 = 19. Aturan 2 (bentuk): tiap baris & kolom memuat tepat satu ▲, ■, ● → tersisa ■. Jawabannya 19 ■.',
    322
  ),

  -- ======================== 8 TKP HOTS ========================
  (
    '77770001-0003-4777-8777-000000000023', null, 2026, 'TKP', 'Pelayanan Publik',
    'Antrean layanan daring mengalami lonjakan 3 kali lipat akibat pembaruan syarat perizinan yang mendadak diumumkan kemarin sore. Puluhan pemohon mulai melayangkan komplain di loket tatap muka dan media sosial, sementara jam operasional loket tinggal 45 menit lagi. Langkah prioritas yang paling tepat adalah...',
    'Pelayanan publik HOTS mengutamakan penyelesaian sistemik sekaligus empati: membuka jalur prioritas/penjadwalan terukur bagi yang sudah hadir, mempublikasikan panduan syarat terbaru yang mudah dipahami, dan berkoordinasi dengan pimpinan untuk penambahan kanal layanan.',
    323
  ),
  (
    '77770001-0003-4777-8777-000000000024', null, 2026, 'TKP', 'Jejaring Kerja',
    'Unit kerjamu harus menyusun laporan integrasi data lintas tiga kementerian dalam waktu 10 hari, tetapi perwakilan dari salah satu kementerian lambat merespons karena format data mereka berbeda jauh dengan format tim kamu. Langkah kolaboratif paling efektif adalah...',
    'Jejaring kerja tingkat tinggi proaktif menjembatani perbedaan teknis tanpa menyalahkan: menginisiasi pertemuan sinkronisasi singkat untuk memetakan kesetaraan kolom data dan menawarkan skrip/template konversi bersama agar tenggat tercapai.',
    324
  ),
  (
    '77770001-0003-4777-8777-000000000025', null, 2026, 'TKP', 'Sosial Budaya',
    'Kamu ditugaskan memimpin sosialisasi program kesehatan baru di wilayah terpencil yang sebagian tokoh masyarakatnya meragukan program tersebut karena mengira bertentangan dengan tradisi lokal. Pendekatan paling tepat yang kamu ambil adalah...',
    'Kompetensi sosial budaya menuntut penghormatan terhadap kearifan lokal melalui dialog setara dengan tokoh adat/agama terlebih dahulu, mendengarkan kekhawatiran warga, lalu menjelaskan manfaat program dengan bahasa budaya setempat tanpa memaksa.',
    325
  ),
  (
    '77770001-0003-4777-8777-000000000026', null, 2026, 'TKP', 'Adaptasi TIK',
    'Instansi meluncurkan fitur otomatisasi verifikasi dokumen berbasis AI untuk mempercepat layanan, namun pada minggu pertama uji coba kamu menemukan sistem salah membaca beberapa dokumen warga yang ditulis tangan. Sikap paling tepat adalah...',
    'Adaptasi TIK yang matang bukan menolak teknologi maupun memercayainya secara buta: tetap memanfaatkan AI sambil menerapkan verifikasi manual pada kasus anomali, mendokumentasikan pola kesalahannya, dan mengirim laporan perbaikan konkret ke tim pengembang.',
    326
  ),
  (
    '77770001-0003-4777-8777-000000000027', null, 2026, 'TKP', 'Adaptasi TIK',
    'Rekan timmu meminta izin menyalin ribuan data kependudukan warga ke aplikasi gratisan pihak ketiga di internet agar bisa membuat grafik presentasi dengan cepat menjelang rapat sore ini. Respons yang paling tepat adalah...',
    'Adaptasi TIK harus berjalan seiring keamanan informasi dan UU PDP: menolak pengunggahan data sensitif ke layanan publik tidak resmi, lalu membantu rekan membuat grafik menggunakan perangkat lunak resmi internal atau data agregat yang sudah dianonimkan.',
    327
  ),
  (
    '77770001-0003-4777-8777-000000000028', null, 2026, 'TKP', 'Profesionalisme',
    'Dua jam sebelum paparan resmi kepada pimpinan, kamu menyadari ada kekeliruan rumus pada salah satu tabel analisis anggaran yang disusun oleh timmu, padahal draf materi sudah telanjur dibagikan lewat email internal. Tindakan paling profesional adalah...',
    'Profesionalisme berintegritas mengutamakan akurasi keputusan publik di atas gengsi: segera mengoreksi angka, memberitahu pimpinan dan peserta rapat tentang revisi tabel sebelum paparan dimulai, serta menyiapkan lembar ralat yang transparan.',
    328
  ),
  (
    '77770001-0003-4777-8777-000000000029', null, 2026, 'TKP', 'Profesionalisme',
    'Kamu mendapat tugas tambahan mendesak dari pimpinan untuk mendampingi audit eksternal minggu ini, bertepatan dengan jadwal tenggat penyusunan dokumen evaluasi triwulan yang menjadi tanggung jawab utamamu. Cara terbaik menyikapinya adalah...',
    'Profesionalisme menghadapi beban kerja ganda ditunjukkan dengan menyusun peta prioritas dan jadwal realistis, mengomunikasikan pembagian waktu secara transparan kepada pimpinan, dan mengoordinasikan dukungan tim agar kedua target tercapai tanpa menurunkan mutu.',
    329
  ),
  (
    '77770001-0003-4777-8777-000000000030', null, 2026, 'TKP', 'Anti-Radikalisme',
    'Seorang rekan kerja yang dikenal tekun mulai sering membagikan tautan kajian daring di grup kantor yang isinya merendahkan dasar negara dan mengajak menolak aturan pemerintah yang dianggap tidak sejalan dengan tafsir kelompoknya. Langkah paling tepat adalah...',
    'Anti-radikalisme ASN menuntut respons tegas, terukur, dan konstruktif: mengingatkan rekan secara pribadi dan sopan tentang kode etik ASN serta kesetiaan pada Pancasila/NKRI, meluruskan ruang grup kantor agar fokus pada kedinasan, dan berkoordinasi dengan atasan/pembina kepegawaian jika perilaku berlanjut.',
    330
  )
on conflict (id) do nothing;

insert into public.options (id, question_id, label, option_text, score_weight)
values
  -- TWK 1 (C = 5)
  ('77770002-0001-4777-8777-000000000001', '77770001-0001-4777-8777-000000000001', 'A', 'Langsung mencairkan dana sesuai arahan kepala dinas demi mempercepat bantuan kemanusiaan bagi korban banjir.', 0),
  ('77770002-0001-4777-8777-000000000002', '77770001-0001-4777-8777-000000000001', 'B', 'Menunda seluruh penyaluran bantuan selama dua minggu hingga proses tender terbuka reguler selesai dilaksanakan.', 0),
  ('77770002-0001-4777-8777-000000000003', '77770001-0001-4777-8777-000000000001', 'C', 'Menggunakan mekanisme pengadaan darurat pada penyedia kompeten bebas konflik kepentingan sambil tetap mencatat bukti kewajaran harga secara paralel.', 5),
  ('77770002-0001-4777-8777-000000000004', '77770001-0001-4777-8777-000000000001', 'D', 'Menyetujui penyedia kenalan kepala dinas tersebut asalkan nilai kontrak dipecah menjadi beberapa paket kecil.', 0),
  ('77770002-0001-4777-8777-000000000005', '77770001-0001-4777-8777-000000000001', 'E', 'Mengembalikan seluruh anggaran darurat ke kas daerah agar terhindar dari risiko temuan audit di kemudian hari.', 0),

  -- TWK 2 (D = 5)
  ('77770002-0001-4777-8777-000000000006', '77770001-0001-4777-8777-000000000002', 'A', 'Menerima seluruh fasilitas karena undangan ditujukan secara terbuka atas nama kompetensi profesional pribadi.', 0),
  ('77770002-0001-4777-8777-000000000007', '77770001-0001-4777-8777-000000000002', 'B', 'Hadir menerima tiket dan hotel dari penyelenggara, tetapi menolak honorariumnya saja agar tetap netral.', 0),
  ('77770002-0001-4777-8777-000000000008', '77770001-0001-4777-8777-000000000002', 'C', 'Menerima undangan dan fasilitas penuh lalu melaporkannya secara lisan kepada rekan setim sesudah seminar selesai.', 0),
  ('77770002-0001-4777-8777-000000000009', '77770001-0001-4777-8777-000000000002', 'D', 'Menolak fasilitas dan honorarium dari asosiasi tersebut karena ada benturan kepentingan langsung dengan berkas izin yang sedang dievaluasi.', 5),
  ('77770002-0001-4777-8777-000000000010', '77770001-0001-4777-8777-000000000002', 'E', 'Menyetujui kehadiran dan mempercepat persetujuan izin asosiasi tersebut agar acara seminar berlangsung lancar.', 0),

  -- TWK 3 (B = 5)
  ('77770002-0001-4777-8777-000000000011', '77770001-0001-4777-8777-000000000003', 'A', 'Memilih produk impor semata-mata karena selisih harga 8% lebih rendah tanpa mempertimbangkan regulasi TKDN.', 0),
  ('77770002-0001-4777-8777-000000000012', '77770001-0001-4777-8777-000000000003', 'B', 'Memprioritaskan produk dalam negeri ber-TKDN yang memenuhi standar mutu klinis dan pagu anggaran untuk memperkuat kemandirian industri nasional.', 5),
  ('77770002-0001-4777-8777-000000000013', '77770001-0001-4777-8777-000000000003', 'C', 'Membatalkan pengadaan alat kesehatan sampai produsen lokal mampu menyamakan harga produk impor.', 0),
  ('77770002-0001-4777-8777-000000000014', '77770001-0001-4777-8777-000000000003', 'D', 'Menurunkan standar spesifikasi klinis agar lebih banyak produsen lokal bisa ikut lelang dengan harga murah.', 0),
  ('77770002-0001-4777-8777-000000000015', '77770001-0001-4777-8777-000000000003', 'E', 'Membeli seluruhnya dari pemasok luar negeri lalu menempelkan label distribusi lokal di gudang daerah.', 0),

  -- TWK 4 (A = 5)
  ('77770002-0001-4777-8777-000000000016', '77770001-0001-4777-8777-000000000004', 'A', 'Memverifikasi informasi melalui kanal resmi, membagikan klarifikasi edukatif secara tenang, dan melaporkan konten hoaks ke saluran aduan berwenang.', 5),
  ('77770002-0001-4777-8777-000000000017', '77770001-0001-4777-8777-000000000004', 'B', 'Menyerahkan penanganan sepenuhnya kepada aparat keamanan sambil membiarkan perdebatan warga berjalan bebas.', 0),
  ('77770002-0001-4777-8777-000000000018', '77770001-0001-4777-8777-000000000004', 'C', 'Membalas penyebar video dengan komentar keras di media sosial untuk memberi efek jera secara langsung.', 0),
  ('77770002-0001-4777-8777-000000000019', '77770001-0001-4777-8777-000000000004', 'D', 'Meneruskan video tersebut ke grup lain dengan catatan "mohon dicek kebenarannya" agar warga ikut menilai sendiri.', 0),
  ('77770002-0001-4777-8777-000000000020', '77770001-0001-4777-8777-000000000004', 'E', 'Menghapus akun media sosial pribadi agar tidak terlibat dalam polemik informasi publik.', 0),

  -- TWK 5 (C = 5)
  ('77770002-0001-4777-8777-000000000021', '77770001-0001-4777-8777-000000000005', 'A', 'Mengajukan permohonan uji materiil Perda terhadap Undang-Undang kepada Mahkamah Konstitusi.', 0),
  ('77770002-0001-4777-8777-000000000022', '77770001-0001-4777-8777-000000000005', 'B', 'Meminta Dewan Perwakilan Rakyat (DPR) menerbitkan keputusan pembatalan Perda secara sepihak.', 0),
  ('77770002-0001-4777-8777-000000000023', '77770001-0001-4777-8777-000000000005', 'C', 'Mengajukan permohonan hak uji materiil Perda terhadap Undang-Undang kepada Mahkamah Agung.', 5),
  ('77770002-0001-4777-8777-000000000024', '77770001-0001-4777-8777-000000000005', 'D', 'Mengajukan gugatan sengketa kewenangan lembaga negara kepada Komisi Yudisial.', 0),
  ('77770002-0001-4777-8777-000000000025', '77770001-0001-4777-8777-000000000005', 'E', 'Mengabaikan ketentuan Perda tersebut di lapangan tanpa perlu proses pencabutan atau pengujian.', 0),

  -- TWK 6 (B = 5)
  ('77770002-0001-4777-8777-000000000026', '77770001-0001-4777-8777-000000000006', 'A', 'UUD NRI Tahun 1945 tidak pernah mengakui kebebasan berpendapat di ruang publik maupun digital.', 0),
  ('77770002-0001-4777-8777-000000000027', '77770001-0001-4777-8777-000000000006', 'B', 'Pasal 28J ayat (2) UUD NRI Tahun 1945 mewajibkan setiap orang tunduk pada pembatasan undang-undang demi menghormati hak orang lain dan ketertiban umum.', 5),
  ('77770002-0001-4777-8777-000000000028', '77770001-0001-4777-8777-000000000006', 'C', 'Kebebasan berpendapat hanya dijamin bagi warga negara yang telah menjadi anggota partai politik.', 0),
  ('77770002-0001-4777-8777-000000000029', '77770001-0001-4777-8777-000000000006', 'D', 'Pembatasan ujaran kebencian cukup diatur melalui kesepakatan lisan antarpengguna media sosial.', 0),
  ('77770002-0001-4777-8777-000000000030', '77770001-0001-4777-8777-000000000006', 'E', 'Seluruh hak asasi manusia dalam UUD 1945 dapat dicabut sewaktu-waktu tanpa memerlukan dasar undang-undang.', 0),

  -- TWK 7 (D = 5)
  ('77770002-0001-4777-8777-000000000031', '77770001-0001-4777-8777-000000000007', 'A', 'RUU otomatis gugur dan tidak boleh diajukan lagi pada masa sidang DPR yang sama.', 0),
  ('77770002-0001-4777-8777-000000000032', '77770001-0001-4777-8777-000000000007', 'B', 'RUU dikembalikan ke DPR untuk dibahas ulang dari tingkat pertama hingga disetujui lagi.', 0),
  ('77770002-0001-4777-8777-000000000033', '77770001-0001-4777-8777-000000000007', 'C', 'RUU harus dimintakan persetujuan MPR terlebih dahulu sebelum dapat diberlakukan.', 0),
  ('77770002-0001-4777-8777-000000000034', '77770001-0001-4777-8777-000000000007', 'D', 'RUU tersebut sah menjadi undang-undang setelah melampaui 30 hari sejak disetujui bersama dan wajib diundangkan.', 5),
  ('77770002-0001-4777-8777-000000000035', '77770001-0001-4777-8777-000000000007', 'E', 'RUU berlaku sementara sebagai Peraturan Pemerintah Pengganti Undang-Undang (Perppu).', 0),

  -- TWK 8 (C = 5)
  ('77770002-0001-4777-8777-000000000036', '77770001-0001-4777-8777-000000000008', 'A', 'Menetapkan relokasi secara sepihak dengan dalih kepentingan mayoritas penduduk provinsi di atas hak kelompok lokal.', 0),
  ('77770002-0001-4777-8777-000000000037', '77770001-0001-4777-8777-000000000008', 'B', 'Membatalkan seluruh proyek infrastruktur nasional setiap kali muncul perbedaan pendapat di masyarakat.', 0),
  ('77770002-0001-4777-8777-000000000038', '77770001-0001-4777-8777-000000000008', 'C', 'Menggelar musyawarah bermakna bersama masyarakat adat untuk menyepakati ganti untung adil, pemulihan mata pencaharian, dan pembagian manfaat proyek.', 5),
  ('77770002-0001-4777-8777-000000000039', '77770001-0001-4777-8777-000000000008', 'D', 'Memberikan kompensasi uang tunai minimal sesuai nilai jual objek pajak tanpa mendiskusikan pemulihan ekonomi warga.', 0),
  ('77770002-0001-4777-8777-000000000040', '77770001-0001-4777-8777-000000000008', 'E', 'Menyerahkan proses pembebasan tanah sepenuhnya kepada kontraktor swasta agar pemerintah tidak terlibat konflik.', 0),

  -- TWK 9 (B = 5)
  ('77770002-0001-4777-8777-000000000041', '77770001-0001-4777-8777-000000000009', 'A', 'Dalam laporan itu membahas mengenai evaluasi anggaran, memperbaiki layanan, dan percepatan digitalisasi.', 0),
  ('77770002-0001-4777-8777-000000000042', '77770001-0001-4777-8777-000000000009', 'B', 'Laporan itu memuat evaluasi anggaran, perbaikan layanan, dan percepatan digitalisasi.', 5),
  ('77770002-0001-4777-8777-000000000043', '77770001-0001-4777-8777-000000000009', 'C', 'Bagi semua para kepala bidang wajib menyampaikan laporan evaluasi anggaran agar supaya tepat waktu.', 0),
  ('77770002-0001-4777-8777-000000000044', '77770001-0001-4777-8777-000000000009', 'D', 'Laporan tersebut adalah merupakan bentuk evaluasi anggaran, memperbaiki layanan, serta mendigitalisasi sistem.', 0),
  ('77770002-0001-4777-8777-000000000045', '77770001-0001-4777-8777-000000000009', 'E', 'Meskipun laporan itu sudah diserahkan, namun tetapi masih memerlukan perbaikan layanan secara menyeluruh.', 0),

  -- TWK 10 (D = 5)
  ('77770002-0001-4777-8777-000000000046', '77770001-0001-4777-8777-000000000010', 'A', 'Belanja pegawai daerah perlu dipotong agar seluruh dana dialihkan ke proyek fisik bulan Desember.', 0),
  ('77770002-0001-4777-8777-000000000047', '77770001-0001-4777-8777-000000000010', 'B', 'Seluruh proyek fisik yang dicairkan pada bulan Desember pasti gagal memenuhi spesifikasi kontrak.', 0),
  ('77770002-0001-4777-8777-000000000048', '77770001-0001-4777-8777-000000000010', 'C', 'Revisi dokumen perencanaan adalah satu-satunya penyebab rendahnya seluruh jenis belanja daerah.', 0),
  ('77770002-0001-4777-8777-000000000049', '77770001-0001-4777-8777-000000000010', 'D', 'Perencanaan yang berlarut di awal tahun memicu lambatnya serapan belanja modal dan menumpuknya pencairan akhir tahun yang melemahkan pengawasan.', 5),
  ('77770002-0001-4777-8777-000000000050', '77770001-0001-4777-8777-000000000010', 'E', 'Realisasi belanja pegawai sebesar 74% pada triwulan III merupakan penyebab utama keterlambatan belanja modal.', 0),

  -- TIU 11 Silogisme 3 Premis (C = 5)
  ('77770002-0002-4777-8777-000000000051', '77770001-0002-4777-8777-000000000011', 'A', 'Semua pegawai Unit X diundang menjadi narasumber rakornas.', 0),
  ('77770002-0002-4777-8777-000000000052', '77770001-0002-4777-8777-000000000011', 'B', 'Sebagian pegawai Unit X tidak menyerahkan makalah ringkas.', 0),
  ('77770002-0002-4777-8777-000000000053', '77770001-0002-4777-8777-000000000011', 'C', 'Sebagian pegawai Unit X menyerahkan makalah ringkas.', 5),
  ('77770002-0002-4777-8777-000000000054', '77770001-0002-4777-8777-000000000011', 'D', 'Semua yang menyerahkan makalah ringkas adalah pegawai Unit X.', 0),
  ('77770002-0002-4777-8777-000000000055', '77770001-0002-4777-8777-000000000011', 'E', 'Tidak ada pegawai Unit X yang bukan narasumber rakornas.', 0),

  -- TIU 12 De Morgan (B = 5)
  ('77770002-0002-4777-8777-000000000056', '77770001-0002-4777-8777-000000000012', 'A', 'Anggaran tidak disetujui dan lelang tidak selesai tepat waktu.', 0),
  ('77770002-0002-4777-8777-000000000057', '77770001-0002-4777-8777-000000000012', 'B', 'Anggaran tidak disetujui atau lelang tidak selesai tepat waktu.', 5),
  ('77770002-0002-4777-8777-000000000058', '77770001-0002-4777-8777-000000000012', 'C', 'Anggaran pasti disetujui, tetapi lelang terlambat.', 0),
  ('77770002-0002-4777-8777-000000000059', '77770001-0002-4777-8777-000000000012', 'D', 'Lelang pasti selesai tepat waktu, tetapi anggaran ditolak.', 0),
  ('77770002-0002-4777-8777-000000000060', '77770001-0002-4777-8777-000000000012', 'E', 'Gedung layanan akan dibuka tahun depan setelah lelang ulang.', 0),

  -- TIU 13 Analitis Bundar 6 Orang (D = 5)
  ('77770002-0002-4777-8777-000000000061', '77770001-0002-4777-8777-000000000013', 'A', 'A', 0),
  ('77770002-0002-4777-8777-000000000062', '77770001-0002-4777-8777-000000000013', 'B', 'C', 0),
  ('77770002-0002-4777-8777-000000000063', '77770001-0002-4777-8777-000000000013', 'C', 'D', 0),
  ('77770002-0002-4777-8777-000000000064', '77770001-0002-4777-8777-000000000013', 'D', 'E', 5),
  ('77770002-0002-4777-8777-000000000065', '77770001-0002-4777-8777-000000000013', 'E', 'F', 0),

  -- TIU 14 Analitis Jadwal 5 Hari (B = 5)
  ('77770002-0002-4777-8777-000000000066', '77770001-0002-4777-8777-000000000014', 'A', 'P', 0),
  ('77770002-0002-4777-8777-000000000067', '77770001-0002-4777-8777-000000000014', 'B', 'Q', 5),
  ('77770002-0002-4777-8777-000000000068', '77770001-0002-4777-8777-000000000014', 'C', 'R', 0),
  ('77770002-0002-4777-8777-000000000069', '77770001-0002-4777-8777-000000000014', 'D', 'S', 0),
  ('77770002-0002-4777-8777-000000000070', '77770001-0002-4777-8777-000000000014', 'E', 'T', 0),

  -- TIU 15 Penalaran Induktif Confounding (C = 5)
  ('77770002-0002-4777-8777-000000000071', '77770001-0002-4777-8777-000000000015', 'A', 'Pembangunan taman kota terbukti menjadi faktor tunggal yang menaikkan pajak restoran di delapan kabupaten.', 0),
  ('77770002-0002-4777-8777-000000000072', '77770001-0002-4777-8777-000000000015', 'B', 'Pembangunan taman kota sama sekali tidak memberi manfaat ekonomi maupun sosial bagi masyarakat.', 0),
  ('77770002-0002-4777-8777-000000000073', '77770001-0002-4777-8777-000000000015', 'C', 'Kenaikan pajak restoran di delapan kabupaten tersebut belum tentu semata-mata disebabkan pembangunan taman kota karena ada faktor pertumbuhan wisata dan belanja rumah tangga yang terjadi bersamaan.', 5),
  ('77770002-0002-4777-8777-000000000074', '77770001-0002-4777-8777-000000000015', 'D', 'Kabupaten lain yang tidak membangun taman kota pasti mengalami penurunan pajak restoran sebesar 14% sampai 19%.', 0),
  ('77770002-0002-4777-8777-000000000075', '77770001-0002-4777-8777-000000000015', 'E', 'Kenaikan belanja rumah tangga disebabkan langsung oleh meningkatnya pajak restoran sebesar 21%.', 0),

  -- TIU 16 Deret 4,7,13,25,49 -> 97 (D = 5)
  ('77770002-0002-4777-8777-000000000076', '77770001-0002-4777-8777-000000000016', 'A', '85', 0),
  ('77770002-0002-4777-8777-000000000077', '77770001-0002-4777-8777-000000000016', 'B', '93', 0),
  ('77770002-0002-4777-8777-000000000078', '77770001-0002-4777-8777-000000000016', 'C', '95', 0),
  ('77770002-0002-4777-8777-000000000079', '77770001-0002-4777-8777-000000000016', 'D', '97', 5),
  ('77770002-0002-4777-8777-000000000080', '77770001-0002-4777-8777-000000000016', 'E', '99', 0),

  -- TIU 17 Deret Kubik 2,10,30,68,130 -> 222 (C = 5)
  ('77770002-0002-4777-8777-000000000081', '77770001-0002-4777-8777-000000000017', 'A', '210', 0),
  ('77770002-0002-4777-8777-000000000082', '77770001-0002-4777-8777-000000000017', 'B', '216', 0),
  ('77770002-0002-4777-8777-000000000083', '77770001-0002-4777-8777-000000000017', 'C', '222', 5),
  ('77770002-0002-4777-8777-000000000084', '77770001-0002-4777-8777-000000000017', 'D', '228', 0),
  ('77770002-0002-4777-8777-000000000085', '77770001-0002-4777-8777-000000000017', 'E', '234', 0),

  -- TIU 18 Berhitung a^2+b^2=106 (B = 5)
  ('77770002-0002-4777-8777-000000000086', '77770001-0002-4777-8777-000000000018', 'A', '96', 0),
  ('77770002-0002-4777-8777-000000000087', '77770001-0002-4777-8777-000000000018', 'B', '106', 5),
  ('77770002-0002-4777-8777-000000000088', '77770001-0002-4777-8777-000000000018', 'C', '116', 0),
  ('77770002-0002-4777-8777-000000000089', '77770001-0002-4777-8777-000000000018', 'D', '151', 0),
  ('77770002-0002-4777-8777-000000000090', '77770001-0002-4777-8777-000000000018', 'E', '286', 0),

  -- TIU 19 Kecukupan Data (A = 5)
  ('77770002-0002-4777-8777-000000000091', '77770001-0002-4777-8777-000000000019', 'A', 'Pernyataan (1) SAJA cukup, tetapi pernyataan (2) SAJA tidak cukup.', 5),
  ('77770002-0002-4777-8777-000000000092', '77770001-0002-4777-8777-000000000019', 'B', 'Pernyataan (2) SAJA cukup, tetapi pernyataan (1) SAJA tidak cukup.', 0),
  ('77770002-0002-4777-8777-000000000093', '77770001-0002-4777-8777-000000000019', 'C', 'DUA pernyataan BERSAMA-SAMA cukup, tetapi SATU pernyataan SAJA tidak cukup.', 0),
  ('77770002-0002-4777-8777-000000000094', '77770001-0002-4777-8777-000000000019', 'D', 'Pernyataan (1) SAJA cukup dan pernyataan (2) SAJA cukup.', 0),
  ('77770002-0002-4777-8777-000000000095', '77770001-0002-4777-8777-000000000019', 'E', 'Pernyataan (1) dan pernyataan (2) tidak cukup untuk menjawab pertanyaan.', 0),

  -- TIU 20 Perbandingan 3 Data Q > P = R (E = 5)
  ('77770002-0002-4777-8777-000000000096', '77770001-0002-4777-8777-000000000020', 'A', 'P > Q > R', 0),
  ('77770002-0002-4777-8777-000000000097', '77770001-0002-4777-8777-000000000020', 'B', 'Q > R > P', 0),
  ('77770002-0002-4777-8777-000000000098', '77770001-0002-4777-8777-000000000020', 'C', 'P = Q > R', 0),
  ('77770002-0002-4777-8777-000000000099', '77770001-0002-4777-8777-000000000020', 'D', 'R > Q > P', 0),
  ('77770002-0002-4777-8777-000000000100', '77770001-0002-4777-8777-000000000020', 'E', 'Q > P = R', 5),

  -- TIU 21 Peluang Komplemen 0,88 (D = 5)
  ('77770002-0002-4777-8777-000000000101', '77770001-0002-4777-8777-000000000021', 'A', '0,42', 0),
  ('77770002-0002-4777-8777-000000000102', '77770001-0002-4777-8777-000000000021', 'B', '0,65', 0),
  ('77770002-0002-4777-8777-000000000103', '77770001-0002-4777-8777-000000000021', 'C', '0,78', 0),
  ('77770002-0002-4777-8777-000000000104', '77770001-0002-4777-8777-000000000021', 'D', '0,88', 5),
  ('77770002-0002-4777-8777-000000000105', '77770001-0002-4777-8777-000000000021', 'E', '0,92', 0),

  -- TIU 22 Matriks 2-Aturan 19 ■ (C = 5)
  ('77770002-0002-4777-8777-000000000106', '77770001-0002-4777-8777-000000000022', 'A', '13 ■', 0),
  ('77770002-0002-4777-8777-000000000107', '77770001-0002-4777-8777-000000000022', 'B', '19 ▲', 0),
  ('77770002-0002-4777-8777-000000000108', '77770001-0002-4777-8777-000000000022', 'C', '19 ■', 5),
  ('77770002-0002-4777-8777-000000000109', '77770001-0002-4777-8777-000000000022', 'D', '20 ■', 0),
  ('77770002-0002-4777-8777-000000000110', '77770001-0002-4777-8777-000000000022', 'E', '19 ●', 0),

  -- TKP 23 Pelayanan Publik (1..5, semua terdengar profesional)
  ('77770002-0003-4777-8777-000000000111', '77770001-0003-4777-8777-000000000023', 'A', 'Menutup antrean baru tepat pada waktunya dan meminta pemohon yang belum terlayani datang kembali besok pagi.', 2),
  ('77770002-0003-4777-8777-000000000112', '77770001-0003-4777-8777-000000000023', 'B', 'Meminta izin pimpinan untuk menambah loket cepat bagi yang sudah hadir, memberi nomor penjadwalan pasti bagi sisanya, serta mempublikasikan ringkasan syarat baru di loket dan media sosial.', 5),
  ('77770002-0003-4777-8777-000000000113', '77770001-0003-4777-8777-000000000023', 'C', 'Berusaha mempercepat verifikasi sendiri hingga lewat jam operasional sambil menenangkan pemohon yang ada di depan loket.', 4),
  ('77770002-0003-4777-8777-000000000114', '77770001-0003-4777-8777-000000000023', 'D', 'Melaporkan lonjakan antrean kepada atasan dan menunggu instruksi tertulis resmi sebelum mengubah alur pelayanan.', 3),
  ('77770002-0003-4777-8777-000000000115', '77770001-0003-4777-8777-000000000023', 'E', 'Mengarahkan seluruh pemohon agar menyampaikan keluhan mereka ke kementerian pusat yang mengubah aturan.', 1),

  -- TKP 24 Jejaring Kerja (1..5, acak)
  ('77770002-0003-4777-8777-000000000116', '77770001-0003-4777-8777-000000000024', 'A', 'Melaporkan kendala keterlambatan instansi tersebut kepada pimpinan proyek dan meminta perpanjangan tenggat waktu laporan.', 3),
  ('77770002-0003-4777-8777-000000000117', '77770001-0003-4777-8777-000000000024', 'B', 'Meminta instansi ketiga bertanggung jawab sendiri jika laporan integrasi gagal memenuhi tenggat.', 1),
  ('77770002-0003-4777-8777-000000000118', '77770001-0003-4777-8777-000000000024', 'C', 'Mengirimkan panduan format data secara rinci dan menindaklanjuti secara berkala melalui pesan resmi agar mereka menyesuaikan data.', 4),
  ('77770002-0003-4777-8777-000000000119', '77770001-0003-4777-8777-000000000024', 'D', 'Menginisiasi rapat sinkronisasi singkat untuk memetakan kesetaraan struktur data lalu menawarkan template konversi bersama agar integrasi selesai tepat waktu.', 5),
  ('77770002-0003-4777-8777-000000000120', '77770001-0003-4777-8777-000000000024', 'E', 'Mengolah data dari dua kementerian yang sudah siap dulu sambil mencatat bagian instansi ketiga sebagai data menyusul.', 2),

  -- TKP 25 Sosial Budaya (1..5, acak)
  ('77770002-0003-4777-8777-000000000121', '77770001-0003-4777-8777-000000000025', 'A', 'Menyampaikan paparan ilmiah yang dilengkapi data keberhasilan program di wilayah lain dengan bahasa yang ramah kepada warga.', 4),
  ('77770002-0003-4777-8777-000000000122', '77770001-0003-4777-8777-000000000025', 'B', 'Meminta aparat desa mewajibkan kehadiran warga pada sesi sosialisasi agar materi tetap tersampaikan sesuai target.', 2),
  ('77770002-0003-4777-8777-000000000123', '77770001-0003-4777-8777-000000000025', 'C', 'Menggelar pertemuan langsung bersama tokoh adat dan tokoh agama setempat untuk mendengar kekhawatiran mereka lalu menyelaraskan penyampaian program dengan bahasa budaya lokal.', 5),
  ('77770002-0003-4777-8777-000000000124', '77770001-0003-4777-8777-000000000025', 'D', 'Mengusulkan agar wilayah tersebut dilewati saja karena penolakan adat memperlambat capaian kinerja tim.', 1),
  ('77770002-0003-4777-8777-000000000125', '77770001-0003-4777-8777-000000000025', 'E', 'Menjalankan sosialisasi khusus bagi warga yang bersedia hadir dulu sambil berharap warga lain tertarik menyusul.', 3),

  -- TKP 26 Adaptasi TIK 1 (1..5, acak)
  ('77770002-0003-4777-8777-000000000126', '77770001-0003-4777-8777-000000000026', 'A', 'Melaporkan kendala secara umum ke tim TI dan menunda verifikasi seluruh berkas tulisan tangan sampai ada pembaruan aplikasi.', 3),
  ('77770002-0003-4777-8777-000000000127', '77770001-0003-4777-8777-000000000026', 'B', 'Mengusulkan penghentian total sistem AI dan kembali menggunakan cara manual agar tidak ada kesalahan baca.', 2),
  ('77770002-0003-4777-8777-000000000128', '77770001-0003-4777-8777-000000000026', 'C', 'Melakukan pengecekan ulang secara manual pada dokumen yang dicurigai salah baca tanpa sempat membuat laporan teknis.', 4),
  ('77770002-0003-4777-8777-000000000129', '77770001-0003-4777-8777-000000000026', 'D', 'Mengikuti hasil otomatis sistem apa adanya karena kesalahan algoritma menjadi tanggung jawab pengembang aplikasi.', 1),
  ('77770002-0003-4777-8777-000000000130', '77770001-0003-4777-8777-000000000026', 'E', 'Tetap memakai sistem untuk dokumen cetak, melakukan verifikasi manual pada dokumen tulisan tangan, serta mencatat sampel kesalahan untuk dilaporkan ke tim pengembang.', 5),

  -- TKP 27 Adaptasi TIK 2 - Keamanan Data (1..5, acak)
  ('77770002-0003-4777-8777-000000000131', '77770001-0003-4777-8777-000000000027', 'A', 'Menolak permintaan tersebut dan mengingatkan aturan pelindungan data pribadi tanpa menawarkan alternatif teknis.', 4),
  ('77770002-0003-4777-8777-000000000132', '77770001-0003-4777-8777-000000000027', 'B', 'Menolak pengunggahan data pribadi ke aplikasi eksternal lalu membantu rekan membuat grafik dengan aplikasi resmi internal memakai data agregat tanpa identitas.', 5),
  ('77770002-0003-4777-8777-000000000133', '77770001-0003-4777-8777-000000000027', 'C', 'Menyerahkan seluruh file data mentah kepada rekan agar presentasi pimpinan cepat selesai tepat waktu.', 1),
  ('77770002-0003-4777-8777-000000000134', '77770001-0003-4777-8777-000000000027', 'D', 'Meminta rekan menanyakan izin kepada pimpinan terlebih dahulu sebelum memakai aplikasi gratis tersebut.', 3),
  ('77770002-0003-4777-8777-000000000135', '77770001-0003-4777-8777-000000000027', 'E', 'Mengizinkan penggunaan aplikasi eksternal asalkan file segera dihapus setelah grafik selesai diunduh.', 2),

  -- TKP 28 Profesionalisme 1 (1..5, acak)
  ('77770002-0003-4777-8777-000000000136', '77770001-0003-4777-8777-000000000028', 'A', 'Menjalankan paparan sesuai file yang sudah beredar lalu mengirimkan revisi diam-diam setelah rapat selesai.', 2),
  ('77770002-0003-4777-8777-000000000137', '77770001-0003-4777-8777-000000000028', 'B', 'Menghubungi anggota tim yang menyusun tabel untuk segera memperbaikinya dan memintanya menjelaskan sendiri kepada pimpinan.', 3),
  ('77770002-0003-4777-8777-000000000138', '77770001-0003-4777-8777-000000000028', 'C', 'Melewati pembahasan tabel tersebut saat presentasi agar kekeliruan tidak menjadi perhatian pimpinan.', 1),
  ('77770002-0003-4777-8777-000000000139', '77770001-0003-4777-8777-000000000028', 'D', 'Segera memperbaiki rumus, mengirimkan versi revisi beserta catatan ralat sebelum rapat dimulai, dan menyampaikannya secara transparan saat paparan.', 5),
  ('77770002-0003-4777-8777-000000000140', '77770001-0003-4777-8777-000000000028', 'E', 'Memperbaiki slide presentasi yang akan ditayangkan dan menjelaskan koreksinya secara lisan jika ada peserta yang menanyakan angka tersebut.', 4),

  -- TKP 29 Profesionalisme 2 (1..5, acak)
  ('77770002-0003-4777-8777-000000000141', '77770001-0003-4777-8777-000000000029', 'A', 'Menerima penugasan audit dan berusaha menyelesaikan evaluasi triwulan di luar jam kerja sendiri tanpa memberi kabar pimpinan.', 4),
  ('77770002-0003-4777-8777-000000000142', '77770001-0003-4777-8777-000000000029', 'B', 'Menolak tugas pendampingan audit karena berada di luar uraian pekerjaan rutin bulanan.', 1),
  ('77770002-0003-4777-8777-000000000143', '77770001-0003-4777-8777-000000000029', 'C', 'Menyusun jadwal prioritas terukur, mengomunikasikan rencana pembagian waktu kepada pimpinan, dan mengoordinasikan dukungan tim agar kedua tugas tuntas bermutu.', 5),
  ('77770002-0003-4777-8777-000000000144', '77770001-0003-4777-8777-000000000029', 'D', 'Menyelesaikan evaluasi triwulan seadanya yang penting terkumpul tepat waktu agar bisa beralih ke audit.', 2),
  ('77770002-0003-4777-8777-000000000145', '77770001-0003-4777-8777-000000000029', 'E', 'Meminta perpanjangan tenggat dokumen evaluasi triwulan agar bisa fokus mendampingi audit eksternal minggu ini.', 3),

  -- TKP 30 Anti-Radikalisme (1..5, acak)
  ('77770002-0003-4777-8777-000000000146', '77770001-0003-4777-8777-000000000030', 'A', 'Mendiamkan tautan tersebut selama yang bersangkutan tetap menyelesaikan pekerjaan teknisnya dengan baik.', 2),
  ('77770002-0003-4777-8777-000000000147', '77770001-0003-4777-8777-000000000030', 'B', 'Mengingatkan secara sopan di grup agar grup kantor difokuskan pada informasi kedinasan tanpa menyinggung persoalan ideologi.', 4),
  ('77770002-0003-4777-8777-000000000148', '77770001-0003-4777-8777-000000000030', 'C', 'Mengeluarkan rekan dari grup kerja secara sepihak dan menjauhinya dalam urusan kantor.', 1),
  ('77770002-0003-4777-8777-000000000149', '77770001-0003-4777-8777-000000000030', 'D', 'Langsung melaporkan rekan tersebut ke atasan tanpa pernah berbicara langsung atau mencari kejelasan terlebih dahulu.', 3),
  ('77770002-0003-4777-8777-000000000150', '77770001-0003-4777-8777-000000000030', 'E', 'Mengajak rekan berdialog secara pribadi dan santun tentang komitmen ASN pada Pancasila serta etika grup dinas, dan berkoordinasi dengan atasan bila tetap berulang.', 5)
on conflict (id) do nothing;

-- Prioritaskan seluruh 30 soal HOTS baru ini ke dalam Tryout 3 (Level 3: HOTS)
-- dengan tetap menjaga komposisi resmi tepat 110 soal (30 TWK + 35 TIU + 45 TKP)
delete from public.exam_questions
where exam_id = '11111111-1111-4111-8111-111111111116';

with
  twk_int as (select id, 1 as grp from public.questions where category='TWK' and sub_topic='Integritas' order by case when id::text like '7777%' then 0 else 1 end, md5(id::text || 'hots3') limit 5),
  twk_nas as (select id, 2 as grp from public.questions where category='TWK' and sub_topic='Nasionalisme & Bela Negara' order by case when id::text like '7777%' then 0 else 1 end, md5(id::text || 'hots3') limit 6),
  twk_ind as (select id, 3 as grp from public.questions where category='TWK' and sub_topic='Bahasa Indonesia' order by case when id::text like '7777%' then 0 else 1 end, md5(id::text || 'hots3') limit 6),
  twk_kon as (select id, 4 as grp from public.questions where category='TWK' and sub_topic='Empat Konsensus Kebangsaan' order by case when id::text like '7777%' then 0 else 1 end, md5(id::text || 'hots3') limit 13),

  tiu_sil as (select id, 5 as grp from public.questions where category='TIU' and sub_topic='Silogisme' order by case when id::text like '7777%' then 0 else 1 end, md5(id::text || 'hots3') limit 4),
  tiu_ana as (select id, 6 as grp from public.questions where category='TIU' and sub_topic='Penalaran Analitis' order by case when id::text like '7777%' then 0 else 1 end, md5(id::text || 'hots3') limit 3),
  tiu_ind as (select id, 7 as grp from public.questions where category='TIU' and sub_topic='Penalaran Induktif' order by case when id::text like '7777%' then 0 else 1 end, md5(id::text || 'hots3') limit 3),
  tiu_hit as (select id, 8 as grp from public.questions where category='TIU' and sub_topic='Berhitung' order by case when id::text like '7777%' then 0 else 1 end, md5(id::text || 'hots3') limit 4),
  tiu_der as (select id, 9 as grp from public.questions where category='TIU' and sub_topic='Deret Angka' order by case when id::text like '7777%' then 0 else 1 end, md5(id::text || 'hots3') limit 4),
  tiu_kua as (select id, 10 as grp from public.questions where category='TIU' and sub_topic='Perbandingan Kuantitatif' order by case when id::text like '7777%' then 0 else 1 end, md5(id::text || 'hots3') limit 4),
  tiu_cer as (select id, 11 as grp from public.questions where category='TIU' and sub_topic='Soal Cerita' order by case when id::text like '7777%' then 0 else 1 end, md5(id::text || 'hots3') limit 4),
  tiu_ser as (select id, 12 as grp from public.questions where category='TIU' and sub_topic='Figural: Serial' order by md5(id::text || 'hots3') limit 3),
  tiu_anl as (select id, 13 as grp from public.questions where category='TIU' and sub_topic='Figural: Analogi Gambar' order by md5(id::text || 'hots3') limit 3),
  tiu_mat as (select id, 14 as grp from public.questions where category='TIU' and sub_topic='Figural: Penalaran Matriks' order by case when id::text like '7777%' then 0 else 1 end, md5(id::text || 'hots3') limit 3),

  tkp_pel as (select id, 15 as grp from public.questions where category='TKP' and sub_topic='Pelayanan Publik' order by case when id::text like '7777%' then 0 else 1 end, md5(id::text || 'hots3') limit 8),
  tkp_jej as (select id, 16 as grp from public.questions where category='TKP' and sub_topic='Jejaring Kerja' order by case when id::text like '7777%' then 0 else 1 end, md5(id::text || 'hots3') limit 7),
  tkp_sos as (select id, 17 as grp from public.questions where category='TKP' and sub_topic='Sosial Budaya' order by case when id::text like '7777%' then 0 else 1 end, md5(id::text || 'hots3') limit 7),
  tkp_tik as (select id, 18 as grp from public.questions where category='TKP' and sub_topic='Adaptasi TIK' order by case when id::text like '7777%' then 0 else 1 end, md5(id::text || 'hots3') limit 8),
  tkp_pro as (select id, 19 as grp from public.questions where category='TKP' and sub_topic='Profesionalisme' order by case when id::text like '7777%' then 0 else 1 end, md5(id::text || 'hots3') limit 8),
  tkp_rad as (select id, 20 as grp from public.questions where category='TKP' and sub_topic='Anti-Radikalisme' order by case when id::text like '7777%' then 0 else 1 end, md5(id::text || 'hots3') limit 7),

  all_selected as (
    select id, grp from twk_int
    union all select id, grp from twk_nas
    union all select id, grp from twk_ind
    union all select id, grp from twk_kon
    union all select id, grp from tiu_sil
    union all select id, grp from tiu_ana
    union all select id, grp from tiu_ind
    union all select id, grp from tiu_hit
    union all select id, grp from tiu_der
    union all select id, grp from tiu_kua
    union all select id, grp from tiu_cer
    union all select id, grp from tiu_ser
    union all select id, grp from tiu_anl
    union all select id, grp from tiu_mat
    union all select id, grp from tkp_pel
    union all select id, grp from tkp_jej
    union all select id, grp from tkp_sos
    union all select id, grp from tkp_tik
    union all select id, grp from tkp_pro
    union all select id, grp from tkp_rad
  ),
  numbered as (
    select id, row_number() over (order by grp, case when id::text like '7777%' then 0 else 1 end, id) as rn
    from all_selected
  )
insert into public.exam_questions (exam_id, question_id, order_number)
select '11111111-1111-4111-8111-111111111116', id, rn
from numbered
on conflict (exam_id, question_id) do nothing;
