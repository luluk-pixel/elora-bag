-- Jalankan sekali di Neon SQL Editor.
create table if not exists products (
  id text primary key,
  price integer,
  promo_price integer,
  stock jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
create table if not exists orders (
  id text primary key,
  created_at timestamptz not null default now(),
  status text not null default 'Menunggu Pembayaran',
  customer_name text,
  whatsapp text,
  total integer,
  payload jsonb not null
);
create table if not exists admin_config (
  id integer primary key check (id = 1),
  token_hash text not null,
  updated_at timestamptz not null default now()
);
