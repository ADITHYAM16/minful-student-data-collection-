const { requireUser, sendJson, parseBody } = require("../_lib/supabase");
const { syncWorkflowProgress } = require("../_lib/workflow");

function normalizePhone(countryCode, rawPhone) {
  const cc = String(countryCode || "+91").replace(/[^\d+]/g, "");
  const digits = String(rawPhone || "").replace(/\D/g, "");
  if (cc === "+91") {
    if (!/^[6-9]\d{9}$/.test(digits)) return null;
    return `91${digits}`;
  }
  if (!/^\d{6,14}$/.test(digits)) return null;
  return `${cc.replace(/\+/g, "")}${digits}`;
}

function isWhatsAppConfigured() {
  return Boolean(process.env.WHATSAPP_ACCESS_TOKEN && process.env.WHATSAPP_PHONE_NUMBER_ID);
}

async function uploadMediaToWhatsApp({ accessToken, phoneNumberId, blob, fileName }) {
  const form = new FormData();
  form.append("messaging_product", "whatsapp");
  form.append("type", "image/png");
  form.append("file", blob, fileName);

  const res = await fetch(`https://graph.facebook.com/v19.0/${phoneNumberId}/media`, {
    method: "POST",
    headers: { Authorization: `Bearer ${accessToken}` },
    body: form
  });
  const data = await res.json().catch(() => ({}));
  if (!res.ok || !data?.id) return null;
  return data.id;
}

