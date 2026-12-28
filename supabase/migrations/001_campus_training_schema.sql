-- Migration: 001_campus_training_schema.sql
-- Safe, non-destructive schema for MindFulAI Campus Training Portal

create extension if not exists pgcrypto;

-- 1. Profiles table linked to auth.users
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null default '',
  email text not null default '',
  phone_number text not null default '',
  country_code text not null default '+91',
  academic_year text,
  department text,
  college_name text,
  whatsapp_number text,
  whatsapp_consent boolean not null default false,
  whatsapp_consent_at timestamptz,
  is_admin boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists idx_profiles_email on public.profiles(lower(email));
create index if not exists idx_profiles_department on public.profiles(department);
create index if not exists idx_profiles_academic_year on public.profiles(academic_year);

-- Keep updated_at current
create or replace function public.set_updated_at()
returns trigger language plpgsql as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists trg_profiles_updated_at on public.profiles;
create trigger trg_profiles_updated_at
  before update on public.profiles
  for each row execute function public.set_updated_at();

-- Prevent students from elevating their own is_admin flag
create or replace function public.protect_profile_admin_flag()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  if auth.uid() is not null and new.is_admin is distinct from old.is_admin then
    if not exists (select 1 from public.profiles where id = auth.uid() and is_admin = true) then
      new.is_admin = old.is_admin;
    end if;
  end if;
  return new;
end;
$$;

drop trigger if exists trg_protect_profile_admin_flag on public.profiles;
create trigger trg_protect_profile_admin_flag
  before update on public.profiles
  for each row execute function public.protect_profile_admin_flag();

-- Auto-create profile when a new Supabase Auth user is registered
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles (id, full_name, email, phone_number, country_code)
  values (
    new.id,
    coalesce(nullif(trim(new.raw_user_meta_data->>'full_name'), ''), split_part(coalesce(new.email, ''), '@', 1)),
    lower(coalesce(new.email, '')),
    coalesce(new.raw_user_meta_data->>'phone_number', ''),
    coalesce(nullif(new.raw_user_meta_data->>'country_code', ''), '+91')
  )
  on conflict (id) do update set
    full_name = coalesce(nullif(excluded.full_name, ''), public.profiles.full_name),
    email = coalesce(nullif(excluded.email, ''), public.profiles.email),
    phone_number = coalesce(nullif(excluded.phone_number, ''), public.profiles.phone_number),
    country_code = coalesce(nullif(excluded.country_code, ''), public.profiles.country_code);
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- 2. Training sessions
create table if not exists public.training_sessions (
  id text primary key,
  programme_name text not null,
  college_name text not null,
  event_date text not null,
  active_status boolean not null default true,
  created_at timestamptz not null default now()
);

-- 3. Quiz questions (publicly readable by authenticated users, no answer keys)
create table if not exists public.quiz_questions (
  id uuid primary key default gen_random_uuid(),
  stream text not null check (stream in ('Engineering', 'Medical')),
  question_text text not null,
  options jsonb not null,
  display_order int not null,
  active_status boolean not null default true,
  created_at timestamptz not null default now(),
  unique (stream, display_order)
);

create index if not exists idx_quiz_questions_stream on public.quiz_questions(stream, active_status, display_order);

-- 4. Quiz answer keys (backend/service-role only)
create table if not exists public.quiz_answer_keys (
  question_id uuid primary key references public.quiz_questions(id) on delete cascade,
  correct_answer int not null check (correct_answer between 0 and 3),
  explanation text not null default ''
);

-- 5. Quiz attempts
create table if not exists public.quiz_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  training_session_id text not null references public.training_sessions(id),
  selected_stream text not null check (selected_stream in ('Engineering', 'Medical')),
  score int not null default 0,
  total_questions int not null default 5,
  status text not null default 'in_progress' check (status in ('in_progress', 'completed')),
  question_order jsonb not null default '{}'::jsonb,
  started_at timestamptz not null default now(),
  completed_at timestamptz,
  unique (user_id, training_session_id, selected_stream)
);

