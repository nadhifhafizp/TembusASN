export default function AppLoading() {
  return (
    <div
      className="space-y-6 animate-pulse"
      aria-busy="true"
      aria-label="Memuat halaman"
    >
      <div className="space-y-2">
        <div className="h-7 w-48 rounded-md bg-[var(--surface)] border border-[var(--border)]" />
        <div className="h-4 w-80 max-w-full rounded-md bg-[var(--surface)]" />
      </div>

      <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
        {[1, 2, 3].map((idx) => (
          <div
            key={idx}
            className="h-32 rounded-xl border border-[var(--border)] bg-[var(--surface)]"
          />
        ))}
      </div>

      <div className="h-52 rounded-xl border border-[var(--border)] bg-[var(--surface)]" />
    </div>
  );
}
