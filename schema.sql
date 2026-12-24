create extension if not exists "uuid-ossp";

-- 1. Tabel Paket Tryout (Exams)
create table public.exams (
  id uuid default uuid_generate_v4() primary key,
  title text not null,
  description text,
  batch_year integer not null default 2026,
  duration_minutes integer not null default 100,
  passing_grade_twk integer not null default 65,
  passing_grade_tiu integer not null default 80,
  passing_grade_tkp integer not null default 166,
  is_published boolean not null default false,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- 2. Tabel Gudang Soal (Questions)
create table public.questions (
  id uuid default uuid_generate_v4() primary key,
  exam_id uuid references public.exams(id) on delete set null,
  batch_year integer not null default 2026,
  category text not null check (category in ('TWK', 'TIU', 'TKP', 'SKB', 'SKT')),
  sub_topic text not null,
  question_text text not null,
  image_url text,
  explanation text not null,
  order_number integer,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- 3. Tabel Pilihan Jawaban (Options A-E)
create table public.options (
  id uuid default uuid_generate_v4() primary key,
  question_id uuid references public.questions(id) on delete cascade not null,
  label char(1) not null check (label in ('A', 'B', 'C', 'D', 'E')),
  option_text text not null,
  image_url text,
  score_weight integer not null check (score_weight >= 0 and score_weight <= 5),
  unique(question_id, label)
);

-- 4. Tabel Materi Belajar (Materials)
create table public.materials (
  id uuid default uuid_generate_v4() primary key,
  category text not null check (category in ('TWK', 'TIU', 'TKP', 'SKB', 'SKT')),
  sub_topic text not null,
  title text not null,
  slug text unique not null,
  content_markdown text not null,
  estimated_read_minutes integer not null default 5,
  is_published boolean not null default true,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- 5. Tabel Riwayat Tryout User (User Attempts)
create table public.user_attempts (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references auth.users(id) on delete cascade not null,
  exam_id uuid references public.exams(id) on delete cascade not null,
  started_at timestamp with time zone default timezone('utc'::text, now()) not null,
  finished_at timestamp with time zone,
  score_twk integer default 0,
  score_tiu integer default 0,
  score_tkp integer default 0,
  status text not null default 'in_progress' check (status in ('in_progress', 'completed')),
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- 6. Tabel Jawaban User (User Answers)
create table public.user_answers (
  id uuid default uuid_generate_v4() primary key,
  attempt_id uuid references public.user_attempts(id) on delete cascade not null,
  question_id uuid references public.questions(id) on delete cascade not null,
  option_id uuid references public.options(id) on delete set null,
  is_flagged boolean not null default false,
  updated_at timestamp with time zone default timezone('utc'::text, now()) not null,
  unique(attempt_id, question_id)
);

-- 7. Tabel Bookmark & Soal Lemah (User Bookmarks)
create table public.user_bookmarks (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references auth.users(id) on delete cascade not null,
  question_id uuid references public.questions(id) on delete cascade not null,
  reason text not null default 'bookmark' check (reason in ('bookmark', 'wrong_answer')),
  created_at timestamp with time zone default timezone('utc'::text, now()) not null,
  unique(user_id, question_id)
);

-- Indexes
create index idx_questions_exam_id on public.questions(exam_id);
create index idx_questions_category on public.questions(category);
create index idx_options_question_id on public.options(question_id);
create index idx_user_attempts_user on public.user_attempts(user_id);
create index idx_user_answers_attempt on public.user_answers(attempt_id);
create index idx_user_bookmarks_user on public.user_bookmarks(user_id);

-- Row Level Security (RLS)
alter table public.exams enable row level security;
alter table public.questions enable row level security;
alter table public.options enable row level security;
alter table public.materials enable row level security;
alter table public.user_attempts enable row level security;
alter table public.user_answers enable row level security;
alter table public.user_bookmarks enable row level security;

create policy "User dapat melihat exam yang dipublish"
  on public.exams for select using (is_published = true);

create policy "User login dapat melihat soal"
  on public.questions for select to authenticated using (true);

create policy "User login dapat melihat opsi"
  on public.options for select to authenticated using (true);

create policy "User login dapat melihat materi"
  on public.materials for select to authenticated using (is_published = true);

create policy "User kelola attempt miliknya sendiri"
  on public.user_attempts for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

create policy "User kelola jawaban miliknya sendiri"
  on public.user_answers for all
  using (
    exists (
      select 1 from public.user_attempts
      where id = user_answers.attempt_id and user_id = auth.uid()
    )
  );

create policy "User kelola bookmark miliknya sendiri"
  on public.user_bookmarks for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

-- Table-level privileges (wajib agar role Supabase bisa melewati cek sebelum RLS)
grant usage on schema public to anon, authenticated;
grant select on public.exams to anon, authenticated;
grant select on public.questions, public.options, public.materials to authenticated;
grant select, insert, update, delete on public.user_attempts, public.user_answers, public.user_bookmarks to authenticated;