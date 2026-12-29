const crypto = require("crypto");
const { getSupabaseAdmin, sendJson, parseBody } = require("../_lib/supabase");
const { syncWorkflowProgress } = require("../_lib/workflow");

function verifySignature(req, rawBody) {
  const secret = process.env.WHATSAPP_APP_SECRET;
  if (!secret) return true;
  const sig = req.headers["x-hub-signature-256"];
  if (!sig || typeof sig !== "string") return false;
  const expected = "sha256=" + crypto.createHmac("sha256", secret).update(rawBody).digest("hex");
  const a = Buffer.from(sig);
  const b = Buffer.from(expected);
  return a.length === b.length && crypto.timingSafeEqual(a, b);
}

module.exports = async function handler(req, res) {
  if (req.method === "GET") {
    const url = new URL(req.url, "http://localhost");
    const mode = url.searchParams.get("hub.mode");
    const token = url.searchParams.get("hub.verify_token");
    const challenge = url.searchParams.get("hub.challenge");

    if (mode === "subscribe" && token && token === process.env.WHATSAPP_WEBHOOK_VERIFY_TOKEN) {
      res.statusCode = 200;
      res.setHeader("Content-Type", "text/plain");
      return res.end(challenge || "");
    }
    return sendJson(res, 403, { error: "Webhook verification failed." });
  }

  if (req.method !== "POST") {
    return sendJson(res, 405, { error: "Method not allowed" });
  }

  const body = parseBody(req);
  const rawString = typeof req.body === "string" ? req.body : JSON.stringify(body);
  if (!verifySignature(req, rawString)) {
    return sendJson(res, 401, { error: "Invalid webhook signature." });
  }

  const admin = getSupabaseAdmin();
  if (!admin) {
    return sendJson(res, 503, { error: "Database configuration missing." });
  }

  const entries = body?.entry || [];
  for (const entry of entries) {
    for (const change of entry?.changes || []) {
      const statuses = change?.value?.statuses || [];
      for (const st of statuses) {
        if (!st?.id || !st?.status) continue;
        const allowed = ["sent", "delivered", "read", "failed"];
        if (!allowed.includes(st.status)) continue;

        const patch = {
          delivery_status: st.status
        };
        if (st.status === "delivered" || st.status === "read") {
          patch.delivered_at = st.timestamp
            ? new Date(Number(st.timestamp) * 1000).toISOString()
            : new Date().toISOString();
        }
        if (st.status === "failed") {
          patch.error_message = st.errors?.[0]?.title || st.errors?.[0]?.message || "Delivery failed";
        }

        const { data: updatedDelivery } = await admin
          .from("whatsapp_deliveries")
          .update(patch)
          .eq("message_id", st.id)
          .select("id, user_id, certificate_id, delivery_status, delivered_at")
          .maybeSingle();

        if (updatedDelivery) {
          const wfPatch = {
            whatsapp_delivery_id: updatedDelivery.id,
            whatsapp_delivery_status: updatedDelivery.delivery_status
          };
          if (updatedDelivery.delivery_status === "delivered" || updatedDelivery.delivery_status === "read") {
            wfPatch.whatsapp_delivered_at = updatedDelivery.delivered_at || new Date().toISOString();
            wfPatch.workflow_completed_at = wfPatch.whatsapp_delivered_at;
          }
          await syncWorkflowProgress(admin, updatedDelivery.user_id, "default", wfPatch);
        }
      }
    }
  }

  return sendJson(res, 200, { received: true });
};
