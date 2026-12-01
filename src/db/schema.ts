import { pgTable, serial, text, integer, timestamp } from "drizzle-orm/pg-core";

export const eras = pgTable("eras", {
  id: serial("id").primaryKey(),
  slug: text("slug").notNull().unique(),
  title: text("title").notNull(),
  startYear: integer("start_year").notNull(),
  endYear: integer("end_year").notNull(),
  sortOrder: integer("sort_order").notNull().default(0),
  blurb: text("blurb"),
  coverImageUrl: text("cover_image_url"),
});

export const topics = pgTable("topics", {
  id: serial("id").primaryKey(),
  eraId: integer("era_id")
    .notNull()
    .references(() => eras.id, { onDelete: "cascade" }),
  slug: text("slug").notNull().unique(),
  title: text("title").notNull(),
  sortOrder: integer("sort_order").notNull().default(0),
  blurb: text("blurb"),
});

export const lessonStatusValues = ["draft", "published", "broken"] as const;
export type LessonStatus = (typeof lessonStatusValues)[number];

export const lessons = pgTable("lessons", {
  id: serial("id").primaryKey(),
  // Null while a video sits in the unsorted import backlog, waiting to be
  // slotted into an era/topic during curation.
  topicId: integer("topic_id").references(() => topics.id, { onDelete: "cascade" }),
  sortOrder: integer("sort_order").notNull().default(0),
  title: text("title").notNull(),
  summary: text("summary"),
  youtubeVideoId: text("youtube_video_id").notNull(),
  channelName: text("channel_name").notNull(),
  thumbnailUrl: text("thumbnail_url"),
  durationSeconds: integer("duration_seconds"),
  startSeconds: integer("start_seconds").notNull().default(0),
  endSeconds: integer("end_seconds"),
  status: text("status", { enum: lessonStatusValues }).notNull().default("draft"),
  lastCheckedAt: timestamp("last_checked_at"),
  transcriptText: text("transcript_text"),
});

// Single-user app, no accounts — one row per lesson tracks where playback
// left off, and "continue watching" is just whichever row was touched most
// recently. Works the same from a laptop, a phone, anywhere.
export const playbackState = pgTable("playback_state", {
  lessonId: integer("lesson_id")
    .primaryKey()
    .references(() => lessons.id, { onDelete: "cascade" }),
  positionSeconds: integer("position_seconds").notNull().default(0),
  updatedAt: timestamp("updated_at").notNull().defaultNow(),
});
