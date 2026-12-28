create extension if not exists pgcrypto;
create table if not exists public.households(
 id uuid primary key default gen_random_uuid(),
 name text not null default 'Our homes',
 join_code text not null unique default upper(substr(md5(random()::text),1,6)),
 created_by uuid references auth.users(id),
 created_at timestamptz default now());
create table if not exists public.household_members(
 household_id uuid references public.households(id) on delete cascade,
 user_id uuid references auth.users(id) on delete cascade,
 display_name text,
 created_at timestamptz default now(),
 primary key(household_id,user_id));
create table if not exists public.shared_saved(
 household_id uuid references public.households(id) on delete cascade,
 listing_id text not null,
 added_by uuid references auth.users(id),
 added_by_name text,
 note text,
 status text default 'shortlisted',
 created_at timestamptz default now(),
 primary key(household_id,listing_id));
create table if not exists public.shared_votes(
 household_id uuid references public.households(id) on delete cascade,
 listing_id text not null,
 user_id uuid references auth.users(id) on delete cascade,
 vote int not null check(vote in (-1,1)),
 primary key(household_id,listing_id,user_id));
alter table public.households enable row level security;
alter table public.household_members enable row level security;
alter table public.shared_saved enable row level security;
alter table public.shared_votes enable row level security;
create or replace function public.is_member(h uuid) returns boolean language sql security definer stable as $$
 select exists(select 1 from public.household_members where household_id=h and user_id=auth.uid()) $$;
drop policy if exists hh_select on public.households;
create policy hh_select on public.households for select using(public.is_member(id));
drop policy if exists hm_select on public.household_members;
create policy hm_select on public.household_members for select using(public.is_member(household_id));
drop policy if exists ss_all on public.shared_saved;
create policy ss_all on public.shared_saved for all using(public.is_member(household_id)) with check(public.is_member(household_id));
drop policy if exists sv_all on public.shared_votes;
create policy sv_all on public.shared_votes for all using(public.is_member(household_id)) with check(public.is_member(household_id) and user_id=auth.uid());
grant select on public.households,public.household_members to authenticated;
grant select,insert,update,delete on public.shared_saved,public.shared_votes to authenticated;
create or replace function public.create_household(p_name text,p_display text)
returns table(id uuid,join_code text,name text) language plpgsql security definer as $$
declare h public.households;
begin
 insert into public.households(name,created_by) values(coalesce(nullif(p_name,''),'Our homes'),auth.uid()) returning * into h;
 insert into public.household_members values(h.id,auth.uid(),p_display);
 return query select h.id,h.join_code,h.name;
end $$;
create or replace function public.join_household(p_code text,p_display text)
returns table(id uuid,join_code text,name text) language plpgsql security definer as $$
declare h public.households;
begin
 select * into h from public.households hh where hh.join_code=upper(trim(p_code));
 if h.id is null then raise exception 'Invalid join code'; end if;
 insert into public.household_members values(h.id,auth.uid(),p_display)
  on conflict(household_id,user_id) do update set display_name=excluded.display_name;
 return query select h.id,h.join_code,h.name;
end $$;
revoke execute on function public.create_household(text,text),public.join_household(text,text) from public, anon;
grant execute on function public.create_household(text,text),public.join_household(text,text) to authenticated;
