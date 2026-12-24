create table public.christmas_wishes (
  id uuid primary key default gen_random_uuid(),
  content text not null check (char_length(btrim(content)) between 1 and 500),
  created_at timestamptz not null default now()
);

alter table public.christmas_wishes enable row level security;
revoke all on table public.christmas_wishes from anon, authenticated;
grant select, insert on table public.christmas_wishes to anon, authenticated;

create policy "Visitors can read anonymous wishes"
  on public.christmas_wishes for select
  to anon, authenticated
  using (true);

create policy "Visitors can submit anonymous wishes"
  on public.christmas_wishes for insert
  to anon, authenticated
  with check (char_length(btrim(content)) between 1 and 500);
