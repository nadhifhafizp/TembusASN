import Link from "next/link";
import { PracticeFilters } from "@/components/practice/practice-filters";
import { PracticeSession } from "@/components/practice/practice-session";
import { Card, CardContent } from "@/components/ui/card";
import { parseCategory } from "@/lib/constants";
import {
  getPracticeFilterOptions,
  getPracticeQuestions,
} from "@/lib/queries/practice";
import { getCurrentUserProfile } from "@/lib/queries/profile";

interface PracticePageProps {
  searchParams: Promise<{
    category?: string;
    subTopic?: string;
    batch?: string;
    limit?: string;
    mode?: string;
  }>;
}

function parseLimit(raw: string | undefined): number {
  const num = Number(raw);
  if (num === 5 || num === 10 || num === 20 || num === 30) return num;
  return 10;
}

function parseBatch(raw: string | undefined): number | undefined {
  const num = Number(raw);
  if (Number.isInteger(num) && num >= 2000 && num <= 2100) return num;
  return undefined;
}

export default async function PracticePage({ searchParams }: PracticePageProps) {
  const params = await searchParams;
  const activeCategory = parseCategory(params.category);
  const activeSubTopic = params.subTopic?.trim() || undefined;
  const activeBatch = parseBatch(params.batch);
  const activeLimit = parseLimit(params.limit);
  const bookmarksOnly = params.mode === "bookmarks";

  const [filterOpts, questionsRes, profile] = await Promise.all([
    getPracticeFilterOptions(activeCategory),
    getPracticeQuestions({
      category: activeCategory,
      subTopic: activeSubTopic,
      batchYear: activeBatch,
      limit: activeLimit,
      bookmarksOnly,
    }),
    getCurrentUserProfile(),
  ]);

  const formationContext = profile?.formation
    ? [
        profile.formation.name,
        profile.targetAgency ? `Instansi: ${profile.targetAgency}` : "",
        profile.targetRole ? `Jabatan: ${profile.targetRole}` : "",
        `Fokus kisi-kisi: ${profile.formation.skbFocus}`,
      ]
        .filter(Boolean)
        .join(" | ")
    : undefined;

  const errorMessage = filterOpts.error ?? questionsRes.error;
  const questionIdsKey = questionsRes.questions.map((q) => q.id).join(",");
  const sessionKey = `${activeCategory ?? "all"}-${activeSubTopic ?? "all"}-${activeBatch ?? "all"}-${activeLimit}-${bookmarksOnly}-${questionIdsKey}`;

  return (
    <div className="space-y-5">
      <div className="space-y-1.5">
        <h1 className="font-display text-2xl sm:text-3xl font-extrabold tracking-tight">
          Latihan
        </h1>
        <p className="text-[15px] text-[var(--text-muted)]">
          Pilih kategori dan topik untuk mulai latihan.
        </p>
      </div>

      <PracticeFilters
        activeCategory={activeCategory}
        activeSubTopic={activeSubTopic}
        activeBatch={activeBatch}
        activeLimit={activeLimit}
        bookmarksOnly={bookmarksOnly}
        subTopics={filterOpts.subTopics}
        batchYears={filterOpts.batchYears}
        bookmarkCount={filterOpts.bookmarkCount}
      />

      {errorMessage ? (
        <div
          role="alert"
          className="rounded-lg border border-red-600/30 bg-red-600/10 p-4 text-sm text-red-700 dark:text-red-400"
        >
          {errorMessage}
        </div>
      ) : null}

      {!errorMessage && questionsRes.questions.length === 0 ? (
        <Card>
          <CardContent className="p-6 text-sm text-[var(--text-muted)] space-y-2">
            <p>
              {bookmarksOnly
                ? "Belum ada soal yang disimpan atau dicatat sebagai soal salah."
                : "Tidak ada soal yang cocok dengan filter ini."}
            </p>
            {bookmarksOnly ? (
              <Link
                href="/practice"
                className="inline-block text-[var(--accent)] hover:underline font-medium"
              >
                Kembali ke semua soal latihan
              </Link>
            ) : null}
          </CardContent>
        </Card>
      ) : null}

      {!errorMessage && questionsRes.questions.length > 0 ? (
        <PracticeSession
          key={sessionKey}
          questions={questionsRes.questions}
          targetLimit={activeLimit}
          activeCategory={activeCategory}
          activeSubTopic={activeSubTopic}
          enableAutoRemix={!bookmarksOnly}
          formationContext={formationContext}
        />
      ) : null}
    </div>
  );
}
