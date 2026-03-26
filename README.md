# Wayfinder

Wayfinder is a calm Flutter wisdom app backed by Supabase. It is designed to help someone in a specific moment with one carefully chosen teaching, a plain-English interpretation, one reflection question, and one tiny practice.

The app is intentionally minimal and grounded. It avoids social features, gamification pressure, and vague spiritual copy.

## Stack

- Flutter
- Riverpod
- GoRouter
- Freezed + json_serializable
- Supabase Flutter SDK
- Supabase Postgres with SQL migrations and RLS

## Public-Domain-Only Policy

Wayfinder only includes texts drawn from clearly public-domain sources. If a source or translation is even slightly ambiguous, it should be excluded.

Included seed content is curated from clearly old/public sources such as:

- James Legge's *The Tao Teh King*
- Herbert Giles' *Chuang Tzu: Mystic, Moralist, and Social Reformer*
- George Long's *Thoughts of Marcus Aurelius*
- George Long's *A Selection from the Discourses of Epictetus*
- Aubrey Stewart's *Minor Dialogues, Together With the Dialogue on Clemency*
- Kaiten Nukariya's *The Religion of the Samurai*

Modern copyrighted teachers, transcripts, and paraphrases are intentionally excluded.

## Project Layout

```text
lib/
  app/
  core/
  data/
  features/
supabase/
  bootstrap.sql
  content/
  migrations/
tool/
```

## Running The App

Flutter is not assumed to be globally installed on `PATH`. The repo includes helper scripts:

- `tool/flutterw.cmd`
- `tool/flutter_analyze.cmd`
- `tool/flutter_test.cmd`

By default those wrappers look for Flutter at:

```text
C:\Users\mmdyl\Programming\freestyle_dojo_flutter\.tools\flutter
```

If your SDK lives elsewhere, set `WAYFINDER_FLUTTER_SDK` first.

### Local env file

Create a local `.env` file in the project root by copying `.env.example` and filling in your Supabase values:

```text
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_ANON_KEY=your-anon-key
```

`.env` is gitignored. The Flutter wrapper will automatically convert those values into Dart defines for `run` and `build`.

### Install dependencies

```powershell
cmd /c tool\flutterw.cmd pub get
```

### Run locally

```powershell
cmd /c tool\flutterw.cmd run
```

Without a configured `.env` file, the app starts in local preview mode and reads the bundled seed catalog from `supabase/content/seed_content.json`.

## Supabase Setup

The app still uses compile-time Dart defines internally, but `tool\flutterw.cmd` now supplies them from your local `.env` file for `run` and `build`.

If you want to bypass the env file, you can still pass them manually:

```powershell
cmd /c tool\flutterw.cmd run --dart-define=SUPABASE_URL=https://your-project.supabase.co --dart-define=SUPABASE_ANON_KEY=your-anon-key
```

The app uses anonymous-first auth. On launch it will create or restore an anonymous Supabase session and then load `user_preferences`.

### Direct database bootstrap

Because the generated seed file is now large, the easiest reliable setup path is to run it directly against Supabase Postgres instead of pasting it into the SQL editor.

Add a direct database connection string to your local `.env`:

```text
SUPABASE_DB_URL=postgresql://postgres:your-db-password@db.your-project-ref.supabase.co:5432/postgres
```

You can find this in Supabase under `Connect` or `Settings -> Database`, using the direct connection string for your project.

Install the tiny Node helper dependency:

```powershell
npm install
```

Then run the schema migration and bootstrap in one shot:

```powershell
npm run db:bootstrap
```

That command executes:

- `supabase/migrations/202603260001_initial_schema.sql`
- `supabase/bootstrap.sql`

in order, using the direct Postgres connection from `.env`.

## Migrations

Primary schema migration:

```text
supabase/migrations/202603260001_initial_schema.sql
```

This migration creates:

- content tables
- journeys and journey progress
- user-owned tables
- updated-at triggers
- indexes for common lookups
- row-level security policies

Apply it with your preferred Supabase workflow, for example:

```powershell
supabase db reset
```

or by running `npm run db:bootstrap` with `SUPABASE_DB_URL` configured.

## Seed Content

The seed source-of-truth is split into smaller raw files:

```text
supabase/content/raw/
```

Generated outputs:

- `supabase/content/seed_content.json`
- `supabase/bootstrap.sql`

Regenerate them with:

```powershell
node tool\generate_bootstrap.mjs
```

`bootstrap.sql` is written to be idempotent where practical by relying on unique slugs and names plus `ON CONFLICT` updates.

### Load the bootstrap

Run `supabase/bootstrap.sql` after the schema migration, or just use `npm run db:bootstrap`. It inserts:

- sources
- tags
- teachings
- teaching tags
- teaching relationships
- journeys
- journey teachings

## Testing And Analysis

Static analysis:

```powershell
cmd /c tool\flutter_analyze.cmd
```

Tests:

```powershell
cmd /c tool\flutter_test.cmd
```

## Notes

- The current seed set is intentionally curated and smaller than the eventual target range. It is structured so more verified public-domain teachings can be added without changing app code.
- Recommendation logic lives in Dart, not Edge Functions or SQL.
- Cached content and lightweight local fallbacks are included so the app remains usable before Supabase is configured.
