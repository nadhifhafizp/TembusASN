"use client";

import * as React from "react";
import { CheckCircle2, Clock, RotateCcw, XCircle } from "lucide-react";
import {
  FormattedInlineText,
  QuestionContent,
} from "@/components/shared/question-content";
import { cn } from "@/lib/utils";

interface DemoOption {
  label: "A" | "B" | "C" | "D";
  text: string;
  weight: number;
}

interface DemoQuestion {
  id: string;
  tab: string;
  tag: string;
  prompt: string;
  options: DemoOption[];
  explanation: string;
}

const DEMO_QUESTIONS: DemoQuestion[] = [
  {
    id: "tiu",
    tab: "TIU Matriks",
    tag: "Raven 3×3 XOR",
    prompt:
      "Perhatikan matriks Raven 3×3 berikut:\nBaris 1: [{grid:101010100}] [{grid:100011001}] [{grid:001001101}]\nBaris 2: [{grid:010110011}] [{grid:110010101}] [{grid:100100110}]\nBaris 3: [{grid:110001101}] [{grid:011101001}] [?]",
    options: [
      { label: "A", text: "{grid:111101101}", weight: 0 },
      { label: "B", text: "{grid:101100101}", weight: 0 },
      { label: "C", text: "{grid:101100100}", weight: 5 },
      { label: "D", text: "{grid:010001001}", weight: 0 },
    ],
    explanation:
      "Aturan XOR per baris: piksel yang muncul di kolom 1 dan 2 sekaligus saling menghilangkan, sisanya bertahan di kolom 3.",
  },
  {
    id: "twk",
    tab: "TWK HOTS",
    tag: "Integritas",
    prompt:
      "Asosiasi industri yang izin lingkungannya sedang kamu evaluasi mengundangmu menjadi narasumber seminar nasional dengan menanggung tiket bisnis, hotel, dan honorarium. Sikap paling berintegritas adalah...",
    options: [
      {
        label: "A",
        text: "Hadir dan melaporkan honorarium saja setelah keputusan izin terbit.",
        weight: 0,
      },
      {
        label: "B",
        text: "Menolak seluruh fasilitas pemohon; hadir hanya atas surat tugas dengan biaya dinas instansi sendiri.",
        weight: 5,
      },
      {
        label: "C",
        text: "Menerima fasilitas selama tetap objektif menilai dokumen izin.",
        weight: 0,
      },
      {
        label: "D",
        text: "Meminta panitia menyalurkan honorarium ke kas sosial unit kerja.",
        weight: 0,
      },
    ],
    explanation:
      "Menerima fasilitas dari pihak yang berkas izinnya sedang dievaluasi menimbulkan benturan kepentingan langsung.",
  },
  {
    id: "tkp",
    tab: "TKP 2026",
    tag: "Adaptasi TIK",
    prompt:
      "Kamu menemukan celah di portal layanan publik yang memungkinkan NIK pemohon lain terbuka lewat perubahan angka URL, padahal besok portal akan diluncurkan resmi. Tindakan paling tepat adalah...",
    options: [
      {
        label: "A",
        text: "Membiarkan peluncuran berjalan lalu menjadwalkan perbaikan bulan depan.",
        weight: 2,
      },
      {
        label: "B",
        text: "Melapor ke tim TI dan menyarankan pemantauan manual saat peluncuran.",
        weight: 4,
      },
      {
        label: "C",
        text: "Mendokumentasikan bukti celah, melapor segera ke tim TI dan pimpinan, serta menunda fitur bermasalah hingga ditambal.",
        weight: 5,
      },
      {
        label: "D",
        text: "Mengunggah temuan di forum terbuka agar pengembang cepat merespons.",
        weight: 1,
      },
    ],
    explanation:
      "Pelindungan data pribadi warga bersifat wajib dan tidak boleh dikorbankan demi jadwal seremoni.",
  },
];

