-- Migration: 004_student_workflow_progress.sql
-- Tracks each student's 3-step certificate achievement pipeline per training session.

create table if not exists public.student_workflow_progress (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  training_session_id text not null references public.training_sessions(id),
  instagram_visit_initiated_at timestamptz,
  instagram_visit_completed_at timestamptz,
  quiz_attempt_id uuid references public.quiz_attempts(id) on delete set null,
  quiz_completed_at timestamptz,
  certificate_id uuid references public.certificates(id) on delete set null,
  certificate_issued_at timestamptz,
  whatsapp_delivery_id uuid references public.whatsapp_deliveries(id) on delete set null,
  whatsapp_delivery_status text,
  whatsapp_delivered_at timestamptz,
  workflow_completed_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (user_id, training_session_id)
);

create index if not exists idx_workflow_user_session
  on public.student_workflow_progress(user_id, training_session_id);

drop trigger if exists trg_workflow_updated_at on public.student_workflow_progress;
create trigger trg_workflow_updated_at
  before update on public.student_workflow_progress
  for each row execute function public.set_updated_at();

alter table public.student_workflow_progress enable row level security;

drop policy if exists "workflow_select_own" on public.student_workflow_progress;
create policy "workflow_select_own" on public.student_workflow_progress
  for select to authenticated
  using (auth.uid() = user_id or public.is_admin_user());

grant select on public.student_workflow_progress to authenticated;
grant all on public.student_workflow_progress to service_role;
