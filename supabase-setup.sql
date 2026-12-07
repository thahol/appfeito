-- Cole isto no Supabase: SQL Editor > New query > Run

create table if not exists public.feito_state (
  user_id uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  state jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.feito_state enable row level security;

create policy "feito: ler a propria linha" on public.feito_state
  for select using (auth.uid() = user_id);
create policy "feito: criar a propria linha" on public.feito_state
  for insert with check (auth.uid() = user_id);
create policy "feito: editar a propria linha" on public.feito_state
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- Atualizacao em tempo real entre aparelhos
alter publication supabase_realtime add table public.feito_state;
