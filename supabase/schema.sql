-- Proof-of-concept starter schema. Review before production use.
create type public.user_role as enum ('artist','customer','admin');
create type public.review_status as enum ('draft','submitted','changes_required','approved','declined','archived');

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  role public.user_role not null,
  full_name text,
  phone text,
  created_at timestamptz not null default now()
);

create table public.organisations (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  organisation_type text,
  region text,
  created_at timestamptz not null default now()
);

create table public.artist_profiles (
  user_id uuid primary key references public.profiles(id) on delete cascade,
  headline text,
  short_bio text,
  full_bio text,
  region text,
  private_website_url text,
  review_status public.review_status not null default 'draft',
  public_visible boolean not null default false
);

create table public.disciplines (
  id uuid primary key default gen_random_uuid(),
  slug text unique not null,
  name text not null,
  description text
);

create table public.artist_disciplines (
  artist_id uuid references public.artist_profiles(user_id) on delete cascade,
  discipline_id uuid references public.disciplines(id) on delete cascade,
  primary key (artist_id, discipline_id)
);

create table public.portfolio_items (
  id uuid primary key default gen_random_uuid(),
  artist_id uuid not null references public.artist_profiles(user_id) on delete cascade,
  image_path text not null,
  title text,
  description text,
  display_order integer not null default 0
);

create table public.workshop_packages (
  id uuid primary key default gen_random_uuid(),
  artist_id uuid not null references public.artist_profiles(user_id) on delete cascade,
  title text not null,
  summary text,
  duration_minutes integer,
  min_group_size integer,
  max_group_size integer,
  delivery_format text,
  review_status public.review_status not null default 'draft',
  public_visible boolean not null default false,
  created_at timestamptz not null default now()
);

create table public.customer_briefs (
  id uuid primary key default gen_random_uuid(),
  organisation_id uuid not null references public.organisations(id),
  created_by uuid not null references public.profiles(id),
  objective text not null,
  region text,
  preferred_dates text,
  group_size integer,
  budget_band text,
  anonymised_summary text,
  status text not null default 'submitted',
  created_at timestamptz not null default now()
);

create table public.opportunity_applications (
  id uuid primary key default gen_random_uuid(),
  brief_id uuid not null references public.customer_briefs(id) on delete cascade,
  artist_id uuid not null references public.artist_profiles(user_id) on delete cascade,
  message text,
  status text not null default 'submitted',
  unique (brief_id, artist_id)
);

create table public.bookings (
  id uuid primary key default gen_random_uuid(),
  organisation_id uuid not null references public.organisations(id),
  artist_id uuid not null references public.artist_profiles(user_id),
  workshop_package_id uuid references public.workshop_packages(id),
  starts_at timestamptz,
  location text,
  status text not null default 'provisional',
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;
alter table public.artist_profiles enable row level security;
alter table public.portfolio_items enable row level security;
alter table public.workshop_packages enable row level security;
alter table public.customer_briefs enable row level security;
alter table public.opportunity_applications enable row level security;
alter table public.bookings enable row level security;

-- Add production RLS policies only after the user roles and admin claims are agreed.
