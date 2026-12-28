const { requireUser, sendJson, parseBody } = require("../_lib/supabase");
const { finalizeAttempt } = require("../_lib/gradeAttempt");

module.exports = async function handler(req, res) {
  if (req.method !== "POST") {
    return sendJson(res, 405, { error: "Method not allowed" });
  }

  const ctx = await requireUser(req, res);
  if (!ctx) return;
  const { user, admin } = ctx;

  const { attemptId, answers, submissionReason = "manual" } = parseBody(req);
  if (!attemptId) {
    return sendJson(res, 400, { error: "Missing attemptId." });
  }

  const { data: attempt, error: attErr } = await admin
    .from("quiz_attempts")
    .select("*")
    .eq("id", attemptId)
    .eq("user_id", user.id)
    .maybeSingle();

  if (attErr || !attempt) {
    return sendJson(res, 404, { error: "Quiz attempt not found." });
  }

  if (attempt.status === "completed") {
    const { data: assigned } = await admin
      .from("quiz_attempt_questions")
      .select("selected_option")
      .eq("attempt_id", attempt.id);
    const total = attempt.total_questions || assigned?.length || 5;
    const answeredCount = (assigned || []).filter((r) => r.selected_option !== null && r.selected_option !== undefined).length;
    const correctCount = attempt.score || 0;
    const startedMs = attempt.started_at ? Date.parse(attempt.started_at) : Date.now();
    const completedMs = attempt.completed_at ? Date.parse(attempt.completed_at) : Date.now();
    return sendJson(res, 200, {
      alreadyCompleted: true,
      attempt: {
        id: attempt.id,
        selected_stream: attempt.selected_stream,
        score: attempt.score,
        total_questions: total,
        status: attempt.status,
        started_at: attempt.started_at,
        expires_at: attempt.expires_at,
        completed_at: attempt.completed_at,
        duration_seconds: attempt.duration_seconds || 180,
        submission_reason: attempt.submission_reason || "manual"
      },
      stats: {
        totalQuestions: total,
        answeredCount,
        correctCount,
        incorrectCount: Math.max(0, answeredCount - correctCount),
        unansweredCount: Math.max(0, total - answeredCount),
        percentage: Math.round((correctCount / total) * 100),
        timeTakenSeconds: Math.max(1, Math.min(attempt.duration_seconds || 180, Math.round((completedMs - startedMs) / 1000)))
      }
    });
  }

  try {
    const result = await finalizeAttempt(admin, attempt, {
      providedAnswers: answers,
      submissionReason
    });
    return sendJson(res, 200, { alreadyCompleted: false, ...result });
  } catch (err) {
    return sendJson(res, err.status || 500, { error: err.message || "Failed to finalise quiz attempt." });
  }
};
