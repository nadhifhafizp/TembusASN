-- =====================================================================
-- Migration 002:
--   1. Tabel `user_module_progress` untuk alur bertahap per modul
--      (Pre-Test -> Baca Modul -> Post-Test -> Lanjut Tryout).
--   2. Tabel `exam_questions` agar bisa menyusun banyak paket Tryout
--      penuh 110 soal dari bank soal tanpa duplikasi data soal.
-- Jalankan di Supabase Dashboard -> SQL Editor (idempoten).
-- =====================================================================

create table if not exists public.user_module_progress (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references auth.users(id) on delete cascade not null,
  material_id uuid references public.materials(id) on delete cascade not null,
  pretest_score integer,
  pretest_max integer,
  pretest_completed_at timestamp with time zone,
  material_read_at timestamp with time zone,
  posttest_score integer,
  posttest_max integer,
  posttest_completed_at timestamp with time zone,
  updated_at timestamp with time zone default timezone('utc'::text, now()) not null,
  unique(user_id, material_id)
);

create table if not exists public.exam_questions (
  exam_id uuid references public.exams(id) on delete cascade not null,
  question_id uuid references public.questions(id) on delete cascade not null,
  order_number integer not null,
  primary key (exam_id, question_id)
);

create index if not exists idx_user_module_progress_user
  on public.user_module_progress(user_id);

create index if not exists idx_exam_questions_exam
  on public.exam_questions(exam_id, order_number);

alter table public.user_module_progress enable row level security;
alter table public.exam_questions enable row level security;

drop policy if exists "User kelola progres modul miliknya sendiri" on public.user_module_progress;
create policy "User kelola progres modul miliknya sendiri"
  on public.user_module_progress for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "User login dapat melihat pemetaan soal tryout" on public.exam_questions;
create policy "User login dapat melihat pemetaan soal tryout"
  on public.exam_questions for select to authenticated using (true);

grant select, insert, update, delete on public.user_module_progress to authenticated;
grant select on public.exam_questions to authenticated;
