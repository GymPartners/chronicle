"use client";

import Link from "next/link";
import { useMemo, useState } from "react";
import { formatYear } from "@/lib/format";

type Era = { id: number; title: string; startYear: number; endYear: number; blurb: string | null };
type Topic = { id: number; eraId: number; title: string; blurb: string | null };
type LessonLite = {
  id: number;
  topicId: number;
  title: string;
  channelName: string;
  thumbnailUrl: string | null;
};

function ArticleCard({
  href,
  thumbnailUrl,
  eyebrow,
  title,
  blurb,
  meta,
}: {
  href: string;
  thumbnailUrl: string | null;
  eyebrow: string;
  title: string;
  blurb?: string | null;
  meta: string;
}) {
  return (
    <Link
      href={href}
      className="group overflow-hidden rounded-sm border border-stone-200 bg-white transition hover:shadow-lg"
    >
      <div className="relative aspect-video w-full overflow-hidden bg-stone-800">
        {thumbnailUrl ? (
          // eslint-disable-next-line @next/next/no-img-element
          <img
            src={thumbnailUrl}
            alt=""
            className="h-full w-full object-cover transition duration-300 group-hover:scale-105"
          />
        ) : (
          <div className="flex h-full w-full items-center justify-center bg-gradient-to-br from-stone-700 to-stone-950 p-4 text-center font-serif text-lg text-white/80">
            {title}
          </div>
        )}
        <span className="absolute left-3 top-3 rounded-sm bg-rust-600 px-2 py-1 text-[10px] font-bold uppercase tracking-wider text-white">
          {eyebrow}
        </span>
      </div>
      <div className="p-4">
        <h3 className="font-serif text-lg font-bold leading-snug text-stone-900 group-hover:text-rust-600">
          {title}
        </h3>
        {blurb && <p className="mt-1.5 line-clamp-2 text-sm text-stone-500">{blurb}</p>}
        <p className="mt-3 text-xs font-medium uppercase tracking-wide text-stone-400">{meta}</p>
      </div>
    </Link>
  );
}

