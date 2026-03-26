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

### Install dependencies

```powershell
cmd /c tool\flutterw.cmd pub get
```

### Run locally

```powershell
cmd /c tool\flutterw.cmd run
```

Without Supabase env vars, the app starts in local preview mode and reads the bundled seed catalog from `supabase/content/seed_content.json`.

## Supabase Setup

Pass Supabase credentials as Dart defines:

```powershell
cmd /c tool\flutterw.cmd run --dart-define=SUPABASE_URL=https://your-project.supabase.co --dart-define=SUPABASE_ANON_KEY=your-anon-key
```

The app uses anonymous-first auth. On launch it will create or restore an anonymous Supabase session and then load `user_preferences`.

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

or by executing the SQL in the Supabase SQL editor.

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

Run `supabase/bootstrap.sql` after the schema migration. It inserts:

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
