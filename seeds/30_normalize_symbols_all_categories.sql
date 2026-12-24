-- =====================================================================
-- SEED 30: Standarisasi Simbol Matematika, Panah & Satuan di Seluruh Bank Soal
-- Berlaku untuk SEMUA kategori: TWK, TIU, TKP, SKB, SKT, dan Materi.
-- Mengganti notasi ASCII kasar (^2, ->, =>, >=, <=, 3x3, cm2, "3 x 24")
-- menjadi tipografi standar ujian CAT CPNS (², →, ⇒, ≥, ≤, 3×3, cm², 3 × 24).
-- Bersifat idempoten.
-- =====================================================================

-- 1. Standarisasi teks soal & pembahasan (semua kategori)
update public.questions
set
  question_text = regexp_replace(
    regexp_replace(
      replace(
        replace(
          replace(
            replace(
              replace(
                replace(
                  replace(
                    replace(
                      replace(
                        replace(question_text, '^2', '²'),
                        '^3', '³'
                      ),
                      '^4', '⁴'
                    ),
                    '^5', '⁵'
                  ),
                  '^6', '⁶'
                ),
                '->', '→'
              ),
              '=>', '⇒'
            ),
            '>=', '≥'
          ),
          '<=', '≤'
        ),
        '3x3', '3×3'
      ),
      '(\d)\s+x\s+(\d)', '\1 × \2', 'g'
    ),
    '\bcm2\b', 'cm²', 'g'
  ),
  explanation = regexp_replace(
    regexp_replace(
      replace(
        replace(
          replace(
            replace(
              replace(
                replace(
                  replace(
                    replace(
                      replace(
                        replace(explanation, '^2', '²'),
                        '^3', '³'
                      ),
                      '^4', '⁴'
                    ),
                    '^5', '⁵'
                  ),
                  '^6', '⁶'
                ),
                '->', '→'
              ),
              '=>', '⇒'
            ),
            '>=', '≥'
          ),
          '<=', '≤'
        ),
        '3x3', '3×3'
      ),
      '(\d)\s+x\s+(\d)', '\1 × \2', 'g'
    ),
    '\bcm2\b', 'cm²', 'g'
  );

-- 2. Standarisasi pilihan jawaban (semua kategori)
update public.options
set option_text = regexp_replace(
  regexp_replace(
    replace(
      replace(
        replace(
          replace(
            replace(
              replace(
                replace(option_text, '^2', '²'),
                '^3', '³'
              ),
              '->', '→'
            ),
            '>=', '≥'
          ),
          '<=', '≤'
        ),
        '3x3', '3×3'
      ),
      'cm2', 'cm²'
    ),
    '(\d)\s+x\s+(\d)', '\1 × \2', 'g'
  ),
  '\bm3\b', 'm³', 'g'
);

-- 3. Standarisasi simbol panah & kali pada materi belajar (semua kategori)
update public.materials
set content_markdown = replace(
  replace(content_markdown, ' -> ', ' → '),
  '3x3', '3×3'
);
