-- =====================================================================
-- 2 PAKET SIMULASI PENUH CAT BKN 110 SOAL BARU (Total 3 Paket 110 Soal!)
-- Wajib jalankan migrations/002_learning_stages_and_exam_packs.sql DULU,
-- dan pastikan seeds/17-23 sudah dijalankan agar bank soal >= 110 soal.
-- Masing-masing paket otomatis berisi tepat: 30 TWK + 35 TIU + 45 TKP.
-- Bersifat idempoten (on conflict do nothing).
-- =====================================================================

-- 1. Buat 2 Paket Penuh 110 Soal baru (Batch 2025 & Batch 2023-2024)
insert into public.exams (
  id, title, description, batch_year, duration_minutes,
  passing_grade_twk, passing_grade_tiu, passing_grade_tkp, is_published
)
values
  (
    '11111111-1111-4111-8111-111111111118',
    'Simulasi Penuh CAT BKN 110 Soal: Paket B (Modifikasi 2025)',
    'Simulasi resmi 110 soal (30 TWK, 35 TIU, 45 TKP) dalam 100 menit dengan prioritas soal modifikasi dan penalaran batch 2025.',
    2025, 100, 65, 80, 166, true
  ),
  (
    '11111111-1111-4111-8111-111111111119',
    'Simulasi Penuh CAT BKN 110 Soal: Paket C (Arsip 2023-2024)',
    'Simulasi resmi 110 soal (30 TWK, 35 TIU, 45 TKP) dalam 100 menit dengan prioritas arsip pola soal SKD tahun 2023 dan 2024.',
    2024, 100, 65, 80, 166, true
  )
on conflict (id) do nothing;

-- 2. Susun tepat 110 soal untuk Paket B (prioritas batch 2025 & 2026 non-Paket 6)
with twk_b as (
  select id, row_number() over (
    order by
      case when batch_year = 2025 then 0 when exam_id is distinct from '11111111-1111-4111-8111-111111111116' then 1 else 2 end,
      id
  ) as rn
  from public.questions
  where category = 'TWK'
  limit 30
),
tiu_b as (
  select id, 30 + row_number() over (
    order by
      case when batch_year = 2025 then 0 when exam_id is distinct from '11111111-1111-4111-8111-111111111116' then 1 else 2 end,
      id
  ) as rn
  from public.questions
  where category = 'TIU'
  limit 35
),
tkp_b as (
  select id, 65 + row_number() over (
    order by
      case when batch_year = 2025 then 0 when exam_id is distinct from '11111111-1111-4111-8111-111111111116' then 1 else 2 end,
      id
  ) as rn
  from public.questions
  where category = 'TKP'
  limit 45
),
combined_b as (
  select id, rn from twk_b
  union all select id, rn from tiu_b
  union all select id, rn from tkp_b
)
insert into public.exam_questions (exam_id, question_id, order_number)
select '11111111-1111-4111-8111-111111111118', id, rn
from combined_b
on conflict (exam_id, question_id) do nothing;

-- 3. Susun tepat 110 soal untuk Paket C (prioritas arsip batch 2023 & 2024)
with twk_c as (
  select id, row_number() over (
    order by
      case when batch_year = 2023 then 0 when batch_year = 2024 then 1 else 2 end,
      id desc
  ) as rn
  from public.questions
  where category = 'TWK'
  limit 30
),
tiu_c as (
  select id, 30 + row_number() over (
    order by
      case when batch_year = 2023 then 0 when batch_year = 2024 then 1 else 2 end,
      id desc
  ) as rn
  from public.questions
  where category = 'TIU'
  limit 35
),
tkp_c as (
  select id, 65 + row_number() over (
    order by
      case when batch_year = 2023 then 0 when batch_year = 2024 then 1 else 2 end,
      id desc
  ) as rn
  from public.questions
  where category = 'TKP'
  limit 45
),
combined_c as (
  select id, rn from twk_c
  union all select id, rn from tiu_c
  union all select id, rn from tkp_c
)
insert into public.exam_questions (exam_id, question_id, order_number)
select '11111111-1111-4111-8111-111111111119', id, rn
from combined_c
on conflict (exam_id, question_id) do nothing;
