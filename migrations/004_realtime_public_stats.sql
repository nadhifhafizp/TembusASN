-- =====================================================================
-- MIGRASI 004: Statistik Real-Time Publik & Presence User Aktif
-- Mengembalikan jumlah real user terdaftar, user aktif sekarang,
-- sesi tryout, dan bank soal/materi tanpa mengekspos data pribadi (PII).
-- Bersifat idempoten.
-- =====================================================================

create table if not exists public.user_presence (
  user_id uuid primary key references auth.users(id) on delete cascade,
  last_seen_at timestamptz not null default now()
);

create index if not exists idx_user_presence_last_seen
  on public.user_presence (last_seen_at desc);

alter table public.user_presence enable row level security;

drop policy if exists "user_presence_select_own" on public.user_presence;
create policy "user_presence_select_own"
  on public.user_presence for select
  using (auth.uid() = user_id);

drop policy if exists "user_presence_insert_own" on public.user_presence;
create policy "user_presence_insert_own"
  on public.user_presence for insert
  with check (auth.uid() = user_id);

drop policy if exists "user_presence_update_own" on public.user_presence;
create policy "user_presence_update_own"
  on public.user_presence for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

grant select, insert, update on public.user_presence to authenticated;

-- Fungsi RPC agregat publik (hanya mengembalikan angka, tanpa PII)
create or replace function public.get_public_platform_stats()
returns jsonb
language plpgsql
security definer
set search_path = public, auth
as $$
declare
  v_registered integer;
  v_online_now integer;
  v_active_24h integer;
  v_active_exams integer;
  v_total_attempts integer;
  v_total_questions integer;
  v_total_materials integer;
begin
  select count(*)::int into v_registered
  from auth.users;

  select count(distinct uid)::int into v_online_now
  from (
    select user_id as uid
    from public.user_presence
    where last_seen_at >= now() - interval '5 minutes'
    union
    select user_id as uid
    from public.user_attempts
    where status = 'in_progress'
      and started_at >= now() - interval '120 minutes'
  ) t;

  select count(distinct uid)::int into v_active_24h
  from (
    select id as uid
    from auth.users
    where last_sign_in_at >= now() - interval '24 hours'
    union
    select user_id as uid
    from public.user_presence
    where last_seen_at >= now() - interval '24 hours'
  ) t;

  select count(*)::int into v_active_exams
  from public.user_attempts
  where status = 'in_progress'
    and started_at >= now() - interval '120 minutes';

  select count(*)::int into v_total_attempts
  from public.user_attempts;

  select count(*)::int into v_total_questions
  from public.questions;

  select count(*)::int into v_total_materials
  from public.materials
  where is_published = true;

  return jsonb_build_object(
    'registered_users', coalesce(v_registered, 0),
    'online_now', coalesce(v_online_now, 0),
    'active_today', coalesce(v_active_24h, 0),
    'active_exams', coalesce(v_active_exams, 0),
    'total_attempts', coalesce(v_total_attempts, 0),
    'total_questions', coalesce(v_total_questions, 0),
    'total_materials', coalesce(v_total_materials, 0),
    'updated_at', now()
  );
end;
$$;

revoke all on function public.get_public_platform_stats() from public;
grant execute on function public.get_public_platform_stats() to anon, authenticated;
