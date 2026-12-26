-- VAULTFOLIO: jalankan seluruh SQL ini di Supabase > SQL Editor
create table if not exists public.portfolio_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{"assets":[],"history":[]}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.portfolio_data enable row level security;

revoke all on table public.portfolio_data from anon;
grant select, insert, update, delete on table public.portfolio_data to authenticated;

drop policy if exists "Users can read own portfolio" on public.portfolio_data;
create policy "Users can read own portfolio"
on public.portfolio_data for select
to authenticated
using (auth.uid() = user_id);

drop policy if exists "Users can insert own portfolio" on public.portfolio_data;
create policy "Users can insert own portfolio"
on public.portfolio_data for insert
to authenticated
with check (auth.uid() = user_id);

drop policy if exists "Users can update own portfolio" on public.portfolio_data;
create policy "Users can update own portfolio"
on public.portfolio_data for update
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

drop policy if exists "Users can delete own portfolio" on public.portfolio_data;
create policy "Users can delete own portfolio"
on public.portfolio_data for delete
to authenticated
using (auth.uid() = user_id);
