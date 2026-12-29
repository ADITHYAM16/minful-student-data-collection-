const { requireUser, sendJson, parseBody } = require("../_lib/supabase");
const { syncWorkflowProgress } = require("../_lib/workflow");

module.exports = async function handler(req, res) {
  if (req.method !== "POST") {
    return sendJson(res, 405, { error: "Method not allowed" });
  }

  const ctx = await requireUser(req, res);
  if (!ctx) return;
  const { user, admin } = ctx;

  const { sessionId = "default", attemptId, filePath } = parseBody(req);

  const { data: profile, error: profErr } = await admin
    .from("profiles")
    .select("full_name, department")
    .eq("id", user.id)
    .single();

  if (profErr || !profile?.full_name || !profile?.department) {
    return sendJson(res, 400, { error: "Student name and department are required before issuing a certificate." });
  }

  // Check if certificate already exists for this user and session
  let { data: cert } = await admin
    .from("certificates")
    .select("*")
    .eq("user_id", user.id)
    .eq("training_session_id", sessionId)
    .maybeSingle();

  if (!cert) {
    // Verify completed quiz attempt
    let attemptQuery = admin
      .from("quiz_attempts")
      .select("id, status, selected_stream")
      .eq("user_id", user.id)
      .eq("training_session_id", sessionId)
      .eq("status", "completed");

    if (attemptId) {
      attemptQuery = attemptQuery.eq("id", attemptId);
    }

    const { data: attempts, error: attErr } = await attemptQuery.limit(1);
    if (attErr || !attempts?.length) {
      return sendJson(res, 400, { error: "Please complete the knowledge challenge before generating a certificate." });
    }

    const { data: inserted, error: insErr } = await admin
      .from("certificates")
      .insert({
        user_id: user.id,
        quiz_attempt_id: attempts[0].id,
        training_session_id: sessionId,
        student_name: profile.full_name,
        department: profile.department
      })
      .select("*")
      .single();

    if (insErr) {
      return sendJson(res, 500, { error: "Could not issue certificate." });
    }
    cert = inserted;
  }

  // Update file path if provided and owned by this user
  const expectedPrefix = `${user.id}/${sessionId}/`;
  if (filePath && typeof filePath === "string" && filePath.startsWith(expectedPrefix) && !cert.certificate_file_path) {
    const { data: updated } = await admin
      .from("certificates")
      .update({ certificate_file_path: filePath })
      .eq("id", cert.id)
      .select("*")
      .single();
    if (updated) cert = updated;
  }

  // Generate short-lived signed URL if stored in private bucket
  let signedUrl = null;
  if (cert.certificate_file_path) {
    const { data: signed } = await admin.storage
      .from("student-certificates")
      .createSignedUrl(cert.certificate_file_path, 3600);
    signedUrl = signed?.signedUrl || null;
  }

  await syncWorkflowProgress(admin, user.id, sessionId, {
    certificate_id: cert.id,
    certificate_issued_at: cert.issued_at || new Date().toISOString()
  });

  return sendJson(res, 200, { certificate: cert, signedUrl });
};
