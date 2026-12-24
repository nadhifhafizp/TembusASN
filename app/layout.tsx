import type { Metadata } from "next";
import { Plus_Jakarta_Sans } from "next/font/google";
import "./globals.css";

const jakarta = Plus_Jakarta_Sans({
  subsets: ["latin"],
  weight: ["400", "500", "600", "700", "800"],
  variable: "--font-jakarta",
  display: "swap",
});

export const metadata: Metadata = {
  title: "TembusASN | Belajar & Simulasi CAT CPNS 2026",
  description:
    "Belajar materi SKD, SKB, dan PPPK sesuai kisi-kisi 2026, latihan soal HOTS, simulasi CAT 110 soal, dan peringkat nasional.",
};

const themeScript = `(function(){try{var t=localStorage.getItem('theme');if(t==='dark'){document.documentElement.classList.add('dark');}}catch(e){}})();`;

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="id" className={jakarta.variable} suppressHydrationWarning>
      <head>
        <script dangerouslySetInnerHTML={{ __html: themeScript }} />
      </head>
      <body className="min-h-screen font-sans text-[15px] sm:text-base bg-[var(--bg)] text-[var(--text)]">
        {children}
      </body>
    </html>
  );
}