create index if not exists idx_quiz_attempts_user on public.quiz_attempts(user_id, training_session_id);
create index if not exists idx_quiz_attempts_stream on public.quiz_attempts(selected_stream, status);

-- 6. Quiz responses
create table if not exists public.quiz_responses (
  id uuid primary key default gen_random_uuid(),
  attempt_id uuid not null references public.quiz_attempts(id) on delete cascade,
  question_id uuid not null references public.quiz_questions(id) on delete cascade,
  selected_answer int not null check (selected_answer between 0 and 3),
  answered_at timestamptz not null default now(),
  unique (attempt_id, question_id)
);

create index if not exists idx_quiz_responses_attempt on public.quiz_responses(attempt_id);

-- 7. Certificates
create sequence if not exists public.certificate_number_seq start 1;

create table if not exists public.certificates (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  quiz_attempt_id uuid not null references public.quiz_attempts(id) on delete cascade,
  training_session_id text not null references public.training_sessions(id),
  certificate_number text unique not null default (
    'MAT-' || to_char(now(), 'YYYY') || '-' || lpad(nextval('public.certificate_number_seq')::text, 5, '0')
  ),
  student_name text not null,
  department text not null,
  certificate_file_path text,
  issued_at timestamptz not null default now(),
  unique (user_id, training_session_id)
);

create index if not exists idx_certificates_user on public.certificates(user_id);

-- 8. WhatsApp deliveries
create table if not exists public.whatsapp_deliveries (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  certificate_id uuid not null references public.certificates(id) on delete cascade,
  whatsapp_number text not null,
  consent_at timestamptz not null,
  message_id text,
  delivery_status text not null default 'pending' check (delivery_status in ('pending', 'queued', 'sent', 'delivered', 'read', 'failed')),
  error_message text,
  requested_at timestamptz not null default now(),
  delivered_at timestamptz
);

create index if not exists idx_whatsapp_deliveries_user on public.whatsapp_deliveries(user_id);
create index if not exists idx_whatsapp_deliveries_cert on public.whatsapp_deliveries(certificate_id);
create index if not exists idx_whatsapp_deliveries_msg on public.whatsapp_deliveries(message_id);

-- ============================================================================
-- Row Level Security (RLS)
-- ============================================================================

alter table public.profiles enable row level security;
alter table public.training_sessions enable row level security;
alter table public.quiz_questions enable row level security;
alter table public.quiz_answer_keys enable row level security;
alter table public.quiz_attempts enable row level security;
alter table public.quiz_responses enable row level security;
alter table public.certificates enable row level security;
alter table public.whatsapp_deliveries enable row level security;

-- Helper to check admin status safely
create or replace function public.is_admin_user()
returns boolean language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from public.profiles
    where id = auth.uid() and is_admin = true
  );
$$;

-- Profiles policies
drop policy if exists "profiles_select_own" on public.profiles;
create policy "profiles_select_own" on public.profiles
  for select to authenticated
  using (auth.uid() = id or public.is_admin_user());

drop policy if exists "profiles_insert_own" on public.profiles;
create policy "profiles_insert_own" on public.profiles
  for insert to authenticated
  with check (auth.uid() = id);

drop policy if exists "profiles_update_own" on public.profiles;
create policy "profiles_update_own" on public.profiles
  for update to authenticated
  using (auth.uid() = id)
  with check (auth.uid() = id);

grant usage on schema public to anon, authenticated;
grant select, insert, update on public.profiles to authenticated;
grant select on public.training_sessions, public.quiz_questions to authenticated;
grant select on public.quiz_attempts, public.certificates, public.whatsapp_deliveries to authenticated;
grant select, insert, update on public.quiz_responses to authenticated;
grant execute on function public.is_admin_user() to authenticated;

