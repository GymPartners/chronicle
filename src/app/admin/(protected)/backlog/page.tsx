import { redirect } from "next/navigation";
import { asc, desc, eq } from "drizzle-orm";
import { db } from "@/db";
import { eras, lessons, topics } from "@/db/schema";
import { formatDuration } from "@/lib/format";

export const dynamic = "force-dynamic";

async function updateLesson(formData: FormData) {
  "use server";
  const lessonId = Number(formData.get("lessonId"));
  const topicIdRaw = String(formData.get("topicId") ?? "");
  const topicId = topicIdRaw ? Number(topicIdRaw) : null;
  const sortOrder = Number(formData.get("sortOrder") ?? 0);
  const startSeconds = Number(formData.get("startSeconds") ?? 0);
  const endSecondsRaw = String(formData.get("endSeconds") ?? "");
  const endSeconds = endSecondsRaw ? Number(endSecondsRaw) : null;
  const summaryRaw = String(formData.get("summary") ?? "");
  const summary = summaryRaw.trim() ? summaryRaw.trim() : null;
  const intent = String(formData.get("intent") ?? "save");

  if (intent === "publish" && !topicId) {
    redirect("/admin/backlog?error=" + encodeURIComponent("Assign a topic before publishing."));
  }

  await db
    .update(lessons)
    .set({
      topicId,
      sortOrder,
      startSeconds,
      endSeconds,
      summary,
      status: intent === "publish" ? "published" : "draft",
    })
    .where(eq(lessons.id, lessonId));

  redirect("/admin/backlog");
}

async function deleteLesson(formData: FormData) {
  "use server";
  const lessonId = Number(formData.get("lessonId"));
  await db.delete(lessons).where(eq(lessons.id, lessonId));
  redirect("/admin/backlog");
}

export default async function BacklogPage({
  searchParams,
}: {
  searchParams: Promise<{ imported?: string; skipped?: string; error?: string }>;
}) {
  const { imported, skipped, error } = await searchParams;

  const draftLessons = await db
    .select()
    .from(lessons)
    .where(eq(lessons.status, "draft"))
    .orderBy(desc(lessons.id));

  const topicRows = await db
    .select({ topic: topics, eraTitle: eras.title })
    .from(topics)
    .innerJoin(eras, eq(topics.eraId, eras.id))
    .orderBy(asc(eras.sortOrder), asc(topics.sortOrder));

  return (
    <main className="mx-auto max-w-3xl px-6 py-10">
      <h1 className="text-2xl font-bold">Backlog</h1>
      <p className="mt-1 text-sm text-stone-600">
        {draftLessons.length} draft{draftLessons.length === 1 ? "" : "s"} waiting to be curated.
      </p>

      {imported && (
        <p className="mt-4 rounded-md bg-green-50 p-3 text-sm text-green-700">
          Imported {imported} video{imported === "1" ? "" : "s"}
          {skipped && Number(skipped) > 0 ? ` (skipped ${skipped} already in the database)` : ""}.
        </p>
      )}
      {error && <p className="mt-4 rounded-md bg-red-50 p-3 text-sm text-red-700">{error}</p>}

      <div className="mt-8 space-y-4">
        {draftLessons.map((lesson) => (
          <div key={lesson.id} className="flex gap-4 rounded-lg border border-stone-200 bg-white p-4">
            {lesson.thumbnailUrl && (
              // eslint-disable-next-line @next/next/no-img-element
              <img
                src={lesson.thumbnailUrl}
                alt=""
                className="h-20 w-32 flex-shrink-0 rounded-md object-cover"
              />
            )}
            <div className="flex-1">
              <p className="font-medium">{lesson.title}</p>
              <p className="text-sm text-stone-500">
                {lesson.channelName} · {formatDuration(lesson.durationSeconds)}
              </p>

              <form action={updateLesson} className="mt-3 grid grid-cols-2 gap-2 sm:grid-cols-4">
                <input type="hidden" name="lessonId" value={lesson.id} />

                <select
                  name="topicId"
                  defaultValue={lesson.topicId ?? ""}
                  className="col-span-2 rounded-md border border-stone-300 px-2 py-1 text-sm sm:col-span-4"
                >
                  <option value="">Unassigned</option>
                  {topicRows.map(({ topic, eraTitle }) => (
                    <option key={topic.id} value={topic.id}>
                      {eraTitle} — {topic.title}
                    </option>
                  ))}
                </select>

                <label className="text-xs text-stone-500">
                  Order
                  <input
                    type="number"
                    name="sortOrder"
                    defaultValue={lesson.sortOrder}
                    className="mt-0.5 w-full rounded-md border border-stone-300 px-2 py-1 text-sm"
                  />
                </label>
                <label className="text-xs text-stone-500">
                  Start (s)
                  <input
                    type="number"
                    name="startSeconds"
                    defaultValue={lesson.startSeconds}
                    className="mt-0.5 w-full rounded-md border border-stone-300 px-2 py-1 text-sm"
                  />
                </label>
                <label className="text-xs text-stone-500">
                  End (s)
                  <input
                    type="number"
                    name="endSeconds"
                    defaultValue={lesson.endSeconds ?? ""}
                    placeholder="none"
                    className="mt-0.5 w-full rounded-md border border-stone-300 px-2 py-1 text-sm"
                  />
                </label>

                <textarea
                  name="summary"
                  defaultValue={lesson.summary ?? ""}
                  placeholder="One-line summary for the lesson list"
                  rows={1}
                  className="col-span-2 rounded-md border border-stone-300 px-2 py-1 text-sm sm:col-span-4"
                />

                <div className="col-span-2 flex gap-2 sm:col-span-4">
                  <button
                    type="submit"
                    name="intent"
                    value="save"
                    className="rounded-md border border-stone-300 px-3 py-1 text-sm hover:bg-stone-50"
                  >
                    Save
                  </button>
                  <button
                    type="submit"
                    name="intent"
                    value="publish"
                    className="rounded-md bg-stone-900 px-3 py-1 text-sm text-white hover:bg-stone-700"
                  >
                    Publish
                  </button>
                </div>
              </form>

              <form action={deleteLesson} className="mt-2">
                <input type="hidden" name="lessonId" value={lesson.id} />
                <button type="submit" className="text-xs text-red-600 hover:underline">
                  Delete
                </button>
              </form>

              <a
                href={`https://www.youtube.com/watch?v=${lesson.youtubeVideoId}`}
                target="_blank"
                rel="noreferrer"
                className="mt-2 inline-block text-xs text-stone-400 hover:underline"
              >
                Preview on YouTube
              </a>
            </div>
          </div>
        ))}

        {draftLessons.length === 0 && (
          <p className="text-stone-500">
            Nothing in the backlog. Head to Import to pull in some videos.
          </p>
        )}
      </div>
    </main>
  );
}
