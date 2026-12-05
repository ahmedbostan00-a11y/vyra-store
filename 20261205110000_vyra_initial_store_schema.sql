-- Schema iniziale VYRA per Supabase. Eseguire nel SQL Editor.
create extension if not exists pgcrypto;
create table if not exists public.profiles(id uuid primary key references auth.users(id) on delete cascade,email text,role text not null default 'customer' check(role in('customer','admin')),created_at timestamptz default now());
create table if not exists public.products(id uuid primary key default gen_random_uuid(),name text not null,category text not null,price numeric(10,2) not null check(price>=0),image_url text not null,stock integer not null default 0,sizes text[] not null default '{}',active boolean not null default true,created_at timestamptz default now());
create table if not exists public.orders(id text primary key,user_id uuid references auth.users(id) on delete set null,customer_name text not null,email text not null,phone text not null,address text not null,city text not null,postal_code text not null,total numeric(10,2) not null,status text not null default 'Nuovo',items jsonb not null default '[]',created_at timestamptz default now());
create or replace function public.is_admin() returns boolean language sql stable security definer set search_path=public as $$ select exists(select 1 from public.profiles where id=auth.uid() and role='admin'); $$;
alter table public.profiles enable row level security; alter table public.products enable row level security; alter table public.orders enable row level security;
create policy "profile self or admin" on public.profiles for select to authenticated using(id=auth.uid() or public.is_admin());
create policy "read active products" on public.products for select to anon,authenticated using(active=true or public.is_admin());
create policy "admin insert products" on public.products for insert to authenticated with check(public.is_admin());
create policy "admin update products" on public.products for update to authenticated using(public.is_admin()) with check(public.is_admin());
create policy "admin read orders" on public.orders for select to authenticated using(public.is_admin());
create policy "create order demo" on public.orders for insert to anon,authenticated with check(user_id is null or user_id=auth.uid());
create policy "admin update orders" on public.orders for update to authenticated using(public.is_admin()) with check(public.is_admin());
create or replace function public.new_profile() returns trigger language plpgsql security definer set search_path=public as $$ begin insert into public.profiles(id,email,role) values(new.id,new.email,'customer') on conflict(id) do nothing; return new; end; $$;
drop trigger if exists auth_user_profile on auth.users;
create trigger auth_user_profile after insert on auth.users for each row execute procedure public.new_profile();
-- Dopo aver creato il tuo account, assegna manualmente il ruolo admin:
-- update public.profiles set role='admin' where email='LA_TUA_EMAIL';
