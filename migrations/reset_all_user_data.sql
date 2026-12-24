-- =====================================================================
-- RESET DATA AKTIVITAS SEMUA USER (Aman: TIDAK menghapus bank soal/materi)
-- Menghapus riwayat tryout, jawaban CAT, peringkat SKD, bookmark latihan,
-- progres modul (Pre-Test/Materi/Post-Test), dan status online.
-- Bank soal (questions, options), materi (materials), dan paket (exams)
-- TETAP UTUH.
--
-- Jalankan di Supabase Dashboard -> SQL Editor.
-- =====================================================================

begin;

do $$
begin
  -- 1. Jawaban & riwayat tryout CAT (otomatis mengosongkan Peringkat SKD)
  if to_regclass('public.user_answers') is not null then
    truncate table public.user_answers restart identity cascade;
  end if;

  if to_regclass('public.user_attempts') is not null then
    truncate table public.user_attempts restart identity cascade;
  end if;

  -- 2. Bookmark & catatan soal salah dari Latihan
  if to_regclass('public.user_bookmarks') is not null then
    truncate table public.user_bookmarks restart identity cascade;
  end if;

  -- 3. Progres Modul Materi (Pre-Test, Baca Modul, Post-Test)
  if to_regclass('public.user_module_progress') is not null then
    truncate table public.user_module_progress restart identity cascade;
  end if;

  -- 4. Status kehadiran online real-time
  if to_regclass('public.user_presence') is not null then
    truncate table public.user_presence restart identity cascade;
  end if;

  -- 5. OPSIONAL: Hapus komentar (--) di bawah jika ingin reset Target Formasi & Nama Peringkat juga
  -- if to_regclass('public.user_profiles') is not null then
  --   truncate table public.user_profiles restart identity cascade;
  -- end if;
end
$$;

-- 6. OPSIONAL (HATI-HATI): Hapus komentar (--) di bawah HANYA jika ingin menghapus SEMUA akun user terdaftar
-- delete from auth.users;

commit;
