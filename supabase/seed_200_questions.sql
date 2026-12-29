-- Seed: 200 Fun Question Bank (100 Engineering IT + 100 Medical)
-- Generated and validated from MindFulAI_IT_Fun_Question_Bank.docx & MindFulAI_MED_Fun_Question_Bank.docx

begin;

delete from public.quiz_questions;

do $$
declare
  v_qid uuid;
begin

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-001', 'Engineering', 1, 'What helps a phone recognise your face?',
    '["Screen brightness","Bluetooth audio","AI-based recognition","GPS"]'::jsonb, 'Screen brightness', 'Bluetooth audio', 'AI-based recognition', 'GPS',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-002', 'Engineering', 2, 'What does a QR code contain?',
    '["A fingerprint sensor","Encoded information","A radio antenna","A tiny battery"]'::jsonb, 'A fingerprint sensor', 'Encoded information', 'A radio antenna', 'A tiny battery',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-003', 'Engineering', 3, 'What helps a robot vacuum avoid furniture?',
    '["Speakers","Charging cable","Wallpaper","Sensors"]'::jsonb, 'Speakers', 'Charging cable', 'Wallpaper', 'Sensors',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-004', 'Engineering', 4, 'Why does YouTube suggest similar videos?',
    '["Keyboard layout","Recommendation algorithms","Battery level","Screen size"]'::jsonb, 'Keyboard layout', 'Recommendation algorithms', 'Battery level', 'Screen size',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-005', 'Engineering', 5, 'What does GPS help your phone determine?',
    '["Password strength","Location","Screen colour","Blood group"]'::jsonb, 'Password strength', 'Location', 'Screen colour', 'Blood group',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-006', 'Engineering', 6, 'What does airplane mode usually disable initially?',
    '["Camera","Calculator","Cellular connectivity","Alarm clock"]'::jsonb, 'Camera', 'Calculator', 'Cellular connectivity', 'Alarm clock',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-007', 'Engineering', 7, 'Which device directs traffic between home networks and the internet?',
    '["Monitor","Router","Mouse","Printer"]'::jsonb, 'Monitor', 'Router', 'Mouse', 'Printer',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-008', 'Engineering', 8, 'What does a fingerprint login use?',
    '["File compression","Video streaming","Biometric authentication","Text formatting"]'::jsonb, 'File compression', 'Video streaming', 'Biometric authentication', 'Text formatting',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-009', 'Engineering', 9, 'What does a cloud backup store your files on?',
    '["A SIM tray","Your screen","A keyboard","Remote servers"]'::jsonb, 'A SIM tray', 'Your screen', 'A keyboard', 'Remote servers',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-010', 'Engineering', 10, 'Which file is usually a photograph?',
    '["TXT","EXE","JPG","MP3"]'::jsonb, 'TXT', 'EXE', 'JPG', 'MP3',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-011', 'Engineering', 11, 'Which file is usually audio?',
    '["HTML","MP3","CSV","PNG"]'::jsonb, 'HTML', 'MP3', 'CSV', 'PNG',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-012', 'Engineering', 12, 'What does a webcam capture?',
    '["GPS coordinates","Battery voltage","Video images","Temperature"]'::jsonb, 'GPS coordinates', 'Battery voltage', 'Video images', 'Temperature',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-013', 'Engineering', 13, 'What does a microphone convert into an electrical signal?',
    '["Pressure on keys","Light","Screen pixels","Sound"]'::jsonb, 'Pressure on keys', 'Light', 'Screen pixels', 'Sound',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-014', 'Engineering', 14, 'What is the main job of a search engine?',
    '["Find relevant web information","Charge devices","Print documents","Cool processors"]'::jsonb, 'Find relevant web information', 'Charge devices', 'Print documents', 'Cool processors',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-015', 'Engineering', 15, 'Which technology connects wireless earbuds to a phone?',
    '["Bluetooth","Ethernet cable","HDMI","QR printing"]'::jsonb, 'Bluetooth', 'Ethernet cable', 'HDMI', 'QR printing',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-016', 'Engineering', 16, 'What does a touchscreen detect?',
    '["Blood type","Touch input","File names","Internet ownership"]'::jsonb, 'Blood type', 'Touch input', 'File names', 'Internet ownership',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-017', 'Engineering', 17, 'What is a pixel?',
    '["A tiny picture element","A network cable","A password","A sound recording"]'::jsonb, 'A tiny picture element', 'A network cable', 'A password', 'A sound recording',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-018', 'Engineering', 18, 'What does a USB flash drive mainly do?',
    '["Store files","Display video","Measure distance","Play radio without hardware"]'::jsonb, 'Store files', 'Display video', 'Measure distance', 'Play radio without hardware',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-019', 'Engineering', 19, 'Which tool is designed to manage many passwords securely?',
    '["Password manager","Calculator","Photo editor","Music player"]'::jsonb, 'Password manager', 'Calculator', 'Photo editor', 'Music player',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-020', 'Engineering', 20, 'What does a recycle bin usually hold?',
    '["Wi-Fi signals","Recently deleted files","New passwords","Running apps"]'::jsonb, 'Wi-Fi signals', 'Recently deleted files', 'New passwords', 'Running apps',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-021', 'Engineering', 21, 'Which key usually inserts a blank space?',
    '["Escape","Shift","Spacebar","Tab"]'::jsonb, 'Escape', 'Shift', 'Spacebar', 'Tab',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-022', 'Engineering', 22, 'What does Ctrl+Z commonly do?',
    '["Print a page","Undo an action","Close all tabs","Save a file"]'::jsonb, 'Print a page', 'Undo an action', 'Close all tabs', 'Save a file',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-023', 'Engineering', 23, 'What does Ctrl+C commonly do?',
    '["Copy selected content","Delete files","Open camera","Cut power"]'::jsonb, 'Copy selected content', 'Delete files', 'Open camera', 'Cut power',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-024', 'Engineering', 24, 'What does a screenshot capture?',
    '["The visible screen","The phone''s weight","The room temperature","The Wi-Fi password"]'::jsonb, 'The visible screen', 'The phone''s weight', 'The room temperature', 'The Wi-Fi password',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-025', 'Engineering', 25, 'What does an emoji represent?',
    '["A small expressive symbol","A computer virus","A network protocol","A storage drive"]'::jsonb, 'A small expressive symbol', 'A computer virus', 'A network protocol', 'A storage drive',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-026', 'Engineering', 26, 'What is a chatbot designed to do?',
    '["Repair broken screens","Interact through conversation","Charge batteries","Print receipts only"]'::jsonb, 'Repair broken screens', 'Interact through conversation', 'Charge batteries', 'Print receipts only',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-027', 'Engineering', 27, 'What does speech-to-text produce?',
    '["Maps from passwords","Music from photos","Video from battery data","Written words from speech"]'::jsonb, 'Maps from passwords', 'Music from photos', 'Video from battery data', 'Written words from speech',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-028', 'Engineering', 28, 'What does text-to-speech produce?',
    '["A spreadsheet","A printed QR code","Spoken audio from text","A network address"]'::jsonb, 'A spreadsheet', 'A printed QR code', 'Spoken audio from text', 'A network address',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-029', 'Engineering', 29, 'What does a video call transmit?',
    '["Only battery readings","Only file names","Only GPS data","Audio and video"]'::jsonb, 'Only battery readings', 'Only file names', 'Only GPS data', 'Audio and video',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-030', 'Engineering', 30, 'Which device produces a paper copy?',
    '["Scanner","Printer","Router","Microphone"]'::jsonb, 'Scanner', 'Printer', 'Router', 'Microphone',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-031', 'Engineering', 31, 'Which device turns paper documents into digital images?',
    '["Scanner","Keyboard","Projector","Speaker"]'::jsonb, 'Scanner', 'Keyboard', 'Projector', 'Speaker',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-032', 'Engineering', 32, 'What does a projector do?',
    '["Measure heart rate","Route internet packets","Store passwords","Display an enlarged image"]'::jsonb, 'Measure heart rate', 'Route internet packets', 'Store passwords', 'Display an enlarged image',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-033', 'Engineering', 33, 'What does a computer fan help control?',
    '["File names","Typing speed","Internet address","Temperature"]'::jsonb, 'File names', 'Typing speed', 'Internet address', 'Temperature',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-034', 'Engineering', 34, 'What does a battery percentage indicate?',
    '["Storage capacity","Internet speed","Screen resolution","Remaining charge estimate"]'::jsonb, 'Storage capacity', 'Internet speed', 'Screen resolution', 'Remaining charge estimate',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-035', 'Engineering', 35, 'What does a download do?',
    '["Increases screen size","Changes your SIM","Transfers data to your device","Deletes the internet"]'::jsonb, 'Increases screen size', 'Changes your SIM', 'Transfers data to your device', 'Deletes the internet',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-036', 'Engineering', 36, 'What does an upload do?',
    '["Transfers data from your device to another system","Reduces screen brightness","Turns off Wi-Fi","Erases the keyboard"]'::jsonb, 'Transfers data from your device to another system', 'Reduces screen brightness', 'Turns off Wi-Fi', 'Erases the keyboard',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-037', 'Engineering', 37, 'Which app is best suited to organise rows and columns of data?',
    '["Camera","Flashlight","Spreadsheet","Music player"]'::jsonb, 'Camera', 'Flashlight', 'Spreadsheet', 'Music player',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-038', 'Engineering', 38, 'What is a web browser used for?',
    '["Accessing websites","Charging phones","Measuring blood pressure","Repairing cables"]'::jsonb, 'Accessing websites', 'Charging phones', 'Measuring blood pressure', 'Repairing cables',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-039', 'Engineering', 39, 'What does a bookmark help you do?',
    '["Change a website owner","Return to a saved webpage","Hide all files","Increase RAM"]'::jsonb, 'Change a website owner', 'Return to a saved webpage', 'Hide all files', 'Increase RAM',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-040', 'Engineering', 40, 'What does a hyperlink do?',
    '["Connect to another resource","Scan fingerprints","Charge a laptop","Cool a computer"]'::jsonb, 'Connect to another resource', 'Scan fingerprints', 'Charge a laptop', 'Cool a computer',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-041', 'Engineering', 41, 'What does a notification alert you about?',
    '["An event or update","The size of your keyboard","The colour of a cable","The weight of your phone"]'::jsonb, 'An event or update', 'The size of your keyboard', 'The colour of a cable', 'The weight of your phone',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-042', 'Engineering', 42, 'What does dark mode primarily change?',
    '["Internet provider","Processor model","File format","Interface colours"]'::jsonb, 'Internet provider', 'Processor model', 'File format', 'Interface colours',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-043', 'Engineering', 43, 'What does a smartwatch accelerometer detect?',
    '["Email addresses","Wi-Fi passwords","Blood groups","Changes in motion"]'::jsonb, 'Email addresses', 'Wi-Fi passwords', 'Blood groups', 'Changes in motion',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-044', 'Engineering', 44, 'What does a digital map use a pin to show?',
    '["A location","A file type","A font size","A battery fault"]'::jsonb, 'A location', 'A file type', 'A font size', 'A battery fault',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-045', 'Engineering', 45, 'What does an app update often include?',
    '["A new physical screen","A larger SIM card","Fixes or new features","A different charger"]'::jsonb, 'A new physical screen', 'A larger SIM card', 'Fixes or new features', 'A different charger',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-046', 'Engineering', 46, 'What does a search box accept?',
    '["Electric current","Fingerprints only","Search terms","Paper sheets"]'::jsonb, 'Electric current', 'Fingerprints only', 'Search terms', 'Paper sheets',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-047', 'Engineering', 47, 'What does a calendar reminder help you remember?',
    '["A deleted password","An upcoming event","A router model","A screen pixel"]'::jsonb, 'A deleted password', 'An upcoming event', 'A router model', 'A screen pixel',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-048', 'Engineering', 48, 'What does a progress bar show?',
    '["How much of a task is complete","The number of keys","The room humidity","The device weight"]'::jsonb, 'How much of a task is complete', 'The number of keys', 'The room humidity', 'The device weight',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-049', 'Engineering', 49, 'What does a video subtitle display?',
    '["Network cables","Camera lens size","Battery chemistry","Written dialogue or audio information"]'::jsonb, 'Network cables', 'Camera lens size', 'Battery chemistry', 'Written dialogue or audio information',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-050', 'Engineering', 50, 'What does a mute button do during a call?',
    '["Changes the caller''s number","Deletes the call history","Stops your microphone audio from being sent","Turns off the internet"]'::jsonb, 'Changes the caller''s number', 'Deletes the call history', 'Stops your microphone audio from being sent', 'Turns off the internet',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-051', 'Engineering', 51, 'Why might a longer map route be faster?',
    '["It uses a bigger font","It has more pixels","It changes the car''s fuel","It avoids traffic"]'::jsonb, 'It uses a bigger font', 'It has more pixels', 'It changes the car''s fuel', 'It avoids traffic',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-052', 'Engineering', 52, 'Why do websites use CAPTCHA?',
    '["To change screen colours","To improve eyesight","To distinguish humans from bots","To measure typing speed"]'::jsonb, 'To change screen colours', 'To improve eyesight', 'To distinguish humans from bots', 'To measure typing speed',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-053', 'Engineering', 53, 'What does incognito mode mainly avoid saving after a session?',
    '["All internet provider logs","Every downloaded file","Local browsing history","All records held by websites"]'::jsonb, 'All internet provider logs', 'Every downloaded file', 'Local browsing history', 'All records held by websites',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-054', 'Engineering', 54, 'Why use two-factor authentication?',
    '["It makes files smaller","It doubles screen size","It removes the need for identity checks","A stolen password alone may not be enough"]'::jsonb, 'It makes files smaller', 'It doubles screen size', 'It removes the need for identity checks', 'A stolen password alone may not be enough',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-055', 'Engineering', 55, 'A message asks for your bank OTP. What is the safest response?',
    '["Do not share it","Send it immediately","Use it as your username","Post it online"]'::jsonb, 'Do not share it', 'Send it immediately', 'Use it as your username', 'Post it online',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-056', 'Engineering', 56, 'Why might a video pause on slow internet?',
    '["The video has too many colours","The keyboard is locked","Data arrives too slowly","The screen is too bright"]'::jsonb, 'The video has too many colours', 'The keyboard is locked', 'Data arrives too slowly', 'The screen is too bright',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-057', 'Engineering', 57, 'Why compress a large photo before sending it?',
    '["Change its owner","Add a GPS chip","Reduce transfer size","Increase physical screen size"]'::jsonb, 'Change its owner', 'Add a GPS chip', 'Reduce transfer size', 'Increase physical screen size',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-058', 'Engineering', 58, 'Why does a phone ask for camera permission?',
    '["To control access to the camera","To increase battery size","To install a new lens","To change the SIM"]'::jsonb, 'To control access to the camera', 'To increase battery size', 'To install a new lens', 'To change the SIM',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-059', 'Engineering', 59, 'Why use a unique password for each website?',
    '["It improves photo quality","It reduces screen glare","One leak is less likely to compromise other accounts","It increases Wi-Fi range"]'::jsonb, 'It improves photo quality', 'It reduces screen glare', 'One leak is less likely to compromise other accounts', 'It increases Wi-Fi range',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-060', 'Engineering', 60, 'Why might a phone dim its display automatically in sunlight or darkness?',
    '["To change its IP address","To delete old files","To adapt to ambient light","To increase speaker volume"]'::jsonb, 'To change its IP address', 'To delete old files', 'To adapt to ambient light', 'To increase speaker volume',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-061', 'Engineering', 61, 'Why save a document before closing an editor?',
    '["To preserve changes","To clear the keyboard","To change the monitor","To improve internet speed"]'::jsonb, 'To preserve changes', 'To clear the keyboard', 'To change the monitor', 'To improve internet speed',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-062', 'Engineering', 62, 'Why does a website show a loading spinner?',
    '["It is measuring your height","It is waiting for an operation","It is printing a page","It is changing the device battery"]'::jsonb, 'It is measuring your height', 'It is waiting for an operation', 'It is printing a page', 'It is changing the device battery',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-063', 'Engineering', 63, 'Why does a music app cache songs?',
    '["To change the artist","To erase playlists","To reuse downloaded data","To make speakers larger"]'::jsonb, 'To change the artist', 'To erase playlists', 'To reuse downloaded data', 'To make speakers larger',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-064', 'Engineering', 64, 'Why use a backup before resetting a phone?',
    '["To increase the phone''s weight","To improve the camera lens","To change the screen material","To recover important data"]'::jsonb, 'To increase the phone''s weight', 'To improve the camera lens', 'To change the screen material', 'To recover important data',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-065', 'Engineering', 65, 'Why does a laptop slow down with many demanding apps open?',
    '["The keyboard gets shorter","The charger changes colour","They compete for computing resources","The screen loses pixels permanently"]'::jsonb, 'The keyboard gets shorter', 'The charger changes colour', 'They compete for computing resources', 'The screen loses pixels permanently',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-066', 'Engineering', 66, 'Why does a website use HTTPS?',
    '["To guarantee every claim is true","To make all files public","To remove all advertisements","To encrypt data in transit"]'::jsonb, 'To guarantee every claim is true', 'To make all files public', 'To remove all advertisements', 'To encrypt data in transit',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-067', 'Engineering', 67, 'Why might an email attachment be rejected?',
    '["The monitor is too large","Its title is too friendly","The mouse is wireless","It exceeds a size limit"]'::jsonb, 'The monitor is too large', 'Its title is too friendly', 'The mouse is wireless', 'It exceeds a size limit',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-068', 'Engineering', 68, 'Why does a food delivery app show live order updates?',
    '["It changes the restaurant menu automatically","It reads your thoughts","It measures your screen weight","It receives changing status data"]'::jsonb, 'It changes the restaurant menu automatically', 'It reads your thoughts', 'It measures your screen weight', 'It receives changing status data',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-069', 'Engineering', 69, 'Why does a navigation app recalculate after a wrong turn?',
    '["It changes the road itself","It replaces your GPS hardware","It uses your updated location","It deletes the destination"]'::jsonb, 'It changes the road itself', 'It replaces your GPS hardware', 'It uses your updated location', 'It deletes the destination',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-070', 'Engineering', 70, 'Why use alt text for a website image?',
    '["To describe it for accessibility","To increase image weight","To hide the page from everyone","To change the camera lens"]'::jsonb, 'To describe it for accessibility', 'To increase image weight', 'To hide the page from everyone', 'To change the camera lens',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-071', 'Engineering', 71, 'Why might a face filter move with your head?',
    '["It tracks facial landmarks","It uses a printer","It changes your SIM number","It reads your email"]'::jsonb, 'It tracks facial landmarks', 'It uses a printer', 'It changes your SIM number', 'It reads your email',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-072', 'Engineering', 72, 'Why do online forms validate email format?',
    '["To increase battery charge","To change the browser language","To prove every email belongs to its user","To catch obvious input errors"]'::jsonb, 'To increase battery charge', 'To change the browser language', 'To prove every email belongs to its user', 'To catch obvious input errors',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-073', 'Engineering', 73, 'Why might a website remember your shopping cart?',
    '["It measures your footsteps","It stores session or account data","It scans your keyboard","It changes the product weight"]'::jsonb, 'It measures your footsteps', 'It stores session or account data', 'It scans your keyboard', 'It changes the product weight',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-074', 'Engineering', 74, 'Why do games use frame rates?',
    '["To determine file ownership","To describe how often images are displayed","To measure sound volume","To count passwords"]'::jsonb, 'To determine file ownership', 'To describe how often images are displayed', 'To measure sound volume', 'To count passwords',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-075', 'Engineering', 75, 'Why does a spam filter flag some emails?',
    '["It measures battery temperature","It detects suspicious patterns","It checks the keyboard colour","It reads the screen brightness"]'::jsonb, 'It measures battery temperature', 'It detects suspicious patterns', 'It checks the keyboard colour', 'It reads the screen brightness',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-076', 'Engineering', 76, 'Why does a phone show a low-storage warning?',
    '["The SIM is too old","Available storage is running out","The Wi-Fi signal is weak","The screen is too small"]'::jsonb, 'The SIM is too old', 'Available storage is running out', 'The Wi-Fi signal is weak', 'The screen is too small',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-077', 'Engineering', 77, 'Why use a version history in a shared document?',
    '["To charge the computer","To review or restore earlier edits","To remove all collaborators","To increase font size"]'::jsonb, 'To charge the computer', 'To review or restore earlier edits', 'To remove all collaborators', 'To increase font size',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-078', 'Engineering', 78, 'Why might a translation app make mistakes?',
    '["The camera is always broken","All languages have identical grammar","The app cannot store letters","Language depends on context"]'::jsonb, 'The camera is always broken', 'All languages have identical grammar', 'The app cannot store letters', 'Language depends on context',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-079', 'Engineering', 79, 'Why does a fitness app count steps imperfectly?',
    '["Motion sensors can misinterpret movement","GPS always counts every footstep","The phone cannot detect acceleration","Steps have no physical motion"]'::jsonb, 'Motion sensors can misinterpret movement', 'GPS always counts every footstep', 'The phone cannot detect acceleration', 'Steps have no physical motion',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-080', 'Engineering', 80, 'Why should you check an AI-generated fact?',
    '["AI always knows current facts","AI can produce plausible but incorrect information","AI answers are legally guaranteed","AI never uses text"]'::jsonb, 'AI always knows current facts', 'AI can produce plausible but incorrect information', 'AI answers are legally guaranteed', 'AI never uses text',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-081', 'Engineering', 81, 'Why do websites use responsive layouts?',
    '["To adapt to different screen sizes","To increase battery capacity","To disable touchscreens","To make every phone identical"]'::jsonb, 'To adapt to different screen sizes', 'To increase battery capacity', 'To disable touchscreens', 'To make every phone identical',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-082', 'Engineering', 82, 'Why might a public Wi-Fi network be risky?',
    '["It always destroys files","Untrusted networks can expose traffic or enable attacks","It removes all passwords automatically","It makes screens crack"]'::jsonb, 'It always destroys files', 'Untrusted networks can expose traffic or enable attacks', 'It removes all passwords automatically', 'It makes screens crack',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-083', 'Engineering', 83, 'Why do apps offer offline mode?',
    '["To prevent all updates","To remove the operating system","To permanently disable storage","To support tasks without a live connection"]'::jsonb, 'To prevent all updates', 'To remove the operating system', 'To permanently disable storage', 'To support tasks without a live connection',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-084', 'Engineering', 84, 'Why does a website use a confirmation before deleting an account?',
    '["To reduce accidental irreversible actions","To increase image resolution","To change the user''s phone model","To make the keyboard faster"]'::jsonb, 'To reduce accidental irreversible actions', 'To increase image resolution', 'To change the user''s phone model', 'To make the keyboard faster',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-085', 'Engineering', 85, 'Why do apps use a search suggestion list?',
    '["To disable typing","To help users find likely queries faster","To guarantee every suggestion is correct","To replace all search results"]'::jsonb, 'To disable typing', 'To help users find likely queries faster', 'To guarantee every suggestion is correct', 'To replace all search results',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-086', 'Engineering', 86, 'A queue at a ticket counter serves the first arrival first. Which data structure matches?',
    '["Queue","Stack","Set","Tree"]'::jsonb, 'Queue', 'Stack', 'Set', 'Tree',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-087', 'Engineering', 87, 'A pile of plates is removed from the top. Which data structure matches?',
    '["Queue","Dictionary","Stack","Graph"]'::jsonb, 'Queue', 'Dictionary', 'Stack', 'Graph',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-088', 'Engineering', 88, 'Which method finds a word in a sorted dictionary by repeatedly halving the search area?',
    '["Linear search","Bubble sort","Random guessing","Binary search"]'::jsonb, 'Linear search', 'Bubble sort', 'Random guessing', 'Binary search',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-089', 'Engineering', 89, 'A website distributes requests across several servers. What is this called?',
    '["Text wrapping","File renaming","Image cropping","Load balancing"]'::jsonb, 'Text wrapping', 'File renaming', 'Image cropping', 'Load balancing',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-090', 'Engineering', 90, 'An AI learns from labelled cat and dog photos. What kind of learning is this?',
    '["Data encryption","Supervised learning","Unsupervised learning","Manual sorting only"]'::jsonb, 'Data encryption', 'Supervised learning', 'Unsupervised learning', 'Manual sorting only',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-091', 'Engineering', 91, 'An AI groups similar songs without genre labels. What kind of learning is this?',
    '["Password hashing","File compression","Unsupervised learning","Supervised learning"]'::jsonb, 'Password hashing', 'File compression', 'Unsupervised learning', 'Supervised learning',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-092', 'Engineering', 92, 'What makes a database primary key useful?',
    '["It always stores a password","It uniquely identifies a record","It makes every column identical","It deletes duplicate tables"]'::jsonb, 'It always stores a password', 'It uniquely identifies a record', 'It makes every column identical', 'It deletes duplicate tables',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-093', 'Engineering', 93, 'What does an API let two applications do?',
    '["Replace their batteries","Communicate through defined interfaces","Avoid all authentication","Share a physical keyboard"]'::jsonb, 'Replace their batteries', 'Communicate through defined interfaces', 'Avoid all authentication', 'Share a physical keyboard',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-094', 'Engineering', 94, 'What is a software bug?',
    '["An unintended defect","A type of monitor","A network cable","A backup copy"]'::jsonb, 'An unintended defect', 'A type of monitor', 'A network cable', 'A backup copy',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-095', 'Engineering', 95, 'What does a cache keep for faster reuse?',
    '["Only physical cables","Only deleted accounts","Only expired passwords","Previously retrieved or computed data"]'::jsonb, 'Only physical cables', 'Only deleted accounts', 'Only expired passwords', 'Previously retrieved or computed data',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-096', 'Engineering', 96, 'What does a firewall mainly control?',
    '["Keyboard layout","Battery charging speed","Screen resolution","Network traffic according to rules"]'::jsonb, 'Keyboard layout', 'Battery charging speed', 'Screen resolution', 'Network traffic according to rules',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-097', 'Engineering', 97, 'What does hashing a password produce?',
    '["A video file","A new email address","A one-way derived value","A readable copy of the password"]'::jsonb, 'A video file', 'A new email address', 'A one-way derived value', 'A readable copy of the password',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-098', 'Engineering', 98, 'What is a database index designed to improve?',
    '["Audio volume","Monitor brightness","Physical storage weight","Lookup speed"]'::jsonb, 'Audio volume', 'Monitor brightness', 'Physical storage weight', 'Lookup speed',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-099', 'Engineering', 99, 'What does open-source software generally make available?',
    '["Unlimited free hardware","All users'' passwords","Source code under a licence allowing use and modification","Every private database"]'::jsonb, 'Unlimited free hardware', 'All users'' passwords', 'Source code under a licence allowing use and modification', 'Every private database',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'IT-100', 'Engineering', 100, 'What does an algorithm describe?',
    '["A random file extension","A sequence of steps to solve a problem","A physical computer screen","A type of battery"]'::jsonb, 'A random file extension', 'A sequence of steps to solve a problem', 'A physical computer screen', 'A type of battery',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-001', 'Medical', 1, 'What is the largest organ of the human body?',
    '["Heart","Brain","Skin","Liver"]'::jsonb, 'Heart', 'Brain', 'Skin', 'Liver',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-002', 'Medical', 2, 'What helps you balance while riding a bicycle?',
    '["Inner ear","Kidney","Stomach","Tongue"]'::jsonb, 'Inner ear', 'Kidney', 'Stomach', 'Tongue',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-003', 'Medical', 3, 'Which organ pumps blood around your body?',
    '["Liver","Lung","Heart","Brain"]'::jsonb, 'Liver', 'Lung', 'Heart', 'Brain',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-004', 'Medical', 4, 'Which organs filter waste from the blood to make urine?',
    '["Ears","Lungs","Eyes","Kidneys"]'::jsonb, 'Ears', 'Lungs', 'Eyes', 'Kidneys',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-005', 'Medical', 5, 'Which part of the eye controls how much light enters through the pupil?',
    '["Eyelid","Iris","Optic nerve","Retina"]'::jsonb, 'Eyelid', 'Iris', 'Optic nerve', 'Retina',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-006', 'Medical', 6, 'Which part of your body contains taste buds most prominently?',
    '["Ear","Tongue","Knee","Elbow"]'::jsonb, 'Ear', 'Tongue', 'Knee', 'Elbow',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-007', 'Medical', 7, 'What gives blood its red colour?',
    '["Haemoglobin","Saliva","Melanin","Calcium"]'::jsonb, 'Haemoglobin', 'Saliva', 'Melanin', 'Calcium',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-008', 'Medical', 8, 'Which cells mainly carry oxygen in blood?',
    '["Red blood cells","Nerve cells","Platelets","Skin cells"]'::jsonb, 'Red blood cells', 'Nerve cells', 'Platelets', 'Skin cells',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-009', 'Medical', 9, 'Which blood components help form clots?',
    '["Platelets","Red blood cells","Neurons","Muscle fibres"]'::jsonb, 'Platelets', 'Red blood cells', 'Neurons', 'Muscle fibres',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-010', 'Medical', 10, 'Which organs exchange oxygen and carbon dioxide with the air?',
    '["Stomach","Kidneys","Lungs","Pancreas"]'::jsonb, 'Stomach', 'Kidneys', 'Lungs', 'Pancreas',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-011', 'Medical', 11, 'Which gas do humans need for normal aerobic respiration?',
    '["Neon","Argon","Oxygen","Helium"]'::jsonb, 'Neon', 'Argon', 'Oxygen', 'Helium',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-012', 'Medical', 12, 'Which part of the body protects the brain?',
    '["Pelvis","Ankle","Ribs","Skull"]'::jsonb, 'Pelvis', 'Ankle', 'Ribs', 'Skull',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-013', 'Medical', 13, 'Which bones protect the heart and lungs?',
    '["Ribs","Finger bones","Toe bones","Jaw bones"]'::jsonb, 'Ribs', 'Finger bones', 'Toe bones', 'Jaw bones',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-014', 'Medical', 14, 'Which joint lets you bend your arm in the middle?',
    '["Elbow","Wrist","Hip","Ankle"]'::jsonb, 'Elbow', 'Wrist', 'Hip', 'Ankle',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-015', 'Medical', 15, 'Which is the longest bone in the human body?',
    '["Ulna","Clavicle","Femur","Radius"]'::jsonb, 'Ulna', 'Clavicle', 'Femur', 'Radius',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-016', 'Medical', 16, 'What connects muscles to bones?',
    '["Tendons","Arteries","Nerves","Hair follicles"]'::jsonb, 'Tendons', 'Arteries', 'Nerves', 'Hair follicles',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-017', 'Medical', 17, 'Which organ is mainly responsible for thinking and memory?',
    '["Heart","Brain","Spleen","Stomach"]'::jsonb, 'Heart', 'Brain', 'Spleen', 'Stomach',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-018', 'Medical', 18, 'What is the hard outer layer of a tooth called?',
    '["Dentine","Gum","Enamel","Pulp"]'::jsonb, 'Dentine', 'Gum', 'Enamel', 'Pulp',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-019', 'Medical', 19, 'Which body fluid begins digestion in the mouth?',
    '["Tears","Saliva","Urine","Sweat"]'::jsonb, 'Tears', 'Saliva', 'Urine', 'Sweat',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-020', 'Medical', 20, 'Where does most nutrient absorption occur?',
    '["Large intestine","Small intestine","Mouth","Oesophagus"]'::jsonb, 'Large intestine', 'Small intestine', 'Mouth', 'Oesophagus',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-021', 'Medical', 21, 'Which organ stores urine before it leaves the body?',
    '["Liver","Gallbladder","Bladder","Heart"]'::jsonb, 'Liver', 'Gallbladder', 'Bladder', 'Heart',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-022', 'Medical', 22, 'Which organ produces bile?',
    '["Stomach","Lung","Kidney","Liver"]'::jsonb, 'Stomach', 'Lung', 'Kidney', 'Liver',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-023', 'Medical', 23, 'Which organ stores bile?',
    '["Spleen","Pancreas","Gallbladder","Bladder"]'::jsonb, 'Spleen', 'Pancreas', 'Gallbladder', 'Bladder',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-024', 'Medical', 24, 'What helps protect the eyes from dust at their edges?',
    '["Fingernails","Eyelashes","Ribs","Teeth"]'::jsonb, 'Fingernails', 'Eyelashes', 'Ribs', 'Teeth',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-025', 'Medical', 25, 'What helps cool your body when sweat evaporates?',
    '["Blood clotting","Bone growth","Heat loss","Hair growth"]'::jsonb, 'Blood clotting', 'Bone growth', 'Heat loss', 'Hair growth',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-026', 'Medical', 26, 'Which pigment contributes to skin colour?',
    '["Melanin","Insulin","Saliva","Collagen"]'::jsonb, 'Melanin', 'Insulin', 'Saliva', 'Collagen',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-027', 'Medical', 27, 'What does a thermometer measure?',
    '["Temperature","Height","Blood group","Oxygen saturation"]'::jsonb, 'Temperature', 'Height', 'Blood group', 'Oxygen saturation',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-028', 'Medical', 28, 'What does a stethoscope help a clinician hear?',
    '["Internal body sounds","Vitamin levels","Blood group","Bone colour"]'::jsonb, 'Internal body sounds', 'Vitamin levels', 'Blood group', 'Bone colour',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-029', 'Medical', 29, 'What does a weighing scale measure in everyday use?',
    '["Heart rhythm","Blood oxygen","Body weight","Vision clarity"]'::jsonb, 'Heart rhythm', 'Blood oxygen', 'Body weight', 'Vision clarity',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-030', 'Medical', 30, 'Which device estimates blood oxygen saturation at a fingertip?',
    '["Pulse oximeter","Stethoscope","Thermometer","Weighing scale"]'::jsonb, 'Pulse oximeter', 'Stethoscope', 'Thermometer', 'Weighing scale',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-031', 'Medical', 31, 'Which medical test commonly records heart electrical activity?',
    '["ECG","Eye chart","Hearing test","Urine dipstick"]'::jsonb, 'ECG', 'Eye chart', 'Hearing test', 'Urine dipstick',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-032', 'Medical', 32, 'Which imaging method commonly shows a broken bone?',
    '["ECG","Blood pressure measurement","X-ray","Hearing test"]'::jsonb, 'ECG', 'Blood pressure measurement', 'X-ray', 'Hearing test',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-033', 'Medical', 33, 'What is a microscope useful for viewing?',
    '["Distant planets","Heart sounds","Body weight","Very small objects"]'::jsonb, 'Distant planets', 'Heart sounds', 'Body weight', 'Very small objects',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-034', 'Medical', 34, 'What does a hearing test assess?',
    '["Blood sugar","Skin temperature","Ability to hear sounds","Bone strength"]'::jsonb, 'Blood sugar', 'Skin temperature', 'Ability to hear sounds', 'Bone strength',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-035', 'Medical', 35, 'What does an eye chart usually assess?',
    '["Visual acuity","Lung volume","Heart rate","Blood pressure"]'::jsonb, 'Visual acuity', 'Lung volume', 'Heart rate', 'Blood pressure',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-036', 'Medical', 36, 'Which professional specialises in dental care?',
    '["Audiologist","Optometrist","Radiographer","Dentist"]'::jsonb, 'Audiologist', 'Optometrist', 'Radiographer', 'Dentist',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-037', 'Medical', 37, 'Which professional helps restore movement through rehabilitation?',
    '["Optician","Physiotherapist","Pharmacist","Dentist"]'::jsonb, 'Optician', 'Physiotherapist', 'Pharmacist', 'Dentist',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-038', 'Medical', 38, 'What is the main purpose of a bandage on a minor wound?',
    '["Protect the wound","Improve hearing","Increase height","Change blood group"]'::jsonb, 'Protect the wound', 'Improve hearing', 'Increase height', 'Change blood group',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-039', 'Medical', 39, 'What does washing hands with soap help remove?',
    '["All skin pigment","Hair roots","Dirt and many microbes","Bone minerals"]'::jsonb, 'All skin pigment', 'Hair roots', 'Dirt and many microbes', 'Bone minerals',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-040', 'Medical', 40, 'Which nutrient is especially important for building and repairing tissues?',
    '["Sodium","Vitamin C","Water","Protein"]'::jsonb, 'Sodium', 'Vitamin C', 'Water', 'Protein',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-041', 'Medical', 41, 'Which mineral is a major component of bones and teeth?',
    '["Calcium","Iodine","Iron","Zinc"]'::jsonb, 'Calcium', 'Iodine', 'Iron', 'Zinc',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-042', 'Medical', 42, 'Which vitamin can the skin produce with UVB exposure?',
    '["Vitamin D","Vitamin B12","Vitamin C","Vitamin K"]'::jsonb, 'Vitamin D', 'Vitamin B12', 'Vitamin C', 'Vitamin K',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-043', 'Medical', 43, 'Which vitamin is found in oranges in significant amounts?',
    '["Vitamin B12","Vitamin C","Vitamin D","Vitamin A"]'::jsonb, 'Vitamin B12', 'Vitamin C', 'Vitamin D', 'Vitamin A',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-044', 'Medical', 44, 'Which nutrient is the body''s main readily available dietary energy source?',
    '["Water","Vitamins","Minerals","Carbohydrates"]'::jsonb, 'Water', 'Vitamins', 'Minerals', 'Carbohydrates',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-045', 'Medical', 45, 'Which organ produces insulin?',
    '["Bladder","Lung","Heart","Pancreas"]'::jsonb, 'Bladder', 'Lung', 'Heart', 'Pancreas',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-046', 'Medical', 46, 'What does a pulse count tell you?',
    '["Bone density","Body height","Heartbeats per minute","Blood group"]'::jsonb, 'Bone density', 'Body height', 'Heartbeats per minute', 'Blood group',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-047', 'Medical', 47, 'What is the clear front surface of the eye called?',
    '["Retina","Cornea","Iris","Optic nerve"]'::jsonb, 'Retina', 'Cornea', 'Iris', 'Optic nerve',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-048', 'Medical', 48, 'Which sense detects odours?',
    '["Touch","Sight","Hearing","Smell"]'::jsonb, 'Touch', 'Sight', 'Hearing', 'Smell',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-049', 'Medical', 49, 'What helps move food down the oesophagus?',
    '["Heartbeats","Gravity alone","Air pressure alone","Muscle contractions"]'::jsonb, 'Heartbeats', 'Gravity alone', 'Air pressure alone', 'Muscle contractions',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-050', 'Medical', 50, 'Which muscle is the main driver of normal breathing?',
    '["Tongue","Calf muscle","Diaphragm","Biceps"]'::jsonb, 'Tongue', 'Calf muscle', 'Diaphragm', 'Biceps',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-051', 'Medical', 51, 'Why do goosebumps appear when you feel cold?',
    '["Blood stops flowing","Tiny muscles pull hairs upright","Bones expand","Sweat glands disappear"]'::jsonb, 'Blood stops flowing', 'Tiny muscles pull hairs upright', 'Bones expand', 'Sweat glands disappear',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-052', 'Medical', 52, 'Why does your recorded voice sound different?',
    '["Microphones change your age","Your lungs create two voices","You normally hear it through air and bone vibrations","Your ears change shape"]'::jsonb, 'Microphones change your age', 'Your lungs create two voices', 'You normally hear it through air and bone vibrations', 'Your ears change shape',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-053', 'Medical', 53, 'Why can eating ice cream quickly cause brain freeze?',
    '["Rapid cooling triggers a nerve and blood vessel response","Teeth permanently shrink","The stomach stops working","The brain actually freezes"]'::jsonb, 'Rapid cooling triggers a nerve and blood vessel response', 'Teeth permanently shrink', 'The stomach stops working', 'The brain actually freezes',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-054', 'Medical', 54, 'Why might your heart race during a scary movie?',
    '["Bones need extra calcium","Blood temporarily disappears","Digestion stops permanently","Fight-or-flight response"]'::jsonb, 'Bones need extra calcium', 'Blood temporarily disappears', 'Digestion stops permanently', 'Fight-or-flight response',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-055', 'Medical', 55, 'Why do pupils become smaller in bright light?',
    '["To change eye colour","To limit incoming light","To increase heart rate","To improve hearing"]'::jsonb, 'To change eye colour', 'To limit incoming light', 'To increase heart rate', 'To improve hearing',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-056', 'Medical', 56, 'Why do you blink?',
    '["To spread tears and protect the eye surface","To pump blood","To digest food","To strengthen teeth"]'::jsonb, 'To spread tears and protect the eye surface', 'To pump blood', 'To digest food', 'To strengthen teeth',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-057', 'Medical', 57, 'Why do eyes water when cutting onions?',
    '["The pupil changes colour","Airborne irritants stimulate tears","Onions lower body temperature","The retina absorbs sugar"]'::jsonb, 'The pupil changes colour', 'Airborne irritants stimulate tears', 'Onions lower body temperature', 'The retina absorbs sugar',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-058', 'Medical', 58, 'Why do ears sometimes pop on an aeroplane?',
    '["Blood changes type","Ear bones grow","Air pressure equalises across the eardrum","The tongue swells"]'::jsonb, 'Blood changes type', 'Ear bones grow', 'Air pressure equalises across the eardrum', 'The tongue swells',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-059', 'Medical', 59, 'Why does your stomach sometimes growl?',
    '["Movement of gas and fluid in the digestive tract","The lungs release sound there","The heart beats inside it","Bones rub together"]'::jsonb, 'Movement of gas and fluid in the digestive tract', 'The lungs release sound there', 'The heart beats inside it', 'Bones rub together',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-060', 'Medical', 60, 'Why can a bruise change colour as it heals?',
    '["Skin changes blood group","Bones dissolve","Sweat turns into ink","Blood pigments break down"]'::jsonb, 'Skin changes blood group', 'Bones dissolve', 'Sweat turns into ink', 'Blood pigments break down',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-061', 'Medical', 61, 'Why do you breathe faster during exercise?',
    '["Teeth need more calcium","Muscles need more oxygen and carbon dioxide removal","The eyes need less light","The skull needs more space"]'::jsonb, 'Teeth need more calcium', 'Muscles need more oxygen and carbon dioxide removal', 'The eyes need less light', 'The skull needs more space',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-062', 'Medical', 62, 'Why does your face sometimes turn red during exercise?',
    '["The bones release pigment","More blood flows near the skin","Blood becomes a different type","The skin loses all water"]'::jsonb, 'The bones release pigment', 'More blood flows near the skin', 'Blood becomes a different type', 'The skin loses all water',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-063', 'Medical', 63, 'Why does a cut sometimes form a scab?',
    '["The skin turns into bone","Sweat becomes a muscle","Nerves stop growing forever","A clot dries and protects the healing surface"]'::jsonb, 'The skin turns into bone', 'Sweat becomes a muscle', 'Nerves stop growing forever', 'A clot dries and protects the healing surface',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-064', 'Medical', 64, 'Why does touching a hot object cause a quick withdrawal?',
    '["A protective reflex","A change in eye colour","A digestive response","A change in blood group"]'::jsonb, 'A protective reflex', 'A change in eye colour', 'A digestive response', 'A change in blood group',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-065', 'Medical', 65, 'Why do muscles sometimes feel sore a day after unfamiliar exercise?',
    '["Bones have stopped growing","Exercise-related muscle stress and repair","Lactic acid remains trapped for weeks","Blood has lost all oxygen"]'::jsonb, 'Bones have stopped growing', 'Exercise-related muscle stress and repair', 'Lactic acid remains trapped for weeks', 'Blood has lost all oxygen',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-066', 'Medical', 66, 'Why does a blocked nose make food seem less flavourful?',
    '["Smell contributes to flavour","The stomach stops digesting","Taste buds disappear permanently","Teeth stop sensing pressure"]'::jsonb, 'Smell contributes to flavour', 'The stomach stops digesting', 'Taste buds disappear permanently', 'Teeth stop sensing pressure',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-067', 'Medical', 67, 'Why does chewing food help digestion?',
    '["It removes all nutrients","It breaks food into smaller pieces","It prevents saliva production","It replaces stomach acid"]'::jsonb, 'It removes all nutrients', 'It breaks food into smaller pieces', 'It prevents saliva production', 'It replaces stomach acid',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-068', 'Medical', 68, 'Why does the body shiver when cold?',
    '["The lungs store extra water","Bones produce ice","The heart stops briefly","Muscle activity generates heat"]'::jsonb, 'The lungs store extra water', 'Bones produce ice', 'The heart stops briefly', 'Muscle activity generates heat',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-069', 'Medical', 69, 'Why do fingers sometimes wrinkle after a long soak?',
    '["Fingernails dissolve","Nervous-system responses change skin blood vessels","Bones absorb water","Blood becomes thicker permanently"]'::jsonb, 'Fingernails dissolve', 'Nervous-system responses change skin blood vessels', 'Bones absorb water', 'Blood becomes thicker permanently',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-070', 'Medical', 70, 'Why do hiccups produce a sudden sound?',
    '["The stomach produces air continuously","Involuntary diaphragm contraction followed by vocal fold closure","The tongue loses its muscles","The heart skips every beat"]'::jsonb, 'The stomach produces air continuously', 'Involuntary diaphragm contraction followed by vocal fold closure', 'The tongue loses its muscles', 'The heart skips every beat',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-071', 'Medical', 71, 'Why does a doctor use a blood pressure cuff?',
    '["To measure lung colour","To determine blood group","To count teeth","To estimate pressure in arteries"]'::jsonb, 'To measure lung colour', 'To determine blood group', 'To count teeth', 'To estimate pressure in arteries',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-072', 'Medical', 72, 'Why do clinicians wear gloves for certain procedures?',
    '["To measure pulse faster","To increase hand strength","To reduce contamination and exposure","To improve hearing"]'::jsonb, 'To measure pulse faster', 'To increase hand strength', 'To reduce contamination and exposure', 'To improve hearing',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-073', 'Medical', 73, 'Why are vaccines useful?',
    '["They cure every infection instantly","They change blood group","They replace all white blood cells","They train immune responses against specific threats"]'::jsonb, 'They cure every infection instantly', 'They change blood group', 'They replace all white blood cells', 'They train immune responses against specific threats',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-074', 'Medical', 74, 'Why do antibiotics not treat ordinary viral colds?',
    '["Viruses contain no genetic material","Antibiotics only reduce fever","They target bacteria rather than viruses","Viruses are always larger"]'::jsonb, 'Viruses contain no genetic material', 'Antibiotics only reduce fever', 'They target bacteria rather than viruses', 'Viruses are always larger',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-075', 'Medical', 75, 'Why is sleep important for learning?',
    '["It changes the shape of bones","It permanently stops brain activity","It replaces oxygen","It supports memory consolidation"]'::jsonb, 'It changes the shape of bones', 'It permanently stops brain activity', 'It replaces oxygen', 'It supports memory consolidation',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-076', 'Medical', 76, 'Why does dehydration sometimes make urine darker?',
    '["The kidneys stop filtering forever","Blood becomes blue","Urine becomes more concentrated","The bladder changes colour"]'::jsonb, 'The kidneys stop filtering forever', 'Blood becomes blue', 'Urine becomes more concentrated', 'The bladder changes colour',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-077', 'Medical', 77, 'Why do people sweat more in hot weather?',
    '["To produce extra red blood cells","To change eye colour","To increase bone density","To help release body heat"]'::jsonb, 'To produce extra red blood cells', 'To change eye colour', 'To increase bone density', 'To help release body heat',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-078', 'Medical', 78, 'Why is fibre useful in the diet?',
    '["It directly pumps blood","It supports normal bowel function","It replaces all proteins","It prevents every infection"]'::jsonb, 'It directly pumps blood', 'It supports normal bowel function', 'It replaces all proteins', 'It prevents every infection',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-079', 'Medical', 79, 'Why do teeth need regular brushing?',
    '["To change tooth shape","To remove plaque and reduce decay risk","To replace enamel instantly","To improve hearing"]'::jsonb, 'To change tooth shape', 'To remove plaque and reduce decay risk', 'To replace enamel instantly', 'To improve hearing',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-080', 'Medical', 80, 'Why does a dentist use a small mirror?',
    '["To measure blood pressure","To identify blood type","To check lung sounds","To see hard-to-view tooth surfaces"]'::jsonb, 'To measure blood pressure', 'To identify blood type', 'To check lung sounds', 'To see hard-to-view tooth surfaces',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-081', 'Medical', 81, 'Why might a clinician ask about allergies before treatment?',
    '["To reduce risk of harmful reactions","To measure bone length","To determine shoe size","To predict eye colour"]'::jsonb, 'To reduce risk of harmful reactions', 'To measure bone length', 'To determine shoe size', 'To predict eye colour',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-082', 'Medical', 82, 'Why is a medical history useful?',
    '["It provides context for clinical decisions","It measures heart rhythm directly","It replaces consent","It guarantees a diagnosis without tests"]'::jsonb, 'It provides context for clinical decisions', 'It measures heart rhythm directly', 'It replaces consent', 'It guarantees a diagnosis without tests',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-083', 'Medical', 83, 'Why do laboratories label samples carefully?',
    '["To change blood colour","To make samples heavier","To link results to the correct patient","To speed up every chemical reaction"]'::jsonb, 'To change blood colour', 'To make samples heavier', 'To link results to the correct patient', 'To speed up every chemical reaction',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-084', 'Medical', 84, 'Why are sterile instruments used in surgery?',
    '["To increase their weight","To make them magnetic","To reduce infection risk","To improve their colour"]'::jsonb, 'To increase their weight', 'To make them magnetic', 'To reduce infection risk', 'To improve their colour',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-085', 'Medical', 85, 'Why does an ultrasound scan use gel?',
    '["To make bones glow","To improve sound transmission between probe and skin","To produce X-rays","To cool the heart"]'::jsonb, 'To make bones glow', 'To improve sound transmission between probe and skin', 'To produce X-rays', 'To cool the heart',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-086', 'Medical', 86, 'Which imaging method uses magnetic fields and radio waves?',
    '["PET","MRI","X-ray","CT"]'::jsonb, 'PET', 'MRI', 'X-ray', 'CT',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-087', 'Medical', 87, 'Which cell structure produces much of the ATP during aerobic respiration?',
    '["Ribosome","Mitochondria","Golgi apparatus","Nucleus"]'::jsonb, 'Ribosome', 'Mitochondria', 'Golgi apparatus', 'Nucleus',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-088', 'Medical', 88, 'Which part of a neuron typically carries signals away from its cell body?',
    '["Nucleus","Dendrite","Axon","Cell membrane only"]'::jsonb, 'Nucleus', 'Dendrite', 'Axon', 'Cell membrane only',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-089', 'Medical', 89, 'What is the basic filtering unit of a kidney called?',
    '["Neuron","Alveolus","Villus","Nephron"]'::jsonb, 'Neuron', 'Alveolus', 'Villus', 'Nephron',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-090', 'Medical', 90, 'Which tiny air sacs in the lungs exchange gases?',
    '["Tendons","Capillaries alone","Alveoli","Villi"]'::jsonb, 'Tendons', 'Capillaries alone', 'Alveoli', 'Villi',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-091', 'Medical', 91, 'What helps keep blood flowing in one direction through the heart?',
    '["Cartilage","Valves","Ribs","Tendons"]'::jsonb, 'Cartilage', 'Valves', 'Ribs', 'Tendons',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-092', 'Medical', 92, 'Which blood vessels generally carry blood away from the heart?',
    '["Veins","Capillaries","Lymph vessels","Arteries"]'::jsonb, 'Veins', 'Capillaries', 'Lymph vessels', 'Arteries',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-093', 'Medical', 93, 'Which protein helps muscles contract along with actin?',
    '["Amylase","Keratin","Myosin","Haemoglobin"]'::jsonb, 'Amylase', 'Keratin', 'Myosin', 'Haemoglobin',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 2, 'C', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-094', 'Medical', 94, 'What is the main role of insulin in blood glucose regulation?',
    '["Raises blood glucose directly","Stops all digestion","Prevents oxygen transport","Helps lower blood glucose"]'::jsonb, 'Raises blood glucose directly', 'Stops all digestion', 'Prevents oxygen transport', 'Helps lower blood glucose',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-095', 'Medical', 95, 'Which immune cells can develop into antibody-secreting plasma cells?',
    '["Red blood cells","Muscle cells","Platelets","B lymphocytes"]'::jsonb, 'Red blood cells', 'Muscle cells', 'Platelets', 'B lymphocytes',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-096', 'Medical', 96, 'What is the name for the body''s maintenance of stable internal conditions?',
    '["Homeostasis","Osmosis alone","Fermentation","Photosynthesis"]'::jsonb, 'Homeostasis', 'Osmosis alone', 'Fermentation', 'Photosynthesis',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-097', 'Medical', 97, 'What is the main purpose of a clinical control group?',
    '["Guarantee a positive result","Provide a comparison for evaluating an intervention","Replace all measurements","Remove the need for consent"]'::jsonb, 'Guarantee a positive result', 'Provide a comparison for evaluating an intervention', 'Replace all measurements', 'Remove the need for consent',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-098', 'Medical', 98, 'Which process moves water across a selectively permeable membrane?',
    '["Osmosis","Digestion","Clotting","Ventilation"]'::jsonb, 'Osmosis', 'Digestion', 'Clotting', 'Ventilation',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 0, 'A', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-099', 'Medical', 99, 'What does a spirometer measure?',
    '["Blood glucose","Bone length","Eye pressure","Air volumes or flow during breathing"]'::jsonb, 'Blood glucose', 'Bone length', 'Eye pressure', 'Air volumes or flow during breathing',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;

  insert into public.quiz_questions (
    question_code, stream, display_order, question_text,
    options, option_a, option_b, option_c, option_d,
    difficulty, active_status
  )
  values (
    'MED-100', 'Medical', 100, 'Which structure in the inner ear converts sound vibrations into nerve signals?',
    '["Pinna","Eardrum","Eustachian tube","Cochlea"]'::jsonb, 'Pinna', 'Eardrum', 'Eustachian tube', 'Cochlea',
    'easy-fun', true
  )
  on conflict (question_code) where question_code is not null do update set
    stream = excluded.stream,
    display_order = excluded.display_order,
    question_text = excluded.question_text,
    options = excluded.options,
    option_a = excluded.option_a,
    option_b = excluded.option_b,
    option_c = excluded.option_c,
    option_d = excluded.option_d,
    difficulty = excluded.difficulty,
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 3, 'D', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;
end $$;

commit;
