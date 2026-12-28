-- Rent home find — Web Push subscriptions
-- Run in Supabase SQL Editor (project rent-home-find).
-- One row per installed device/browser push subscription.

create table if not exists public.push_subscriptions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users (id) on delete cascade,
  endpoint text not null unique,
  p256dh text not null,
  auth text not null,
  created_at timestamptz not null default now()
);

alter table public.push_subscriptions enable row level security;

-- Own rows: a signed-in user manages only their own subscriptions.
drop policy if exists push_select_own on public.push_subscriptions;
create policy push_select_own on public.push_subscriptions
  for select to authenticated using (auth.uid() = user_id);

drop policy if exists push_insert_own on public.push_subscriptions;
create policy push_insert_own on public.push_subscriptions
  for insert to authenticated with check (auth.uid() = user_id);

drop policy if exists push_update_own on public.push_subscriptions;
create policy push_update_own on public.push_subscriptions
  for update to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists push_delete_own on public.push_subscriptions;
create policy push_delete_own on public.push_subscriptions
  for delete to authenticated using (auth.uid() = user_id);

-- The hourly send script has no user session / service-role key, so it reads
-- endpoints with the public anon key. Listing endpoints + subscription keys
-- alone cannot send a push: sending requires the VAPID private key, which is
-- never in this repo or the site. Accepted trade-off, noted in README.
drop policy if exists push_select_anon on public.push_subscriptions;
create policy push_select_anon on public.push_subscriptions
  for select to anon using (true);

grant select, insert, update, delete on public.push_subscriptions to authenticated;
grant select on public.push_subscriptions to anon;
