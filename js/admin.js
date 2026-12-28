(function () {
  const root = document.getElementById("admin-app");
  let allStudents = [];
  let realtimeChannel = null;

  function esc(val) {
    return String(val ?? "").replace(/[&<>"']/g, (c) => `&#${c.charCodeAt(0)};`);
  }

  function renderLogin(errorMsg = "") {
    const cfg = window.CONFIG;
    root.innerHTML = `
      <div class="auth-shell">
        <div class="auth-split" style="display:flex;align-items:center;justify-content:center;padding:24px">
          <div class="auth-card-wrap">
            <div class="glass-card">
              <img src="${esc(cfg.logo)}" alt="${esc(cfg.org)}" style="height:44px;margin-bottom:14px">
              <h2>Admin Panel</h2>
              <p class="auth-sub">Sign in with an authorised admin account to view campus training analytics.</p>
              <div id="adm-alert" class="alert-msg ${errorMsg ? "show error" : ""}">${esc(errorMsg)}</div>
              <form id="adm-login-form" novalidate>
                <div class="field-group">
                  <label class="field-label" for="adm-email">Admin Email</label>
                  <input id="adm-email" type="email" required placeholder="admin@mindfulai.in">
                </div>
                <div class="field-group">
                  <label class="field-label" for="adm-pw">Password</label>
                  <input id="adm-pw" type="password" required placeholder="Enter password">
                </div>
                <button type="submit" class="btn-full" id="adm-login-btn">Sign In to Dashboard</button>
              </form>
              <div class="auth-switch">
                Are you a student? <a href="index.html" style="font-weight:600">Open MindFulAI Student Portal</a>
              </div>
            </div>
          </div>
        </div>
      </div>
    `;

    root.querySelector("#adm-login-form").addEventListener("submit", async (e) => {
      e.preventDefault();
      const email = root.querySelector("#adm-email").value.trim();
      const password = root.querySelector("#adm-pw").value;
      const btn = root.querySelector("#adm-login-btn");
      btn.disabled = true;
      btn.textContent = "Signing in…";

      try {
        const { error } = await window.sb.auth.signInWithPassword({ email, password });
        if (error) throw error;
        await loadDashboard();
      } catch (err) {
        renderLogin(err.message || "Authentication failed.");
      }
    });
  }

  async function loadDashboard() {
    root.innerHTML = `<div class="admin-wrap"><p>Loading admin analytics…</p></div>`;
    try {
      const data = await window.apiFetch("/api/admin/overview");
      allStudents = data.students || [];
      renderDashboard(data);
      subscribeRealtime();
    } catch (err) {
      if (err.status === 401 || err.status === 403) {
        renderLogin(err.message || "Admin authorisation required.");
      } else {
        root.innerHTML = `
          <div class="admin-wrap">
            <div class="alert-msg show error">${esc(err.message || "Failed to load admin overview.")}</div>
            <button type="button" class="btn-outline" id="adm-retry">Retry</button>
          </div>
        `;
        root.querySelector("#adm-retry").onclick = loadDashboard;
      }
    }
  }

  function renderDashboard({ stats, distributions }) {
    const cfg = window.CONFIG;
    root.innerHTML = `
      <header class="app-header">
        <div class="header-inner">
          <div class="brand-mini">
            <img src="${esc(cfg.logo)}" alt="${esc(cfg.org)}">
            <span>${esc(cfg.org)} · Admin Panel</span>
          </div>
          <div style="display:flex;gap:10px">
            <button type="button" class="btn-outline" id="adm-refresh"><i data-lucide="refresh-cw"></i> Refresh</button>
            <button type="button" class="btn-ghost" id="adm-signout"><i data-lucide="log-out"></i> Sign Out</button>
          </div>
        </div>
      </header>

      <main class="admin-wrap">
        <div class="admin-top">
          <div>
            <h2>Campus Training Analytics</h2>
            <p>Live student registration, quiz completion, certificate and WhatsApp delivery tracking.</p>
          </div>
          <button type="button" id="adm-export-csv"><i data-lucide="download"></i> Export CSV</button>
        </div>

        <section class="kpi-grid">
          <div class="kpi-card lavender"><small>Total Registered Students</small><strong>${stats.totalStudents}</strong></div>
          <div class="kpi-card"><small>Engineering Participants</small><strong>${stats.engineeringCount}</strong></div>
          <div class="kpi-card mint"><small>Medical Participants</small><strong>${stats.medicalCount}</strong></div>
          <div class="kpi-card"><small>Completed Quizzes</small><strong>${stats.completedQuizzes}</strong></div>
          <div class="kpi-card lavender"><small>Certificates Issued</small><strong>${stats.certificatesIssued}</strong></div>
          <div class="kpi-card"><small>WhatsApp Requests</small><strong>${stats.whatsappRequests}</strong></div>
          <div class="kpi-card mint"><small>WhatsApp Sent / Delivered</small><strong>${stats.whatsappSuccessful}</strong></div>
          <div class="kpi-card"><small>WhatsApp Failed</small><strong>${stats.whatsappFailed}</strong></div>
        </section>

        <section class="dist-grid">
          <div class="panel-card">
            <h3>Department-wise Distribution</h3>
            <div class="dist-list">
              ${(distributions.departments || []).map(([k, v]) => `<div class="dist-row"><span>${esc(k)}</span><strong>${v}</strong></div>`).join("") || "<p>No records yet.</p>"}
            </div>
          </div>
          <div class="panel-card">
            <h3>Year-wise Distribution</h3>
            <div class="dist-list">
              ${(distributions.years || []).map(([k, v]) => `<div class="dist-row"><span>${esc(k)}</span><strong>${v}</strong></div>`).join("") || "<p>No records yet.</p>"}
            </div>
          </div>
        </section>

        <section class="panel-card">
          <div class="table-controls">
            <h3>Registered Students</h3>
            <input type="search" id="adm-search" placeholder="Search name, email, department, or certificate ID…">
          </div>
          <div class="table-scroll">
            <table>
              <thead>
                <tr>
                  <th>Name</th>
                  <th>Email</th>
                  <th>Contact</th>
                  <th>Year</th>
                  <th>Department</th>
                  <th>Stream</th>
                  <th>Quiz Status</th>
                  <th>Certificate</th>
                  <th>Registered</th>
                </tr>
              </thead>
              <tbody id="adm-tbody"></tbody>
            </table>
          </div>
        </section>
      </main>
    `;

    window.lucide?.createIcons();
    renderTableRows(allStudents);

    root.querySelector("#adm-search").addEventListener("input", (e) => {
      const q = e.target.value.trim().toLowerCase();
      const filtered = allStudents.filter((s) =>
        [s.full_name, s.email, s.department, s.academic_year, s.selected_stream, s.certificate_status]
          .some((f) => String(f || "").toLowerCase().includes(q))
      );
      renderTableRows(filtered);
    });

    root.querySelector("#adm-refresh").onclick = loadDashboard;
    root.querySelector("#adm-signout").onclick = async () => {
      await window.sb.auth.signOut();
      renderLogin();
    };
    root.querySelector("#adm-export-csv").onclick = exportCsv;
  }

  function renderTableRows(rows) {
    const tbody = root.querySelector("#adm-tbody");
    if (!tbody) return;
    if (!rows.length) {
      tbody.innerHTML = `<tr><td colspan="9" style="text-align:center;color:var(--text-sec)">No matching student records found.</td></tr>`;
      return;
    }
    tbody.innerHTML = rows
      .map(
        (s) => `
      <tr>
        <td><strong>${esc(s.full_name)}</strong></td>
        <td>${esc(s.email)}</td>
        <td>${esc(s.contact_number)}</td>
        <td>${esc(s.academic_year)}</td>
        <td>${esc(s.department)}</td>
        <td>${esc(s.selected_stream)}</td>
        <td>${esc(s.quiz_status)}</td>
        <td>${esc(s.certificate_status)}</td>
        <td>${new Date(s.created_at).toLocaleDateString("en-IN")}</td>
      </tr>
    `
      )
      .join("");
  }

  async function exportCsv() {
    const { data: { session } } = await window.sb.auth.getSession();
    const res = await fetch("/api/admin/overview?format=csv", {
      headers: { Authorization: `Bearer ${session?.access_token}` }
    });
    if (!res.ok) return alert("CSV export failed.");
    const blob = await res.blob();
    const url = URL.createObjectURL(blob);
    const a = document.createElement("a");
    a.href = url;
    a.download = `mindfulai-students-${new Date().toISOString().slice(0, 10)}.csv`;
    a.click();
    setTimeout(() => URL.revokeObjectURL(url), 1500);
  }

  function subscribeRealtime() {
    if (realtimeChannel) return;
    realtimeChannel = window.sb
      .channel("admin-live")
      .on("postgres_changes", { event: "*", schema: "public", table: "profiles" }, () => loadDashboard())
      .on("postgres_changes", { event: "*", schema: "public", table: "quiz_attempts" }, () => loadDashboard())
      .on("postgres_changes", { event: "*", schema: "public", table: "certificates" }, () => loadDashboard())
      .on("postgres_changes", { event: "*", schema: "public", table: "whatsapp_deliveries" }, () => loadDashboard())
      .subscribe();
  }

  async function init() {
    const { data: { session } } = await window.sb.auth.getSession();
    if (!session) renderLogin();
    else await loadDashboard();
  }

  init();
})();
