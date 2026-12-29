const { requireUser, sendJson, parseBody } = require("../_lib/supabase");
const { syncWorkflowProgress, getAuthoritativeProgress } = require("../_lib/workflow");

module.exports = async function handler(req, res) {
  const ctx = await requireUser(req, res);
  if (!ctx) return;
  const { user, admin } = ctx;

  if (req.method === "GET") {
    const url = new URL(req.url, "http://localhost");
    const sessionId = url.searchParams.get("sessionId") || "default";
    try {
      const state = await getAuthoritativeProgress(admin, user.id, sessionId);
      return sendJson(res, 200, state);
    } catch (err) {
      return sendJson(res, 500, { error: err.message || "Could not load workflow progress." });
    }
  }

  if (req.method === "POST") {
    const { action, sessionId = "default" } = parseBody(req);
    const nowIso = new Date().toISOString();

    if (action === "instagram_initiate") {
      const existing = await getAuthoritativeProgress(admin, user.id, sessionId);
      if (!existing.workflow.instagram_visit_initiated_at) {
        await syncWorkflowProgress(admin, user.id, sessionId, {
          instagram_visit_initiated_at: nowIso
        });
      }
      const updated = await getAuthoritativeProgress(admin, user.id, sessionId);
      return sendJson(res, 200, updated);
    }

    if (action === "instagram_complete") {
      const existing = await getAuthoritativeProgress(admin, user.id, sessionId);
      if (!existing.workflow.instagram_visit_initiated_at) {
        return sendJson(res, 400, { error: "Please tap Proceed to Instagram first." });
      }
      if (!existing.workflow.instagram_visit_completed_at) {
        await syncWorkflowProgress(admin, user.id, sessionId, {
          instagram_visit_completed_at: nowIso
        });
      }
      const updated = await getAuthoritativeProgress(admin, user.id, sessionId);
      return sendJson(res, 200, updated);
    }

    return sendJson(res, 400, { error: "Invalid workflow action." });
  }

  return sendJson(res, 405, { error: "Method not allowed" });
};
