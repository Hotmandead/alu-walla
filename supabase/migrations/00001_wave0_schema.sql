-- Wave 0 remote SoR stubs (Supabase Postgres)
-- Apply in a real Supabase project when ready. Placeholders only in app config.
-- Conflict policy (app-enforced): provider wins inventory; stall wins own orders + pin.

-- profiles (extends auth.users via id = auth.uid())
create table if not exists public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  role text not null check (role in ('provider', 'stall')),
  status text not null default 'active' check (status in ('active', 'blocked')),
  oauth_provider text not null check (oauth_provider in ('google', 'facebook')),
  oauth_subject text not null,
  email text,
  display_name text,
  stall_pseudonym text unique,
  pin_lat double precision,
  pin_lng double precision,
  pin_address_label text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.inventory_lines (
  id uuid primary key default gen_random_uuid(),
  provider_id uuid not null references public.profiles (id),
  quality_preset_key text not null check (quality_preset_key in ('high', 'medium', 'type_b')),
  kg numeric not null check (kg >= 0),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
-- Soft retention: keep rows at kg = 0 (auto-hide in clients); no hard delete required.

create table if not exists public.recurring_series (
  id uuid primary key default gen_random_uuid(),
  stall_id uuid not null references public.profiles (id),
  cadence text not null check (cadence in ('hourly', 'daily', 'customNDays')),
  every_n_days int,
  kg numeric not null check (kg > 0),
  quality_preset_key text not null check (quality_preset_key in ('high', 'medium', 'type_b')),
  status text not null default 'active' check (status in ('active', 'paused', 'cancelled')),
  next_needed_by timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.stall_orders (
  id uuid primary key default gen_random_uuid(),
  stall_id uuid not null references public.profiles (id),
  stall_pseudonym text not null,
  kg numeric not null check (kg > 0),
  quality_preset_key text not null check (quality_preset_key in ('high', 'medium', 'type_b')),
  needed_by timestamptz not null,
  status text not null default 'pending'
    check (status in ('pending', 'dispatched', 'delivered', 'cancelled')),
  pin_lat double precision not null,
  pin_lng double precision not null,
  pin_address_label text,
  series_id uuid references public.recurring_series (id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  cancelled_at timestamptz
);

-- RLS / OAuth policies: add when wiring Auth (Wave 1 / J0). Not enabled here.
