"use client";

import { useEffect, useRef } from "react";
import type { lessons } from "@/db/schema";

type Lesson = typeof lessons.$inferSelect;

declare global {
  interface Window {
    YT: any;
    onYouTubeIframeAPIReady: () => void;
  }
}

let apiLoadPromise: Promise<void> | null = null;

function loadYouTubeIframeApi(): Promise<void> {
  if (apiLoadPromise) return apiLoadPromise;

  apiLoadPromise = new Promise((resolve) => {
    if (window.YT && window.YT.Player) {
      resolve();
      return;
    }
    const previousCallback = window.onYouTubeIframeAPIReady;
    window.onYouTubeIframeAPIReady = () => {
      previousCallback?.();
      resolve();
    };
    const script = document.createElement("script");
    script.src = "https://www.youtube.com/iframe_api";
    document.head.appendChild(script);
  });

  return apiLoadPromise;
}

function saveProgress(lessonId: number, positionSeconds: number, useBeacon = false) {
  const payload = JSON.stringify({ lessonId, positionSeconds });
  if (useBeacon && navigator.sendBeacon) {
    navigator.sendBeacon("/api/progress", new Blob([payload], { type: "application/json" }));
    return;
  }
  fetch("/api/progress", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: payload,
    keepalive: true,
  }).catch(() => {
    // best-effort; losing a position update isn't worth surfacing to the user
  });
}

export function LessonPlayer({
  lesson,
  initialPosition,
}: {
  lesson: Lesson;
  initialPosition: number | null;
}) {
  const containerRef = useRef<HTMLDivElement>(null);
  const playerRef = useRef<any>(null);

  useEffect(() => {
    let cancelled = false;
    let saveInterval: ReturnType<typeof setInterval> | undefined;

    const saveCurrentPosition = (useBeacon = false) => {
      const player = playerRef.current;
      if (!player?.getCurrentTime) return;
      saveProgress(lesson.id, player.getCurrentTime(), useBeacon);
    };

    const handleVisibilityChange = () => {
      if (document.visibilityState === "hidden") saveCurrentPosition(true);
    };

    loadYouTubeIframeApi().then(() => {
      if (cancelled || !containerRef.current) return;

      playerRef.current = new window.YT.Player(containerRef.current, {
        videoId: lesson.youtubeVideoId,
        playerVars: {
          start: initialPosition ?? lesson.startSeconds ?? 0,
          ...(lesson.endSeconds ? { end: lesson.endSeconds } : {}),
          rel: 0,
          modestbranding: 1,
        },
        events: {
          onStateChange: (event: { data: number }) => {
            if (event.data === window.YT.PlayerState.ENDED) {
              // Reset so reopening a finished lesson starts over, not at the end.
              saveProgress(lesson.id, lesson.startSeconds ?? 0);
            }
          },
        },
      });

      saveInterval = setInterval(() => saveCurrentPosition(), 10_000);
      document.addEventListener("visibilitychange", handleVisibilityChange);
      window.addEventListener("pagehide", () => saveCurrentPosition(true));
    });

    return () => {
      cancelled = true;
      if (saveInterval) clearInterval(saveInterval);
      document.removeEventListener("visibilitychange", handleVisibilityChange);
      saveCurrentPosition(true);
      playerRef.current?.destroy?.();
    };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [lesson.id, lesson.youtubeVideoId, lesson.startSeconds, lesson.endSeconds]);

  return (
    <div className="aspect-video w-full overflow-hidden rounded-lg bg-black">
      <div ref={containerRef} className="h-full w-full" />
    </div>
  );
}
