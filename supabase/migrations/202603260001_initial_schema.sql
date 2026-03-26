create extension if not exists pgcrypto;

create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

create table if not exists public.sources (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  name text not null,
  author text,
  work_title text,
  description text,
  tradition text,
  is_public_domain boolean not null default true,
  source_url text,
  created_at timestamptz not null default now()
);

create table if not exists public.teachings (
  id uuid primary key default gen_random_uuid(),
  source_id uuid not null references public.sources(id) on delete cascade,
  slug text not null unique,
  title text,
  content text not null,
  content_type text not null check (content_type in ('quote', 'passage', 'story', 'koan', 'aphorism')),
  interpretation text not null,
  reflection_question text not null,
  practice_prompt text not null,
  length_label text not null check (length_label in ('short', 'medium', 'long')),
  difficulty_level text not null check (difficulty_level in ('gentle', 'moderate', 'challenging')),
  is_active boolean not null default true,
  public_domain_confidence text not null check (public_domain_confidence in ('high')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.tags (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  tag_type text not null check (tag_type in ('theme', 'mood', 'tone', 'practice', 'depth')),
  created_at timestamptz not null default now()
);

create table if not exists public.teaching_tags (
  id uuid primary key default gen_random_uuid(),
  teaching_id uuid not null references public.teachings(id) on delete cascade,
  tag_id uuid not null references public.tags(id) on delete cascade,
  weight integer not null default 1,
  unique (teaching_id, tag_id)
);

create table if not exists public.teaching_relationships (
  id uuid primary key default gen_random_uuid(),
  from_teaching_id uuid not null references public.teachings(id) on delete cascade,
  to_teaching_id uuid not null references public.teachings(id) on delete cascade,
  relationship_type text not null check (relationship_type in ('related', 'contrast', 'deeper', 'same_theme', 'same_mood')),
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  unique (from_teaching_id, to_teaching_id, relationship_type)
);

create table if not exists public.journeys (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  title text not null,
  description text not null,
  theme_focus text,
  estimated_minutes integer,
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.journey_teachings (
  id uuid primary key default gen_random_uuid(),
  journey_id uuid not null references public.journeys(id) on delete cascade,
  teaching_id uuid not null references public.teachings(id) on delete cascade,
  step_number integer not null,
  step_title text,
  prompt text,
  unique (journey_id, step_number),
  unique (journey_id, teaching_id)
);

create table if not exists public.user_preferences (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null unique,
  preferred_tone text,
  preferred_depth text check (preferred_depth in ('quick', 'balanced', 'deep')),
  favorite_traditions text[] not null default '{}',
  favorite_themes text[] not null default '{}',
  favorite_moods text[] not null default '{}',
  onboarding_complete boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.saved_teachings (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null,
  teaching_id uuid not null references public.teachings(id) on delete cascade,
  created_at timestamptz not null default now(),
  unique (user_id, teaching_id)
);

create table if not exists public.journal_entries (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null,
  teaching_id uuid references public.teachings(id) on delete set null,
  prompt text,
  body text not null,
  mood text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.daily_surfaces (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null,
  teaching_id uuid not null references public.teachings(id) on delete cascade,
  surfaced_on date not null,
  surface_type text not null default 'daily' check (surface_type in ('daily', 'guide', 'journey', 'related', 'contrast')),
  unique (user_id, surfaced_on, surface_type)
);

create table if not exists public.guidance_sessions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null,
  selected_mood text not null,
  selected_tone text,
  selected_depth text check (selected_depth in ('quick', 'balanced', 'deep')),
  returned_teaching_id uuid references public.teachings(id) on delete set null,
  created_at timestamptz not null default now()
);

create table if not exists public.teaching_views (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null,
  teaching_id uuid not null references public.teachings(id) on delete cascade,
  view_context text not null check (view_context in ('home', 'guide', 'explore', 'saved', 'journey', 'detail')),
  created_at timestamptz not null default now()
);

create table if not exists public.journey_progress (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null,
  journey_id uuid not null references public.journeys(id) on delete cascade,
  current_step integer not null default 1 check (current_step > 0),
  completed_step_count integer not null default 0 check (completed_step_count >= 0),
  last_teaching_id uuid references public.teachings(id) on delete set null,
  started_at timestamptz not null default now(),
  completed_at timestamptz,
  updated_at timestamptz not null default now(),
  unique (user_id, journey_id)
);

create index if not exists teachings_source_active_idx on public.teachings(source_id, is_active);
create index if not exists teaching_tags_teaching_idx on public.teaching_tags(teaching_id);
create index if not exists teaching_tags_tag_idx on public.teaching_tags(tag_id);
create index if not exists teaching_relationships_from_idx on public.teaching_relationships(from_teaching_id);
create index if not exists teaching_relationships_to_idx on public.teaching_relationships(to_teaching_id);
create index if not exists journey_teachings_journey_idx on public.journey_teachings(journey_id, step_number);
create index if not exists saved_teachings_user_idx on public.saved_teachings(user_id, created_at desc);
create index if not exists journal_entries_user_idx on public.journal_entries(user_id, created_at desc);
create index if not exists daily_surfaces_user_idx on public.daily_surfaces(user_id, surfaced_on desc);
create index if not exists guidance_sessions_user_idx on public.guidance_sessions(user_id, created_at desc);
create index if not exists teaching_views_user_idx on public.teaching_views(user_id, created_at desc);
create index if not exists journey_progress_user_idx on public.journey_progress(user_id, updated_at desc);

drop trigger if exists teachings_set_updated_at on public.teachings;
create trigger teachings_set_updated_at
before update on public.teachings
for each row execute procedure public.set_updated_at();

drop trigger if exists journeys_set_updated_at on public.journeys;
create trigger journeys_set_updated_at
before update on public.journeys
for each row execute procedure public.set_updated_at();

drop trigger if exists user_preferences_set_updated_at on public.user_preferences;
create trigger user_preferences_set_updated_at
before update on public.user_preferences
for each row execute procedure public.set_updated_at();

drop trigger if exists journal_entries_set_updated_at on public.journal_entries;
create trigger journal_entries_set_updated_at
before update on public.journal_entries
for each row execute procedure public.set_updated_at();

drop trigger if exists journey_progress_set_updated_at on public.journey_progress;
create trigger journey_progress_set_updated_at
before update on public.journey_progress
for each row execute procedure public.set_updated_at();

alter table public.sources enable row level security;
alter table public.teachings enable row level security;
alter table public.tags enable row level security;
alter table public.teaching_tags enable row level security;
alter table public.teaching_relationships enable row level security;
alter table public.journeys enable row level security;
alter table public.journey_teachings enable row level security;
alter table public.user_preferences enable row level security;
alter table public.saved_teachings enable row level security;
alter table public.journal_entries enable row level security;
alter table public.daily_surfaces enable row level security;
alter table public.guidance_sessions enable row level security;
alter table public.teaching_views enable row level security;
alter table public.journey_progress enable row level security;

drop policy if exists "public read sources" on public.sources;
create policy "public read sources" on public.sources
for select to anon, authenticated using (true);

drop policy if exists "public read teachings" on public.teachings;
create policy "public read teachings" on public.teachings
for select to anon, authenticated using (true);

drop policy if exists "public read tags" on public.tags;
create policy "public read tags" on public.tags
for select to anon, authenticated using (true);

drop policy if exists "public read teaching tags" on public.teaching_tags;
create policy "public read teaching tags" on public.teaching_tags
for select to anon, authenticated using (true);

drop policy if exists "public read teaching relationships" on public.teaching_relationships;
create policy "public read teaching relationships" on public.teaching_relationships
for select to anon, authenticated using (true);

drop policy if exists "public read journeys" on public.journeys;
create policy "public read journeys" on public.journeys
for select to anon, authenticated using (true);

drop policy if exists "public read journey teachings" on public.journey_teachings;
create policy "public read journey teachings" on public.journey_teachings
for select to anon, authenticated using (true);

drop policy if exists "user preferences own rows" on public.user_preferences;
create policy "user preferences own rows" on public.user_preferences
for all to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

drop policy if exists "saved teachings own rows" on public.saved_teachings;
create policy "saved teachings own rows" on public.saved_teachings
for all to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

drop policy if exists "journal entries own rows" on public.journal_entries;
create policy "journal entries own rows" on public.journal_entries
for all to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

drop policy if exists "daily surfaces own rows" on public.daily_surfaces;
create policy "daily surfaces own rows" on public.daily_surfaces
for all to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

drop policy if exists "guidance sessions own rows" on public.guidance_sessions;
create policy "guidance sessions own rows" on public.guidance_sessions
for all to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

drop policy if exists "teaching views own rows" on public.teaching_views;
create policy "teaching views own rows" on public.teaching_views
for all to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

drop policy if exists "journey progress own rows" on public.journey_progress;
create policy "journey progress own rows" on public.journey_progress
for all to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);
