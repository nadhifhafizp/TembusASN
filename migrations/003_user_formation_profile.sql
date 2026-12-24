-- =====================================================================
-- MIGRASI 003: Profil Target Formasi CPNS / PPPK per User
-- Menyimpan jalur kebutuhan (Umum, Cumlaude, Disabilitas/Papua, PPPK)
-- dan bidang formasi target (13 bidang resmi CPNS 154.052 formasi)
-- agar Passing Grade SKD & latihan/materi SKB disesuaikan per user.
-- Bersifat idempoten.
-- =====================================================================

create table if not exists public.user_profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  track_type text not null default 'umum'
    check (track_type in ('umum', 'cumlaude', 'disabilitas', 'pppk')),
  formation_code text not null,
  target_agency text,
  target_role text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.user_profiles enable row level security;

drop policy if exists "user_profiles_select_own" on public.user_profiles;
create policy "user_profiles_select_own"
  on public.user_profiles for select
  using (auth.uid() = user_id);

drop policy if exists "user_profiles_insert_own" on public.user_profiles;
create policy "user_profiles_insert_own"
  on public.user_profiles for insert
  with check (auth.uid() = user_id);

drop policy if exists "user_profiles_update_own" on public.user_profiles;
create policy "user_profiles_update_own"
  on public.user_profiles for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

grant usage on schema public to authenticated;
grant select, insert, update on public.user_profiles to authenticated;
