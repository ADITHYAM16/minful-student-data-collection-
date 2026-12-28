-- Seed: 200-question bank (100 Engineering IT + 100 Medical)
-- Generated and validated from Engineering_IT_Question_Bank.docx & Medical_Question_Bank.docx
-- Safe to re-run (idempotent on question_code).

begin;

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
    'IT-001', 'Engineering', 1, 'Which data structure follows FIFO?',
    '["Stack","Set","Queue","Tree"]'::jsonb, 'Stack', 'Set', 'Queue', 'Tree',
    'moderate', true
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
    'IT-002', 'Engineering', 2, 'Which data structure supports LIFO removal?',
    '["Stack","Heap","Queue","Graph"]'::jsonb, 'Stack', 'Heap', 'Queue', 'Graph',
    'moderate', true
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
    'IT-003', 'Engineering', 3, 'Which search requires sorted input for its usual logarithmic implementation?',
    '["Linear search","Breadth-first search","Binary search","Depth-first search"]'::jsonb, 'Linear search', 'Breadth-first search', 'Binary search', 'Depth-first search',
    'moderate', true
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
    'IT-004', 'Engineering', 4, 'Which algorithm finds shortest paths in an unweighted graph?',
    '["Binary search","Breadth-first search","Depth-first search","Selection sort"]'::jsonb, 'Binary search', 'Breadth-first search', 'Depth-first search', 'Selection sort',
    'moderate', true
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
    'IT-005', 'Engineering', 5, 'Which structure stores key-value pairs for fast average lookup?',
    '["Hash table","Array queue","Stack","Linked list"]'::jsonb, 'Hash table', 'Array queue', 'Stack', 'Linked list',
    'moderate', true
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
    'IT-006', 'Engineering', 6, 'Which sorting algorithm partitions around a pivot?',
    '["Merge sort","Insertion sort","Bubble sort","Quicksort"]'::jsonb, 'Merge sort', 'Insertion sort', 'Bubble sort', 'Quicksort',
    'moderate', true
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
    'IT-007', 'Engineering', 7, 'Which technique solves overlapping subproblems by storing results?',
    '["Random sampling","Dynamic programming","Brute force","Linear scanning"]'::jsonb, 'Random sampling', 'Dynamic programming', 'Brute force', 'Linear scanning',
    'moderate', true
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
    'IT-008', 'Engineering', 8, 'What is the worst-case time complexity of linear search?',
    '["O(log n)","O(n)","O(1)","O(n²)"]'::jsonb, 'O(log n)', 'O(n)', 'O(1)', 'O(n²)',
    'moderate', true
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
    'IT-009', 'Engineering', 9, 'Which structure is commonly used for priority queues?',
    '["Linked list","Hash set","Heap","Stack"]'::jsonb, 'Linked list', 'Hash set', 'Heap', 'Stack',
    'moderate', true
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
    'IT-010', 'Engineering', 10, 'Which traversal of a binary search tree produces sorted keys?',
    '["Level order","Inorder","Postorder","Preorder"]'::jsonb, 'Level order', 'Inorder', 'Postorder', 'Preorder',
    'moderate', true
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
    'IT-011', 'Engineering', 11, 'Which OOP concept hides internal state behind controlled interfaces?',
    '["Encapsulation","Inheritance","Recursion","Polymorphism"]'::jsonb, 'Encapsulation', 'Inheritance', 'Recursion', 'Polymorphism',
    'moderate', true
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
    'IT-012', 'Engineering', 12, 'Which OOP concept allows subclasses to reuse parent behaviour?',
    '["Inheritance","Encapsulation","Composition","Iteration"]'::jsonb, 'Inheritance', 'Encapsulation', 'Composition', 'Iteration',
    'moderate', true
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
    'IT-013', 'Engineering', 13, 'Which mechanism handles runtime exceptions in Python?',
    '["import/as","with/as","for/else","try/except"]'::jsonb, 'import/as', 'with/as', 'for/else', 'try/except',
    'moderate', true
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
    'IT-014', 'Engineering', 14, 'Which Python collection is immutable?',
    '["Tuple","List","Dictionary","Set"]'::jsonb, 'Tuple', 'List', 'Dictionary', 'Set',
    'moderate', true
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
    'IT-015', 'Engineering', 15, 'Which JavaScript declaration has block scope and allows reassignment?',
    '["import","const","let","var"]'::jsonb, 'import', 'const', 'let', 'var',
    'moderate', true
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
    'IT-016', 'Engineering', 16, 'Which JavaScript feature represents a future asynchronous result?',
    '["Prototype","Promise","Generator function","Symbol"]'::jsonb, 'Prototype', 'Promise', 'Generator function', 'Symbol',
    'moderate', true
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
    'IT-017', 'Engineering', 17, 'Which HTML element represents the main navigation links?',
    '["aside","footer","article","nav"]'::jsonb, 'aside', 'footer', 'article', 'nav',
    'moderate', true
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
    'IT-018', 'Engineering', 18, 'Which CSS layout is designed for rows and columns together?',
    '["Inline","Float","Grid","Position absolute"]'::jsonb, 'Inline', 'Float', 'Grid', 'Position absolute',
    'moderate', true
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
    'IT-019', 'Engineering', 19, 'Which HTTP method conventionally retrieves a resource without modifying it?',
    '["GET","POST","DELETE","PATCH"]'::jsonb, 'GET', 'POST', 'DELETE', 'PATCH',
    'moderate', true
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
    'IT-020', 'Engineering', 20, 'Which HTTP status indicates an unauthenticated request?',
    '["500","404","403","401"]'::jsonb, '500', '404', '403', '401',
    'moderate', true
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
    'IT-021', 'Engineering', 21, 'Which HTTP status indicates a resource was not found?',
    '["301","404","200","201"]'::jsonb, '301', '404', '200', '201',
    'moderate', true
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
    'IT-022', 'Engineering', 22, 'Which format commonly represents structured API data?',
    '["JPEG","CSS","JSON","MP3"]'::jsonb, 'JPEG', 'CSS', 'JSON', 'MP3',
    'moderate', true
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
    'IT-023', 'Engineering', 23, 'Which browser mechanism restricts cross-origin script requests?',
    '["File compression","DNS caching","TCP handshake","Same-origin policy"]'::jsonb, 'File compression', 'DNS caching', 'TCP handshake', 'Same-origin policy',
    'moderate', true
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
    'IT-024', 'Engineering', 24, 'Which protocol encrypts HTTP traffic?',
    '["ARP","TLS","DHCP","FTP"]'::jsonb, 'ARP', 'TLS', 'DHCP', 'FTP',
    'moderate', true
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
    'IT-025', 'Engineering', 25, 'Which DNS record maps a hostname to an IPv4 address?',
    '["TXT","AAAA","MX","A"]'::jsonb, 'TXT', 'AAAA', 'MX', 'A',
    'moderate', true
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
    'IT-026', 'Engineering', 26, 'Which protocol assigns IP addresses automatically on a local network?',
    '["SMTP","SSH","DHCP","ICMP"]'::jsonb, 'SMTP', 'SSH', 'DHCP', 'ICMP',
    'moderate', true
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
    'IT-027', 'Engineering', 27, 'Which transport protocol provides reliable ordered delivery?',
    '["IP","TCP","UDP","ARP"]'::jsonb, 'IP', 'TCP', 'UDP', 'ARP',
    'moderate', true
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
    'IT-028', 'Engineering', 28, 'Which device forwards packets between IP networks?',
    '["Access point only","Hub","Router","Repeater"]'::jsonb, 'Access point only', 'Hub', 'Router', 'Repeater',
    'moderate', true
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
    'IT-029', 'Engineering', 29, 'Which protocol is commonly used to send email between mail servers?',
    '["SNMP","SMTP","POP3","IMAP"]'::jsonb, 'SNMP', 'SMTP', 'POP3', 'IMAP',
    'moderate', true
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
    'IT-030', 'Engineering', 30, 'Which address identifies a network interface at the Ethernet link layer?',
    '["URL","MAC address","Port number","Domain name"]'::jsonb, 'URL', 'MAC address', 'Port number', 'Domain name',
    'moderate', true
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
    'IT-031', 'Engineering', 31, 'Which SQL clause filters rows before grouping?',
    '["GROUP BY","HAVING","WHERE","ORDER BY"]'::jsonb, 'GROUP BY', 'HAVING', 'WHERE', 'ORDER BY',
    'moderate', true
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
    'IT-032', 'Engineering', 32, 'Which SQL clause filters aggregated groups?',
    '["WHERE","SELECT","HAVING","LIMIT"]'::jsonb, 'WHERE', 'SELECT', 'HAVING', 'LIMIT',
    'moderate', true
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
    'IT-033', 'Engineering', 33, 'Which SQL operation combines rows based on related columns?',
    '["ALTER","TRUNCATE","DROP","JOIN"]'::jsonb, 'ALTER', 'TRUNCATE', 'DROP', 'JOIN',
    'moderate', true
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
    'IT-034', 'Engineering', 34, 'Which constraint uniquely identifies each row in a table?',
    '["Primary key","Default","Check constraint","Foreign key"]'::jsonb, 'Primary key', 'Default', 'Check constraint', 'Foreign key',
    'moderate', true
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
    'IT-035', 'Engineering', 35, 'Which constraint enforces a reference to a row in another table?',
    '["Index","Not null","Foreign key","Default"]'::jsonb, 'Index', 'Not null', 'Foreign key', 'Default',
    'moderate', true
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
    'IT-036', 'Engineering', 36, 'Which ACID property means a transaction completes entirely or not at all?',
    '["Durability","Atomicity","Isolation","Consistency"]'::jsonb, 'Durability', 'Atomicity', 'Isolation', 'Consistency',
    'moderate', true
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
    'IT-037', 'Engineering', 37, 'Which database feature improves lookup speed at the cost of storage and write overhead?',
    '["Foreign key","View","Index","Trigger"]'::jsonb, 'Foreign key', 'View', 'Index', 'Trigger',
    'moderate', true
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
    'IT-038', 'Engineering', 38, 'Which normal form removes partial dependencies on a composite candidate key?',
    '["Third normal form","Fourth normal form","Second normal form","First normal form"]'::jsonb, 'Third normal form', 'Fourth normal form', 'Second normal form', 'First normal form',
    'moderate', true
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
    'IT-039', 'Engineering', 39, 'Which SQL function counts rows including rows containing NULL values?',
    '["COUNT(*)","COUNT(column)","AVG(column)","SUM(column)"]'::jsonb, 'COUNT(*)', 'COUNT(column)', 'AVG(column)', 'SUM(column)',
    'moderate', true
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
    'IT-040', 'Engineering', 40, 'Which database mechanism automatically runs logic after a specified data event?',
    '["Trigger","Cursor","View","Index"]'::jsonb, 'Trigger', 'Cursor', 'View', 'Index',
    'moderate', true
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
    'IT-041', 'Engineering', 41, 'Which technique stores passwords as non-reversible derived values?',
    '["Base64 encoding","Compression","Symmetric encryption","Password hashing"]'::jsonb, 'Base64 encoding', 'Compression', 'Symmetric encryption', 'Password hashing',
    'moderate', true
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
    'IT-042', 'Engineering', 42, 'Which attack uses deceptive messages to steal credentials?',
    '["Phishing","Data replication","Packet routing","Load testing"]'::jsonb, 'Phishing', 'Data replication', 'Packet routing', 'Load testing',
    'moderate', true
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
    'IT-043', 'Engineering', 43, 'Which defence uses an additional independent login factor?',
    '["Single sign-on","Multi-factor authentication","Session caching","Password reuse"]'::jsonb, 'Single sign-on', 'Multi-factor authentication', 'Session caching', 'Password reuse',
    'moderate', true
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
    'IT-044', 'Engineering', 44, 'Which principle grants only permissions needed for a task?',
    '["Open access","Shared ownership","Least privilege","Full delegation"]'::jsonb, 'Open access', 'Shared ownership', 'Least privilege', 'Full delegation',
    'moderate', true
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
    'IT-045', 'Engineering', 45, 'Which technique prevents SQL injection when supplying query values?',
    '["Parameterized queries","Client-side validation alone","URL encoding","String concatenation"]'::jsonb, 'Parameterized queries', 'Client-side validation alone', 'URL encoding', 'String concatenation',
    'moderate', true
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
    'IT-046', 'Engineering', 46, 'Which vulnerability allows untrusted script to execute in another user''s browser?',
    '["Buffering","Deadlock","Cross-site scripting","DNS caching"]'::jsonb, 'Buffering', 'Deadlock', 'Cross-site scripting', 'DNS caching',
    'moderate', true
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
    'IT-047', 'Engineering', 47, 'Which security property ensures information is not altered without authorization?',
    '["Availability","Integrity","Scalability","Confidentiality"]'::jsonb, 'Availability', 'Integrity', 'Scalability', 'Confidentiality',
    'moderate', true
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
    'IT-048', 'Engineering', 48, 'Which cryptographic method uses a public and private key pair?',
    '["Asymmetric cryptography","Encoding","Hashing","Symmetric cryptography"]'::jsonb, 'Asymmetric cryptography', 'Encoding', 'Hashing', 'Symmetric cryptography',
    'moderate', true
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
    'IT-049', 'Engineering', 49, 'Which practice adds unique random data before password hashing?',
    '["Salting","Caching","Indexing","Minification"]'::jsonb, 'Salting', 'Caching', 'Indexing', 'Minification',
    'moderate', true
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
    'IT-050', 'Engineering', 50, 'Which security control filters network traffic according to rules?',
    '["Database view","Scheduler","Compiler","Firewall"]'::jsonb, 'Database view', 'Scheduler', 'Compiler', 'Firewall',
    'moderate', true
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
    'IT-051', 'Engineering', 51, 'Which learning method uses labelled examples?',
    '["Reinforcement learning","Unsupervised learning","Random search","Supervised learning"]'::jsonb, 'Reinforcement learning', 'Unsupervised learning', 'Random search', 'Supervised learning',
    'moderate', true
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
    'IT-052', 'Engineering', 52, 'Which learning method groups unlabelled observations?',
    '["Reinforcement learning","Clustering","Classification with labels","Regression with labels"]'::jsonb, 'Reinforcement learning', 'Clustering', 'Classification with labels', 'Regression with labels',
    'moderate', true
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
    'IT-053', 'Engineering', 53, 'What describes excellent training performance but poor unseen-data performance?',
    '["Overfitting","Quantization","Normalization","Underflow"]'::jsonb, 'Overfitting', 'Quantization', 'Normalization', 'Underflow',
    'moderate', true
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
    'IT-054', 'Engineering', 54, 'Which dataset is used for final unbiased evaluation after model selection?',
    '["Validation set","Training set","Test set","Augmented training set"]'::jsonb, 'Validation set', 'Training set', 'Test set', 'Augmented training set',
    'moderate', true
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
    'IT-055', 'Engineering', 55, 'Which metric measures the fraction of predicted positives that are truly positive?',
    '["Accuracy","Precision","Recall","Specificity"]'::jsonb, 'Accuracy', 'Precision', 'Recall', 'Specificity',
    'moderate', true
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
    'IT-056', 'Engineering', 56, 'Which metric measures the fraction of actual positives detected?',
    '["Specificity","Recall","Precision","Mean squared error"]'::jsonb, 'Specificity', 'Recall', 'Precision', 'Mean squared error',
    'moderate', true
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
    'IT-057', 'Engineering', 57, 'Which model architecture is especially associated with attention mechanisms?',
    '["K-means","Linear regression","Transformer","Decision tree"]'::jsonb, 'K-means', 'Linear regression', 'Transformer', 'Decision tree',
    'moderate', true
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
    'IT-058', 'Engineering', 58, 'Which technique randomly disables neural network units during training?',
    '["Tokenization","Pooling","Dropout","Padding"]'::jsonb, 'Tokenization', 'Pooling', 'Dropout', 'Padding',
    'moderate', true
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
    'IT-059', 'Engineering', 59, 'Which task predicts a continuous numerical value?',
    '["Regression","Clustering","Classification","Association mining"]'::jsonb, 'Regression', 'Clustering', 'Classification', 'Association mining',
    'moderate', true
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
    'IT-060', 'Engineering', 60, 'Which method reduces feature dimensionality using orthogonal components?',
    '["PCA","Naive Bayes","KNN","Gradient descent"]'::jsonb, 'PCA', 'Naive Bayes', 'KNN', 'Gradient descent',
    'moderate', true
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
    'IT-061', 'Engineering', 61, 'Which cloud feature adjusts capacity in response to demand?',
    '["Data normalization","Auto-scaling","Version control","Static allocation"]'::jsonb, 'Data normalization', 'Auto-scaling', 'Version control', 'Static allocation',
    'moderate', true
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
    'IT-062', 'Engineering', 62, 'Which cloud model provides virtual machines and networking resources?',
    '["DNS","SaaS","IaaS","HTML"]'::jsonb, 'DNS', 'SaaS', 'IaaS', 'HTML',
    'moderate', true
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
    'IT-063', 'Engineering', 63, 'Which cloud model delivers a ready-to-use application over the internet?',
    '["SaaS","IaaS","Bare metal","Local firmware"]'::jsonb, 'SaaS', 'IaaS', 'Bare metal', 'Local firmware',
    'moderate', true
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
    'IT-064', 'Engineering', 64, 'Which tool packages applications with their dependencies into containers?',
    '["Git","Docker","DNS","SQL"]'::jsonb, 'Git', 'Docker', 'DNS', 'SQL',
    'moderate', true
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
    'IT-065', 'Engineering', 65, 'Which system orchestrates container deployments across machines?',
    '["Git","SQLite","Kubernetes","Nginx alone"]'::jsonb, 'Git', 'SQLite', 'Kubernetes', 'Nginx alone',
    'moderate', true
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
    'IT-066', 'Engineering', 66, 'Which architecture divides an application into independently deployable services?',
    '["Microservices","Batch file","Single-tier desktop","Monolith"]'::jsonb, 'Microservices', 'Batch file', 'Single-tier desktop', 'Monolith',
    'moderate', true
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
    'IT-067', 'Engineering', 67, 'Which component distributes incoming requests among servers?',
    '["Text editor","Compiler","Database trigger","Load balancer"]'::jsonb, 'Text editor', 'Compiler', 'Database trigger', 'Load balancer',
    'moderate', true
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
    'IT-068', 'Engineering', 68, 'Which service caches content geographically near users?',
    '["IDE","SMTP","DHCP","CDN"]'::jsonb, 'IDE', 'SMTP', 'DHCP', 'CDN',
    'moderate', true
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
    'IT-069', 'Engineering', 69, 'Which approach executes code on demand without managing servers directly?',
    '["Desktop installation","Manual provisioning","Static linking","Serverless functions"]'::jsonb, 'Desktop installation', 'Manual provisioning', 'Static linking', 'Serverless functions',
    'moderate', true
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
    'IT-070', 'Engineering', 70, 'Which technique stores frequently requested data for faster retrieval?',
    '["Compilation","Encryption","Partition sorting","Caching"]'::jsonb, 'Compilation', 'Encryption', 'Partition sorting', 'Caching',
    'moderate', true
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
    'IT-071', 'Engineering', 71, 'Which Git command creates a local copy of a remote repository?',
    '["git status","git diff","git push","git clone"]'::jsonb, 'git status', 'git diff', 'git push', 'git clone',
    'moderate', true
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
    'IT-072', 'Engineering', 72, 'Which Git command records staged changes locally?',
    '["git log","git fetch","git commit","git pull"]'::jsonb, 'git log', 'git fetch', 'git commit', 'git pull',
    'moderate', true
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
    'IT-073', 'Engineering', 73, 'Which Git command uploads local commits to a remote?',
    '["git status","git push","git init","git add"]'::jsonb, 'git status', 'git push', 'git init', 'git add',
    'moderate', true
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
    'IT-074', 'Engineering', 74, 'Which Git operation combines histories from branches?',
    '["Merge","Fetch","Stage","Clone"]'::jsonb, 'Merge', 'Fetch', 'Stage', 'Clone',
    'moderate', true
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
    'IT-075', 'Engineering', 75, 'Which testing level checks individual functions in isolation?',
    '["Load testing","Unit testing","System testing","Acceptance testing"]'::jsonb, 'Load testing', 'Unit testing', 'System testing', 'Acceptance testing',
    'moderate', true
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
    'IT-076', 'Engineering', 76, 'Which testing checks interactions between components?',
    '["Smoke testing only","Usability testing","Integration testing","Unit testing"]'::jsonb, 'Smoke testing only', 'Usability testing', 'Integration testing', 'Unit testing',
    'moderate', true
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
    'IT-077', 'Engineering', 77, 'Which testing measures behaviour under expected concurrent traffic?',
    '["Accessibility testing","Static analysis","Load testing","Unit testing"]'::jsonb, 'Accessibility testing', 'Static analysis', 'Load testing', 'Unit testing',
    'moderate', true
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
    'IT-078', 'Engineering', 78, 'Which practice automatically builds and tests changes frequently?',
    '["Continuous integration","Code obfuscation","Data mining","Manual deployment"]'::jsonb, 'Continuous integration', 'Code obfuscation', 'Data mining', 'Manual deployment',
    'moderate', true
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
    'IT-079', 'Engineering', 79, 'Which file commonly excludes untracked files from Git staging?',
    '[".gitignore","package.json","README.md","index.html"]'::jsonb, '.gitignore', 'package.json', 'README.md', 'index.html',
    'moderate', true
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
    'IT-080', 'Engineering', 80, 'Which software development method uses short iterative work cycles called sprints?',
    '["Waterfall","Big bang","V-model","Scrum"]'::jsonb, 'Waterfall', 'Big bang', 'V-model', 'Scrum',
    'moderate', true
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
    'IT-081', 'Engineering', 81, 'Which OS component schedules processes and manages memory?',
    '["Shell script","Browser","Kernel","Text editor"]'::jsonb, 'Shell script', 'Browser', 'Kernel', 'Text editor',
    'moderate', true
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
    'IT-082', 'Engineering', 82, 'Which memory loses its contents when power is removed?',
    '["Flash","ROM","RAM","SSD"]'::jsonb, 'Flash', 'ROM', 'RAM', 'SSD',
    'moderate', true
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
    'IT-083', 'Engineering', 83, 'Which condition occurs when processes wait indefinitely for resources held by each other?',
    '["Caching","Spooling","Deadlock","Paging"]'::jsonb, 'Caching', 'Spooling', 'Deadlock', 'Paging',
    'moderate', true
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
    'IT-084', 'Engineering', 84, 'Which technique gives processes the illusion of a larger address space?',
    '["Disk formatting","Virtual memory","Polling","File compression"]'::jsonb, 'Disk formatting', 'Virtual memory', 'Polling', 'File compression',
    'moderate', true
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
    'IT-085', 'Engineering', 85, 'Which execution unit shares its process address space with peer units?',
    '["Thread","Separate process","Virtual machine","Container host"]'::jsonb, 'Thread', 'Separate process', 'Virtual machine', 'Container host',
    'moderate', true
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
    'IT-086', 'Engineering', 86, 'Which hardware component accelerates highly parallel numerical workloads?',
    '["GPU","Power supply","Hard disk","Network switch"]'::jsonb, 'GPU', 'Power supply', 'Hard disk', 'Network switch',
    'moderate', true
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
    'IT-087', 'Engineering', 87, 'Which number system uses base 16?',
    '["Binary","Hexadecimal","Octal","Decimal"]'::jsonb, 'Binary', 'Hexadecimal', 'Octal', 'Decimal',
    'moderate', true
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
    'IT-088', 'Engineering', 88, 'Which logic gate outputs true only when both inputs are true?',
    '["AND","NOR","OR","XOR"]'::jsonb, 'AND', 'NOR', 'OR', 'XOR',
    'moderate', true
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
    'IT-089', 'Engineering', 89, 'Which encoding standard represents characters across many languages?',
    '["TCP","MPEG","JPEG","Unicode"]'::jsonb, 'TCP', 'MPEG', 'JPEG', 'Unicode',
    'moderate', true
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
    'IT-090', 'Engineering', 90, 'Which unit equals eight bits?',
    '["Nibble","Byte","Word always","Kilobyte"]'::jsonb, 'Nibble', 'Byte', 'Word always', 'Kilobyte',
    'moderate', true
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
    'IT-091', 'Engineering', 91, 'Which technology connects physical sensors to networked applications?',
    '["Static linking","Batch compilation","Internet of Things","Desktop publishing"]'::jsonb, 'Static linking', 'Batch compilation', 'Internet of Things', 'Desktop publishing',
    'moderate', true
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
    'IT-092', 'Engineering', 92, 'Which computing approach processes data near its source?',
    '["Cold storage","Edge computing","Centralized batch processing","Offline archiving"]'::jsonb, 'Cold storage', 'Edge computing', 'Centralized batch processing', 'Offline archiving',
    'moderate', true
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
    'IT-093', 'Engineering', 93, 'Which distributed ledger structure links records using cryptographic hashes?',
    '["File directory","Stack","Relational view","Blockchain"]'::jsonb, 'File directory', 'Stack', 'Relational view', 'Blockchain',
    'moderate', true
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
    'IT-094', 'Engineering', 94, 'Which interface allows applications to communicate through defined operations?',
    '["BIOS","GPU","API","CSS"]'::jsonb, 'BIOS', 'GPU', 'API', 'CSS',
    'moderate', true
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
    'IT-095', 'Engineering', 95, 'Which technique reduces the size of data without losing information?',
    '["Quantization","Lossy compression","Lossless compression","Sampling"]'::jsonb, 'Quantization', 'Lossy compression', 'Lossless compression', 'Sampling',
    'moderate', true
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
    'IT-096', 'Engineering', 96, 'Which accessibility feature describes meaningful images for screen readers?',
    '["Animation duration","CSS shadow","Image filename only","Alternative text"]'::jsonb, 'Animation duration', 'CSS shadow', 'Image filename only', 'Alternative text',
    'moderate', true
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
    'IT-097', 'Engineering', 97, 'Which web storage mechanism is normally cleared when its browser tab session ends?',
    '["IndexedDB","localStorage","sessionStorage","Persistent cookie"]'::jsonb, 'IndexedDB', 'localStorage', 'sessionStorage', 'Persistent cookie',
    'moderate', true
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
    'IT-098', 'Engineering', 98, 'Which database security mechanism restricts access to individual rows?',
    '["Row-level security","Column indexing","Query caching","Table partitioning"]'::jsonb, 'Row-level security', 'Column indexing', 'Query caching', 'Table partitioning',
    'moderate', true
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
    'IT-099', 'Engineering', 99, 'Which event-driven mechanism lets a server notify a client of database changes?',
    '["Batch printing","Manual export","Static rendering","Realtime subscription"]'::jsonb, 'Batch printing', 'Manual export', 'Static rendering', 'Realtime subscription',
    'moderate', true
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
    'IT-100', 'Engineering', 100, 'Which authentication standard provides an identity layer on top of OAuth 2.0?',
    '["SMTP","OpenID Connect","DNS","FTP"]'::jsonb, 'SMTP', 'OpenID Connect', 'DNS', 'FTP',
    'moderate', true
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
    'MED-001', 'Medical', 1, 'Which chamber pumps oxygenated blood into systemic circulation?',
    '["Right ventricle","Right atrium","Left ventricle","Left atrium"]'::jsonb, 'Right ventricle', 'Right atrium', 'Left ventricle', 'Left atrium',
    'moderate', true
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
    'MED-002', 'Medical', 2, 'Which valve lies between the left atrium and left ventricle?',
    '["Mitral valve","Aortic valve","Tricuspid valve","Pulmonary valve"]'::jsonb, 'Mitral valve', 'Aortic valve', 'Tricuspid valve', 'Pulmonary valve',
    'moderate', true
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
    'MED-003', 'Medical', 3, 'Which vessel carries oxygenated blood from lungs to heart?',
    '["Pulmonary artery","Coronary sinus","Pulmonary vein","Superior vena cava"]'::jsonb, 'Pulmonary artery', 'Coronary sinus', 'Pulmonary vein', 'Superior vena cava',
    'moderate', true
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
    'MED-004', 'Medical', 4, 'Which structure normally initiates the heartbeat?',
    '["Purkinje fibres","Sinoatrial node","Atrioventricular node","Bundle branches"]'::jsonb, 'Purkinje fibres', 'Sinoatrial node', 'Atrioventricular node', 'Bundle branches',
    'moderate', true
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
    'MED-005', 'Medical', 5, 'Which blood cells primarily transport oxygen?',
    '["Erythrocytes","Lymphocytes","Neutrophils","Platelets"]'::jsonb, 'Erythrocytes', 'Lymphocytes', 'Neutrophils', 'Platelets',
    'moderate', true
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
    'MED-006', 'Medical', 6, 'Which blood component forms the initial platelet plug?',
    '["Erythrocytes","Albumin","Monocytes","Platelets"]'::jsonb, 'Erythrocytes', 'Albumin', 'Monocytes', 'Platelets',
    'moderate', true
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
    'MED-007', 'Medical', 7, 'Which plasma protein contributes most to plasma oncotic pressure?',
    '["Haemoglobin","Albumin","Fibrinogen","Myoglobin"]'::jsonb, 'Haemoglobin', 'Albumin', 'Fibrinogen', 'Myoglobin',
    'moderate', true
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
    'MED-008', 'Medical', 8, 'Which lung structures are the principal sites of gas exchange?',
    '["Bronchi","Alveoli","Trachea","Pleura"]'::jsonb, 'Bronchi', 'Alveoli', 'Trachea', 'Pleura',
    'moderate', true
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
    'MED-009', 'Medical', 9, 'Which muscle is the principal muscle of quiet inspiration?',
    '["Internal intercostals","Biceps","Diaphragm","Rectus abdominis"]'::jsonb, 'Internal intercostals', 'Biceps', 'Diaphragm', 'Rectus abdominis',
    'moderate', true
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
    'MED-010', 'Medical', 10, 'Which substance reduces alveolar surface tension?',
    '["Haemoglobin","Surfactant","Bile","Mucus"]'::jsonb, 'Haemoglobin', 'Surfactant', 'Bile', 'Mucus',
    'moderate', true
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
    'MED-011', 'Medical', 11, 'Which structure is the functional unit of the kidney?',
    '["Nephron","Neuron","Lobule","Alveolus"]'::jsonb, 'Nephron', 'Neuron', 'Lobule', 'Alveolus',
    'moderate', true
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
    'MED-012', 'Medical', 12, 'Where does initial filtration of blood occur in the nephron?',
    '["Glomerulus","Collecting duct","Distal tubule","Loop of Henle"]'::jsonb, 'Glomerulus', 'Collecting duct', 'Distal tubule', 'Loop of Henle',
    'moderate', true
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
    'MED-013', 'Medical', 13, 'Which hormone increases water reabsorption in collecting ducts?',
    '["Glucagon","Calcitonin","Insulin","Antidiuretic hormone"]'::jsonb, 'Glucagon', 'Calcitonin', 'Insulin', 'Antidiuretic hormone',
    'moderate', true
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
    'MED-014', 'Medical', 14, 'Which hormone promotes sodium reabsorption in the distal nephron?',
    '["Aldosterone","Melatonin","Oxytocin","Prolactin"]'::jsonb, 'Aldosterone', 'Melatonin', 'Oxytocin', 'Prolactin',
    'moderate', true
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
    'MED-015', 'Medical', 15, 'Which organ produces bile?',
    '["Spleen","Pancreas","Liver","Gallbladder"]'::jsonb, 'Spleen', 'Pancreas', 'Liver', 'Gallbladder',
    'moderate', true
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
    'MED-016', 'Medical', 16, 'Which organ stores and concentrates bile?',
    '["Liver","Gallbladder","Pancreas","Stomach"]'::jsonb, 'Liver', 'Gallbladder', 'Pancreas', 'Stomach',
    'moderate', true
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
    'MED-017', 'Medical', 17, 'Which enzyme begins starch digestion in the mouth?',
    '["Pepsin","Trypsin","Lipase","Salivary amylase"]'::jsonb, 'Pepsin', 'Trypsin', 'Lipase', 'Salivary amylase',
    'moderate', true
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
    'MED-018', 'Medical', 18, 'Which stomach cells secrete hydrochloric acid?',
    '["Goblet cells","Chief cells","Parietal cells","Beta cells"]'::jsonb, 'Goblet cells', 'Chief cells', 'Parietal cells', 'Beta cells',
    'moderate', true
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
    'MED-019', 'Medical', 19, 'Where does most nutrient absorption occur?',
    '["Small intestine","Stomach","Large intestine","Oesophagus"]'::jsonb, 'Small intestine', 'Stomach', 'Large intestine', 'Oesophagus',
    'moderate', true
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
    'MED-020', 'Medical', 20, 'Which pancreatic cells secrete insulin?',
    '["Acinar cells","Delta cells","Alpha cells","Beta cells"]'::jsonb, 'Acinar cells', 'Delta cells', 'Alpha cells', 'Beta cells',
    'moderate', true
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
    'MED-021', 'Medical', 21, 'Which hormone raises blood glucose during fasting?',
    '["Oxytocin","Glucagon","Insulin","Calcitonin"]'::jsonb, 'Oxytocin', 'Glucagon', 'Insulin', 'Calcitonin',
    'moderate', true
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
    'MED-022', 'Medical', 22, 'Which gland secretes thyroid-stimulating hormone?',
    '["Thyroid","Posterior pituitary","Anterior pituitary","Adrenal cortex"]'::jsonb, 'Thyroid', 'Posterior pituitary', 'Anterior pituitary', 'Adrenal cortex',
    'moderate', true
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
    'MED-023', 'Medical', 23, 'Which hormone lowers blood calcium by inhibiting osteoclast activity?',
    '["Cortisol","Parathyroid hormone","Aldosterone","Calcitonin"]'::jsonb, 'Cortisol', 'Parathyroid hormone', 'Aldosterone', 'Calcitonin',
    'moderate', true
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
    'MED-024', 'Medical', 24, 'Which adrenal region produces cortisol?',
    '["Renal pelvis","Adrenal cortex","Pituitary stalk","Adrenal medulla"]'::jsonb, 'Renal pelvis', 'Adrenal cortex', 'Pituitary stalk', 'Adrenal medulla',
    'moderate', true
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
    'MED-025', 'Medical', 25, 'Which hormone is associated with regulation of sleep-wake cycles?',
    '["Secretin","Gastrin","Insulin","Melatonin"]'::jsonb, 'Secretin', 'Gastrin', 'Insulin', 'Melatonin',
    'moderate', true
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
    'MED-026', 'Medical', 26, 'Which brain region coordinates balance and fine movement?',
    '["Thalamus","Hypothalamus","Cerebellum","Medulla only"]'::jsonb, 'Thalamus', 'Hypothalamus', 'Cerebellum', 'Medulla only',
    'moderate', true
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
    'MED-027', 'Medical', 27, 'Which brain region is important for forming new declarative memories?',
    '["Cerebellar vermis","Hippocampus","Pons","Medulla"]'::jsonb, 'Cerebellar vermis', 'Hippocampus', 'Pons', 'Medulla',
    'moderate', true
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
    'MED-028', 'Medical', 28, 'Which cells form myelin in the central nervous system?',
    '["Astrocytes","Microglia","Oligodendrocytes","Schwann cells"]'::jsonb, 'Astrocytes', 'Microglia', 'Oligodendrocytes', 'Schwann cells',
    'moderate', true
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
    'MED-029', 'Medical', 29, 'Which cells form myelin in peripheral nerves?',
    '["Microglia","Schwann cells","Ependymal cells","Oligodendrocytes"]'::jsonb, 'Microglia', 'Schwann cells', 'Ependymal cells', 'Oligodendrocytes',
    'moderate', true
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
    'MED-030', 'Medical', 30, 'Which neurotransmitter is released at the skeletal neuromuscular junction?',
    '["Dopamine","Acetylcholine","Serotonin","GABA"]'::jsonb, 'Dopamine', 'Acetylcholine', 'Serotonin', 'GABA',
    'moderate', true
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
    'MED-031', 'Medical', 31, 'Which bone is the longest in the human body?',
    '["Radius","Tibia","Femur","Humerus"]'::jsonb, 'Radius', 'Tibia', 'Femur', 'Humerus',
    'moderate', true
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
    'MED-032', 'Medical', 32, 'Which cells primarily resorb bone?',
    '["Osteoblasts","Chondrocytes","Osteoclasts","Fibroblasts"]'::jsonb, 'Osteoblasts', 'Chondrocytes', 'Osteoclasts', 'Fibroblasts',
    'moderate', true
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
    'MED-033', 'Medical', 33, 'Which joint type is the shoulder joint?',
    '["Saddle","Pivot","Hinge","Ball-and-socket"]'::jsonb, 'Saddle', 'Pivot', 'Hinge', 'Ball-and-socket',
    'moderate', true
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
    'MED-034', 'Medical', 34, 'Which tissue connects muscle to bone?',
    '["Tendon","Cartilage","Synovium","Ligament"]'::jsonb, 'Tendon', 'Cartilage', 'Synovium', 'Ligament',
    'moderate', true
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
    'MED-035', 'Medical', 35, 'Which protein binds calcium to initiate skeletal muscle contraction?',
    '["Elastin","Collagen","Troponin C","Myosin light chain kinase"]'::jsonb, 'Elastin', 'Collagen', 'Troponin C', 'Myosin light chain kinase',
    'moderate', true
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
    'MED-036', 'Medical', 36, 'Which organelle produces most ATP during aerobic respiration?',
    '["Nucleus","Mitochondrion","Lysosome","Golgi apparatus"]'::jsonb, 'Nucleus', 'Mitochondrion', 'Lysosome', 'Golgi apparatus',
    'moderate', true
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
    'MED-037', 'Medical', 37, 'Which organelle modifies and sorts proteins for secretion?',
    '["Peroxisome","Centrosome","Golgi apparatus","Nucleolus"]'::jsonb, 'Peroxisome', 'Centrosome', 'Golgi apparatus', 'Nucleolus',
    'moderate', true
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
    'MED-038', 'Medical', 38, 'Which cellular structure synthesizes proteins?',
    '["Centrosome","Nuclear envelope","Ribosome","Lysosome"]'::jsonb, 'Centrosome', 'Nuclear envelope', 'Ribosome', 'Lysosome',
    'moderate', true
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
    'MED-039', 'Medical', 39, 'Which process produces RNA from a DNA template?',
    '["Transcription","Translation","Glycolysis","Replication"]'::jsonb, 'Transcription', 'Translation', 'Glycolysis', 'Replication',
    'moderate', true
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
    'MED-040', 'Medical', 40, 'Which process produces a polypeptide from an mRNA sequence?',
    '["Translation","Osmosis","Replication","Transcription"]'::jsonb, 'Translation', 'Osmosis', 'Replication', 'Transcription',
    'moderate', true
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
    'MED-041', 'Medical', 41, 'Which phase of the cell cycle includes DNA replication?',
    '["G1 phase","M phase","G2 phase","S phase"]'::jsonb, 'G1 phase', 'M phase', 'G2 phase', 'S phase',
    'moderate', true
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
    'MED-042', 'Medical', 42, 'Which process produces gametes with half the usual chromosome number?',
    '["Meiosis","Budding","Mitosis","Binary fission"]'::jsonb, 'Meiosis', 'Budding', 'Mitosis', 'Binary fission',
    'moderate', true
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
    'MED-043', 'Medical', 43, 'Which vitamin is required for normal synthesis of several clotting factors?',
    '["Vitamin C","Vitamin K","Vitamin A","Vitamin B12"]'::jsonb, 'Vitamin C', 'Vitamin K', 'Vitamin A', 'Vitamin B12',
    'moderate', true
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
    'MED-044', 'Medical', 44, 'Which vitamin deficiency causes scurvy?',
    '["Vitamin D","Vitamin B1","Vitamin C","Vitamin K"]'::jsonb, 'Vitamin D', 'Vitamin B1', 'Vitamin C', 'Vitamin K',
    'moderate', true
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
    'MED-045', 'Medical', 45, 'Which vitamin deficiency can cause rickets in children?',
    '["Vitamin D","Vitamin B6","Vitamin C","Vitamin E"]'::jsonb, 'Vitamin D', 'Vitamin B6', 'Vitamin C', 'Vitamin E',
    'moderate', true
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
    'MED-046', 'Medical', 46, 'Which mineral is central to haemoglobin''s oxygen-binding haem group?',
    '["Magnesium","Zinc","Iron","Calcium"]'::jsonb, 'Magnesium', 'Zinc', 'Iron', 'Calcium',
    'moderate', true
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
    'MED-047', 'Medical', 47, 'Which molecule is the main immediate energy currency of cells?',
    '["DNA","ATP","Collagen","Cholesterol"]'::jsonb, 'DNA', 'ATP', 'Collagen', 'Cholesterol',
    'moderate', true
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
    'MED-048', 'Medical', 48, 'Which pathway converts glucose to pyruvate in the cytosol?',
    '["Glycolysis","Urea cycle","Beta oxidation","Citric acid cycle"]'::jsonb, 'Glycolysis', 'Urea cycle', 'Beta oxidation', 'Citric acid cycle',
    'moderate', true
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
    'MED-049', 'Medical', 49, 'Which organ is the main site of urea synthesis?',
    '["Liver","Kidney","Spleen","Lung"]'::jsonb, 'Liver', 'Kidney', 'Spleen', 'Lung',
    'moderate', true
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
    'MED-050', 'Medical', 50, 'Which enzyme breaks down hydrogen peroxide into water and oxygen?',
    '["Lactase","Pepsin","Amylase","Catalase"]'::jsonb, 'Lactase', 'Pepsin', 'Amylase', 'Catalase',
    'moderate', true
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
    'MED-051', 'Medical', 51, 'Which bacterial structure is targeted by beta-lactam antibiotics?',
    '["Mitochondrial membrane","Nuclear envelope","Viral capsid","Peptidoglycan cell wall"]'::jsonb, 'Mitochondrial membrane', 'Nuclear envelope', 'Viral capsid', 'Peptidoglycan cell wall',
    'moderate', true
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
    'MED-052', 'Medical', 52, 'Which organism causes tuberculosis?',
    '["Candida albicans","Mycobacterium tuberculosis","Escherichia coli","Staphylococcus aureus"]'::jsonb, 'Candida albicans', 'Mycobacterium tuberculosis', 'Escherichia coli', 'Staphylococcus aureus',
    'moderate', true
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
    'MED-053', 'Medical', 53, 'Which organism causes malaria?',
    '["Plasmodium","Trypanosoma","Entamoeba","Giardia"]'::jsonb, 'Plasmodium', 'Trypanosoma', 'Entamoeba', 'Giardia',
    'moderate', true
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
    'MED-054', 'Medical', 54, 'Which vector commonly transmits dengue virus?',
    '["Sandfly","Anopheles mosquito","Aedes mosquito","Tsetse fly"]'::jsonb, 'Sandfly', 'Anopheles mosquito', 'Aedes mosquito', 'Tsetse fly',
    'moderate', true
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
    'MED-055', 'Medical', 55, 'Which infectious agent consists of misfolded protein without nucleic acid?',
    '["Fungus","Prion","Bacterium","Protozoan"]'::jsonb, 'Fungus', 'Prion', 'Bacterium', 'Protozoan',
    'moderate', true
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
    'MED-056', 'Medical', 56, 'Which method uses pressurized steam for sterilization?',
    '["Pasteurization","Autoclaving","Refrigeration","Filtration alone"]'::jsonb, 'Pasteurization', 'Autoclaving', 'Refrigeration', 'Filtration alone',
    'moderate', true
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
    'MED-057', 'Medical', 57, 'Which bacterial staining method distinguishes organisms by cell wall properties?',
    '["Silver staining","Hematoxylin staining","Gram staining","Wright staining"]'::jsonb, 'Silver staining', 'Hematoxylin staining', 'Gram staining', 'Wright staining',
    'moderate', true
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
    'MED-058', 'Medical', 58, 'Which immune cells produce antibodies after differentiation into plasma cells?',
    '["Natural killer cells","Neutrophils","B lymphocytes","Eosinophils"]'::jsonb, 'Natural killer cells', 'Neutrophils', 'B lymphocytes', 'Eosinophils',
    'moderate', true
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
    'MED-059', 'Medical', 59, 'Which antibody class is most associated with immediate allergic reactions?',
    '["IgE","IgA","IgG","IgM"]'::jsonb, 'IgE', 'IgA', 'IgG', 'IgM',
    'moderate', true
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
    'MED-060', 'Medical', 60, 'Which antibody class predominates in many mucosal secretions?',
    '["IgA","IgE","IgD","IgM"]'::jsonb, 'IgA', 'IgE', 'IgD', 'IgM',
    'moderate', true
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
    'MED-061', 'Medical', 61, 'Which immune mechanism supports long-term vaccine protection?',
    '["Muscle hypertrophy","Immunological memory","Platelet aggregation","Osmotic regulation"]'::jsonb, 'Muscle hypertrophy', 'Immunological memory', 'Platelet aggregation', 'Osmotic regulation',
    'moderate', true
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
    'MED-062', 'Medical', 62, 'Which cells commonly dominate early acute bacterial inflammation?',
    '["Basophils","Eosinophils","Neutrophils","Plasma cells"]'::jsonb, 'Basophils', 'Eosinophils', 'Neutrophils', 'Plasma cells',
    'moderate', true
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
    'MED-063', 'Medical', 63, 'Which term describes programmed cell death?',
    '["Apoptosis","Necrosis","Hypertrophy","Metaplasia"]'::jsonb, 'Apoptosis', 'Necrosis', 'Hypertrophy', 'Metaplasia',
    'moderate', true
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
    'MED-064', 'Medical', 64, 'Which term describes an increase in individual cell size?',
    '["Hyperplasia","Hypertrophy","Dysplasia","Atrophy"]'::jsonb, 'Hyperplasia', 'Hypertrophy', 'Dysplasia', 'Atrophy',
    'moderate', true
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
    'MED-065', 'Medical', 65, 'Which term describes an increase in cell number?',
    '["Atrophy","Hypertrophy","Hyperplasia","Necrosis"]'::jsonb, 'Atrophy', 'Hypertrophy', 'Hyperplasia', 'Necrosis',
    'moderate', true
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
    'MED-066', 'Medical', 66, 'Which term describes spread of malignant cells to distant sites?',
    '["Metastasis","Ischaemia","Oedema","Fibrosis"]'::jsonb, 'Metastasis', 'Ischaemia', 'Oedema', 'Fibrosis',
    'moderate', true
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
    'MED-067', 'Medical', 67, 'Which term describes inadequate blood supply to tissue?',
    '["Osmosis","Hyperplasia","Haemostasis","Ischaemia"]'::jsonb, 'Osmosis', 'Hyperplasia', 'Haemostasis', 'Ischaemia',
    'moderate', true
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
    'MED-068', 'Medical', 68, 'Which term describes excess fluid in interstitial tissues?',
    '["Leukopenia","Thrombosis","Anaemia","Oedema"]'::jsonb, 'Leukopenia', 'Thrombosis', 'Anaemia', 'Oedema',
    'moderate', true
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
    'MED-069', 'Medical', 69, 'Which condition involves reduced haemoglobin concentration below the appropriate reference range?',
    '["Thrombocytosis","Leukocytosis","Hyperglycaemia","Anaemia"]'::jsonb, 'Thrombocytosis', 'Leukocytosis', 'Hyperglycaemia', 'Anaemia',
    'moderate', true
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
    'MED-070', 'Medical', 70, 'Which laboratory measure reflects average blood glucose over roughly two to three months?',
    '["Troponin","Serum sodium","Creatinine","HbA1c"]'::jsonb, 'Troponin', 'Serum sodium', 'Creatinine', 'HbA1c',
    'moderate', true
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
    'MED-071', 'Medical', 71, 'Which drug class reduces gastric acid by blocking the proton pump?',
    '["Antihistamines H1","Loop diuretics","Beta blockers","Proton pump inhibitors"]'::jsonb, 'Antihistamines H1', 'Loop diuretics', 'Beta blockers', 'Proton pump inhibitors',
    'moderate', true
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
    'MED-072', 'Medical', 72, 'Which drug class blocks beta-adrenergic receptors?',
    '["Nitrates","ACE inhibitors","Beta blockers","Calcium channel blockers"]'::jsonb, 'Nitrates', 'ACE inhibitors', 'Beta blockers', 'Calcium channel blockers',
    'moderate', true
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
    'MED-073', 'Medical', 73, 'Which term describes what the body does to a drug?',
    '["Immunology","Pharmacokinetics","Histology","Pharmacodynamics"]'::jsonb, 'Immunology', 'Pharmacokinetics', 'Histology', 'Pharmacodynamics',
    'moderate', true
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
    'MED-074', 'Medical', 74, 'Which term describes the effects of a drug on the body?',
    '["Pharmacodynamics","Epidemiology","Anatomy","Pharmacokinetics"]'::jsonb, 'Pharmacodynamics', 'Epidemiology', 'Anatomy', 'Pharmacokinetics',
    'moderate', true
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
    'MED-075', 'Medical', 75, 'Which route generally provides immediate complete systemic bioavailability?',
    '["Intramuscular","Intravenous","Oral","Subcutaneous"]'::jsonb, 'Intramuscular', 'Intravenous', 'Oral', 'Subcutaneous',
    'moderate', true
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
    'MED-076', 'Medical', 76, 'Which organ is the principal site of metabolism for many drugs?',
    '["Thyroid","Skin","Liver","Spleen"]'::jsonb, 'Thyroid', 'Skin', 'Liver', 'Spleen',
    'moderate', true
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
    'MED-077', 'Medical', 77, 'Which imaging method uses magnetic fields and radio waves?',
    '["PET","Plain X-ray","MRI","CT"]'::jsonb, 'PET', 'Plain X-ray', 'MRI', 'CT',
    'moderate', true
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
    'MED-078', 'Medical', 78, 'Which imaging method uses high-frequency sound waves?',
    '["Ultrasound","PET","CT","MRI"]'::jsonb, 'Ultrasound', 'PET', 'CT', 'MRI',
    'moderate', true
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
    'MED-079', 'Medical', 79, 'Which imaging method reconstructs cross-sectional images from X-ray measurements?',
    '["CT","Ultrasound","ECG","MRI"]'::jsonb, 'CT', 'Ultrasound', 'ECG', 'MRI',
    'moderate', true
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
    'MED-080', 'Medical', 80, 'Which test records electrical activity of the heart?',
    '["EEG","EMG","Spirometry","ECG"]'::jsonb, 'EEG', 'EMG', 'Spirometry', 'ECG',
    'moderate', true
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
    'MED-081', 'Medical', 81, 'Which test records electrical activity of the brain from scalp electrodes?',
    '["ECG","Pulse oximetry","EEG","Spirometry"]'::jsonb, 'ECG', 'Pulse oximetry', 'EEG', 'Spirometry',
    'moderate', true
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
    'MED-082', 'Medical', 82, 'Which device estimates peripheral arterial oxygen saturation noninvasively?',
    '["Sphygmomanometer","Thermometer","Pulse oximeter","Glucometer"]'::jsonb, 'Sphygmomanometer', 'Thermometer', 'Pulse oximeter', 'Glucometer',
    'moderate', true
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
    'MED-083', 'Medical', 83, 'Which test measures airflow and lung volumes such as forced vital capacity?',
    '["Audiometry","Ophthalmoscopy","Spirometry","ECG"]'::jsonb, 'Audiometry', 'Ophthalmoscopy', 'Spirometry', 'ECG',
    'moderate', true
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
    'MED-084', 'Medical', 84, 'Which instrument measures blood pressure using an inflatable cuff?',
    '["Stethoscope alone","Sphygmomanometer","Glucometer","Otoscope"]'::jsonb, 'Stethoscope alone', 'Sphygmomanometer', 'Glucometer', 'Otoscope',
    'moderate', true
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
    'MED-085', 'Medical', 85, 'Which laboratory technique amplifies a specific DNA sequence?',
    '["PCR","ELISA","Gram staining","Centrifugation"]'::jsonb, 'PCR', 'ELISA', 'Gram staining', 'Centrifugation',
    'moderate', true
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
    'MED-086', 'Medical', 86, 'Which laboratory technique commonly uses enzyme-linked antibodies to detect an analyte?',
    '["ELISA","Gram staining","Electrophoresis","PCR"]'::jsonb, 'ELISA', 'Gram staining', 'Electrophoresis', 'PCR',
    'moderate', true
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
    'MED-087', 'Medical', 87, 'Which method separates blood components by spinning at high speed?',
    '["Incubation","Centrifugation","Titration","Chromatography only"]'::jsonb, 'Incubation', 'Centrifugation', 'Titration', 'Chromatography only',
    'moderate', true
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
    'MED-088', 'Medical', 88, 'Which test measures haemoglobin, white cells and platelets together?',
    '["Complete blood count","Urinalysis","Lipid profile","Liver function panel"]'::jsonb, 'Complete blood count', 'Urinalysis', 'Lipid profile', 'Liver function panel',
    'moderate', true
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
    'MED-089', 'Medical', 89, 'Which biomarker is commonly used to assess myocardial injury?',
    '["TSH","Bilirubin","Serum amylase","Cardiac troponin"]'::jsonb, 'TSH', 'Bilirubin', 'Serum amylase', 'Cardiac troponin',
    'moderate', true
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
    'MED-090', 'Medical', 90, 'Which substance is commonly measured to estimate kidney filtration function?',
    '["Serum albumin","Serum creatinine","Serum lipase","Haemoglobin"]'::jsonb, 'Serum albumin', 'Serum creatinine', 'Serum lipase', 'Haemoglobin',
    'moderate', true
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
    'MED-091', 'Medical', 91, 'Which epidemiological measure counts new cases in a population over time?',
    '["Specificity","Sensitivity","Incidence","Prevalence"]'::jsonb, 'Specificity', 'Sensitivity', 'Incidence', 'Prevalence',
    'moderate', true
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
    'MED-092', 'Medical', 92, 'Which measure describes the proportion of a population with a condition at a given time?',
    '["Relative risk","Prevalence","Incidence rate","Odds ratio"]'::jsonb, 'Relative risk', 'Prevalence', 'Incidence rate', 'Odds ratio',
    'moderate', true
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
    'MED-093', 'Medical', 93, 'Which screening test property measures the fraction of affected people correctly identified?',
    '["Negative predictive value","Precision","Specificity","Sensitivity"]'::jsonb, 'Negative predictive value', 'Precision', 'Specificity', 'Sensitivity',
    'moderate', true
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
    'MED-094', 'Medical', 94, 'Which test property measures the fraction of unaffected people correctly identified?',
    '["Prevalence","Sensitivity","Specificity","Incidence"]'::jsonb, 'Prevalence', 'Sensitivity', 'Specificity', 'Incidence',
    'moderate', true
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
    'MED-095', 'Medical', 95, 'Which study design randomly assigns participants to interventions?',
    '["Case series","Case report","Randomized controlled trial","Cross-sectional survey"]'::jsonb, 'Case series', 'Case report', 'Randomized controlled trial', 'Cross-sectional survey',
    'moderate', true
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
    'MED-096', 'Medical', 96, 'Which ethical principle protects a patient''s right to make informed choices?',
    '["Nonmaleficence","Beneficence","Justice","Autonomy"]'::jsonb, 'Nonmaleficence', 'Beneficence', 'Justice', 'Autonomy',
    'moderate', true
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
    'MED-097', 'Medical', 97, 'Which practice is central to reducing transmission of pathogens during routine patient care?',
    '["Double documentation","Routine antibiotic use","Hand hygiene","Patient fasting"]'::jsonb, 'Double documentation', 'Routine antibiotic use', 'Hand hygiene', 'Patient fasting',
    'moderate', true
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
    'MED-098', 'Medical', 98, 'Which healthcare record system stores patient information digitally?',
    '["Electronic health record","Electrocardiogram","Laboratory microscope","Picture archiving system only"]'::jsonb, 'Electronic health record', 'Electrocardiogram', 'Laboratory microscope', 'Picture archiving system only',
    'moderate', true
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
    'MED-099', 'Medical', 99, 'Which medical AI task assigns an image to one of several diagnostic categories?',
    '["Compression","Regression","Clustering","Classification"]'::jsonb, 'Compression', 'Regression', 'Clustering', 'Classification',
    'moderate', true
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
    'MED-100', 'Medical', 100, 'Which principle requires limiting access to patient records to authorized personnel?',
    '["Data duplication","Confidentiality","Unrestricted sharing","Open publication"]'::jsonb, 'Data duplication', 'Confidentiality', 'Unrestricted sharing', 'Open publication',
    'moderate', true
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
    active_status = true
  returning id into v_qid;

  insert into public.quiz_answer_keys (question_id, correct_answer, correct_option, explanation)
  values (v_qid, 1, 'B', '')
  on conflict (question_id) do update set
    correct_answer = excluded.correct_answer,
    correct_option = excluded.correct_option;
end $$;

commit;
