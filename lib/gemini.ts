export interface GeminiCallOptions {
  prompt: string;
  temperature?: number;
  responseMimeType?: string;
}

export interface GeminiCallResult {
  text: string | null;
  modelUsed: string | null;
  error: string | null;
}

const FALLBACK_MODELS = [
  "gemini-4-hydrogen",
  "gemini-3.8-flash",
  "gemini-3.5-flash",
  "gemini-3.5-flash-lite",
] as const;

const REQUEST_TIMEOUT_MS = 18000;

function getModelCandidates(): string[] {
  const envModels = (process.env.GEMINI_MODEL ?? "")
    .split(",")
    .map((m) => m.trim())
    .filter(Boolean);
  const base = envModels.length > 0 ? envModels : [...FALLBACK_MODELS];
  return Array.from(new Set([...base, ...FALLBACK_MODELS]));
}

/**
 * Memanggil Gemini API dengan prioritas `gemini-4-hydrogen` dan fallback otomatis
 * jika model utama sedang sibuk (503/429/timeout) atau tidak tersedia (404).
 */
export async function callGeminiText(
  options: GeminiCallOptions,
  contextTag: string
): Promise<GeminiCallResult> {
  const apiKey = process.env.GEMINI_API_KEY?.trim();
  if (!apiKey) {
    return {
      text: null,
      modelUsed: null,
      error: `[${contextTag}] GEMINI_API_KEY belum diisi di .env.local. Ambil API key gratis di Google AI Studio lalu restart server dev.`,
    };
  }

  const candidates = getModelCandidates();
  let lastError = "Tidak ada respons dari Gemini API.";

  for (const model of candidates) {
    const controller = new AbortController();
    const timer = setTimeout(() => controller.abort(), REQUEST_TIMEOUT_MS);

    try {
      const generationConfig: Record<string, unknown> = {
        temperature: options.temperature ?? 0.6,
      };
      if (options.responseMimeType) {
        generationConfig.responseMimeType = options.responseMimeType;
      }

      const response = await fetch(
        `https://generativelanguage.googleapis.com/v1beta/models/${encodeURIComponent(model)}:generateContent?key=${encodeURIComponent(apiKey)}`,
        {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          signal: controller.signal,
          body: JSON.stringify({
            contents: [{ role: "user", parts: [{ text: options.prompt }] }],
            generationConfig,
          }),
        }
      );

      clearTimeout(timer);

      if (!response.ok) {
        const body = await response.text();
        lastError = `Model ${model} error (${response.status}): ${body.slice(0, 140)}`;
        // Fallback otomatis saat 404 (tidak tersedia), 429 (limit), atau 500/503 (sibuk)
        if (
          response.status === 404 ||
          response.status === 429 ||
          response.status >= 500
        ) {
          continue;
        }
        return {
          text: null,
          modelUsed: null,
          error: `[${contextTag}] ${lastError}`,
        };
      }

      const payload = (await response.json()) as {
        candidates?: { content?: { parts?: { text?: string }[] } }[];
      };
      const text = payload.candidates?.[0]?.content?.parts?.[0]?.text?.trim();
      if (!text) {
        lastError = `Model ${model} mengembalikan respons kosong.`;
        continue;
      }

      return { text, modelUsed: model, error: null };
    } catch (err) {
      clearTimeout(timer);
      const isTimeout = err instanceof Error && err.name === "AbortError";
      lastError = isTimeout
        ? `Model ${model} timeout (>18 detik).`
        : err instanceof Error
          ? err.message
          : "Unknown error";
    }
  }

  return {
    text: null,
    modelUsed: null,
    error: `[${contextTag}] Semua model Gemini sedang sibuk. Terakhir: ${lastError}`,
  };
}
