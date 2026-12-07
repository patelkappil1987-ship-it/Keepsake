-- Keepsake: Supabase database + private file storage
-- Run the entire script in Supabase Dashboard -> SQL Editor -> New query.

create table if not exists public.keepsake_records (
  user_id uuid not null references auth.users(id) on delete cascade,
  kind text not null check (kind in ('messages','tasks','events','photos','documents')),
  id text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, kind, id)
);

create index if not exists keepsake_records_user_updated_idx
  on public.keepsake_records (user_id, updated_at desc);

alter table public.keepsake_records enable row level security;

drop policy if exists "Keepsake read own records" on public.keepsake_records;
create policy "Keepsake read own records"
  on public.keepsake_records for select
  using (auth.uid() = user_id);

drop policy if exists "Keepsake insert own records" on public.keepsake_records;
create policy "Keepsake insert own records"
  on public.keepsake_records for insert
  with check (auth.uid() = user_id);

drop policy if exists "Keepsake update own records" on public.keepsake_records;
create policy "Keepsake update own records"
  on public.keepsake_records for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Keepsake delete own records" on public.keepsake_records;
create policy "Keepsake delete own records"
  on public.keepsake_records for delete
  using (auth.uid() = user_id);

-- Private bucket for photos and document/chat attachments (50 MB per file).
insert into storage.buckets (id, name, public, file_size_limit)
values ('keepsake-files', 'keepsake-files', false, 52428800)
on conflict (id) do update
set public = false, file_size_limit = 52428800;

drop policy if exists "Keepsake read own files" on storage.objects;
create policy "Keepsake read own files"
  on storage.objects for select
  using (
    bucket_id = 'keepsake-files'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

drop policy if exists "Keepsake upload own files" on storage.objects;
create policy "Keepsake upload own files"
  on storage.objects for insert
  with check (
    bucket_id = 'keepsake-files'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

drop policy if exists "Keepsake update own files" on storage.objects;
create policy "Keepsake update own files"
  on storage.objects for update
  using (
    bucket_id = 'keepsake-files'
    and (storage.foldername(name))[1] = auth.uid()::text
  )
  with check (
    bucket_id = 'keepsake-files'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

drop policy if exists "Keepsake delete own files" on storage.objects;
create policy "Keepsake delete own files"
  on storage.objects for delete
  using (
    bucket_id = 'keepsake-files'
    and (storage.foldername(name))[1] = auth.uid()::text
  );
