-- SJC Leo Hub: initial database schema
-- Run only after creating the Supabase project and reviewing the policies.

create type public.club_role as enum (
  'member',
  'chairperson',
  'secretary',
  'treasurer',
  'president',
  'director_media_it',
  'teacher_in_charge'
);

create type public.project_status as enum (
  'draft',
  'submitted',
  'approved',
  'in_progress',
  'completed',
  'closed',
  'rejected'
);

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null,
  role public.club_role not null default 'member',
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create table public.projects (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  description text not null,
  avenue text,
  chairperson_id uuid not null references public.profiles(id),
  status public.project_status not null default 'draft',
  is_public boolean not null default false,
  public_approved_by uuid references public.profiles(id),
  public_approved_at timestamptz,
  start_date date,
  end_date date,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint public_visibility_requires_approval
    check (is_public = false or (public_approved_by is not null and public_approved_at is not null))
);

create table public.project_reports (
  id uuid primary key default gen_random_uuid(),
  project_id uuid not null references public.projects(id) on delete cascade,
  submitted_by uuid not null references public.profiles(id),
  report_text text not null,
  attendance_count integer,
  funds_raised numeric(12,2),
  report_date date not null default current_date,
  created_at timestamptz not null default now()
);

create table public.project_publication_approvals (
  id uuid primary key default gen_random_uuid(),
  project_id uuid not null references public.projects(id) on delete cascade,
  approved_by uuid not null references public.profiles(id),
  decision text not null check (decision in ('approved','rejected')),
  notes text,
  created_at timestamptz not null default now()
);

-- Enable RLS. Detailed role-aware policies will be added and tested
-- alongside the Supabase client in the next implementation step.
alter table public.profiles enable row level security;
alter table public.projects enable row level security;
alter table public.project_reports enable row level security;
alter table public.project_publication_approvals enable row level security;

-- Public website may read only approved public projects.
create policy "Public can read approved public projects"
on public.projects for select
to anon, authenticated
using (is_public = true and public_approved_by is not null and public_approved_at is not null);
