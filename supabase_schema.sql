-- YouTube Pro VN v4.4 — Supabase Database Schema
-- Chay file nay trong Supabase Dashboard -> SQL Editor -> New Query -> Run

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  avatar_url text,
  updated_at timestamptz default now()
);

create table if not exists public.watch_history (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  video_id text not null,
  title text not null,
  channel text,
  thumbnail text,
  duration text,
  watched_at timestamptz default now(),
  unique(user_id, video_id)
);

create table if not exists public.saved_videos (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  video_id text not null,
  title text not null,
  channel text,
  thumbnail text,
  duration text,
  saved_at timestamptz default now(),
  unique(user_id, video_id)
);

create table if not exists public.subscriptions (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  channel_name text not null,
  channel_avatar text,
  subscribed_at timestamptz default now(),
  unique(user_id, channel_name)
);

alter table public.profiles enable row level security;
alter table public.watch_history enable row level security;
alter table public.saved_videos enable row level security;
alter table public.subscriptions enable row level security;

create policy "Users manage own profile" on public.profiles
  for all using (auth.uid() = id) with check (auth.uid() = id);

create policy "Users manage own history" on public.watch_history
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);

create policy "Users manage own saved_videos" on public.saved_videos
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);

create policy "Users manage own subscriptions" on public.subscriptions
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
