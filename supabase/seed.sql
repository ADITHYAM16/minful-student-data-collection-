-- Seed data for MindFulAI Campus Training Portal
-- Run AFTER 001_campus_training_schema.sql in the Supabase SQL Editor.
-- Safe to re-run (uses ON CONFLICT DO UPDATE).

do $$
declare
  v_qid uuid;
begin
  insert into public.training_sessions (id, programme_name, college_name, event_date, active_status)
  values (
    'default',
    'Campus Training & Knowledge Engagement Programme',
    'Partner Engineering & Medical Campus',
    '2026',
    true
  )
  on conflict (id) do update set
    programme_name = excluded.programme_name,
    college_name = excluded.college_name,
    event_date = excluded.event_date,
    active_status = excluded.active_status;

  -- Engineering Question 1
  insert into public.quiz_questions (stream, display_order, question_text, options, active_status)
  values (
    'Engineering', 1,
    'An AI model performs extremely well on training data but poorly on new data. What is this phenomenon called?',
    '["Encryption", "Overfitting", "Load balancing", "Data compression"]'::jsonb,
    true
  )
  on conflict (stream, display_order) do update set question_text = excluded.question_text, options = excluded.options
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, explanation)
  values (v_qid, 1, 'Overfitting occurs when a model memorises training patterns rather than generalising to unseen data.')
  on conflict (question_id) do update set correct_answer = excluded.correct_answer, explanation = excluded.explanation;

  -- Engineering Question 2
  insert into public.quiz_questions (stream, display_order, question_text, options, active_status)
  values (
    'Engineering', 2,
    'A website automatically increases its server resources when thousands of students access it simultaneously. What is this called?',
    '["Auto-scaling", "Debugging", "Compilation", "Fragmentation"]'::jsonb,
    true
  )
  on conflict (stream, display_order) do update set question_text = excluded.question_text, options = excluded.options
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, explanation)
  values (v_qid, 0, 'Auto-scaling dynamically allocates compute resources to match traffic demand.')
  on conflict (question_id) do update set correct_answer = excluded.correct_answer, explanation = excluded.explanation;

  -- Engineering Question 3
  insert into public.quiz_questions (stream, display_order, question_text, options, active_status)
  values (
    'Engineering', 3,
    'Which technique helps protect passwords in a database by transforming them into non-reversible values?',
    '["Compression", "Formatting", "Hashing", "Indexing"]'::jsonb,
    true
  )
  on conflict (stream, display_order) do update set question_text = excluded.question_text, options = excluded.options
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, explanation)
  values (v_qid, 2, 'Cryptographic hashing converts passwords into one-way digests that cannot be reversed.')
  on conflict (question_id) do update set correct_answer = excluded.correct_answer, explanation = excluded.explanation;

  -- Engineering Question 4
  insert into public.quiz_questions (stream, display_order, question_text, options, active_status)
  values (
    'Engineering', 4,
    'An AI system learns from thousands of previously labelled images. Which machine learning technique is being used?',
    '["Reinforcement learning", "Random sampling", "Unsupervised learning", "Supervised learning"]'::jsonb,
    true
  )
  on conflict (stream, display_order) do update set question_text = excluded.question_text, options = excluded.options
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, explanation)
  values (v_qid, 3, 'Supervised learning trains models on labelled input-output pairs.')
  on conflict (question_id) do update set correct_answer = excluded.correct_answer, explanation = excluded.explanation;

  -- Engineering Question 5
  insert into public.quiz_questions (stream, display_order, question_text, options, active_status)
  values (
    'Engineering', 5,
    'Which technology allows a web application to update its interface immediately when new database information becomes available?',
    '["Static HTML", "Realtime subscriptions", "Image compression", "Offline compilation"]'::jsonb,
    true
  )
  on conflict (stream, display_order) do update set question_text = excluded.question_text, options = excluded.options
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, explanation)
  values (v_qid, 1, 'Realtime subscriptions push database changes to connected clients immediately.')
  on conflict (question_id) do update set correct_answer = excluded.correct_answer, explanation = excluded.explanation;

  -- Medical Question 1
  insert into public.quiz_questions (stream, display_order, question_text, options, active_status)
  values (
    'Medical', 1,
    'Which cellular organelle is primarily responsible for ATP production through aerobic respiration?',
    '["Nucleus", "Ribosome", "Mitochondria", "Golgi apparatus"]'::jsonb,
    true
  )
  on conflict (stream, display_order) do update set question_text = excluded.question_text, options = excluded.options
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, explanation)
  values (v_qid, 2, 'Mitochondria generate most of the cell''s ATP via aerobic respiration.')
  on conflict (question_id) do update set correct_answer = excluded.correct_answer, explanation = excluded.explanation;

  -- Medical Question 2
  insert into public.quiz_questions (stream, display_order, question_text, options, active_status)
  values (
    'Medical', 2,
    'Which medical imaging technique uses magnetic fields and radio waves rather than ionising radiation?',
    '["MRI", "CT scan", "X-ray", "PET scan"]'::jsonb,
    true
  )
  on conflict (stream, display_order) do update set question_text = excluded.question_text, options = excluded.options
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, explanation)
  values (v_qid, 0, 'Magnetic Resonance Imaging (MRI) uses magnetic fields and radio waves without ionising radiation.')
  on conflict (question_id) do update set correct_answer = excluded.correct_answer, explanation = excluded.explanation;

  -- Medical Question 3
  insert into public.quiz_questions (stream, display_order, question_text, options, active_status)
  values (
    'Medical', 3,
    'Which structure is the basic functional unit of the kidney?',
    '["Neuron", "Alveolus", "Hepatocyte", "Nephron"]'::jsonb,
    true
  )
  on conflict (stream, display_order) do update set question_text = excluded.question_text, options = excluded.options
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, explanation)
  values (v_qid, 3, 'Nephrons filter blood and regulate water and electrolytes to form urine.')
  on conflict (question_id) do update set correct_answer = excluded.correct_answer, explanation = excluded.explanation;

  -- Medical Question 4
  insert into public.quiz_questions (stream, display_order, question_text, options, active_status)
  values (
    'Medical', 4,
    'Why are antibiotics generally ineffective against viral infections?',
    '["Viruses are larger than bacteria", "Viruses lack the bacterial structures and processes targeted by antibiotics", "Antibiotics only reduce body temperature", "Viruses always destroy antibiotics"]'::jsonb,
    true
  )
  on conflict (stream, display_order) do update set question_text = excluded.question_text, options = excluded.options
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, explanation)
  values (v_qid, 1, 'Antibiotics target bacterial cell walls and metabolic processes that viruses do not possess.')
  on conflict (question_id) do update set correct_answer = excluded.correct_answer, explanation = excluded.explanation;

  -- Medical Question 5
  insert into public.quiz_questions (stream, display_order, question_text, options, active_status)
  values (
    'Medical', 5,
    'Which mechanism primarily provides long-term immune protection following vaccination?',
    '["Increased blood pressure", "Faster digestion", "Immunological memory", "Increased body temperature"]'::jsonb,
    true
  )
  on conflict (stream, display_order) do update set question_text = excluded.question_text, options = excluded.options
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, explanation)
  values (v_qid, 2, 'Memory B and T cells enable rapid, targeted responses upon future exposure.')
  on conflict (question_id) do update set correct_answer = excluded.correct_answer, explanation = excluded.explanation;
end $$;
