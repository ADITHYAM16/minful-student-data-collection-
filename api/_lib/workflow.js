async function syncWorkflowProgress(admin, userId, sessionId = "default", patch = {}) {
  try {
    const row = {
      user_id: userId,
      training_session_id: sessionId,
      ...patch
    };
    const { data, error } = await admin
      .from("student_workflow_progress")
      .upsert(row, { onConflict: "user_id,training_session_id" })
      .select("*")
      .single();
    if (error) return null;
    return data;
  } catch {
    return null;
  }
}

async function getAuthoritativeProgress(admin, userId, sessionId = "default") {
  const [wfRes, attRes, certRes, waRes] = await Promise.all([
    admin
      .from("student_workflow_progress")
      .select("*")
      .eq("user_id", userId)
      .eq("training_session_id", sessionId)
      .maybeSingle(),
    admin
      .from("quiz_attempts")
      .select("id, selected_stream, status, score, total_questions, completed_at")
      .eq("user_id", userId)
      .eq("training_session_id", sessionId)
      .eq("status", "completed")
      .order("completed_at", { ascending: false })
      .limit(1)
      .maybeSingle(),
    admin
      .from("certificates")
      .select("id, certificate_number, student_name, department, certificate_file_path, issued_at")
      .eq("user_id", userId)
      .eq("training_session_id", sessionId)
      .maybeSingle(),
    admin
      .from("whatsapp_deliveries")
      .select("id, certificate_id, whatsapp_number, delivery_status, requested_at, delivered_at, error_message")
      .eq("user_id", userId)
      .order("requested_at", { ascending: false })
      .limit(1)
      .maybeSingle()
  ]);

  let wf = wfRes.data || null;
  const completedAttempt = attRes.data || null;
  const certificate = certRes.data || null;
  const whatsappDelivery = waRes.data && (!certificate || waRes.data.certificate_id === certificate.id) ? waRes.data : null;

  // Derive authoritative completion states & heal workflow row if needed
  const patch = {};
  if (completedAttempt && !wf?.quiz_completed_at) {
    patch.quiz_attempt_id = completedAttempt.id;
    patch.quiz_completed_at = completedAttempt.completed_at || new Date().toISOString();
    // If a student already completed a quiz before pipeline existed, ensure Step 1 is also marked completed
    if (!wf?.instagram_visit_completed_at) {
      patch.instagram_visit_initiated_at = wf?.instagram_visit_initiated_at || completedAttempt.completed_at || new Date().toISOString();
      patch.instagram_visit_completed_at = completedAttempt.completed_at || new Date().toISOString();
    }
  }
  if (certificate && !wf?.certificate_issued_at) {
    patch.certificate_id = certificate.id;
    patch.certificate_issued_at = certificate.issued_at || new Date().toISOString();
  }
  if (whatsappDelivery) {
    const isDelivered = whatsappDelivery.delivery_status === "delivered" || whatsappDelivery.delivery_status === "read";
    if (wf?.whatsapp_delivery_status !== whatsappDelivery.delivery_status || (isDelivered && !wf?.whatsapp_delivered_at)) {
      patch.whatsapp_delivery_id = whatsappDelivery.id;
      patch.whatsapp_delivery_status = whatsappDelivery.delivery_status;
      if (isDelivered) {
        patch.whatsapp_delivered_at = whatsappDelivery.delivered_at || new Date().toISOString();
        patch.workflow_completed_at = wf?.workflow_completed_at || patch.whatsapp_delivered_at;
      }
    }
  }

  if (Object.keys(patch).length > 0) {
    const synced = await syncWorkflowProgress(admin, userId, sessionId, patch);
    if (synced) wf = synced;
  }

  const step1Done = Boolean(wf?.instagram_visit_completed_at);
  const step2Done = Boolean(completedAttempt || wf?.quiz_completed_at);
  const step3Done = Boolean(
    wf?.whatsapp_delivered_at ||
      whatsappDelivery?.delivery_status === "delivered" ||
      whatsappDelivery?.delivery_status === "read"
  );

  const completedCount = (step1Done ? 1 : 0) + (step2Done ? 1 : 0) + (step3Done ? 1 : 0);
  const progressPct = completedCount === 0 ? 0 : completedCount === 1 ? 33 : completedCount === 2 ? 67 : 100;

  return {
    workflow: wf || {
      user_id: userId,
      training_session_id: sessionId,
      instagram_visit_initiated_at: null,
      instagram_visit_completed_at: null,
      quiz_attempt_id: null,
      quiz_completed_at: null,
      certificate_id: null,
      certificate_issued_at: null,
      whatsapp_delivery_id: null,
      whatsapp_delivery_status: null,
      whatsapp_delivered_at: null,
      workflow_completed_at: null
    },
    steps: {
      instagramCompleted: step1Done,
      instagramInitiated: Boolean(wf?.instagram_visit_initiated_at),
      quizCompleted: step2Done,
      certificateDelivered: step3Done
    },
    completedCount,
    progressPct,
    attempt: completedAttempt,
    certificate,
    whatsappDelivery
  };
}

module.exports = { syncWorkflowProgress, getAuthoritativeProgress };
