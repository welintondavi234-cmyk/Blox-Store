-- NEONX STORE: execute este arquivo no SQL Editor do Supabase.
-- Admin: welintondavi234@gmail.com (use este mesmo e-mail na conta autenticada).
create extension if not exists pgcrypto;

create table if not exists public.products (
 id uuid primary key default gen_random_uuid(),
 name text not null,
 description text not null default '',
 price numeric(10,2) not null check (price > 0),
 category text not null check (category in ('robux','blox','acessorios')),
 image_url text,
 active boolean not null default true,
 created_at timestamptz not null default now()
);
alter table public.products enable row level security;

create policy "Public can view active products" on public.products
 for select using (active = true or lower(coalesce(auth.jwt()->>'email','')) = 'welintondavi234@gmail.com');
create policy "Admin can insert products" on public.products
 for insert with check (lower(coalesce(auth.jwt()->>'email','')) = 'welintondavi234@gmail.com');
create policy "Admin can update products" on public.products
 for update using (lower(coalesce(auth.jwt()->>'email','')) = 'welintondavi234@gmail.com')
 with check (lower(coalesce(auth.jwt()->>'email','')) = 'welintondavi234@gmail.com');

create table if not exists public.orders (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 items jsonb not null,
 total numeric(10,2) not null check (total >= 0),
 status text not null default 'Recebido',
 created_at timestamptz not null default now()
);
alter table public.orders enable row level security;
create policy "Customers read own orders, admin reads all" on public.orders
 for select using (auth.uid() = user_id or lower(coalesce(auth.jwt()->>'email','')) = 'welintondavi234@gmail.com');
create policy "Authenticated customers create own orders" on public.orders
 for insert with check (auth.uid() = user_id);

insert into storage.buckets (id,name,public,file_size_limit,allowed_mime_types)
values ('product-images','product-images',true,5242880,array['image/jpeg','image/png','image/webp'])
on conflict (id) do nothing;

create policy "Public can view product images" on storage.objects
 for select using (bucket_id = 'product-images');
create policy "Only store admin uploads product images" on storage.objects
 for insert to authenticated
 with check (bucket_id = 'product-images' and lower(coalesce(auth.jwt()->>'email','')) = 'welintondavi234@gmail.com');
create policy "Only store admin updates product images" on storage.objects
 for update to authenticated
 using (bucket_id = 'product-images' and lower(coalesce(auth.jwt()->>'email','')) = 'welintondavi234@gmail.com')
 with check (bucket_id = 'product-images' and lower(coalesce(auth.jwt()->>'email','')) = 'welintondavi234@gmail.com');
