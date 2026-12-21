-- Execute no SQL Editor do SEU projeto Supabase.
create table if not exists public.life_records (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
 module text not null check (char_length(module) between 1 and 50),
 data jsonb not null default '{}'::jsonb check (jsonb_typeof(data) = 'object'),
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
create index if not exists life_records_owner_module on public.life_records(user_id,module);
alter table public.life_records enable row level security;
revoke all on public.life_records from anon;
grant select,insert,update,delete on public.life_records to authenticated;
drop policy if exists life_select on public.life_records;
create policy life_select on public.life_records for select to authenticated using ((select auth.uid()) = user_id);
drop policy if exists life_insert on public.life_records;
create policy life_insert on public.life_records for insert to authenticated with check ((select auth.uid()) = user_id);
drop policy if exists life_update on public.life_records;
create policy life_update on public.life_records for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
drop policy if exists life_delete on public.life_records;
create policy life_delete on public.life_records for delete to authenticated using ((select auth.uid()) = user_id);
