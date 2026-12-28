(function () {
  const appRoot = document.getElementById("app");
  const VIEW_KEY = "mindfulai_view_state";
  let currentSession = null;
  let currentProfile = null;
  let cleanupCarousel = null;
  let lastAttempt = null;
  let lastWaStatus = null;

  function saveViewState(view, extra = {}) {
    if (!currentSession?.user?.id) return;
    try {
      sessionStorage.setItem(
        VIEW_KEY,
        JSON.stringify({ userId: currentSession.user.id, view, ...extra })
      );
    } catch {}
  }

  function loadViewState() {
    try {
      const raw = sessionStorage.getItem(VIEW_KEY);
      if (!raw) return null;
      const parsed = JSON.parse(raw);
      if (parsed?.userId !== currentSession?.user?.id) return null;
      return parsed;
    } catch {
      return null;
    }
  }

  function esc(val) {
    return String(val ?? "").replace(/[&<>"']/g, (c) => `&#${c.charCodeAt(0)};`);
  }

  function initials(name) {
    const parts = String(name || "S").trim().split(/\s+/);
    return ((parts[0]?.[0] || "") + (parts[1]?.[0] || "")).toUpperCase() || "S";
  }

  function renderHeader(onBack) {
    const cfg = window.CONFIG;
    const name = currentProfile?.full_name || currentSession?.user?.email || "Student";
    const email = currentProfile?.email || currentSession?.user?.email || "";

    return `
      <header class="app-header">
        <div class="header-inner">
          <div class="header-left">
            ${
              onBack
                ? `<button type="button" class="header-back-btn" id="header-back-btn" aria-label="Go back"><i data-lucide="arrow-left"></i></button>`
                : ""
            }
            <div class="brand-mini" id="brand-home-link" role="button" tabindex="0" aria-label="Go to home">
              <img src="${esc(cfg.logo)}" alt="${esc(cfg.org)} logo">
            </div>
          </div>

          <span class="header-center-title">Student Portal</span>

          <div class="profile-menu-wrap">
            <button type="button" class="profile-trigger" id="profile-menu-btn" aria-expanded="false" aria-haspopup="true">
              <span class="profile-avatar">${esc(initials(name))}</span>
              <span class="profile-short-name" style="display:none">${esc(name.split(" ")[0])}</span>
              <i data-lucide="chevron-down"></i>
            </button>

            <div class="profile-dropdown" id="profile-dropdown" role="menu">
              <div class="profile-dropdown-header">
                <strong>${esc(name)}</strong>
                <small>${esc(email)}</small>
              </div>
              <button type="button" class="dropdown-item" id="menu-profile" role="menuitem">
                <i data-lucide="user"></i> My Profile
              </button>
              <button type="button" class="dropdown-item" id="menu-cert" role="menuitem">
                <i data-lucide="award"></i> My Certificate
              </button>
              <button type="button" class="dropdown-item danger" id="menu-signout" role="menuitem">
                <i data-lucide="log-out"></i> Sign Out
              </button>
            </div>
          </div>
        </div>
      </header>
      <main id="page-main"></main>
    `;
  }

  function bindHeaderEvents(onBack) {
    const menuBtn = document.getElementById("profile-menu-btn");
    const dropdown = document.getElementById("profile-dropdown");

    if (onBack) {
      document.getElementById("header-back-btn")?.addEventListener("click", onBack);
    }

    document.getElementById("brand-home-link")?.addEventListener("click", () => renderHome());
    document.getElementById("brand-home-link")?.addEventListener("keydown", (e) => {
      if (e.key === "Enter" || e.key === " ") renderHome();
    });

    menuBtn?.addEventListener("click", (e) => {
      e.stopPropagation();
      const open = dropdown.classList.toggle("open");
      menuBtn.setAttribute("aria-expanded", open ? "true" : "false");
    });

    document.addEventListener("click", () => {
      dropdown?.classList.remove("open");
      menuBtn?.setAttribute("aria-expanded", "false");
    }, { once: false });

    document.getElementById("menu-profile")?.addEventListener("click", () => {
      dropdown.classList.remove("open");
      window.ProfileModule.openProfileModal(currentProfile, (updated) => {
        currentProfile = updated;
        renderHome();
      });
    });

    document.getElementById("menu-cert")?.addEventListener("click", async () => {
      dropdown.classList.remove("open");
      const { data: cert } = await window.sb
        .from("certificates")
        .select("id")
        .eq("user_id", currentSession.user.id)
        .limit(1)
        .maybeSingle();

      if (!cert && !lastAttempt) {
        alert("Complete either the Engineering or Medical knowledge challenge first to unlock your certificate.");
        return;
      }
      renderCertificateView(lastAttempt);
    });

    document.getElementById("menu-signout")?.addEventListener("click", async () => {
      dropdown.classList.remove("open");
      await window.sb.auth.signOut();
    });
  }

  function mountShell(onBack = null) {
    document.body.classList.remove("quiz-active");
    if (cleanupCarousel) {
      cleanupCarousel();
      cleanupCarousel = null;
    }
    appRoot.innerHTML = renderHeader(onBack);
    window.lucide?.createIcons();
    bindHeaderEvents(onBack);
    return document.getElementById("page-main");
  }

  function renderHome() {
    saveViewState("home");
    const cfg = window.CONFIG;
    const main = mountShell();

    if (lastAttempt?.status === "completed") {
      main.innerHTML = `
        <div class="home-container anim-fade-up">
          <div id="carousel-mount"></div>

          <section class="journey-section">
            <h2>Knowledge Challenge Completed</h2>
            <p>You have already completed your challenge (${esc(lastAttempt.selected_stream)} · Score: ${lastAttempt.score}/${lastAttempt.total_questions}).</p>
            <div style="display:grid;gap:10px;max-width:340px;margin:0 auto">
              <button type="button" id="resume-result-btn"><i data-lucide="award"></i> View Result & Certificate</button>
              <a class="btn btn-outline" href="${esc(cfg.instagramUrl)}" target="_blank" rel="noopener noreferrer">
                <i data-lucide="instagram"></i> Follow Us on Instagram
              </a>
            </div>
          </section>
        </div>
      `;
      window.lucide?.createIcons();
      cleanupCarousel = window.CarouselModule.renderCarousel(document.getElementById("carousel-mount"));
      document.getElementById("resume-result-btn").onclick = () => renderQuizView(lastAttempt.selected_stream);
      return;
    }

    main.innerHTML = `
      <div class="home-container anim-fade-up">
        <div id="carousel-mount"></div>

        <section class="journey-section">
          <h2>Know About Us</h2>
          <p>Stay connected with our campus training programmes, workshops and learning updates.</p>
          <a class="btn btn-outline ig-btn" href="${esc(cfg.instagramUrl)}" target="_blank" rel="noopener noreferrer">
            <i data-lucide="instagram"></i> Follow Us on Instagram
          </a>

          <div class="start-journey-cue">
            <button type="button" class="journey-scroll-btn" id="reveal-streams-btn" aria-expanded="false" aria-controls="streams-section">
              <span>Start Your Journey</span>
              <span class="scroll-arrow-circle"><i data-lucide="chevron-down"></i></span>
            </button>
          </div>
        </section>

        <section class="streams-grid streams-reveal" id="streams-section" aria-label="Knowledge challenge streams">
          <article class="stream-card">
            <div>
              <img class="stream-banner" src="assets/engineering.png" alt="Engineering training">
              <h3>Engineering</h3>
              <p>Explore technology, artificial intelligence, computing and digital innovation.</p>
            </div>
            <button type="button" class="btn-full" data-stream="Engineering">Start Challenge</button>
          </article>

          <article class="stream-card medical">
            <div>
              <img class="stream-banner" src="assets/medical.png" alt="Medical training">
              <h3>Medical</h3>
              <p>Explore human biology, healthcare and modern medical science.</p>
            </div>
            <button type="button" class="btn-full" data-stream="Medical">Start Challenge</button>
          </article>
        </section>
      </div>
    `;

    window.lucide?.createIcons();
    cleanupCarousel = window.CarouselModule.renderCarousel(document.getElementById("carousel-mount"));

    const streamsEl = document.getElementById("streams-section");
    const revealBtn = document.getElementById("reveal-streams-btn");
    let touchStartY = 0;

    function revealStreams(shouldScroll = false) {
      if (!streamsEl.classList.contains("revealed")) {
        streamsEl.classList.add("revealed");
        revealBtn?.setAttribute("aria-expanded", "true");
      }
      if (shouldScroll) {
        streamsEl.scrollIntoView({ behavior: "smooth", block: "start" });
      }
    }

    revealBtn?.addEventListener("click", () => revealStreams(true));

    const onScrollOrWheel = () => {
      if (window.scrollY > 24) revealStreams(false);
    };
    window.addEventListener("scroll", onScrollOrWheel, { passive: true });
    main.addEventListener("wheel", (e) => {
      if (e.deltaY > 0) revealStreams(false);
    }, { passive: true });
    main.addEventListener("touchstart", (e) => {
      touchStartY = e.touches[0]?.clientY || 0;
    }, { passive: true });
    main.addEventListener("touchmove", (e) => {
      const dy = touchStartY - (e.touches[0]?.clientY || 0);
      if (dy > 20) revealStreams(false);
    }, { passive: true });

    main.querySelectorAll("[data-stream]").forEach((btn) => {
      btn.addEventListener("click", () => handleStartStream(btn.dataset.stream));
    });
  }

  function handleStartStream(stream) {
    if (lastAttempt?.status === "completed") {
      renderQuizView(lastAttempt.selected_stream);
      return;
    }
    window.ProfileModule.openAcademicModal({
      profile: currentProfile,
      stream,
      onSaved: (updatedProfile) => {
        currentProfile = updatedProfile;
        renderQuizView(stream);
      }
    });
  }

  function renderQuizView(stream) {
    saveViewState("quiz", { stream });
    const main = mountShell(() => renderHome());
    window.QuizModule.startQuiz({
      root: main,
      profile: currentProfile,
      stream,
      onCompleted: (attempt) => {
        lastAttempt = attempt;
        renderCertificateView(attempt);
      },
      onBack: () => renderHome()
    });
  }

  function renderCertificateView(attempt) {
    const stream = attempt?.selected_stream || lastAttempt?.selected_stream;
    saveViewState("certificate", { stream });
    const main = mountShell(() => (stream ? renderQuizView(stream) : renderHome()));
    window.CertificateModule.renderCertificateScreen({
      root: main,
      user: currentSession.user,
      profile: currentProfile,
      attempt,
      onFinish: ({ waStatus }) => {
        lastWaStatus = waStatus;
        renderThankYouView();
      }
    });
  }

  function renderThankYouView() {
    saveViewState("thanks", { waStatus: lastWaStatus });
    const cfg = window.CONFIG;
    const main = mountShell(() => renderCertificateView(lastAttempt));
    const name = currentProfile?.full_name || "Student";

    main.innerHTML = `
      <div class="home-container anim-fade-up">
        <div class="thank-you-card">
          <img class="thank-logo" src="${esc(cfg.logo)}" alt="${esc(cfg.org)} logo"><br>
          <div class="check-circle anim-pulse-check"><i data-lucide="check"></i></div>
          <h2>Thank You for Visiting Us!</h2>
          <p style="margin-top:10px">
            Thank you, <strong>${esc(name)}</strong>, for being part of our campus training programme. Keep learning, keep exploring and continue building your future with confidence.
          </p>

          <div class="status-summary">
            <div class="status-item"><i data-lucide="check-circle-2"></i> Account created & verified</div>
            <div class="status-item"><i data-lucide="check-circle-2"></i> Knowledge challenge completed</div>
            <div class="status-item"><i data-lucide="check-circle-2"></i> Certificate generated</div>
            ${lastWaStatus ? `<div class="status-item"><i data-lucide="message-circle"></i> ${esc(lastWaStatus)}</div>` : ""}
          </div>

          <div class="thank-actions">
            <a class="btn btn-outline" href="${esc(cfg.instagramUrl)}" target="_blank" rel="noopener noreferrer">
              <i data-lucide="instagram"></i> View Instagram Page
            </a>
            <button type="button" class="btn-ghost" id="thank-home">Return to Home</button>
          </div>
        </div>
      </div>
    `;

    window.lucide?.createIcons();
    document.getElementById("thank-home").onclick = () => renderHome();
  }

  async function enterAuthenticatedApp(session) {
    currentSession = session;
    const meta = session.user?.user_metadata || {};
    currentProfile = {
      id: session.user.id,
      full_name: meta.full_name || session.user.email?.split("@")[0] || "Student",
      email: (session.user.email || "").toLowerCase(),
      phone_number: meta.phone_number || "",
      country_code: meta.country_code || "+91",
      academic_year: "",
      department: ""
    };

    const savedView = loadViewState();
    // Render immediately with zero "Preparing your student profile..." screen
    if (!savedView || savedView.view === "home") {
      renderHome();
    }

    try {
      const [profile, attemptsRes] = await Promise.all([
        window.ProfileModule.fetchProfile(session.user),
        window.sb
          .from("quiz_attempts")
          .select("*")
          .eq("user_id", session.user.id)
          .eq("training_session_id", window.CONFIG.sessionId || "default")
          .order("started_at", { ascending: false })
          .limit(1)
      ]);

      currentProfile = profile;
      const latestAttempt = attemptsRes?.data?.[0] || null;
      if (latestAttempt?.status === "completed") {
        lastAttempt = latestAttempt;
      }

      if (savedView?.view === "thanks" && lastAttempt) {
        lastWaStatus = savedView.waStatus || null;
        renderThankYouView();
      } else if (savedView?.view === "certificate" && lastAttempt) {
        renderCertificateView(lastAttempt);
      } else if (savedView?.view === "quiz" && (savedView.stream || latestAttempt?.selected_stream)) {
        renderQuizView(latestAttempt?.selected_stream || savedView.stream);
      } else if (latestAttempt?.status === "in_progress") {
        renderQuizView(latestAttempt.selected_stream);
      } else if (lastAttempt?.status === "completed" || savedView?.view) {
        renderHome();
      }
    } catch (err) {
      console.error("Failed to load profile:", err);
      appRoot.innerHTML = `
        <div class="home-container" style="max-width:480px;margin-top:48px">
          <div class="alert-msg show error">
            <strong>Failed to load your student profile.</strong><br>
            <small>${esc(err.message || "Permission or network error.")}</small>
          </div>
          <div style="display:flex;gap:10px">
            <button type="button" class="btn-full" id="retry-profile-btn">Retry</button>
            <button type="button" class="btn-outline btn-full" id="signout-err-btn">Sign Out</button>
          </div>
        </div>
      `;
      document.getElementById("retry-profile-btn").onclick = () => enterAuthenticatedApp(session);
      document.getElementById("signout-err-btn").onclick = () => window.sb.auth.signOut();
    }
  }

  async function bootstrap() {
    if (!window.sb) {
      appRoot.innerHTML = `<div class="home-container"><div class="alert-msg show error">Supabase client failed to initialise.</div></div>`;
      return;
    }

    const { data: { session } } = await window.sb.auth.getSession();
    if (session) {
      await enterAuthenticatedApp(session);
    } else {
      window.AuthModule.renderAuthScreen(appRoot, "login", enterAuthenticatedApp);
    }

    window.sb.auth.onAuthStateChange((event, sessionState) => {
      if (event === "SIGNED_OUT" || !sessionState) {
        currentSession = null;
        currentProfile = null;
        lastAttempt = null;
        if (cleanupCarousel) {
          cleanupCarousel();
          cleanupCarousel = null;
        }
        window.AuthModule.renderAuthScreen(appRoot, "login", enterAuthenticatedApp);
      } else if (event === "SIGNED_IN" && !currentSession) {
        enterAuthenticatedApp(sessionState);
      }
    });
  }

  bootstrap();
})();
