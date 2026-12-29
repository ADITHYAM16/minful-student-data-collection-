const { syncWorkflowProgress } = require("./workflow");

async function finalizeAttempt(admin, attempt, { providedAnswers = null, submissionReason = "manual" } = {}) {
  const { data: assigned, error: qErr } = await admin
    .from("quiz_attempt_questions")
    .select("id, question_id, selected_option")
    .eq("attempt_id", attempt.id)
    .order("question_order", { ascending: true });

  if (qErr || !assigned?.length) {
    throw new Error("Assigned quiz questions could not be found.");
  }

  const nowMs = Date.now();
  const nowIso = new Date(nowMs).toISOString();
  const expiresMs = attempt.expires_at ? Date.parse(attempt.expires_at) : null;
  const isExpired = expiresMs !== null && nowMs > expiresMs + 3000;
  const effectiveReason = isExpired || submissionReason === "timeout" ? "timeout" : "manual";

  // On manual submission within deadline, persist any provided answers
  if (effectiveReason === "manual" && providedAnswers && typeof providedAnswers === "object") {
    const responseRows = [];
    for (const row of assigned) {
      const val = providedAnswers[row.question_id];
      if (!Number.isInteger(val) || val < 0 || val > 3) {
        const err = new Error("Please answer all 5 questions before submitting.");
        err.status = 400;
        throw err;
      }
      row.selected_option = val;
      responseRows.push({
        attempt_id: attempt.id,
        question_id: row.question_id,
        selected_answer: val,
        answered_at: nowIso
      });
    }

    await Promise.all([
      ...assigned.map((row) =>
        admin
          .from("quiz_attempt_questions")
          .update({ selected_option: row.selected_option, answered_at: nowIso })
          .eq("id", row.id)
      ),
      admin.from("quiz_responses").upsert(responseRows, { onConflict: "attempt_id,question_id" })
    ]);
  } else if (providedAnswers && typeof providedAnswers === "object" && !isExpired) {
    // Timeout triggered right at 00:00 within 3s grace: save any partial answers provided
    const updates = [];
    for (const row of assigned) {
      const val = providedAnswers[row.question_id];
      if (Number.isInteger(val) && val >= 0 && val <= 3 && row.selected_option == null) {
        row.selected_option = val;
        updates.push(
          admin
            .from("quiz_attempt_questions")
            .update({ selected_option: val, answered_at: nowIso })
            .eq("id", row.id)
        );
      }
    }
    if (updates.length) await Promise.all(updates);
  }

  // Fetch answer keys securely on backend
  const questionIds = assigned.map((q) => q.question_id);
  const { data: keys, error: kErr } = await admin
    .from("quiz_answer_keys")
    .select("question_id, correct_answer")
    .in("question_id", questionIds);

  if (kErr || !keys?.length) {
    throw new Error("Answer keys unavailable for scoring.");
  }

  const keyMap = new Map(keys.map((k) => [k.question_id, k.correct_answer]));
  let correctCount = 0;
  let answeredCount = 0;
  let incorrectCount = 0;
  let unansweredCount = 0;

  for (const row of assigned) {
    if (row.selected_option === null || row.selected_option === undefined) {
      unansweredCount += 1;
    } else {
      answeredCount += 1;
      if (keyMap.get(row.question_id) === row.selected_option) {
        correctCount += 1;
      } else {
        incorrectCount += 1;
      }
    }
  }

  const startedMs = attempt.started_at ? Date.parse(attempt.started_at) : nowMs;
  const durationSec = attempt.duration_seconds || 180;
  const completedAtMs = effectiveReason === "timeout" && expiresMs ? Math.min(nowMs, expiresMs) : nowMs;
  const completedAtIso = new Date(completedAtMs).toISOString();
  const timeTakenSeconds = Math.max(1, Math.min(durationSec, Math.round((completedAtMs - startedMs) / 1000)));

  const { data: updated, error: updErr } = await admin
    .from("quiz_attempts")
    .update({
      score: correctCount,
      total_questions: assigned.length,
      status: "completed",
      completed_at: completedAtIso,
      submission_reason: effectiveReason
    })
    .eq("id", attempt.id)
    .eq("status", "in_progress")
    .select("*")
    .maybeSingle();

  const finalAttempt = updated || (await admin.from("quiz_attempts").select("*").eq("id", attempt.id).single()).data;
  if (updErr && !finalAttempt) {
    throw new Error("Failed to finalise quiz attempt.");
  }

  await syncWorkflowProgress(admin, finalAttempt.user_id, finalAttempt.training_session_id || "default", {
    quiz_attempt_id: finalAttempt.id,
    quiz_completed_at: finalAttempt.completed_at || completedAtIso
  });

  return {
    attempt: {
      id: finalAttempt.id,
      selected_stream: finalAttempt.selected_stream,
      score: finalAttempt.score,
      total_questions: finalAttempt.total_questions,
      status: finalAttempt.status,
      started_at: finalAttempt.started_at,
      expires_at: finalAttempt.expires_at,
      completed_at: finalAttempt.completed_at,
      duration_seconds: finalAttempt.duration_seconds || 180,
      submission_reason: finalAttempt.submission_reason || effectiveReason
    },
    stats: {
      totalQuestions: assigned.length,
      answeredCount,
      correctCount,
      incorrectCount,
      unansweredCount,
      percentage: Math.round((correctCount / assigned.length) * 100),
      timeTakenSeconds
    }
  };
}

module.exports = { finalizeAttempt };
