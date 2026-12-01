import "dotenv/config";
import { drizzle } from "drizzle-orm/node-postgres";
import { Pool } from "pg";
import * as schema from "./schema";
import { eras, topics, lessons } from "./schema";

// Video IDs and channel names below were verified live against YouTube's oEmbed
// endpoint. duration_seconds is left null here; Phase 2's admin import (videos.list)
// fills it in for real, and start/end windows below are illustrative placeholders
// an admin should refine by eye once the clipping UI exists.

async function main() {
  const pool = new Pool({ connectionString: process.env.DATABASE_URL });
  const db = drizzle(pool, { schema });

  const [era] = await db
    .insert(eras)
    .values({
      slug: "ancient-rome",
      title: "Ancient Rome",
      startYear: -753,
      endYear: 476,
      sortOrder: 0,
      blurb: "From a legendary founding on the Palatine Hill to the fall of the Western Empire.",
    })
    .returning();

  const [topic] = await db
    .insert(topics)
    .values({
      eraId: era.id,
      slug: "roman-republic",
      title: "The Roman Republic",
      sortOrder: 0,
      blurb: "509 BC to 27 BC: how a city-state that expelled its kings ended up ruling the Mediterranean.",
    })
    .returning();

  await db.insert(lessons).values([
    {
      topicId: topic.id,
      sortOrder: 0,
      title: "The Founding of Rome",
      summary: "The legend of Romulus and Remus, and the traditional 753 BC founding date.",
      youtubeVideoId: "e4GkV2192SI",
      channelName: "Mr Allsop History Clips",
      startSeconds: 0,
      endSeconds: null,
      status: "published",
    },
    {
      topicId: topic.id,
      sortOrder: 1,
      title: "509 BC: The Kings Are Expelled",
      summary: "The overthrow of the Roman monarchy and the birth of the Republic, clipped from a longer overview.",
      youtubeVideoId: "2huuq4H5CRY",
      channelName: "Knowledgia",
      startSeconds: 300,
      endSeconds: 660,
      status: "published",
    },
    {
      topicId: topic.id,
      sortOrder: 2,
      title: "264 BC: The First Punic War Begins",
      summary: "Rome and Carthage go to war over Sicily, the opening round of a century-long rivalry.",
      youtubeVideoId: "yRmOWcWdQAo",
      channelName: "OverSimplified",
      startSeconds: 0,
      endSeconds: null,
      status: "published",
    },
  ]);

  console.log("Seeded 1 era, 1 topic, 3 lessons.");
  await pool.end();
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});
