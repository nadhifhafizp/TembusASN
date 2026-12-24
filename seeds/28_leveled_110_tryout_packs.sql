-- =====================================================================
-- SEED 28: Restrukturisasi Tryout CAT = SEMUA 110 Soal Bertahap Level
-- - Paket mini 30 soal lama (Paket 1, 2, 3, 4, 5, 7) di-unpublish dari
--   halaman Tryout (/exam), tetapi SELURUH soalnya tetap aktif di
--   Latihan Bebas (/practice) & Pre-Test/Post-Test (/learn).
-- - Seluruh paket di Tryout CAT kini tepat 110 soal (30 TWK, 35 TIU,
--   45 TKP) dalam 100 menit, tersusun bertahap per level:
--   [Kisi-Kisi 674/2026]
--     1) Tryout 1 (Level 1: Pemahaman Dasar)     -> ...1120
--     2) Tryout 2 (Level 2: Menengah & Penalaran)-> ...1121
--     3) Tryout 3 (Level 3: HOTS & Prediksi 2026)-> ...1116
--   [Arsip 2023-2025]
--     4) Tryout Arsip 1 (Level 1: Pola 2023-2024)-> ...1119
--     5) Tryout Arsip 2 (Level 2: Modif 2025)    -> ...1118
-- Wajib jalankan migrations/002_learning_stages_and_exam_packs.sql dulu.
-- Bersifat idempoten.
-- =====================================================================

-- 1. Unpublish paket mini (<= 30 soal) dari halaman Tryout CAT.
--    Soal-soalnya tetap tersimpan di public.questions untuk Latihan Bebas (/practice).
update public.exams
set is_published = false
where id in (
  '11111111-1111-4111-8111-111111111111',
  '11111111-1111-4111-8111-111111111112',
  '11111111-1111-4111-8111-111111111113',
  '11111111-1111-4111-8111-111111111114',
  '11111111-1111-4111-8111-111111111115',
  '11111111-1111-4111-8111-111111111117'
);

-- 2. Perbarui judul & deskripsi 3 paket 110 soal yang sudah ada agar seragam & bertahap level
update public.exams
set
  title = 'Tryout 3 (Level 3: HOTS & Prediksi 2026)',
  description = 'Simulasi penuh 110 soal (30 TWK, 35 TIU, 45 TKP) tingkat HOTS sesuai KepmenPANRB No. 674 Tahun 2026: Penalaran Induktif, Kecukupan Data, dan Penalaran Matriks.',
  batch_year = 2026,
  duration_minutes = 100,
  passing_grade_twk = 65,
  passing_grade_tiu = 80,
  passing_grade_tkp = 166,
  is_published = true
where id = '11111111-1111-4111-8111-111111111116';

update public.exams
set
  title = 'Tryout Arsip 1 (Level 1: Pola Batch 2023-2024)',
  description = 'Simulasi penuh 110 soal (30 TWK, 35 TIU, 45 TKP) dalam 100 menit berfokus pada arsip pola soal tahun 2023 dan 2024 untuk melatih ketahanan.',
  batch_year = 2024,
  duration_minutes = 100,
  passing_grade_twk = 65,
  passing_grade_tiu = 80,
  passing_grade_tkp = 166,
  is_published = true
where id = '11111111-1111-4111-8111-111111111119';

update public.exams
set
  title = 'Tryout Arsip 2 (Level 2: Modifikasi Batch 2025)',
  description = 'Simulasi penuh 110 soal (30 TWK, 35 TIU, 45 TKP) dalam 100 menit dengan soal modifikasi dan penalaran batch 2025.',
  batch_year = 2025,
  duration_minutes = 100,
  passing_grade_twk = 65,
  passing_grade_tiu = 80,
  passing_grade_tkp = 166,
  is_published = true
where id = '11111111-1111-4111-8111-111111111118';

