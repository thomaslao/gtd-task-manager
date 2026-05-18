# Supabase Setup

This app now uses Supabase as the source of truth. Tasks and daily goals are loaded from Supabase after connection. They are not read from local task storage.

## 1. Create Table

Run this in Supabase SQL Editor:

```sql
create table if not exists public.gtd_sync (
  user_id text primary key,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
```

## 2. Simple Personal-Use RLS Policy

For personal testing:

```sql
alter table public.gtd_sync enable row level security;

create policy "Allow anon GTD sync"
on public.gtd_sync
for all
to anon
using (true)
with check (true);
```

This is convenient for personal use, but it is not suitable for a public multi-user app. For public use, add Supabase Auth and restrict rows by `auth.uid()`.

## 3. App Behavior

First connection:

- Open Cloud Sync.
- Enter Supabase Project URL.
- Enter Supabase anon key.
- Enter user ID when prompted.
- Click Connect Cloud.

After that, the app saves the connection settings in this browser and auto-connects on startup.

After auto-connect, the app loads the online Supabase data and uses that as the active data. Edits are pushed back to Supabase when connected.
