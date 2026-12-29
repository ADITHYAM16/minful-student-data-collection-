const { requireUser, sendJson, parseBody } = require("../_lib/supabase");
const { finalizeAttempt } = require("../_lib/gradeAttempt");

const QUIZ_DURATION_SECONDS = 180;

function shuffleArray(arr) {
  const copy = [...arr];
  for (let i = copy.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [copy[i], copy[j]] = [copy[j], copy[i]];
  }
  return copy;
}

function getOptionList(q) {
  if (q.option_a && q.option_b && q.option_c && q.option_d) {
    return [q.option_a, q.option_b, q.option_c, q.option_d];
  }
  return Array.isArray(q.options) ? q.options : [];
}

async function buildAttemptPayload(admin, attempt, extraStats = null, isNewAttempt = false) {
  const { data: assignedRows, error: aErr } = await admin
    .from("quiz_attempt_questions")
    .select("question_id, question_order, shuffled_option_mapping, selected_option")
    .eq("attempt_id", attempt.id)
    .order("question_order", { ascending: true });

  if (aErr || !assignedRows?.length) {
    return null;
  }

  const qIds = assignedRows.map((r) => r.question_id);
  const { data: qRows, error: qErr } = await admin
    .from("quiz_questions")
    .select("id, question_code, stream, question_text, options, option_a, option_b, option_c, option_d")
    .in("id", qIds);

  if (qErr || !qRows?.length) {
    return null;
  }

  const qMap = new Map(qRows.map((q) => [q.id, q]));
  const savedResponses = {};
  const questions = [];

  for (const row of assignedRows) {
    const q = qMap.get(row.question_id);
    if (!q) continue;
    const opts = getOptionList(q);
    const order = Array.isArray(row.shuffled_option_mapping) ? row.shuffled_option_mapping : [0, 1, 2, 3];
    if (row.selected_option !== null && row.selected_option !== undefined) {
      savedResponses[q.id] = row.selected_option;
    }
    questions.push({
      id: q.id,
      question_code: q.question_code,
      stream: q.stream,
      display_order: row.question_order,
      question_text: q.question_text,
      options: order.map((origIdx) => ({
        originalIndex: origIdx,
        text: opts[origIdx]
      }))
    });
  }

  const serverNow = new Date().toISOString();
  const expiresAt =
    attempt.expires_at ||
    new Date((attempt.started_at ? Date.parse(attempt.started_at) : Date.now()) + QUIZ_DURATION_SECONDS * 1000).toISOString();

  let stats = extraStats;
  if (!stats && attempt.status === "completed") {
    const answeredCount = Object.keys(savedResponses).length;
    const correctCount = attempt.score || 0;
    const total = attempt.total_questions || assignedRows.length;
    const startedMs = attempt.started_at ? Date.parse(attempt.started_at) : Date.now();
    const completedMs = attempt.completed_at ? Date.parse(attempt.completed_at) : Date.now();
    stats = {
      totalQuestions: total,
      answeredCount,
      correctCount,
      incorrectCount: Math.max(0, answeredCount - correctCount),
      unansweredCount: Math.max(0, total - answeredCount),
      percentage: Math.round((correctCount / total) * 100),
      timeTakenSeconds: Math.max(1, Math.min(QUIZ_DURATION_SECONDS, Math.round((completedMs - startedMs) / 1000)))
    };
  }

  return {
    serverNow,
    isNewAttempt,
    attempt: {
      id: attempt.id,
      selected_stream: attempt.selected_stream,
      status: attempt.status,
      score: attempt.score,
      total_questions: attempt.total_questions,
      started_at: attempt.started_at,
      expires_at: expiresAt,
      completed_at: attempt.completed_at,
      duration_seconds: attempt.duration_seconds || QUIZ_DURATION_SECONDS,
      submission_reason: attempt.submission_reason || null
    },
    stats,
    questions,
    savedResponses
  };
}

