-- Pegar completo en Supabase > SQL Editor > Run (se puede ejecutar varias veces: borra y recrea todo)

drop trigger if exists on_auth_user_created on auth.users;
drop function if exists public.handle_new_user();
drop table if exists public.expenses;
drop table if exists public.members;
drop function if exists public.is_member();

create table public.members (
  user_id uuid primary key references auth.users(id) on delete cascade,
  name text not null
);

create table public.expenses (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  date date not null default current_date,
  description text not null,
  amount numeric(12,2) not null check (amount > 0),
  currency text not null default 'ARS' check (char_length(currency) = 3),
  paid_by uuid not null references public.members(user_id),
  -- shared: se divide 50/50 | full: el otro debe el monto completo | settlement: pago para saldar deuda
  kind text not null check (kind in ('shared','full','settlement')),
  created_by uuid not null default auth.uid() references public.members(user_id)
);

-- Los dos primeros usuarios que se registren quedan como miembros (el resto no entra)
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  if (select count(*) from public.members) < 2 then
    insert into public.members (user_id, name)
    values (new.id, coalesce(new.raw_user_meta_data->>'name', split_part(new.email,'@',1)));
  end if;
  return new;
end $$;

create trigger on_auth_user_created
after insert on auth.users
for each row execute function public.handle_new_user();

create or replace function public.is_member()
returns boolean language sql security definer stable set search_path = public as $$
  select exists (select 1 from public.members where user_id = auth.uid());
$$;

alter table public.members enable row level security;
alter table public.expenses enable row level security;

create policy "members ven miembros" on public.members
  for select using (public.is_member());

create policy "members ven gastos" on public.expenses
  for select using (public.is_member());
create policy "cada uno carga sus gastos" on public.expenses
  for insert with check (public.is_member() and created_by = auth.uid() and paid_by = auth.uid());
create policy "cada uno edita lo suyo" on public.expenses
  for update using (created_by = auth.uid()) with check (created_by = auth.uid() and paid_by = auth.uid());
create policy "cada uno borra lo suyo" on public.expenses
  for delete using (created_by = auth.uid());

-- Permisos de la API (necesarios porque "Grant API access to new tables automatically" está desmarcado)
grant usage on schema public to authenticated;
grant select on public.members to authenticated;
grant select, insert, update, delete on public.expenses to authenticated;