-- Training sessions policies
drop policy if exists "training_sessions_select_active" on public.training_sessions;
create policy "training_sessions_select_active" on public.training_sessions
  for select to authenticated
  using (active_status = true or public.is_admin_user());

-- Quiz questions policies (no answer keys exposed)
drop policy if exists "quiz_questions_select_active" on public.quiz_questions;
create policy "quiz_questions_select_active" on public.quiz_questions
  for select to authenticated
  using (active_status = true or public.is_admin_user());

-- quiz_answer_keys: NO policies for anon or authenticated (service_role only)

-- Quiz attempts policies (read own; mutations via backend API using service_role)
drop policy if exists "quiz_attempts_select_own" on public.quiz_attempts;
create policy "quiz_attempts_select_own" on public.quiz_attempts
  for select to authenticated
  using (auth.uid() = user_id or public.is_admin_user());

-- Quiz responses policies (read/upsert own in-progress attempt responses)
drop policy if exists "quiz_responses_select_own" on public.quiz_responses;
create policy "quiz_responses_select_own" on public.quiz_responses
  for select to authenticated
  using (
    exists (
      select 1 from public.quiz_attempts a
      where a.id = attempt_id and (a.user_id = auth.uid() or public.is_admin_user())
    )
  );

drop policy if exists "quiz_responses_insert_own" on public.quiz_responses;
create policy "quiz_responses_insert_own" on public.quiz_responses
  for insert to authenticated
  with check (
    exists (
      select 1 from public.quiz_attempts a
      where a.id = attempt_id and a.user_id = auth.uid() and a.status = 'in_progress'
    )
  );

drop policy if exists "quiz_responses_update_own" on public.quiz_responses;
create policy "quiz_responses_update_own" on public.quiz_responses
  for update to authenticated
  using (
    exists (
      select 1 from public.quiz_attempts a
      where a.id = attempt_id and a.user_id = auth.uid() and a.status = 'in_progress'
    )
  )
  with check (
    exists (
      select 1 from public.quiz_attempts a
      where a.id = attempt_id and a.user_id = auth.uid() and a.status = 'in_progress'
    )
  );

-- Certificates policies (read own; issuance via backend API)
drop policy if exists "certificates_select_own" on public.certificates;
create policy "certificates_select_own" on public.certificates
  for select to authenticated
  using (auth.uid() = user_id or public.is_admin_user());

-- WhatsApp deliveries policies (read own; creation/status updates via backend API)
drop policy if exists "whatsapp_deliveries_select_own" on public.whatsapp_deliveries;
create policy "whatsapp_deliveries_select_own" on public.whatsapp_deliveries
  for select to authenticated
  using (auth.uid() = user_id or public.is_admin_user());

-- ============================================================================
-- Storage Buckets & Policies
-- ============================================================================

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'student-certificates',
  'student-certificates',
  false,
  10485760,
  array['image/png', 'image/jpeg']
)
on conflict (id) do nothing;

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'company-assets',
  'company-assets',
  true,
  5242880,
  array['image/png', 'image/jpeg', 'image/webp', 'image/svg+xml']
)
on conflict (id) do nothing;

drop policy if exists "student_certs_select_own" on storage.objects;
create policy "student_certs_select_own" on storage.objects
  for select to authenticated
  using (
    bucket_id = 'student-certificates'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

drop policy if exists "student_certs_insert_own" on storage.objects;
create policy "student_certs_insert_own" on storage.objects
  for insert to authenticated
  with check (
    bucket_id = 'student-certificates'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

drop policy if exists "student_certs_update_own" on storage.objects;
create policy "student_certs_update_own" on storage.objects
  for update to authenticated
  using (
    bucket_id = 'student-certificates'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

drop policy if exists "company_assets_public_read" on storage.objects;
create policy "company_assets_public_read" on storage.objects
  for select to public
  using (bucket_id = 'company-assets');
