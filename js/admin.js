(function () {
  const root = document.getElementById("admin-app");
  let overviewData = null;
  let activeSection = "dashboard"; // "dashboard" | "engineering" | "medical"
  let activeTab = "all"; // "all" | "completed" | "pending"
  let searchQuery = "";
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
    if (!overviewData) {
      root.innerHTML = `<div class="admin-main"><p>Loading admin analytics…</p></div>`;
    }
    try {
      overviewData = await window.apiFetch("/api/admin/overview");
      renderPanel();
      subscribeRealtime();
    } catch (err) {
      if (err.status === 401 || err.status === 403) {
        await window.sb.auth.signOut().catch(() => {});
        renderLogin(err.message || "Admin authorisation required.");
      } else {
        root.innerHTML = `
          <div class="admin-main">
            <div class="alert-msg show error">${esc(err.message || "Failed to load admin overview.")}</div>
            <button type="button" class="btn-outline" id="adm-retry">Retry</button>
          </div>
        `;
        root.querySelector("#adm-retry").onclick = loadDashboard;
      }
    }
  }

  function getSectionConfig() {
    if (activeSection === "engineering") {
      return {
        title: "Engineering Data",
        subtitle: "Engineering participants, quiz scores, departments and CSV export.",
        exportLabel: "Export Engineering CSV",
        exportStream: "Engineering",
        students: (overviewData.students || []).filter((s) => s.selected_stream === "Engineering"),
        streamData: overviewData.engineering
      };
    }
    if (activeSection === "medical") {
      return {
        title: "Medical Data",
        subtitle: "Medical participants, quiz scores, departments and CSV export.",
        exportLabel: "Export Medical CSV",
        exportStream: "Medical",
        students: (overviewData.students || []).filter((s) => s.selected_stream === "Medical"),
        streamData: overviewData.medical
      };
    }
    return {
      title: "Dashboard Overview",
      subtitle: "Combined student registrations, quizzes, certificates and WhatsApp delivery.",
      exportLabel: "Export All CSV",
      exportStream: "",
      students: overviewData.students || [],
      streamData: null
    };
  }

  function renderKpis(sec) {
    if (sec.streamData) {
      const st = sec.streamData.stats;
      return `
        <section class="kpi-grid">
          <div class="kpi-card ${activeSection === "medical" ? "mint" : "lavender"}"><small>${esc(sec.exportStream)} Participants</small><strong>${st.totalParticipants}</strong></div>
          <div class="kpi-card"><small>Completed Quizzes</small><strong>${st.completedQuizzes}</strong></div>
          <div class="kpi-card"><small>In Progress</small><strong>${st.inProgressQuizzes}</strong></div>
          <div class="kpi-card"><small>Average Score</small><strong>${esc(st.averageScore)}</strong></div>
          <div class="kpi-card lavender"><small>Certificates Issued</small><strong>${st.certificatesIssued}</strong></div>
          <div class="kpi-card mint"><small>WhatsApp Sent / Delivered</small><strong>${st.whatsappDelivered}</strong></div>
        </section>
      `;
    }
    const st = overviewData.stats;
    return `
      <section class="kpi-grid">
        <div class="kpi-card lavender"><small>Total Registered Students</small><strong>${st.totalStudents}</strong></div>
        <div class="kpi-card"><small>Engineering Participants</small><strong>${st.engineeringCount}</strong></div>
        <div class="kpi-card mint"><small>Medical Participants</small><strong>${st.medicalCount}</strong></div>
        <div class="kpi-card"><small>Completed Quizzes</small><strong>${st.completedQuizzes}</strong></div>
        <div class="kpi-card lavender"><small>Certificates Issued</small><strong>${st.certificatesIssued}</strong></div>
        <div class="kpi-card"><small>WhatsApp Requests</small><strong>${st.whatsappRequests}</strong></div>
        <div class="kpi-card mint"><small>WhatsApp Sent / Delivered</small><strong>${st.whatsappSuccessful}</strong></div>
        <div class="kpi-card"><small>WhatsApp Failed</small><strong>${st.whatsappFailed}</strong></div>
      </section>
    `;
  }

  function renderPanel() {
    const cfg = window.CONFIG;
    const sec = getSectionConfig();
    const dist = sec.streamData ? sec.streamData.distributions : overviewData.distributions;

    root.innerHTML = `
      <div class="admin-layout">
        <div class="sidebar-backdrop" id="sidebar-backdrop"></div>
        <div class="admin-shell">
          <aside class="admin-sidebar" id="admin-sidebar" aria-label="Admin navigation">
            <div class="sidebar-brand">
              <img src="${esc(cfg.logo)}" alt="${esc(cfg.org)}">
              <span>Admin Panel</span>
            </div>

            <button type="button" class="nav-item ${activeSection === "dashboard" ? "active" : ""}" data-nav="dashboard">
              <i data-lucide="layout-dashboard"></i> Dashboard
            </button>
            <button type="button" class="nav-item ${activeSection === "engineering" ? "active" : ""}" data-nav="engineering">
              <i data-lucide="cpu"></i> Engineering Data
            </button>
            <button type="button" class="nav-item ${activeSection === "medical" ? "active" : ""}" data-nav="medical">
              <i data-lucide="stethoscope"></i> Medical Data
            </button>

            <div class="sidebar-spacer"></div>

            <button type="button" class="nav-item" id="adm-signout" style="color:var(--danger)">
              <i data-lucide="log-out"></i> Sign Out
            </button>
          </aside>

          <main class="admin-main">
            <div class="admin-topbar">
              <div class="topbar-left">
                <button type="button" class="mobile-menu-btn" id="mobile-menu-btn" aria-label="Open navigation">
                  <i data-lucide="menu"></i>
                </button>
                <div>
                  <h2>${esc(sec.title)}</h2>
                  <p style="font-size:0.9rem">${esc(sec.subtitle)}</p>
                </div>
              </div>

              <div class="topbar-actions">
                <button type="button" class="btn-outline" id="adm-refresh"><i data-lucide="refresh-cw"></i> Refresh</button>
                <button type="button" id="adm-export-csv"><i data-lucide="download"></i> ${esc(sec.exportLabel)}</button>
              </div>
            </div>

            ${renderKpis(sec)}

            <section class="dist-grid">
              <div class="panel-card">
                <h3>Department-wise Distribution</h3>
                <div class="dist-list">
                  ${(dist.departments || []).map(([k, v]) => `<div class="dist-row"><span>${esc(k)}</span><strong>${v}</strong></div>`).join("") || "<p>No records yet.</p>"}
                </div>
              </div>
              <div class="panel-card">
                <h3>Year-wise Distribution</h3>
                <div class="dist-list">
                  ${(dist.years || []).map(([k, v]) => `<div class="dist-row"><span>${esc(k)}</span><strong>${v}</strong></div>`).join("") || "<p>No records yet.</p>"}
                </div>
              </div>
            </section>

            <section class="panel-card">
              <div class="tabs-bar" role="tablist">
                <button type="button" class="tab-btn ${activeTab === "all" ? "active" : ""}" data-tab="all">All (${sec.students.length})</button>
                <button type="button" class="tab-btn ${activeTab === "completed" ? "active" : ""}" data-tab="completed">Completed (${sec.students.filter((s) => s.attempt_state === "completed").length})</button>
                <button type="button" class="tab-btn ${activeTab === "pending" ? "active" : ""}" data-tab="pending">In Progress / Pending (${sec.students.filter((s) => s.attempt_state !== "completed").length})</button>
              </div>

              <div class="table-controls">
                <h3 style="margin:0">${esc(sec.title)} Records</h3>
                <input type="search" id="adm-search" value="${esc(searchQuery)}" placeholder="Search name, email, college, department, or cert ID…">
              </div>

              <div class="table-scroll">
                <table>
                  <thead>
                    <tr>
                      <th>Name</th>
                      <th>Email</th>
                      <th>Contact</th>
                      <th>Year</th>
                      <th>College</th>
                      <th>Department</th>
                      <th>Stream</th>
                      <th>Quiz Status</th>
                      <th>Certificate</th>
                      <th>WhatsApp</th>
                      <th>Registered</th>
                    </tr>
                  </thead>
                  <tbody id="adm-tbody"></tbody>
                </table>
              </div>
            </section>
          </main>
        </div>
      </div>
    `;

    window.lucide?.createIcons();
    applyTableFilter(sec.students);

    const sidebar = root.querySelector("#admin-sidebar");
    const backdrop = root.querySelector("#sidebar-backdrop");
    const closeSidebar = () => {
      sidebar.classList.remove("open");
      backdrop.classList.remove("open");
    };

    root.querySelector("#mobile-menu-btn").onclick = () => {
      sidebar.classList.toggle("open");
      backdrop.classList.toggle("open");
    };
    backdrop.onclick = closeSidebar;

    root.querySelectorAll("[data-nav]").forEach((btn) => {
      btn.onclick = () => {
        activeSection = btn.dataset.nav;
        activeTab = "all";
        closeSidebar();
        renderPanel();
      };
    });

    root.querySelectorAll("[data-tab]").forEach((btn) => {
      btn.onclick = () => {
        activeTab = btn.dataset.tab;
        renderPanel();
      };
    });

    root.querySelector("#adm-search").addEventListener("input", (e) => {
      searchQuery = e.target.value;
      applyTableFilter(sec.students);
    });

    root.querySelector("#adm-refresh").onclick = loadDashboard;
    root.querySelector("#adm-signout").onclick = async () => {
      await window.sb.auth.signOut();
      overviewData = null;
      renderLogin();
    };
    root.querySelector("#adm-export-csv").onclick = () => exportCsv(sec.exportStream);
  }

  function applyTableFilter(baseRows) {
    let rows = baseRows;
    if (activeTab === "completed") {
      rows = rows.filter((s) => s.attempt_state === "completed");
    } else if (activeTab === "pending") {
      rows = rows.filter((s) => s.attempt_state !== "completed");
    }

    const q = searchQuery.trim().toLowerCase();
    if (q) {
      rows = rows.filter((s) =>
        [s.full_name, s.email, s.college_name, s.department, s.academic_year, s.selected_stream, s.certificate_status, s.whatsapp_status]
          .some((f) => String(f || "").toLowerCase().includes(q))
      );
    }
    renderTableRows(rows);
  }

  function renderTableRows(rows) {
    const tbody = root.querySelector("#adm-tbody");
    if (!tbody) return;
    if (!rows.length) {
      tbody.innerHTML = `<tr><td colspan="11" style="text-align:center;color:var(--text-sec)">No matching student records found.</td></tr>`;
      return;
    }
    tbody.innerHTML = rows
      .map((s) => {
        const qClass = s.attempt_state === "completed" ? "done" : "muted";
        const cClass = s.certificate_status !== "Pending" ? "done" : "muted";
        return `
          <tr>
            <td data-label="Name"><strong>${esc(s.full_name)}</strong></td>
            <td data-label="Email">${esc(s.email)}</td>
            <td data-label="Contact" class="cell-nowrap">${esc(s.contact_number)}</td>
            <td data-label="Year" class="cell-nowrap">${esc(s.academic_year)}</td>
            <td data-label="College">${esc(s.college_name)}</td>
            <td data-label="Department">${esc(s.department)}</td>
            <td data-label="Stream" class="cell-nowrap">${esc(s.selected_stream)}</td>
            <td data-label="Quiz Status" class="cell-nowrap"><span class="badge-pill ${qClass}">${esc(s.quiz_status)}</span></td>
            <td data-label="Certificate" class="cell-nowrap"><span class="badge-pill ${cClass}">${esc(s.certificate_status)}</span></td>
            <td data-label="WhatsApp" class="cell-nowrap">${esc(s.whatsapp_status)}</td>
            <td data-label="Registered" class="cell-nowrap">${new Date(s.created_at).toLocaleDateString("en-IN")}</td>
          </tr>
        `;
      })
      .join("");
  }

  async function exportCsv(streamName = "") {
    const { data: { session } } = await window.sb.auth.getSession();
    const qs = streamName ? `?format=csv&stream=${encodeURIComponent(streamName)}` : "?format=csv";
    const res = await fetch(`/api/admin/overview${qs}`, {
      headers: { Authorization: `Bearer ${session?.access_token}` }
    });
    if (!res.ok) return alert("CSV export failed.");
    const blob = await res.blob();
    const url = URL.createObjectURL(blob);
    const a = document.createElement("a");
    a.href = url;
    const suffix = streamName ? streamName.toLowerCase() : "all-students";
    a.download = `mindfulai-${suffix}-${new Date().toISOString().slice(0, 10)}.csv`;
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