export function Catalog({
  eras,
  topics,
  lessons,
}: {
  eras: Era[];
  topics: Topic[];
  lessons: LessonLite[];
}) {
  const [query, setQuery] = useState("");
  const [eraFilter, setEraFilter] = useState<number | "all">("all");

  const topicById = useMemo(() => new Map(topics.map((t) => [t.id, t])), [topics]);
  const eraById = useMemo(() => new Map(eras.map((e) => [e.id, e])), [eras]);

  const lessonsByTopic = useMemo(() => {
    const map = new Map<number, LessonLite[]>();
    for (const lesson of lessons) {
      const list = map.get(lesson.topicId) ?? [];
      list.push(lesson);
      map.set(lesson.topicId, list);
    }
    return map;
  }, [lessons]);

  const topicsByEra = useMemo(() => {
    const map = new Map<number, Topic[]>();
    for (const topic of topics) {
      const list = map.get(topic.eraId) ?? [];
      list.push(topic);
      map.set(topic.eraId, list);
    }
    return map;
  }, [topics]);

  const trimmedQuery = query.trim().toLowerCase();
  const isSearching = trimmedQuery.length > 0;

  const searchResults = useMemo(() => {
    if (!isSearching) return [];
    return lessons
      .filter((lesson) => {
        const topic = topicById.get(lesson.topicId);
        const era = topic ? eraById.get(topic.eraId) : undefined;
        if (eraFilter !== "all" && era?.id !== eraFilter) return false;
        const haystack = `${lesson.title} ${lesson.channelName} ${topic?.title ?? ""} ${era?.title ?? ""}`.toLowerCase();
        return haystack.includes(trimmedQuery);
      })
      .map((lesson) => ({
        lesson,
        topic: topicById.get(lesson.topicId),
        era: topicById.get(lesson.topicId) ? eraById.get(topicById.get(lesson.topicId)!.eraId) : undefined,
      }));
  }, [isSearching, trimmedQuery, eraFilter, lessons, topicById, eraById]);

  const eraList = eras.filter((era) => eraFilter === "all" || era.id === eraFilter);

  return (
    <div>
      <div className="flex flex-col gap-4 border-b-2 border-stone-900 pb-6 sm:flex-row sm:items-center sm:justify-between">
        <div className="relative w-full sm:max-w-sm">
          <span className="pointer-events-none absolute left-3 top-1/2 -translate-y-1/2 text-stone-400">
            ⌕
          </span>
          <input
            type="search"
            value={query}
            onChange={(e) => setQuery(e.target.value)}
            placeholder="Search lessons, people, events…"
            className="w-full rounded-sm border border-stone-300 bg-white py-2 pl-9 pr-3 text-sm focus:border-rust-500 focus:outline-none focus:ring-1 focus:ring-rust-500"
          />
        </div>

        <div className="flex flex-wrap gap-2">
          <button
            onClick={() => setEraFilter("all")}
            className={[
              "rounded-sm px-3 py-1 text-xs font-bold uppercase tracking-wide",
              eraFilter === "all"
                ? "bg-stone-900 text-white"
                : "bg-stone-100 text-stone-600 hover:bg-stone-200",
            ].join(" ")}
          >
            All eras
          </button>
          {eras.map((era) => (
            <button
              key={era.id}
              onClick={() => setEraFilter(era.id)}
              className={[
                "rounded-sm px-3 py-1 text-xs font-bold uppercase tracking-wide",
                eraFilter === era.id
                  ? "bg-rust-600 text-white"
                  : "bg-stone-100 text-stone-600 hover:bg-stone-200",
              ].join(" ")}
            >
              {era.title}
            </button>
          ))}
        </div>
      </div>

      {isSearching ? (
        <div className="mt-8">
          <p className="mb-4 text-sm text-stone-500">
            {searchResults.length} result{searchResults.length === 1 ? "" : "s"} for “{query}”
          </p>
          <div className="grid grid-cols-1 gap-5 sm:grid-cols-2 lg:grid-cols-3">
            {searchResults.map(({ lesson, topic, era }) => (
              <ArticleCard
                key={lesson.id}
                href={`/lesson/${lesson.id}`}
                thumbnailUrl={lesson.thumbnailUrl}
                eyebrow={era?.title ?? ""}
                title={lesson.title}
                blurb={topic?.title}
                meta={lesson.channelName}
              />
            ))}
          </div>
          {searchResults.length === 0 && <p className="text-stone-500">No lessons match “{query}”.</p>}
        </div>
      ) : (
        <div className="mt-10 space-y-16">
          {eraList.map((era) => {
            const eraTopics = (topicsByEra.get(era.id) ?? [])
              .map((topic) => ({ topic, topicLessons: lessonsByTopic.get(topic.id) ?? [] }))
              .filter(({ topicLessons }) => topicLessons.length > 0);
            if (eraTopics.length === 0) return null;

            return (
              <section key={era.id} id={`era-${era.id}`} className="scroll-mt-28">
                <div className="flex items-baseline gap-3 border-b border-stone-300 pb-3">
                  <h2 className="font-serif text-3xl font-bold text-stone-900">{era.title}</h2>
                  <span className="text-sm font-medium uppercase tracking-wide text-rust-600">
                    {formatYear(era.startYear)} – {formatYear(era.endYear)}
                  </span>
                </div>
                {era.blurb && <p className="mt-3 max-w-2xl text-stone-600">{era.blurb}</p>}

                <div className="mt-6 grid grid-cols-1 gap-5 sm:grid-cols-2 lg:grid-cols-3">
                  {eraTopics.map(({ topic, topicLessons }) => (
                    <ArticleCard
                      key={topic.id}
                      href={`/lesson/${topicLessons[0].id}`}
                      thumbnailUrl={topicLessons[0].thumbnailUrl}
                      eyebrow={era.title}
                      title={topic.title}
                      blurb={topic.blurb}
                      meta={`${topicLessons.length} lesson${topicLessons.length === 1 ? "" : "s"}`}
                    />
                  ))}
                </div>
              </section>
            );
          })}
        </div>
      )}
    </div>
  );
}
