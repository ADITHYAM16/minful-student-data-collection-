create table students(id uuid primary key,full_name text not null check(length(full_name) between 1 and 100),email text not null check(email like '%_@_%._%'),phone_number text not null check(phone_number ~ '^[0-9]{6,14}$'),country_code text not null,academic_year text not null,department text not null check(length(department) between 1 and 100),college_name text,training_session_id text not null,whatsapp_consent boolean not null default false,registered_at timestamptz default now(),unique(email,training_session_id));
create table quiz_attempts(id uuid primary key default gen_random_uuid(),student_id uuid unique not null references students,selected_stream text not null,answers jsonb not null,score int not null,total_questions int default 5,completed_at timestamptz default now());
create sequence cert_seq;
create table certificates(id uuid primary key default gen_random_uuid(),student_id uuid unique not null references students,quiz_attempt_id uuid not null references quiz_attempts,certificate_number text unique default 'MAT-'||to_char(now(),'YYYY')||'-'||lpad(nextval('cert_seq')::text,5,'0'),issued_at timestamptz default now());
-- RLS on, no policies: the public key cannot read or write tables directly.
alter table students enable row level security;alter table quiz_attempts enable row level security;alter table certificates enable row level security;
create function register_student(p_token uuid,p jsonb) returns boolean language plpgsql security definer set search_path=public as $$
begin
 insert into students values(p_token,p->>'name',lower(p->>'email'),p->>'phone',p->>'cc',p->>'year',p->>'dept',p->>'college',p->>'session',(p->>'wa')::boolean)
 on conflict(id) do update set full_name=excluded.full_name,email=excluded.email,phone_number=excluded.phone_number,country_code=excluded.country_code,academic_year=excluded.academic_year,department=excluded.department,whatsapp_consent=excluded.whatsapp_consent;
 return true;
exception when unique_violation then raise exception 'This email is already registered. Please ask a coordinator.';
end $$;
create function complete_quiz(p_token uuid,p_stream text,p_answers jsonb) returns json language plpgsql security definer set search_path=public as $$
declare k jsonb; s int; a uuid; r certificates;
begin
 k:=case p_stream when 'Engineering' then '[1,2,0,3,1]'::jsonb when 'Medical' then '[2,0,3,1,2]'::jsonb end;
 if k is null or jsonb_array_length(p_answers)<>5 then raise exception 'Invalid quiz'; end if;
 select count(*) into s from generate_series(0,4) i where k->i=p_answers->i;
 insert into quiz_attempts(student_id,selected_stream,answers,score) values(p_token,p_stream,p_answers,s) on conflict(student_id) do nothing;
 select id,score into a,s from quiz_attempts where student_id=p_token;
 insert into certificates(student_id,quiz_attempt_id) values(p_token,a) on conflict(student_id) do nothing;
 select * into r from certificates where student_id=p_token;
 return json_build_object('score',s,'certificate_number',r.certificate_number,'issued_at',r.issued_at);
end $$;
