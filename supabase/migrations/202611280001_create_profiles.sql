create table public.profiles (
  id uuid primary key default gen_random_uuid(),
  display_name text not null,
  email text not null,
  listed boolean not null default false
);

alter table public.profiles enable row level security;
create policy "Browse listed profiles" on public.profiles
  for select to anon using (listed);

grant select on public.profiles to anon;