module.exports = async function handler(req, res) {
  if (req.method !== "POST") {
    return sendJson(res, 405, { error: "Method not allowed" });
  }

  const ctx = await requireUser(req, res);
  if (!ctx) return;
  const { user, admin } = ctx;

  const { stream, sessionId = "default", fullName, academicYear, department } = parseBody(req);
  if (stream !== "Engineering" && stream !== "Medical") {
    return sendJson(res, 400, { error: "Invalid stream selected." });
  }

  let { data: profile, error: profErr } = await admin
    .from("profiles")
    .select("id, full_name, academic_year, department")
    .eq("id", user.id)
    .maybeSingle();

  if (profErr) {
    return sendJson(res, 500, { error: "Unable to verify your student profile. Please try again." });
  }

  if (!profile) {
    const { data: createdProf, error: createProfErr } = await admin
      .from("profiles")
      .upsert(
        {
          id: user.id,
          email: (user.email || "").toLowerCase(),
          full_name: (fullName || user.user_metadata?.full_name || user.email?.split("@")[0] || "Student").trim(),
          phone_number: user.user_metadata?.phone_number || "",
          country_code: user.user_metadata?.country_code || "+91",
          academic_year: academicYear || null,
          department: department || null
        },
        { onConflict: "id" }
      )
      .select("id, full_name, academic_year, department")
      .single();

    if (createProfErr || !createdProf) {
      return sendJson(res, 500, { error: "Unable to prepare your student profile. Please try again." });
    }
    profile = createdProf;
  }

  if (!profile.academic_year || !profile.department) {
    return sendJson(res, 400, { error: "Complete your academic details to begin." });
  }

  const { data: sessionRow, error: sessErr } = await admin
    .from("training_sessions")
    .select("id, programme_name, college_name, event_date")
    .eq("id", sessionId)
    .eq("active_status", true)
    .maybeSingle();

  if (sessErr || !sessionRow) {
    return sendJson(res, 404, { error: "Active training session not found." });
  }

  // Enforce one quiz attempt per student per training session (across both streams)
  const { data: existingAttempt } = await admin
    .from("quiz_attempts")
    .select("*")
    .eq("user_id", user.id)
    .eq("training_session_id", sessionRow.id)
    .order("started_at", { ascending: false })
    .limit(1)
    .maybeSingle();

  if (existingAttempt) {
    const { count: qaqCount } = await admin
      .from("quiz_attempt_questions")
      .select("*", { count: "exact", head: true })
      .eq("attempt_id", existingAttempt.id);

    if (!qaqCount) {
      // Orphaned legacy attempt without assigned questions: reset cleanly
      await admin.from("quiz_attempts").delete().eq("id", existingAttempt.id);
    } else {
      // Auto-finalise if deadline expired while browser was closed
      if (
        existingAttempt.status === "in_progress" &&
        existingAttempt.expires_at &&
        Date.now() > Date.parse(existingAttempt.expires_at)
      ) {
        const finalised = await finalizeAttempt(admin, existingAttempt, { submissionReason: "timeout" });
        const payload = await buildAttemptPayload(admin, finalised.attempt, finalised.stats);
        if (payload) return sendJson(res, 200, payload);
      }

    const payload = await buildAttemptPayload(admin, existingAttempt);
    if (payload) return sendJson(res, 200, payload);
    }
  }

  // Enforce Step 1 prerequisite before starting a new quiz
  const { data: wf } = await admin
    .from("student_workflow_progress")
    .select("instagram_visit_completed_at")
    .eq("user_id", user.id)
    .eq("training_session_id", sessionRow.id)
    .maybeSingle();

  if (!wf?.instagram_visit_completed_at) {
    return sendJson(res, 400, { error: "Complete Step 1 (Connect with MindFulAI) to unlock the Knowledge Challenge." });
  }

  const { data: pool, error: qErr } = await admin
    .from("quiz_questions")
    .select("id, question_code, stream, question_text, options, option_a, option_b, option_c, option_d")
    .eq("stream", stream)
    .eq("active_status", true);

  if (qErr || !pool || pool.length < 5) {
    return sendJson(res, 503, { error: "The knowledge challenge is temporarily unavailable. Please try again shortly." });
  }

  const { data: usedRows } = await admin
    .from("quiz_attempts")
    .select("question_set_fingerprint")
    .eq("training_session_id", sessionRow.id)
    .eq("selected_stream", stream)
    .not("question_set_fingerprint", "is", null);

  const usedFingerprints = new Set((usedRows || []).map((r) => r.question_set_fingerprint));

  let selected = null;
  let fingerprint = "";
  for (let attemptIdx = 0; attemptIdx < 25; attemptIdx++) {
    const candidate = shuffleArray(pool).slice(0, 5);
    const fp = candidate.map((q) => q.id).sort().join(",");
    selected = candidate;
    fingerprint = fp;
    if (!usedFingerprints.has(fp)) break;
  }

  const questionOrderMap = {};
  const assignedInserts = selected.map((q, idx) => {
    const optMap = shuffleArray([0, 1, 2, 3]);
    questionOrderMap[q.id] = optMap;
    return {
      question_id: q.id,
      question_order: idx + 1,
      shuffled_option_mapping: optMap
    };
  });

  const startedAt = new Date();
  // Include 2.6s grace for the cinematic QUIZ GAME intro so the student gets the full 180s on Q1
  const expiresAt = new Date(startedAt.getTime() + (QUIZ_DURATION_SECONDS * 1000) + 2600);

  const { data: createdAttempt, error: insErr } = await admin
    .from("quiz_attempts")
    .insert({
      user_id: user.id,
      training_session_id: sessionRow.id,
      selected_stream: stream,
      total_questions: 5,
      status: "in_progress",
      started_at: startedAt.toISOString(),
      expires_at: expiresAt.toISOString(),
      duration_seconds: QUIZ_DURATION_SECONDS,
      question_set_fingerprint: fingerprint,
      question_order: questionOrderMap
    })
    .select("*")
    .single();

  if (insErr) {
    const { data: raceAttempt } = await admin
      .from("quiz_attempts")
      .select("*")
      .eq("user_id", user.id)
      .eq("training_session_id", sessionRow.id)
      .eq("selected_stream", stream)
      .maybeSingle();
    if (raceAttempt) {
      const payload = await buildAttemptPayload(admin, raceAttempt);
      if (payload) return sendJson(res, 200, payload);
    }
    return sendJson(res, 500, { error: "Could not start quiz attempt. Please retry." });
  }

  const rowsWithAttempt = assignedInserts.map((r) => ({ ...r, attempt_id: createdAttempt.id }));
  const { error: qaqErr } = await admin.from("quiz_attempt_questions").insert(rowsWithAttempt);
  if (qaqErr) {
    return sendJson(res, 500, { error: "Could not assign quiz questions. Please retry." });
  }

  const payload = await buildAttemptPayload(admin, createdAttempt, null, true);
  return sendJson(res, 200, payload);
};
