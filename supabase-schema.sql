-- 本機記帳簿：Supabase 雲端同步 schema
-- 在 Supabase SQL Editor 執行。
-- 前端只需要 Project URL 與 publishable/anon key；不要把 service role key 放進網站。

create table if not exists public.local_accounting_books (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.local_accounting_books enable row level security;

grant usage on schema public to anon, authenticated;
grant select, insert, update, delete on public.local_accounting_books to authenticated;

drop policy if exists "local_accounting_books_select_own" on public.local_accounting_books;
create policy "local_accounting_books_select_own"
on public.local_accounting_books
for select
to authenticated
using ((select auth.uid()) = user_id);

drop policy if exists "local_accounting_books_insert_own" on public.local_accounting_books;
create policy "local_accounting_books_insert_own"
on public.local_accounting_books
for insert
to authenticated
with check ((select auth.uid()) = user_id);

drop policy if exists "local_accounting_books_update_own" on public.local_accounting_books;
create policy "local_accounting_books_update_own"
on public.local_accounting_books
for update
to authenticated
using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id);

drop policy if exists "local_accounting_books_delete_own" on public.local_accounting_books;
create policy "local_accounting_books_delete_own"
on public.local_accounting_books
for delete
to authenticated
using ((select auth.uid()) = user_id);

insert into storage.buckets (id, name, public)
values ('local-accounting-receipts', 'local-accounting-receipts', false)
on conflict (id) do nothing;

drop policy if exists "local_accounting_receipts_select_own" on storage.objects;
create policy "local_accounting_receipts_select_own"
on storage.objects
for select
to authenticated
using (
  bucket_id = 'local-accounting-receipts'
  and (select auth.uid())::text = (storage.foldername(name))[1]
);

drop policy if exists "local_accounting_receipts_insert_own" on storage.objects;
create policy "local_accounting_receipts_insert_own"
on storage.objects
for insert
to authenticated
with check (
  bucket_id = 'local-accounting-receipts'
  and (select auth.uid())::text = (storage.foldername(name))[1]
);

drop policy if exists "local_accounting_receipts_update_own" on storage.objects;
create policy "local_accounting_receipts_update_own"
on storage.objects
for update
to authenticated
using (
  bucket_id = 'local-accounting-receipts'
  and (select auth.uid())::text = (storage.foldername(name))[1]
)
with check (
  bucket_id = 'local-accounting-receipts'
  and (select auth.uid())::text = (storage.foldername(name))[1]
);

drop policy if exists "local_accounting_receipts_delete_own" on storage.objects;
create policy "local_accounting_receipts_delete_own"
on storage.objects
for delete
to authenticated
using (
  bucket_id = 'local-accounting-receipts'
  and (select auth.uid())::text = (storage.foldername(name))[1]
);
