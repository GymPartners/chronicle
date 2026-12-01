import "server-only";

const API_BASE = "https://www.googleapis.com/youtube/v3";

export type YouTubeVideoMeta = {
  videoId: string;
  title: string;
  channelName: string;
  thumbnailUrl: string | null;
  durationSeconds: number | null;
};

function apiKey(): string {
  const key = process.env.YOUTUBE_API_KEY;
  if (!key) throw new Error("YOUTUBE_API_KEY is not set");
  return key;
}

// "PT1H2M10S" -> 3730
function parseIso8601Duration(iso: string): number | null {
  const match = /^PT(?:(\d+)H)?(?:(\d+)M)?(?:(\d+)S)?$/.exec(iso);
  if (!match) return null;
  const [, h, m, s] = match;
  return (Number(h ?? 0) * 3600) + (Number(m ?? 0) * 60) + Number(s ?? 0);
}

export function extractVideoId(input: string): string | null {
  const trimmed = input.trim();
  if (/^[\w-]{11}$/.test(trimmed)) return trimmed;
  try {
    const url = new URL(trimmed);
    if (url.hostname === "youtu.be") return url.pathname.slice(1) || null;
    if (url.searchParams.has("v")) return url.searchParams.get("v");
    const shortsMatch = url.pathname.match(/\/shorts\/([\w-]{11})/);
    if (shortsMatch) return shortsMatch[1];
  } catch {
    return null;
  }
  return null;
}

export function extractPlaylistId(input: string): string | null {
  const trimmed = input.trim();
  if (/^[\w-]+$/.test(trimmed) && trimmed.startsWith("PL")) return trimmed;
  try {
    const url = new URL(trimmed);
    return url.searchParams.get("list");
  } catch {
    return null;
  }
}

// 1 unit per call regardless of how many of the (up to 50) IDs are passed.
export async function fetchVideosMetadata(videoIds: string[]): Promise<YouTubeVideoMeta[]> {
  const results: YouTubeVideoMeta[] = [];
  for (let i = 0; i < videoIds.length; i += 50) {
    const batch = videoIds.slice(i, i + 50);
    const url = new URL(`${API_BASE}/videos`);
    url.searchParams.set("part", "snippet,contentDetails");
    url.searchParams.set("id", batch.join(","));
    url.searchParams.set("key", apiKey());

    const res = await fetch(url, { cache: "no-store" });
    if (!res.ok) throw new Error(`YouTube videos.list failed: ${res.status} ${await res.text()}`);
    const data = await res.json();

    for (const item of data.items ?? []) {
      results.push({
        videoId: item.id,
        title: item.snippet?.title ?? "Untitled",
        channelName: item.snippet?.channelTitle ?? "Unknown channel",
        thumbnailUrl:
          item.snippet?.thumbnails?.medium?.url ?? item.snippet?.thumbnails?.default?.url ?? null,
        durationSeconds: item.contentDetails?.duration
          ? parseIso8601Duration(item.contentDetails.duration)
          : null,
      });
    }
  }
  return results;
}

// playlistItems.list is 1 unit per page (up to 50 items/page) — cheap even for
// long playlists. Never use search.list (100 units/call) for bulk import.
export async function fetchPlaylistVideoIds(playlistId: string): Promise<string[]> {
  const videoIds: string[] = [];
  let pageToken: string | undefined;

  do {
    const url = new URL(`${API_BASE}/playlistItems`);
    url.searchParams.set("part", "contentDetails");
    url.searchParams.set("playlistId", playlistId);
    url.searchParams.set("maxResults", "50");
    url.searchParams.set("key", apiKey());
    if (pageToken) url.searchParams.set("pageToken", pageToken);

    const res = await fetch(url, { cache: "no-store" });
    if (!res.ok) {
      throw new Error(`YouTube playlistItems.list failed: ${res.status} ${await res.text()}`);
    }
    const data = await res.json();

    for (const item of data.items ?? []) {
      const videoId = item.contentDetails?.videoId;
      if (videoId) videoIds.push(videoId);
    }
    pageToken = data.nextPageToken;
  } while (pageToken);

  return videoIds;
}