module.exports = async function handler(req, res) {
  const ctx = await requireUser(req, res);
  if (!ctx) return;
  const { user, admin } = ctx;

  // GET: Return safe configuration status and latest delivery status for this student's certificate
  if (req.method === "GET") {
    const url = new URL(req.url, "http://localhost");
    const certificateId = url.searchParams.get("certificateId");
    let latestDelivery = null;

    if (certificateId) {
      const { data } = await admin
        .from("whatsapp_deliveries")
        .select("id, certificate_id, whatsapp_number, delivery_status, requested_at, delivered_at, error_message")
        .eq("user_id", user.id)
        .eq("certificate_id", certificateId)
        .order("requested_at", { ascending: false })
        .limit(1)
        .maybeSingle();
      latestDelivery = data || null;
    }

    return sendJson(res, 200, {
      configured: isWhatsAppConfigured(),
      delivery: latestDelivery
    });
  }

  if (req.method !== "POST") {
    return sendJson(res, 405, { error: "Method not allowed" });
  }

  const { certificateId, countryCode = "+91", phoneNumber, consent } = parseBody(req);
  if (!certificateId) {
    return sendJson(res, 400, { error: "Missing certificateId." });
  }
  if (!consent) {
    return sendJson(res, 400, { error: "Please confirm WhatsApp delivery consent to proceed." });
  }

  const waNumber = normalizePhone(countryCode, phoneNumber);
  if (!waNumber) {
    return sendJson(res, 400, { error: "Enter a valid WhatsApp mobile number." });
  }

  // Verify certificate ownership
  const { data: cert, error: certErr } = await admin
    .from("certificates")
    .select("*")
    .eq("id", certificateId)
    .eq("user_id", user.id)
    .maybeSingle();

  if (certErr || !cert) {
    return sendJson(res, 404, { error: "Certificate not found for your account." });
  }

  // Prevent duplicate sends
  const { data: existing } = await admin
    .from("whatsapp_deliveries")
    .select("*")
    .eq("certificate_id", cert.id)
    .in("delivery_status", ["queued", "sent", "delivered", "read"])
    .order("requested_at", { ascending: false })
    .limit(1)
    .maybeSingle();

  if (existing) {
    const statusLabel =
      existing.delivery_status === "delivered" || existing.delivery_status === "read"
        ? "Certificate delivered successfully."
        : "Certificate submitted for delivery.";
    return sendJson(res, 200, {
      configured: true,
      duplicate: true,
      delivery: existing,
      message: statusLabel
    });
  }

  const nowIso = new Date().toISOString();

  // Save confirmed WhatsApp number & consent in profile
  await admin
    .from("profiles")
    .update({
      whatsapp_number: waNumber,
      whatsapp_consent: true,
      whatsapp_consent_at: nowIso
    })
    .eq("id", user.id);

  if (!isWhatsAppConfigured()) {
    return sendJson(res, 200, {
      configured: false,
      delivery: null
    });
  }

  const accessToken = process.env.WHATSAPP_ACCESS_TOKEN;
  const phoneNumberId = process.env.WHATSAPP_PHONE_NUMBER_ID;
  const templateName = process.env.WHATSAPP_TEMPLATE_NAME || "campus_training_certificate";

  // Record delivery request
  const { data: delivery, error: delErr } = await admin
    .from("whatsapp_deliveries")
    .insert({
      user_id: user.id,
      certificate_id: cert.id,
      whatsapp_number: waNumber,
      consent_at: nowIso,
      delivery_status: "pending"
    })
    .select("*")
    .single();

  if (delErr || !delivery) {
    return sendJson(res, 500, { error: "Could not record WhatsApp delivery request." });
  }

  // Retrieve personalised certificate PNG from private Storage and upload to WhatsApp Media API
  let mediaId = null;
  let signedUrl = null;

  if (cert.certificate_file_path) {
    const { data: fileBlob } = await admin.storage
      .from("student-certificates")
      .download(cert.certificate_file_path);

    if (fileBlob) {
      mediaId = await uploadMediaToWhatsApp({
        accessToken,
        phoneNumberId,
        blob: fileBlob,
        fileName: `${cert.certificate_number || "certificate"}.png`
      });
    }

    if (!mediaId) {
      const { data: signed } = await admin.storage
        .from("student-certificates")
        .createSignedUrl(cert.certificate_file_path, 86400);
      signedUrl = signed?.signedUrl || null;
    }
  }

  const components = [
    {
      type: "body",
      parameters: [{ type: "text", text: cert.student_name }]
    }
  ];

  if (mediaId) {
    components.unshift({
      type: "header",
      parameters: [{ type: "image", image: { id: mediaId } }]
    });
  } else if (signedUrl) {
    components.unshift({
      type: "header",
      parameters: [{ type: "image", image: { link: signedUrl } }]
    });
  }

  try {
    const waRes = await fetch(`https://graph.facebook.com/v19.0/${phoneNumberId}/messages`, {
      method: "POST",
      headers: {
        Authorization: `Bearer ${accessToken}`,
        "Content-Type": "application/json"
      },
      body: JSON.stringify({
        messaging_product: "whatsapp",
        to: waNumber,
        type: "template",
        template: {
          name: templateName,
          language: { code: "en" },
          components
        }
      })
    });

    const waData = await waRes.json().catch(() => ({}));
    if (!waRes.ok) {
      const errMsg = waData?.error?.message || `WhatsApp API error (${waRes.status})`;
      const { data: failedRow } = await admin
        .from("whatsapp_deliveries")
        .update({ delivery_status: "failed", error_message: errMsg })
        .eq("id", delivery.id)
        .select("*")
        .single();
      return sendJson(res, 502, {
        configured: true,
        delivery: failedRow,
        error: "Unable to submit certificate for WhatsApp delivery right now. Please try again."
      });
    }

    const messageId = waData?.messages?.[0]?.id || null;
    const { data: sentRow } = await admin
      .from("whatsapp_deliveries")
      .update({
        message_id: messageId,
        delivery_status: "sent"
      })
      .eq("id", delivery.id)
      .select("*")
      .single();

    await syncWorkflowProgress(admin, user.id, cert.training_session_id || "default", {
      whatsapp_delivery_id: delivery.id,
      whatsapp_delivery_status: "sent"
    });

    return sendJson(res, 200, {
      configured: true,
      delivery: sentRow,
      message: "Certificate submitted for delivery."
    });
  } catch (err) {
    const { data: failedRow } = await admin
      .from("whatsapp_deliveries")
      .update({ delivery_status: "failed", error_message: err.message || "Network error" })
      .eq("id", delivery.id)
      .select("*")
      .single();
    return sendJson(res, 502, {
      configured: true,
      delivery: failedRow,
      error: "Unable to connect to WhatsApp delivery service. Please try again."
    });
  }
};
