-- Seja Forte: tabela onde cada pessoa guarda o próprio progresso.
-- Cole tudo isto no Supabase em SQL Editor > New query e toque em Run.
create table if not exists public.estado (
  user_id uuid primary key references auth.users(id) on delete cascade,
  dados jsonb not null default '{}'::jsonb,
  atualizado timestamptz not null default now()
);
alter table public.estado enable row level security;
drop policy if exists "ler o proprio" on public.estado;
drop policy if exists "criar o proprio" on public.estado;
drop policy if exists "alterar o proprio" on public.estado;
create policy "ler o proprio" on public.estado for select to authenticated using ((select auth.uid()) = user_id);
create policy "criar o proprio" on public.estado for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "alterar o proprio" on public.estado for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
grant usage on schema public to authenticated;
grant select, insert, update on public.estado to authenticated;
revoke all on public.estado from anon;
