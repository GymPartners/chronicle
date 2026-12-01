import Link from "next/link";
import { db } from "@/db";
import { eras, lessons, playbackState, topics } from "@/db/schema";
import { and, asc, desc, eq, gt, sql } from "drizzle-orm";
import { Catalog } from "./catalog";

export const dynamic = "force-dynamic";

export default async function HomePage() {
  const allEras = await db.select().from(eras).orderBy(asc(eras.sortOrder));
  const allTopics = await db.select().from(topics).orderBy(asc(topics.sortOrder));
  const publishedLessons = await db
    .select()
    .from(lessons)
    .where(eq(lessons.status, "published"))
    .orderBy(asc(lessons.sortOrder));

  const [continueWatching] = await db
    .select({ lesson: lessons })
    .from(playbackState)
    .innerJoin(lessons, eq(lessons.id, playbackState.lessonId))
    .where(
      and(
        eq(lessons.status, "published"),
        gt(playbackState.positionSeconds, sql`${lessons.startSeconds} + 15`),
      ),
    )
    .orderBy(desc(playbackState.updatedAt))
    .limit(1);

  const lessonsForCatalog = publishedLessons
    .filter((lesson) => lesson.topicId !== null)
    .map((lesson) => ({
      id: lesson.id,
      topicId: lesson.topicId!,
      title: lesson.title,
      channelName: lesson.channelName,
      thumbnailUrl: lesson.thumbnailUrl,
    }));

  const hasAnyLessons = lessonsForCatalog.length > 0;

  const topicById = new Map(allTopics.map((t) => [t.id, t]));
  const eraById = new Map(allEras.map((e) => [e.id, e]));

  const featuredLesson = continueWatching?.lesson ?? publishedLessons.find((l) => l.topicId !== null);
  const featuredTopic = featuredLesson?.topicId ? topicById.get(featuredLesson.topicId) : undefined;
  const featuredEra = featuredTopic ? eraById.get(featuredTopic.eraId) : undefined;
  const isResuming = Boolean(continueWatching);

  return (
    <main>
      {featuredLesson && (
        <div className="border-b-2 border-stone-900 bg-white">
          <Link
            href={`/lesson/${featuredLesson.id}`}
            className="group mx-auto grid max-w-6xl grid-cols-1 gap-0 px-6 py-10 md:grid-cols-5 md:gap-10"
          >
            <div className="relative aspect-video overflow-hidden bg-stone-800 md:col-span-3">
              {featuredLesson.thumbnailUrl ? (
                // eslint-disable-next-line @next/next/no-img-element
                <img
                  src={featuredLesson.thumbnailUrl}
                  alt=""
                  className="h-full w-full object-cover transition duration-300 group-hover:scale-105"
                />
              ) : (
                <div className="flex h-full w-full items-center justify-center font-serif text-xl text-white/80">
                  {featuredLesson.title}
                </div>
              )}
            </div>
            <div className="mt-6 flex flex-col justify-center md:col-span-2 md:mt-0">
              <span className="inline-block w-fit rounded-sm bg-rust-600 px-2.5 py-1 text-[11px] font-bold uppercase tracking-wider text-white">
                {isResuming ? "Continue Watching" : "Start Here"}
              </span>
              <h1 className="mt-3 font-serif text-3xl font-bold leading-tight text-stone-900 group-hover:text-rust-600 md:text-4xl">
                {featuredLesson.title}
              </h1>
              {(featuredEra || featuredTopic) && (
                <p className="mt-3 text-sm font-medium uppercase tracking-wide text-stone-500">
                  {featuredEra?.title}
                  {featuredTopic ? ` · ${featuredTopic.title}` : ""}
                </p>
              )}
              {featuredLesson.summary && (
                <p className="mt-3 text-stone-600">{featuredLesson.summary}</p>
              )}
            </div>
          </Link>
        </div>
      )}

      <div className="mx-auto max-w-6xl px-6 py-12">
        {hasAnyLessons ? (
          <Catalog eras={allEras} topics={allTopics} lessons={lessonsForCatalog} />
        ) : (
          <p className="pb-12 text-stone-500">
            No lessons yet. Run <code>npm run db:seed</code> to load the starter set.
          </p>
        )}
      </div>
    </main>
  );
}
