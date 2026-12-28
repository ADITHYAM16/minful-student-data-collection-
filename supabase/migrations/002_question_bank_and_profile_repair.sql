-- Migration: 002_question_bank_and_profile_repair.sql
-- Purpose:
--   1. Fix missing PostgreSQL table/sequence/schema grants for service_role and authenticated.
--   2. Repair handle_new_user() trigger and backfill missing profiles for existing auth.users.
--   3. Extend quiz_questions, quiz_answer_keys, quiz_attempts, and add quiz_attempt_questions.
--   4. Safely deactivate legacy 5-question records without deleting historical attempts.

-- ============================================================================
-- 1. Schema, Table & Sequence Grants
-- ============================================================================
grant usage on schema public to anon, authenticated, service_role;

grant all on all tables in schema public to service_role;
grant all on all sequences in schema public to service_role;
grant all on all routines in schema public to service_role;

alter default privileges in schema public grant all on tables to service_role;
alter default privileges in schema public grant all on sequences to service_role;
alter default privileges in schema public grant all on routines to service_role;

-- ============================================================================
-- 2. Repair Profile Trigger & Backfill Existing Auth Users
-- ============================================================================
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
    full_name = coalesce(nullif(public.profiles.full_name, ''), excluded.full_name),
    email = coalesce(nullif(public.profiles.email, ''), excluded.email),
    phone_number = coalesce(nullif(public.profiles.phone_number, ''), excluded.phone_number),
    country_code = coalesce(nullif(public.profiles.country_code, ''), excluded.country_code);
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- Backfill any existing auth.users missing a profile row (never overwrites existing profiles)
insert into public.profiles (id, full_name, email, phone_number, country_code, created_at)
select
  u.id,
  coalesce(nullif(trim(u.raw_user_meta_data->>'full_name'), ''), split_part(coalesce(u.email, ''), '@', 1)),
  lower(coalesce(u.email, '')),
  coalesce(u.raw_user_meta_data->>'phone_number', ''),
  coalesce(nullif(u.raw_user_meta_data->>'country_code', ''), '+91'),
  coalesce(u.created_at, now())
from auth.users u
where not exists (
  select 1 from public.profiles p where p.id = u.id
)
on conflict (id) do nothing;

-- ============================================================================
-- 3. Extend quiz_questions & quiz_answer_keys for 200-Question Bank
-- ============================================================================
alter table public.quiz_questions
  add column if not exists question_code text,
  add column if not exists option_a text,
  add column if not exists option_b text,
  add column if not exists option_c text,
  add column if not exists option_d text,
  add column if not exists difficulty text not null default 'moderate',
  add column if not exists topic text not null default '',
  add column if not exists updated_at timestamptz not null default now();

-- Allow display_order to be nullable or non-conflicting when using question_code
alter table public.quiz_questions drop constraint if exists quiz_questions_stream_display_order_key;

create unique index if not exists idx_quiz_questions_code_unique
  on public.quiz_questions(question_code)
  where question_code is not null;

create index if not exists idx_quiz_questions_stream_active
  on public.quiz_questions(stream, active_status);

drop trigger if exists trg_quiz_questions_updated_at on public.quiz_questions;
create trigger trg_quiz_questions_updated_at
  before update on public.quiz_questions
  for each row execute function public.set_updated_at();

alter table public.quiz_answer_keys
  add column if not exists correct_option char(1) check (correct_option in ('A', 'B', 'C', 'D'));

-- Deactivate legacy 5-question records that lack IT-xxx / MED-xxx question_code
update public.quiz_questions
set active_status = false
where question_code is null;

-- ============================================================================
-- 4. Extend quiz_attempts & Create quiz_attempt_questions
-- ============================================================================
alter table public.quiz_attempts
  add column if not exists question_set_fingerprint text;

create index if not exists idx_quiz_attempts_fingerprint
  on public.quiz_attempts(training_session_id, selected_stream, question_set_fingerprint);

create table if not exists public.quiz_attempt_questions (
  id uuid primary key default gen_random_uuid(),
  attempt_id uuid not null references public.quiz_attempts(id) on delete cascade,
  question_id uuid not null references public.quiz_questions(id) on delete cascade,
  question_order int not null check (question_order between 1 and 5),
  shuffled_option_mapping jsonb not null,
  selected_option int check (selected_option between 0 and 3),
  answered_at timestamptz,
  unique (attempt_id, question_id),
  unique (attempt_id, question_order)
);

create index if not exists idx_qaq_attempt on public.quiz_attempt_questions(attempt_id, question_order);

alter table public.quiz_attempt_questions enable row level security;

drop policy if exists "qaq_select_own" on public.quiz_attempt_questions;
create policy "qaq_select_own" on public.quiz_attempt_questions
  for select to authenticated
  using (
    exists (
      select 1 from public.quiz_attempts a
      where a.id = attempt_id and (a.user_id = auth.uid() or public.is_admin_user())
    )
  );

drop policy if exists "qaq_update_own" on public.quiz_attempt_questions;
create policy "qaq_update_own" on public.quiz_attempt_questions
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

-- ============================================================================
-- 5. Least-Privilege Grants for Authenticated Users
-- ============================================================================
grant select, insert, update on public.profiles to authenticated;
grant select on public.training_sessions, public.quiz_questions to authenticated;
grant select on public.quiz_attempts, public.certificates, public.whatsapp_deliveries to authenticated;
grant select, insert, update on public.quiz_responses to authenticated;
grant select, update on public.quiz_attempt_questions to authenticated;
grant execute on function public.is_admin_user() to authenticated;

-- Explicitly revoke any accidental access to answer keys
revoke all on public.quiz_answer_keys from anon, authenticated;
grant all on public.quiz_answer_keys to service_role;
grant all on public.quiz_attempt_questions to service_role;
