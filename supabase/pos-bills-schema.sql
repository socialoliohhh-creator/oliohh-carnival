-- =====================================================================
-- Oli Ohh at The Sorbet Soirée : POS / Event Billing
-- Supabase SQL schema. Run in Supabase Dashboard > SQL Editor.
-- =====================================================================

-- Sequence that drives INV-001, INV-002, ... bill numbers
create sequence if not exists public.bill_number_seq start 1;

create table if not exists public.bills (
  id              uuid primary key default gen_random_uuid(),
  bill_number     text not null unique
                  default ('INV-' || lpad(nextval('public.bill_number_seq')::text, 3, '0')),
  customer_name   text not null default '',
  customer_phone  text,
  payment_mode    text not null check (payment_mode in ('UPI', 'Cash', 'Card')),
  -- [{ "code": "10001", "name": "...", "qty": 2, "rate": 267.00,
  --    "gross": 508.58, "cgst": 12.72, "sgst": 12.72, "net": 534.00 }, ...]
  items           jsonb not null default '[]'::jsonb
                  check (jsonb_typeof(items) = 'array'),
  total_gross     numeric(12,2) not null default 0,
  total_cgst      numeric(12,2) not null default 0,
  total_sgst      numeric(12,2) not null default 0,
  grand_total     numeric(12,2) not null default 0,
  created_at      timestamptz not null default now(),
  whatsapp_sent_at timestamptz
);

alter sequence public.bill_number_seq owned by public.bills.bill_number;

create index if not exists bills_created_at_idx on public.bills (created_at desc);

-- ---------------------------------------------------------------------
-- Row Level Security: the anon (publishable) key may insert, select,
-- update and delete. WARNING: anyone with the key can do all four.
-- ---------------------------------------------------------------------
alter table public.bills enable row level security;

drop policy if exists "anon select bills" on public.bills;
drop policy if exists "anon insert bills" on public.bills;
drop policy if exists "anon update bills" on public.bills;
drop policy if exists "anon delete bills" on public.bills;

create policy "anon select bills" on public.bills
  for select to anon, authenticated using (true);
create policy "anon insert bills" on public.bills
  for insert to anon, authenticated with check (true);
create policy "anon update bills" on public.bills
  for update to anon, authenticated using (true) with check (true);
create policy "anon delete bills" on public.bills
  for delete to anon, authenticated using (true);

grant usage on schema public to anon, authenticated;
grant select, insert, update, delete on public.bills to anon, authenticated;
grant usage, select on sequence public.bill_number_seq to anon, authenticated;

-- Added later (safe to re-run)
alter table public.bills add column if not exists whatsapp_sent_at timestamptz;