export function InteractiveCatPreview() {
  const [tabIdx, setTabIdx] = React.useState(0);
  const [picked, setPicked] = React.useState<Record<string, string>>({});

  const q = DEMO_QUESTIONS[tabIdx];
  const chosenLabel = picked[q.id];
  const chosenOpt = q.options.find((o) => o.label === chosenLabel);
  const isCorrect = chosenOpt ? chosenOpt.weight === 5 : false;

  return (
    <div
      id="coba-soal"
      className="rounded-3xl border border-[var(--border)] bg-[var(--bg)] overflow-hidden shadow-[0_18px_42px_-24px_rgba(15,41,66,0.28)]"
    >
      {/* CAT Top Strip */}
      <div className="px-5 py-3.5 border-b border-[var(--border)] bg-[var(--surface)] flex flex-wrap items-center justify-between gap-2">
        <div className="flex items-center gap-1.5">
          {DEMO_QUESTIONS.map((item, idx) => (
            <button
              key={item.id}
              type="button"
              onClick={() => setTabIdx(idx)}
              className={cn(
                "h-8 rounded-full px-3.5 text-xs font-bold transition-colors",
                tabIdx === idx
                  ? "bg-[var(--accent)] text-[var(--accent-fg)]"
                  : "text-[var(--text-muted)] hover:text-[var(--text)] hover:bg-[var(--bg)]"
              )}
            >
              {item.tab}
            </button>
          ))}
        </div>
        <div className="inline-flex items-center gap-1.5 text-xs font-semibold text-[var(--text-muted)] tabular-nums">
          <Clock className="h-3.5 w-3.5 text-[var(--accent)]" />
          <span>Coba Langsung</span>
        </div>
      </div>

      {/* Question Body */}
      <div className="p-5 sm:p-6 space-y-4">
        <div className="flex items-center justify-between text-xs">
          <span className="font-medium text-[var(--accent)]">{q.tag}</span>
          {chosenLabel ? (
            <button
              type="button"
              onClick={() =>
                setPicked((prev) => {
                  const next = { ...prev };
                  delete next[q.id];
                  return next;
                })
              }
              className="inline-flex items-center gap-1 text-[var(--text-muted)] hover:text-[var(--text)]"
            >
              <RotateCcw className="h-3 w-3" />
              Ulangi
            </button>
          ) : null}
        </div>

        <QuestionContent
          text={q.prompt}
          className="text-[15px] text-[var(--text)] leading-relaxed"
        />

        <div
          className={cn(
            "grid gap-2.5",
            q.id === "tiu" ? "grid-cols-2" : "grid-cols-1"
          )}
        >
          {q.options.map((opt) => {
            const isSelected = chosenLabel === opt.label;
            const revealCorrect = Boolean(chosenLabel) && opt.weight === 5;
            const revealWrong = isSelected && opt.weight < 5;

            return (
              <button
                key={opt.label}
                type="button"
                onClick={() =>
                  setPicked((prev) => ({ ...prev, [q.id]: opt.label }))
                }
                className={cn(
                  "rounded-xl border px-3.5 py-3 text-left text-sm transition-all flex items-center gap-3 min-h-[48px]",
                  revealCorrect
                    ? "border-[var(--answered)] bg-green-600/10 text-[var(--text)]"
                    : revealWrong
                      ? "border-red-500 bg-red-600/10 text-[var(--text)]"
                      : isSelected
                        ? "border-[var(--accent)] bg-[var(--surface)]"
                        : "border-[var(--border)] bg-[var(--bg)] hover:border-[var(--accent)]"
                )}
              >
                <span className="h-7 w-7 shrink-0 rounded-lg border border-[var(--border)] bg-[var(--surface)] flex items-center justify-center font-bold text-xs">
                  {opt.label}
                </span>
                <span className="flex-1 leading-snug">
                  <FormattedInlineText text={opt.text} />
                </span>
                {chosenLabel ? (
                  <span className="text-xs font-bold tabular-nums shrink-0 text-[var(--text-muted)]">
                    +{opt.weight}
                  </span>
                ) : null}
              </button>
            );
          })}
        </div>

        {chosenOpt ? (
          <div
            className={cn(
              "rounded-xl border p-3.5 text-sm leading-relaxed flex items-start gap-2.5",
              isCorrect
                ? "border-green-600/30 bg-green-600/10 text-[var(--text)]"
                : "border-amber-600/30 bg-amber-600/10 text-[var(--text)]"
            )}
          >
            {isCorrect ? (
              <CheckCircle2 className="h-4 w-4 text-[var(--answered)] shrink-0 mt-0.5" />
            ) : (
              <XCircle className="h-4 w-4 text-[var(--flagged)] shrink-0 mt-0.5" />
            )}
            <p>
              <span className="font-semibold">
                {isCorrect ? "Tepat (+5). " : `Skor +${chosenOpt.weight}. `}
              </span>
              {q.explanation}
            </p>
          </div>
        ) : null}
      </div>
    </div>
  );
}
