-- Run this entire script in Supabase SQL Editor.
create table if not exists public.owners (
 id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
 name text not null, phone text, contribution numeric(14,2) not null default 0, created_at timestamptz not null default now()
);
create table if not exists public.customers (
 id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
 name text not null, phone text, address text, loan_type text not null check (loan_type in ('Flat','Personal')),
 principal numeric(14,2) not null, rate numeric(8,3) not null default 0, given_date date not null, due_date date not null,
 daily_penalty numeric(14,2) not null default 0, created_at timestamptz not null default now()
);
create table if not exists public.emis (
 id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
 customer_id uuid not null references public.customers(id) on delete cascade, amount numeric(14,2) not null,
 due_date date not null, created_at timestamptz not null default now()
);
create table if not exists public.payments (
 id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
 customer_id uuid not null references public.customers(id) on delete cascade, customer_name text not null,
 amount numeric(14,2) not null, paid_date date not null, created_at timestamptz not null default now()
);
alter table public.owners enable row level security;
alter table public.customers enable row level security;
alter table public.emis enable row level security;
alter table public.payments enable row level security;
create policy "owners own rows" on public.owners for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "customers own rows" on public.customers for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "emis own rows" on public.emis for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "payments own rows" on public.payments for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
