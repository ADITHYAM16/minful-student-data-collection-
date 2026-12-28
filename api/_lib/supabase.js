const { createClient } = require("@supabase/supabase-js");

const rateStore = new Map();

function getSupabaseAdmin() {
  const url = process.env.SUPABASE_URL || "https://jckemcbubdzpqgjhtwma.supabase.co";
  const key = process.env.SUPABASE_SERVICE_ROLE_KEY;
  if (!key) {
    return null;
  }
  return createClient(url, key, {
    auth: { autoRefreshToken: false, persistSession: false }
  });
}

function sendJson(res, status, data) {
  res.statusCode = status;
  res.setHeader("Content-Type", "application/json; charset=utf-8");
  res.end(JSON.stringify(data));
}

function checkRateLimit(key, limit = 30, windowMs = 60_000) {
  const now = Date.now();
  const entry = rateStore.get(key) || { count: 0, resetAt: now + windowMs };
  if (now > entry.resetAt) {
    entry.count = 0;
    entry.resetAt = now + windowMs;
  }
  entry.count += 1;
  rateStore.set(key, entry);
  return entry.count <= limit;
}

async function requireUser(req, res) {
  const admin = getSupabaseAdmin();
  if (!admin) {
    sendJson(res, 503, { error: "Server database configuration (SUPABASE_SERVICE_ROLE_KEY) is missing." });
    return null;
  }

  const authHeader = req.headers.authorization || req.headers.Authorization || "";
  const token = authHeader.startsWith("Bearer ") ? authHeader.slice(7).trim() : "";
  if (!token) {
    sendJson(res, 401, { error: "Authentication required." });
    return null;
  }

  const { data, error } = await admin.auth.getUser(token);
  if (error || !data?.user) {
    sendJson(res, 401, { error: "Invalid or expired session. Please sign in again." });
    return null;
  }

  const rateOk = checkRateLimit(`user:${data.user.id}:${req.url}`, 40, 60_000);
  if (!rateOk) {
    sendJson(res, 429, { error: "Too many requests. Please wait a moment and try again." });
    return null;
  }

  return { user: data.user, admin };
}

function parseBody(req) {
  if (req.body && typeof req.body === "object") return req.body;
  if (typeof req.body === "string") {
    try { return JSON.parse(req.body); } catch { return {}; }
  }
  return {};
}

module.exports = { getSupabaseAdmin, sendJson, requireUser, parseBody, checkRateLimit };
