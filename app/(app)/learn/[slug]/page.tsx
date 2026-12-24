import Link from "next/link";
import { notFound } from "next/navigation";
import { ArrowLeft, ArrowRight, Clock } from "lucide-react";
import { MarkdownContent } from "@/components/learn/markdown-content";
import { ModuleStageFlow } from "@/components/learn/module-stage-flow";
import { Badge } from "@/components/ui/badge";
import { CATEGORY_META } from "@/lib/constants";
import { getMaterialBySlug } from "@/lib/queries/materials";
import {
  getModuleProgress,
  getModuleQuizQuestions,
} from "@/lib/queries/progress";

interface LearnDetailPageProps {
  params: Promise<{ slug: string }>;
}

export default async function LearnDetailPage({
  params,
}: LearnDetailPageProps) {
  const { slug } = await params;
  const { data: material, error } = await getMaterialBySlug(slug);

  if (error) {
    return (
      <div className="space-y-4">
        <Link
          href="/learn"
          className="inline-flex items-center gap-1.5 text-sm text-[var(--text-muted)] hover:text-[var(--text)]"
        >
          <ArrowLeft className="h-4 w-4" />
          Kembali ke Materi
        </Link>
        <div
          role="alert"
          className="rounded-xl border border-red-600/30 bg-red-600/10 p-4 text-sm text-red-700 dark:text-red-400"
        >
          {error}
        </div>
      </div>
    );
  }

  if (!material) {
    notFound();
  }

  const [progress, quizPool] = await Promise.all([
    getModuleProgress(material.id),
    getModuleQuizQuestions(material.id, material.category, material.sub_topic, 10),
  ]);

  const pretestQuestions = quizPool.slice(0, 5);
  const posttestQuestions =
    quizPool.length > 5 ? quizPool.slice(5, 10) : quizPool.slice(0, 5);

  const meta = CATEGORY_META[material.category];
  const topicPracticeHref = `/practice?category=${material.category}&subTopic=${encodeURIComponent(material.sub_topic)}`;

  return (
    <div className="max-w-4xl mx-auto space-y-6">
      <div className="flex flex-wrap items-center justify-between gap-2">
        <Link
          href={`/learn?category=${material.category}`}
          className="inline-flex items-center gap-1.5 text-sm font-medium text-[var(--text-muted)] hover:text-[var(--text)]"
        >
          <ArrowLeft className="h-4 w-4" />
          Kembali ke Materi {meta.name}
        </Link>
        <span className="inline-flex items-center gap-1.5 text-xs font-medium text-[var(--text-muted)] tabular-nums">
          <Clock className="h-3.5 w-3.5" />
          Estimasi baca {material.estimated_read_minutes} menit
        </span>
      </div>

      <ModuleStageFlow
        key={material.id}
        materialId={material.id}
        initialProgress={progress}
        pretestQuestions={pretestQuestions}
        posttestQuestions={posttestQuestions}
      >
        <article className="space-y-6 rounded-2xl border border-[var(--border)] bg-[var(--bg)] p-6 sm:p-8">
          <header className="space-y-3 border-b border-[var(--border)] pb-6">
            <div className="flex flex-wrap items-center gap-2">
              <Badge variant="accent">{meta.name}</Badge>
              <Badge variant="neutral">{material.sub_topic}</Badge>
            </div>
            <h1 className="text-2xl sm:text-3xl font-semibold tracking-tight leading-snug">
              {material.title}
            </h1>
            <p className="text-sm text-[var(--text-muted)]">{meta.fullName}</p>
          </header>

          <MarkdownContent content={material.content_markdown} />

          <footer className="pt-6 border-t border-[var(--border)] flex flex-wrap items-center justify-between gap-3">
            <Link
              href="/learn"
              className="text-sm font-medium text-[var(--text-muted)] hover:text-[var(--text)]"
            >
              Lihat semua materi
            </Link>
            <Link
              href={topicPracticeHref}
              className="inline-flex h-9 items-center gap-2 rounded-lg bg-[var(--accent)] px-4 text-sm font-medium text-[var(--accent-fg)] hover:bg-blue-700 transition-colors"
            >
              Latih Soal {meta.name}
              <ArrowRight className="h-4 w-4" />
            </Link>
          </footer>
        </article>
      </ModuleStageFlow>
    </div>
  );
}
