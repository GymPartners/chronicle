import { redirect } from "next/navigation";
import { asc, inArray } from "drizzle-orm";
import { db } from "@/db";
import { lessons, topics } from "@/db/schema";
import {
  extractPlaylistId,
  extractVideoId,
  fetchPlaylistVideoIds,
  fetchVideosMetadata,
} from "@/lib/youtube";

export const dynamic = "force-dynamic";

async function importSingle(formData: FormData) {
  "use server";
  const url = String(formData.get("url") ?? "");
  const topicIdRaw = String(formData.get("topicId") ?? "");
  const videoId = extractVideoId(url);
  if (!videoId) redirect("/admin/import?error=" + encodeURIComponent("Could not read a video ID from that URL."));

  const [meta] = await fetchVideosMetadata([videoId]);
  if (!meta) redirect("/admin/import?error=" + encodeURIComponent("YouTube returned no data for that video."));

  await db.insert(lessons).values({
    topicId: topicIdRaw ? Number(topicIdRaw) : null,
    title: meta.title,
    youtubeVideoId: meta.videoId,
    channelName: meta.channelName,
    thumbnailUrl: meta.thumbnailUrl,
    durationSeconds: meta.durationSeconds,
    status: "draft",
  });

  redirect("/admin/backlog");
}

async function importPlaylist(formData: FormData) {
  "use server";
  const url = String(formData.get("playlistUrl") ?? "");
  const playlistId = extractPlaylistId(url);
  if (!playlistId) redirect("/admin/import?error=" + encodeURIComponent("Could not read a playlist ID from that URL."));

  const videoIds = await fetchPlaylistVideoIds(playlistId);
  if (videoIds.length === 0) redirect("/admin/import?error=" + encodeURIComponent("That playlist has no videos."));

  const existing = await db
    .select({ youtubeVideoId: lessons.youtubeVideoId })
    .from(lessons)
    .where(inArray(lessons.youtubeVideoId, videoIds));
  const existingIds = new Set(existing.map((row) => row.youtubeVideoId));

  const newVideoIds = videoIds.filter((id) => !existingIds.has(id));
  const metas = await fetchVideosMetadata(newVideoIds);

  if (metas.length > 0) {
    await db.insert(lessons).values(
      metas.map((meta) => ({
        topicId: null,
        title: meta.title,
        youtubeVideoId: meta.videoId,
        channelName: meta.channelName,
        thumbnailUrl: meta.thumbnailUrl,
        durationSeconds: meta.durationSeconds,
        status: "draft" as const,
      })),
    );
  }

  const skipped = videoIds.length - metas.length;
  redirect(
    `/admin/backlog?imported=${metas.length}&skipped=${skipped}`,
  );
}

export default async function ImportPage({
  searchParams,
}: {
  searchParams: Promise<{ error?: string }>;
}) {
  const { error } = await searchParams;
  const allTopics = await db.select().from(topics).orderBy(asc(topics.title));

  return (
    <main className="mx-auto max-w-2xl px-6 py-10 space-y-10">
      <h1 className="text-2xl font-bold">Import</h1>
      {error && <p className="rounded-md bg-red-50 p-3 text-sm text-red-700">{error}</p>}

      <section className="rounded-lg border border-stone-200 bg-white p-5">
        <h2 className="font-semibold">Bulk import a playlist</h2>
        <p className="mt-1 text-sm text-stone-600">
          Pulls every video into the backlog as an unassigned draft. Cheap on quota
          (1 unit per 50 videos) — never uses search.list.
        </p>
        <form action={importPlaylist} className="mt-4 flex gap-2">
          <input
            type="text"
            name="playlistUrl"
            placeholder="https://www.youtube.com/playlist?list=..."
            required
            className="flex-1 rounded-md border border-stone-300 px-3 py-2 text-sm"
          />
          <button
            type="submit"
            className="rounded-md bg-stone-900 px-4 py-2 text-sm text-white hover:bg-stone-700"
          >
            Import playlist
          </button>
        </form>
      </section>

      <section className="rounded-lg border border-stone-200 bg-white p-5">
        <h2 className="font-semibold">Import a single video</h2>
        <form action={importSingle} className="mt-4 space-y-3">
          <input
            type="text"
            name="url"
            placeholder="https://www.youtube.com/watch?v=..."
            required
            className="w-full rounded-md border border-stone-300 px-3 py-2 text-sm"
          />
          <select
            name="topicId"
            className="w-full rounded-md border border-stone-300 px-3 py-2 text-sm"
          >
            <option value="">Leave unassigned (goes to backlog)</option>
            {allTopics.map((topic) => (
              <option key={topic.id} value={topic.id}>
                {topic.title}
              </option>
            ))}
          </select>
          <button
            type="submit"
            className="rounded-md bg-stone-900 px-4 py-2 text-sm text-white hover:bg-stone-700"
          >
            Import video
          </button>
        </form>
      </section>
    </main>
  );
}
