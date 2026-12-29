(function () {
  const cfg = window.CONFIG || {};
  if (!window.supabase || !cfg.supabaseUrl || !cfg.supabaseAnonKey) {
    console.error("Supabase SDK or configuration is missing.");
    return;
  }

  const isAdminPage = /\/admin(\.html)?(\?|#|$)/i.test(window.location.pathname);

  window.sb = window.supabase.createClient(cfg.supabaseUrl, cfg.supabaseAnonKey, {
    auth: {
      storageKey: isAdminPage ? "mindfulai-admin-auth" : "mindfulai-student-auth",
      persistSession: true,
      autoRefreshToken: true,
      detectSessionInUrl: true
    }
  });

  window.apiFetch = async function apiFetch(path, options = {}) {
    const { data: { session } } = await window.sb.auth.getSession();
    const headers = new Headers(options.headers || {});
    if (!headers.has("Content-Type") && !(options.body instanceof FormData)) {
      headers.set("Content-Type", "application/json");
    }
    if (session?.access_token) {
      headers.set("Authorization", `Bearer ${session.access_token}`);
    }
    const response = await fetch(path, { ...options, headers });
    const text = await response.text();
    let payload = {};
    try {
      payload = text ? JSON.parse(text) : {};
    } catch {
      payload = { error: text || "Unexpected server response" };
    }
    if (!response.ok) {
      const err = new Error(payload.error || payload.message || `Request failed (${response.status})`);
      err.status = response.status;
      err.payload = payload;
      throw err;
    }
    return payload;
  };
})();
