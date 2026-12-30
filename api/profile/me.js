const { requireUser, sendJson, parseBody } = require("../_lib/supabase");

module.exports = async function handler(req, res) {
  const ctx = await requireUser(req, res);
  if (!ctx) return;
  const { user, admin } = ctx;

  const adminEmails = (process.env.ADMIN_EMAILS || "admin@mindfulai.in,admin@minfulai.in")
    .split(",")
    .map((e) => e.trim().toLowerCase())
    .filter(Boolean);
  const userEmail = (user.email || "").toLowerCase();
  const isAdminAccount = Boolean(
    user.app_metadata?.role === "admin" ||
    user.user_metadata?.is_admin ||
    (userEmail && adminEmails.includes(userEmail))
  );

  if (isAdminAccount) {
    return sendJson(res, 403, { error: "Admin accounts cannot be registered as student members." });
  }

  if (req.method === "GET") {
    const { data: existing, error } = await admin
      .from("profiles")
      .select("*")
      .eq("id", user.id)
      .maybeSingle();

    if (error) {
      return sendJson(res, 500, { error: "Unable to load your student profile right now." });
    }

    if (existing) {
      return sendJson(res, 200, { profile: existing, recovered: false });
    }

    // Secure backend profile recovery for authenticated users missing a profile row
    const recoveredRow = {
      id: user.id,
      full_name: (user.user_metadata?.full_name || user.email?.split("@")[0] || "Student").trim(),
      email: (user.email || "").toLowerCase(),
      phone_number: user.user_metadata?.phone_number || "",
      country_code: user.user_metadata?.country_code || "+91"
    };

    const { data: created, error: upErr } = await admin
      .from("profiles")
      .upsert(recoveredRow, { onConflict: "id" })
      .select("*")
      .single();

    if (upErr || !created) {
      return sendJson(res, 500, { error: "Could not recover your student profile." });
    }

    return sendJson(res, 200, { profile: created, recovered: true });
  }

  if (req.method === "PUT" || req.method === "POST") {
    const body = parseBody(req);
    const fullName = String(body.full_name || "").trim();
    if (!fullName) {
      return sendJson(res, 400, { error: "Full name is required." });
    }

    const patch = {
      id: user.id,
      email: (user.email || "").toLowerCase(),
      full_name: fullName.slice(0, 100),
      country_code: "+91"
    };

    if (body.phone_number !== undefined) {
      patch.phone_number = String(body.phone_number || "").replace(/\D/g, "").slice(0, 14);
    }
    if (body.academic_year !== undefined) {
      patch.academic_year = body.academic_year ? String(body.academic_year).trim().slice(0, 60) : null;
    }
    if (body.department !== undefined) {
      patch.department = body.department ? String(body.department).trim().slice(0, 100) : null;
    }
    if (body.college_name !== undefined) {
      patch.college_name = body.college_name ? String(body.college_name).trim().slice(0, 150) : null;
    }

    const { data: updated, error } = await admin
      .from("profiles")
      .upsert(patch, { onConflict: "id" })
      .select("*")
      .single();

    if (error || !updated) {
      return sendJson(res, 500, { error: "Could not save your profile details." });
    }

    return sendJson(res, 200, { profile: updated });
  }

  return sendJson(res, 405, { error: "Method not allowed" });
};
