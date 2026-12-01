import type { Metadata } from "next";
import { Inter, Playfair_Display } from "next/font/google";
import Link from "next/link";
import { db } from "@/db";
import { eras } from "@/db/schema";
import { asc } from "drizzle-orm";
import "./globals.css";

const inter = Inter({ subsets: ["latin"], variable: "--font-inter" });
const playfair = Playfair_Display({ subsets: ["latin"], variable: "--font-playfair" });

export const dynamic = "force-dynamic";

export const metadata: Metadata = {
  title: "Chronicle",
  description: "History, one lesson at a time — curated YouTube lessons organized by era and topic.",
};

export default async function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  const navEras = await db.select({ id: eras.id, title: eras.title }).from(eras).orderBy(asc(eras.sortOrder));

  return (
    <html lang="en" className={`${inter.variable} ${playfair.variable}`}>
      <body className="min-h-screen bg-[#FAF6EF] font-sans text-stone-900 antialiased">
        <header className="border-b-2 border-rust-700 bg-stone-950">
          <div className="mx-auto flex max-w-6xl items-center justify-between px-6 py-4">
            <Link href="/" className="font-serif text-2xl font-bold tracking-tight text-white">
              Chronicle
            </Link>
            <p className="hidden text-xs uppercase tracking-widest text-stone-400 sm:block">
              History, one lesson at a time
            </p>
          </div>
          <nav className="border-t border-stone-800">
            <div className="mx-auto flex max-w-6xl flex-wrap gap-x-5 gap-y-2 px-6 py-2.5 text-xs font-semibold uppercase tracking-wide text-stone-300">
              {navEras.map((era) => (
                <Link key={era.id} href={`/#era-${era.id}`} className="hover:text-rust-400">
                  {era.title}
                </Link>
              ))}
            </div>
          </nav>
        </header>
        {children}
      </body>
    </html>
  );
}
