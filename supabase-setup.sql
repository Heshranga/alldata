-- My Finance: secure per-user cloud storage
-- Run this whole script in Supabase Dashboard > SQL Editor > New query.

create table if not exists public.my_finance_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{"version":1,"accounts":[],"transactions":[],"bills":[],"events":[],"activities":[]}'::jsonb,
  updated_at timestamptz not null default now(),
  constraint my_finance_data_version_check check ((data->>'version') = '1')
);

alter table public.my_finance_data enable row level security;

-- A signed-in user can read only their own finance record.
drop policy if exists "Users can read their own finance data" on public.my_finance_data;
create policy "Users can read their own finance data"
  on public.my_finance_data for select
  to authenticated
  using (auth.uid() = user_id);

-- A signed-in user can create only a row owned by their auth user id.
drop policy if exists "Users can insert their own finance data" on public.my_finance_data;
create policy "Users can insert their own finance data"
  on public.my_finance_data for insert
  to authenticated
  with check (auth.uid() = user_id);

-- A signed-in user can update only their own row.
drop policy if exists "Users can update their own finance data" on public.my_finance_data;
create policy "Users can update their own finance data"
  on public.my_finance_data for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

-- No delete policy is intentionally provided by the app.
-- The public anon key cannot read or write this table because policies target authenticated users only.
