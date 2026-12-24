-- =====================================================================
-- MIGRASI 005: Sistem Perankingan SKD Antar User (Standar Tie-Break BKN)
-- Urutan resmi: Lulus PG -> Total Skor -> TKP -> TIU -> TWK -> Durasi.
-- Aman secara privasi: tanpa mengekspos email penuh atau UUID user lain.
-- Bersifat idempoten.
-- =====================================================================

alter table public.user_profiles
  add column if not exists display_name text;

create or replace function public.get_skd_leaderboard(
  p_exam_id uuid default null,
  p_formation_code text default null,
  p_limit integer default 100
)
returns jsonb
language plpgsql
security definer
set search_path = public, auth
as $$
declare
  v_uid uuid := auth.uid();
  v_limit integer := greatest(1, least(200, coalesce(p_limit, 100)));
  v_entries jsonb;
  v_my_rank jsonb;
  v_total integer := 0;
  v_passed integer := 0;
begin
  with scoped as (
    select
      ua.user_id,
      ua.exam_id,
      e.title as exam_title,
      coalesce(ua.score_twk, 0) as score_twk,
      coalesce(ua.score_tiu, 0) as score_tiu,
      coalesce(ua.score_tkp, 0) as score_tkp,
      (
        coalesce(ua.score_twk, 0) +
        coalesce(ua.score_tiu, 0) +
        coalesce(ua.score_tkp, 0)
      ) as total_score,
      coalesce(up.track_type, 'umum') as track_type,
      up.formation_code,
      case
        when coalesce(up.track_type, 'umum') = 'cumlaude' then
          (
            coalesce(ua.score_twk, 0) +
            coalesce(ua.score_tiu, 0) +
            coalesce(ua.score_tkp, 0) >= 311
            and coalesce(ua.score_tiu, 0) >= 85
          )
        when coalesce(up.track_type, 'umum') = 'disabilitas' then
          (
            coalesce(ua.score_twk, 0) +
            coalesce(ua.score_tiu, 0) +
            coalesce(ua.score_tkp, 0) >= 286
            and coalesce(ua.score_tiu, 0) >= 60
          )
        else
          (
            coalesce(ua.score_twk, 0) >= coalesce(e.passing_grade_twk, 65)
            and coalesce(ua.score_tiu, 0) >= coalesce(e.passing_grade_tiu, 80)
            and coalesce(ua.score_tkp, 0) >= coalesce(e.passing_grade_tkp, 166)
          )
      end as is_passed,
      greatest(
        0,
        extract(epoch from (coalesce(ua.finished_at, ua.started_at) - ua.started_at))::int
      ) as duration_seconds,
      coalesce(ua.finished_at, ua.started_at) as finished_at,
      coalesce(
        nullif(trim(up.display_name), ''),
        nullif(trim(u.raw_user_meta_data->>'full_name'), ''),
        left(split_part(coalesce(u.email, 'peserta'), '@', 1), 4) || '***'
      ) as display_name
    from public.user_attempts ua
    join public.exams e on e.id = ua.exam_id
    join auth.users u on u.id = ua.user_id
    left join public.user_profiles up on up.user_id = ua.user_id
    where ua.status = 'completed'
      and (p_exam_id is null or ua.exam_id = p_exam_id)
      and (p_formation_code is null or up.formation_code = p_formation_code)
  ),
  best_per_user as (
    select distinct on (user_id)
      user_id,
      exam_id,
      exam_title,
      score_twk,
      score_tiu,
      score_tkp,
      total_score,
      track_type,
      formation_code,
      is_passed,
      duration_seconds,
      finished_at,
      display_name
    from scoped
    order by
      user_id,
      is_passed desc,
      total_score desc,
      score_tkp desc,
      score_tiu desc,
      score_twk desc,
      duration_seconds asc,
      finished_at asc
  ),
  ranked as (
    select
      row_number() over (
        order by
          is_passed desc,
          total_score desc,
          score_tkp desc,
          score_tiu desc,
          score_twk desc,
          duration_seconds asc,
          finished_at asc
      )::int as rank_no,
      user_id,
      display_name,
      formation_code,
      track_type,
      exam_title,
      score_twk,
      score_tiu,
      score_tkp,
      total_score,
      is_passed,
      duration_seconds,
      finished_at,
      (v_uid is not null and user_id = v_uid) as is_current_user
    from best_per_user
  )
  select
    count(*)::int,
    count(*) filter (where is_passed)::int,
    coalesce(
      (
        select jsonb_agg(
          jsonb_build_object(
            'rank_no', r.rank_no,
            'display_name', r.display_name,
            'formation_code', r.formation_code,
            'track_type', r.track_type,
            'exam_title', r.exam_title,
            'score_twk', r.score_twk,
            'score_tiu', r.score_tiu,
            'score_tkp', r.score_tkp,
            'total_score', r.total_score,
            'is_passed', r.is_passed,
            'duration_seconds', r.duration_seconds,
            'finished_at', r.finished_at,
            'is_current_user', r.is_current_user
          )
          order by r.rank_no asc
        )
        from (select * from ranked order by rank_no asc limit v_limit) r
      ),
      '[]'::jsonb
    ),
    (
      select jsonb_build_object(
        'rank_no', m.rank_no,
        'display_name', m.display_name,
        'formation_code', m.formation_code,
        'track_type', m.track_type,
        'exam_title', m.exam_title,
        'score_twk', m.score_twk,
        'score_tiu', m.score_tiu,
        'score_tkp', m.score_tkp,
        'total_score', m.total_score,
        'is_passed', m.is_passed,
        'duration_seconds', m.duration_seconds,
        'finished_at', m.finished_at,
        'is_current_user', true
      )
      from ranked m
      where m.is_current_user = true
      limit 1
    )
  into v_total, v_passed, v_entries, v_my_rank
  from ranked;

  return jsonb_build_object(
    'entries', coalesce(v_entries, '[]'::jsonb),
    'my_rank', v_my_rank,
    'total_participants', coalesce(v_total, 0),
    'passed_count', coalesce(v_passed, 0)
  );
end;
$$;

revoke all on function public.get_skd_leaderboard(uuid, text, integer) from public;
grant execute on function public.get_skd_leaderboard(uuid, text, integer) to authenticated;
