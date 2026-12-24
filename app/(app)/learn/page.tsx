import { LearnBrowser } from "@/components/learn/learn-browser";
import { Card, CardContent } from "@/components/ui/card";
import { parseCategory } from "@/lib/constants";
import { getPublishedMaterials } from "@/lib/queries/materials";
import { getCurrentUserProfile } from "@/lib/queries/profile";
import { getUserModuleProgressMap } from "@/lib/queries/progress";

interface LearnPageProps {
  searchParams: Promise<{ category?: string }>;
}

export default async function LearnPage({ searchParams }: LearnPageProps) {
  const params = await searchParams;
  const initialCategory = parseCategory(params.category);
  const [{ data: materials, error }, progressMap, profile] = await Promise.all([
    getPublishedMaterials(),
    getUserModuleProgressMap(),
    getCurrentUserProfile(),
  ]);

  return (
    <div className="space-y-6">
      {error ? (
        <div
          role="alert"
          className="rounded-lg border border-red-600/30 bg-red-600/10 p-4 text-sm text-red-700 dark:text-red-400"
        >
          {error}
        </div>
      ) : null}

      {!error && materials.length === 0 ? (
        <Card>
          <CardContent className="p-6 text-sm text-[var(--text-muted)]">
            Belum ada materi yang tersedia saat ini.
          </CardContent>
        </Card>
      ) : null}

      {!error && materials.length > 0 ? (
        <LearnBrowser
          materials={materials}
          progressMap={progressMap}
          initialCategory={initialCategory}
          formationCode={profile?.formationCode ?? null}
        />
      ) : null}
    </div>
  );
}
