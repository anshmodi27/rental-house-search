-- Rent home find: saved homes in Supabase (run once in Supabase SQL Editor)
create table if not exists public.saved_homes (
  user_id uuid not null references auth.users(id) on delete cascade,
  listing_id text not null,
  created_at timestamptz not null default now(),
  primary key (user_id, listing_id)
);
alter table public.saved_homes enable row level security;
drop policy if exists "own saved select" on public.saved_homes;
drop policy if exists "own saved insert" on public.saved_homes;
drop policy if exists "own saved delete" on public.saved_homes;
create policy "own saved select" on public.saved_homes
  for select using (auth.uid() = user_id);
create policy "own saved insert" on public.saved_homes
  for insert with check (auth.uid() = user_id);
create policy "own saved delete" on public.saved_homes
  for delete using (auth.uid() = user_id);
