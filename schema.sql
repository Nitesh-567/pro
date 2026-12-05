-- NK Smart Restaurant: starter production database schema
-- Run in Supabase SQL Editor. Enable Row Level Security before production launch.
create extension if not exists pgcrypto;

create table if not exists public.restaurant_settings (
  id uuid primary key default gen_random_uuid(),
  restaurant_name text not null default 'NK Restaurant',
  currency text not null default 'INR',
  created_at timestamptz not null default now()
);

create table if not exists public.dining_tables (
  id uuid primary key default gen_random_uuid(),
  table_number text not null unique,
  is_active boolean not null default true,
  qr_token uuid not null unique default gen_random_uuid()
);

create table if not exists public.menu_categories (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  sort_order int not null default 0
);

create table if not exists public.menu_items (
  id uuid primary key default gen_random_uuid(),
  category_id uuid references public.menu_categories(id) on delete set null,
  name text not null,
  description text,
  price_paise int not null check (price_paise >= 0),
  image_url text,
  is_vegetarian boolean not null default true,
  is_available boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  order_number bigint generated always as identity,
  table_id uuid references public.dining_tables(id),
  customer_name text,
  status text not null default 'received'
    check (status in ('received','accepted','preparing','ready','served','cancelled')),
  subtotal_paise int not null default 0,
  tax_paise int not null default 0,
  total_paise int not null default 0,
  notes text,
  created_at timestamptz not null default now()
);

create table if not exists public.order_items (
  id uuid primary key default gen_random_uuid(),
  order_id uuid not null references public.orders(id) on delete cascade,
  menu_item_id uuid references public.menu_items(id),
  item_name_snapshot text not null,
  unit_price_paise int not null,
  quantity int not null check (quantity > 0),
  special_instructions text
);

create table if not exists public.service_requests (
  id uuid primary key default gen_random_uuid(),
  table_id uuid references public.dining_tables(id),
  request_type text not null check (request_type in ('waiter','water','bill','manager','other')),
  message text,
  status text not null default 'pending' check (status in ('pending','acknowledged','resolved')),
  created_at timestamptz not null default now()
);

create table if not exists public.payments (
  id uuid primary key default gen_random_uuid(),
  order_id uuid references public.orders(id),
  provider text not null default 'razorpay',
  provider_payment_id text,
  amount_paise int not null,
  status text not null default 'pending' check (status in ('pending','paid','failed','refunded')),
  created_at timestamptz not null default now()
);

-- IMPORTANT SECURITY TODO:
-- 1. Enable RLS on every table.
-- 2. Customers must only read active menu items and create orders/service requests
--    through a trusted server/Edge Function that validates table QR tokens and prices.
-- 3. Never expose the Supabase service_role key in browser code.
-- 4. Admin writes/reads require authenticated staff roles.
-- 5. Payment status must only be updated after verified payment-provider webhooks.
