# Chronicle

A history learning app built on curated YouTube videos. The lessons are in
time order: **Era > Topic > Lesson**. Each lesson is a YouTube video, or a
clip from a longer video.

The repo includes the full lesson library: 23 eras, 44 topics and 755 lessons.

Stack: Next.js 15 (App Router, TypeScript), PostgreSQL 17, Drizzle ORM and
Tailwind, all running in Docker.

## Quick start

You need [Docker](https://docs.docker.com/get-docker/) with Docker Compose.

```bash
git clone https://github.com/GymPartners/chronicle.git
cd chronicle
cp .env.example .env      # then edit ADMIN_PASSWORD
docker compose up -d --build
```

Open <http://localhost:3000>.

On the first start, the database loads the schema and all lessons from
`db/init/01-chronicle.sql`. This takes a few seconds. It happens only when the
database volume is empty.

## Settings (`.env`)

| Name | Needed for | Notes |
|---|---|---|
| `ADMIN_PASSWORD` | Admin pages at `/admin` | Pick your own password. |
| `YOUTUBE_API_KEY` | Importing new videos in the admin pages | Optional. This is a YouTube Data API v3 key from Google Cloud. You do not need it to watch lessons. |
| `DATABASE_URL` | Running outside Docker only | Docker Compose sets this for the app. |

## Admin

Go to `/admin` and log in with `ADMIN_PASSWORD`.

- **Import:** add one video or a whole playlist from a YouTube URL.
- **Backlog:** sort imported videos into an era and topic, then publish them.

## Run without Docker (development)

```bash
docker compose up -d db   # or use your own PostgreSQL
npm install
npm run dev               # http://localhost:3000
```

The database must hold the schema first. The `db` container loads it on its
first start. With your own PostgreSQL, use `npm run db:migrate` (schema only),
or load `db/init/01-chronicle.sql` with `psql` (schema and lessons).

## Database commands

| Command | What it does |
|---|---|
| `npm run db:generate` | Makes a new migration after you change `src/db/schema.ts`. |
| `npm run db:migrate` | Applies the migrations to the database. |
| `npm run db:seed` | Adds a small demo set (Ancient Rome). Use only on an empty database. |

## Reset the database

This deletes all data, including watch progress. On the next start, the
database loads the full lesson library again.

```bash
docker compose down -v
docker compose up -d
```

## Notes

- Videos play through the YouTube embed player only. The app does not
  download videos.
- Watch progress is kept per lesson, with no user accounts. The app is made
  for one person.

## Licence

Copyright (C) 2026 Gym Partners Ltd.

Chronicle is free software under the
[GNU Affero General Public License v3.0](LICENSE) (AGPL-3.0-only). You can
use, change and share it. If you share a changed version, or run one as a
website or online service, you must make your source code available under the
same licence.

The licence covers the code and the lesson list. The videos belong to their
YouTube channels and are only embedded.
