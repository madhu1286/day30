-- Run this once in Supabase: SQL Editor -> New query -> paste -> Run
create table if not exists public.day30_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.day30_data enable row level security;

create policy "read own data"   on public.day30_data for select using (auth.uid() = user_id);
create policy "insert own data" on public.day30_data for insert with check (auth.uid() = user_id);
create policy "update own data" on public.day30_data for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "delete own data" on public.day30_data for delete using (auth.uid() = user_id);