-- 3. Tambahkan Tryout 1 (Level 1: Dasar) & Tryout 2 (Level 2: Menengah) untuk Kisi-Kisi 2026
insert into public.exams (
  id, title, description, batch_year, duration_minutes,
  passing_grade_twk, passing_grade_tiu, passing_grade_tkp, is_published
)
values
  (
    '11111111-1111-4111-8111-111111111120',
    'Tryout 1 (Level 1: Pemahaman Dasar)',
    'Simulasi penuh 110 soal (30 TWK, 35 TIU, 45 TKP) untuk membangun fondasi konsep Empat Konsensus Kebangsaan, berhitung cepat, dan ritme 100 menit.',
    2026, 100, 65, 80, 166, true
  ),
  (
    '11111111-1111-4111-8111-111111111121',
    'Tryout 2 (Level 2: Menengah & Penalaran)',
    'Simulasi penuh 110 soal (30 TWK, 35 TIU, 45 TKP) tingkat menengah dengan porsi lebih tinggi pada Penalaran Induktif, Silogisme, Perbandingan Kuantitatif, dan Adaptasi TIK.',
    2026, 100, 65, 80, 166, true
  )
on conflict (id) do update set
  title = excluded.title,
  description = excluded.description,
  batch_year = excluded.batch_year,
  duration_minutes = excluded.duration_minutes,
  is_published = true;

-- 4. Petakan tepat 110 soal untuk Tryout 1 (Level 1: Pemahaman Dasar)
with twk_l1 as (
  select id, row_number() over (
    order by
      case
        when sub_topic in ('Empat Konsensus Kebangsaan', 'UUD 1945', 'Nasionalisme & Bela Negara', 'Bahasa Indonesia') then 0
        else 1
      end,
      batch_year asc,
      id asc
  ) as rn
  from public.questions
  where category = 'TWK'
  limit 30
),
tiu_l1 as (
  select id, 30 + row_number() over (
    order by
      case
        when sub_topic in ('Numerik & Berhitung', 'Aritmetika Sosial', 'Silogisme & Logika') then 0
        else 1
      end,
      batch_year asc,
      id asc
  ) as rn
  from public.questions
  where category = 'TIU'
  limit 35
),
tkp_l1 as (
  select id, 65 + row_number() over (
    order by
      case
        when sub_topic in ('Pelayanan Publik', 'Profesionalisme', 'Jejaring Kerja') then 0
        else 1
      end,
      batch_year asc,
      id asc
  ) as rn
  from public.questions
  where category = 'TKP'
  limit 45
),
combined_l1 as (
  select id, rn from twk_l1
  union all select id, rn from tiu_l1
  union all select id, rn from tkp_l1
)
insert into public.exam_questions (exam_id, question_id, order_number)
select '11111111-1111-4111-8111-111111111120', id, rn
from combined_l1
on conflict (exam_id, question_id) do nothing;

-- 5. Petakan tepat 110 soal untuk Tryout 2 (Level 2: Menengah & Penalaran)
with twk_l2 as (
  select id, row_number() over (
    order by
      case
        when batch_year = 2026 and exam_id is distinct from '11111111-1111-4111-8111-111111111116' then 0
        when batch_year = 2025 then 1
        else 2
      end,
      id desc
  ) as rn
  from public.questions
  where category = 'TWK'
  limit 30
),
tiu_l2 as (
  select id, 30 + row_number() over (
    order by
      case
        when sub_topic in ('Penalaran Induktif', 'Perbandingan Kuantitatif', 'Penalaran Matriks', 'Penalaran Analitis') then 0
        when batch_year = 2026 and exam_id is distinct from '11111111-1111-4111-8111-111111111116' then 1
        else 2
      end,
      id desc
  ) as rn
  from public.questions
  where category = 'TIU'
  limit 35
),
tkp_l2 as (
  select id, 65 + row_number() over (
    order by
      case
        when sub_topic in ('Adaptasi TIK', 'Anti Radikalisme', 'Sosial Budaya') then 0
        when batch_year = 2026 and exam_id is distinct from '11111111-1111-4111-8111-111111111116' then 1
        else 2
      end,
      id desc
  ) as rn
  from public.questions
  where category = 'TKP'
  limit 45
),
combined_l2 as (
  select id, rn from twk_l2
  union all select id, rn from tiu_l2
  union all select id, rn from tkp_l2
)
insert into public.exam_questions (exam_id, question_id, order_number)
select '11111111-1111-4111-8111-111111111121', id, rn
from combined_l2
on conflict (exam_id, question_id) do nothing;
