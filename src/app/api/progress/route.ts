import { NextResponse } from "next/server";
import { db } from "@/db";
import { playbackState } from "@/db/schema";
import { sql } from "drizzle-orm";

export async function POST(request: Request) {
  let body: unknown;
  try {
    body = await request.json();
  } catch {
    // sendBeacon() sends a Blob without a guaranteed application/json content
    // type, which request.json() can reject — fall back to parsing the raw text.
    body = JSON.parse(await request.text());
  }

  const { lessonId, positionSeconds } = body as { lessonId?: unknown; positionSeconds?: unknown };
  if (typeof lessonId !== "number" || typeof positionSeconds !== "number") {
    return NextResponse.json({ error: "lessonId and positionSeconds must be numbers" }, { status: 400 });
  }

  await db
    .insert(playbackState)
    .values({ lessonId, positionSeconds: Math.floor(positionSeconds) })
    .onConflictDoUpdate({
      target: playbackState.lessonId,
      set: { positionSeconds: Math.floor(positionSeconds), updatedAt: sql`now()` },
    });

  return NextResponse.json({ ok: true });
}
