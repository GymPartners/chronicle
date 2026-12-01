import Link from "next/link";
import { eq, sql } from "drizzle-orm";
import { db } from "@/db";
import { eras, lessons, topics } from "@/db/schema";

export const dynamic = "force-dynamic";

export default async function AdminDashboard() {
  const [{ count: draftCount }] = await db
    .select({ count: sql<number>`count(*)::int` })
    .from(lessons)
    .where(eq(lessons.status, "draft"));

  const [{ count: publishedCount }] = await db
    .select({ count: sql<number>`count(*)::int` })
    .from(lessons)
    .where(eq(lessons.status, "published"));

  const [{ count: eraCount }] = await db.select({ count: sql<number>`count(*)::int` }).from(eras);
  const [{ count: topicCount }] = await db.select({ count: sql<number>`count(*)::int` }).from(topics);

  return (
    <main className="mx-auto max-w-2xl px-6 py-10">
      <h1 className="text-2xl font-bold">Admin</h1>

      <div className="mt-6 grid grid-cols-2 gap-4 sm:grid-cols-4">
        <div className="rounded-lg border border-stone-200 bg-white p-4">
          <div className="text-2xl font-bold">{draftCount}</div>
          <div className="text-sm text-stone-500">In backlog</div>
        </div>
        <div className="rounded-lg border border-stone-200 bg-white p-4">
          <div className="text-2xl font-bold">{publishedCount}</div>
          <div className="text-sm text-stone-500">Published</div>
        </div>
        <div className="rounded-lg border border-stone-200 bg-white p-4">
          <div className="text-2xl font-bold">{eraCount}</div>
          <div className="text-sm text-stone-500">Eras</div>
        </div>
        <div className="rounded-lg border border-stone-200 bg-white p-4">
          <div className="text-2xl font-bold">{topicCount}</div>
          <div className="text-sm text-stone-500">Topics</div>
        </div>
      </div>

      <div className="mt-8 flex gap-3">
        <Link href="/admin/import" className="rounded-md bg-stone-900 px-4 py-2 text-sm text-white">
          Import videos
        </Link>
        <Link href="/admin/backlog" className="rounded-md border border-stone-300 px-4 py-2 text-sm">
          Curate backlog
        </Link>
      </div>
    </main>
  );
}
