-- =====================================================================
-- Migration 001: Tambah kategori SKB & SKT pada materials dan questions
-- Jalankan di Supabase Dashboard -> SQL Editor (aman dijalankan ulang).
-- =====================================================================

alter table public.materials
  drop constraint if exists materials_category_check;

alter table public.materials
  add constraint materials_category_check
  check (category in ('TWK', 'TIU', 'TKP', 'SKB', 'SKT'));

alter table public.questions
  drop constraint if exists questions_category_check;

alter table public.questions
  add constraint questions_category_check
  check (category in ('TWK', 'TIU', 'TKP', 'SKB', 'SKT'));
