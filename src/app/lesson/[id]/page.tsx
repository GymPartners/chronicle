import Link from "next/link";
import { notFound } from "next/navigation";
import { asc, eq } from "drizzle-orm";
import { db } from "@/db";
import { eras, lessons, playbackState, topics } from "@/db/schema";
import { formatDuration } from "@/lib/format";
import { LessonPlayer } from "./lesson-player";

export const dynamic = "force-dynamic";

export default async function LessonPage({
  params,
}: {
  params: Promise<{ id: string }>;
}) {
  const { id } = await params;
  const lessonId = Number(id);
  if (!Number.isInteger(lessonId)) notFound();

  const [lesson] = await db.select().from(lessons).where(eq(lessons.id, lessonId));
  if (!lesson || !lesson.topicId) notFound();

  const [topic] = await db.select().from(topics).where(eq(topics.id, lesson.topicId));
  if (!topic) notFound();

  const [era] = await db.select().from(eras).where(eq(eras.id, topic.eraId));

  const siblingLessons = await db
    .select()
    .from(lessons)
    .where(eq(lessons.topicId, topic.id))
    .orderBy(asc(lessons.sortOrder));

  const currentIndex = siblingLessons.findIndex((l) => l.id === lesson.id);
  const prevLesson = currentIndex > 0 ? siblingLessons[currentIndex - 1] : null;
  const nextLesson =
    currentIndex >= 0 && currentIndex < siblingLessons.length - 1
      ? siblingLessons[currentIndex + 1]
      : null;

  const [saved] = await db
    .select()
    .from(playbackState)
    .where(eq(playbackState.lessonId, lesson.id));

  let initialPosition: number | null = null;
  if (saved) {
    const lowerBound = lesson.startSeconds ?? 0;
    // Use the real video length here, not the clip's endSeconds — the clip
    // boundary is only where a fresh view starts/autostops, not a hard cap.
    // A viewer can keep watching past it (the underlying video and its
    // player controls don't stop), and that's still real progress to resume.
    const upperBound = lesson.durationSeconds ?? Infinity;
    const nearTheEnd = saved.positionSeconds >= upperBound - 5;
    const beforeTheStart = saved.positionSeconds <= lowerBound + 3;
    initialPosition = nearTheEnd || beforeTheStart ? null : saved.positionSeconds;
  }

  return (
    <main className="mx-auto max-w-6xl px-6 py-8">
      <div className="mb-4 flex items-center gap-2 text-xs font-bold uppercase tracking-wide">
        <Link href="/" className="text-stone-500 hover:text-rust-600">
          {era?.title ?? "Home"}
        </Link>
        <span className="text-stone-300">/</span>
        <span className="text-rust-600">{topic.title}</span>
      </div>

      <div className="grid grid-cols-1 gap-8 lg:grid-cols-3">
        <div className="lg:col-span-2">
          <LessonPlayer lesson={lesson} initialPosition={initialPosition} />
          {initialPosition !== null && (
            <p className="mt-2 text-xs text-stone-400">
              Resuming from {formatDuration(initialPosition)}
            </p>
          )}

          <h1 className="mt-5 font-serif text-3xl font-bold text-stone-900">{lesson.title}</h1>
          <p className="mt-1.5 text-sm font-medium uppercase tracking-wide text-stone-500">
            {lesson.channelName} · {formatDuration(lesson.durationSeconds)}
          </p>
          {lesson.summary && <p className="mt-4 text-stone-600">{lesson.summary}</p>}

          <p className="mt-4 text-sm text-stone-400">
            <a
              className="hover:text-rust-600 hover:underline"
              href={`https://www.youtube.com/watch?v=${lesson.youtubeVideoId}`}
              target="_blank"
              rel="noreferrer"
            >
              Watch the original on YouTube
            </a>
          </p>

          <div className="mt-8 flex items-center justify-between border-t-2 border-stone-900 pt-6">
            {prevLesson ? (
              <Link
                href={`/lesson/${prevLesson.id}`}
                className="flex max-w-[45%] items-center gap-2 text-sm font-medium text-stone-600 hover:text-rust-600"
              >
                <span aria-hidden>←</span>
                <span className="truncate">{prevLesson.title}</span>
              </Link>
            ) : (
              <span />
            )}
            {nextLesson ? (
              <Link
                href={`/lesson/${nextLesson.id}`}
                className="flex max-w-[45%] items-center gap-2 text-right text-sm font-bold text-rust-600 hover:text-rust-800"
              >
                <span className="truncate">{nextLesson.title}</span>
                <span aria-hidden>→</span>
              </Link>
            ) : (
              <span className="text-sm text-stone-400">You've reached the end of this topic</span>
            )}
          </div>
        </div>

        <aside className="lg:sticky lg:top-32 lg:self-start">
          <div className="rounded-sm border border-stone-200 bg-white p-4">
            <h2 className="font-serif text-lg font-bold text-stone-900">{topic.title}</h2>
            <p className="text-xs font-medium uppercase tracking-wide text-stone-400">
              {siblingLessons.length} lesson{siblingLessons.length === 1 ? "" : "s"}
            </p>
            <ol className="mt-3 max-h-[32rem] space-y-1 overflow-y-auto">
              {siblingLessons.map((sibling, i) => {
                const isCurrent = sibling.id === lesson.id;
                return (
                  <li key={sibling.id}>
                    <Link
                      href={`/lesson/${sibling.id}`}
                      className={[
                        "flex items-start gap-2 rounded-sm px-2 py-2 text-sm",
                        isCurrent
                          ? "bg-rust-50 font-semibold text-rust-800"
                          : "text-stone-600 hover:bg-stone-50",
                      ].join(" ")}
                    >
                      <span className="mt-0.5 w-5 flex-shrink-0 text-xs text-stone-400">
                        {i + 1}
                      </span>
                      <span className="flex-1">{sibling.title}</span>
                    </Link>
                  </li>
                );
              })}
            </ol>
          </div>
        </aside>
      </div>
    </main>
  );
}
