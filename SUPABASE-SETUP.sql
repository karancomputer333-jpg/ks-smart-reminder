create table if not exists public.ks_reminder_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  tasks jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.ks_reminder_data enable row level security;
drop policy if exists "Users can read own KS reminder data" on public.ks_reminder_data;
create policy "Users can read own KS reminder data" on public.ks_reminder_data for select to authenticated using (auth.uid() = user_id);
drop policy if exists "Users can insert own KS reminder data" on public.ks_reminder_data;
create policy "Users can insert own KS reminder data" on public.ks_reminder_data for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "Users can update own KS reminder data" on public.ks_reminder_data;
create policy "Users can update own KS reminder data" on public.ks_reminder_data for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
