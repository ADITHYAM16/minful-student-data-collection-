-- Migration: 003_quiz_timer_columns.sql
-- Adds server-authoritative 180-second timer fields to quiz_attempts.

alter table public.quiz_attempts
  add column if not exists expires_at timestamptz,
  add column if not exists duration_seconds int not null default 180,
  add column if not exists submission_reason text check (submission_reason in ('manual', 'timeout'));

-- Backfill expires_at for any existing in-progress attempts
update public.quiz_attempts
set expires_at = started_at + make_interval(secs => duration_seconds)
where expires_at is null and started_at is not null;
