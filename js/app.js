(function () {
  const appRoot = document.getElementById("app");
  const VIEW_KEY = "mindfulai_view_state";
  const WF_CACHE_PREFIX = "mindfulai_wf_cache_";
  const WELCOME_DONE_PREFIX = "mindfulai_welcome_done_";
  let currentSession = null;
  let currentProfile = null;
  let cleanupCarousel = null;
  let cleanupPipeline = null;
  let lastAttempt = null;
  let workflowState = null;
  let lastWaStatus = null;
  let pendingJustUnlocked = null;
  let welcomeImpactAnimated = false;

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

  function loadCachedState(userId) {
    if (!userId) return null;
    try {
      const raw = localStorage.getItem(WF_CACHE_PREFIX + userId);
      return raw ? JSON.parse(raw) : null;
    } catch {
      return null;
    }
  }

  function saveCachedState(userId, profile, wf) {
    if (!userId) return;
    try {
      localStorage.setItem(WF_CACHE_PREFIX + userId, JSON.stringify({ profile, wf }));
    } catch {}
  }

  function clearCachedState(userId) {
    if (!userId) return;
    try {
      localStorage.removeItem(WF_CACHE_PREFIX + userId);
    } catch {}
  }

  function hasWorkflowProgress(wf, attempt) {
    const s = wf?.steps || {};
    return Boolean(
      s.instagramInitiated ||
      s.instagramCompleted ||
      s.quizCompleted ||
      s.certificateDelivered ||
      attempt
    );
  }

  function hasCompletedWelcome(userId) {
    if (hasWorkflowProgress(workflowState, lastAttempt)) return true;
    if (!userId) return false;
    try {
      return localStorage.getItem(WELCOME_DONE_PREFIX + userId) === "1";
    } catch {
      return false;
    }
  }

  function markWelcomeCompleted(userId) {
    if (!userId) return;
    try {
      localStorage.setItem(WELCOME_DONE_PREFIX + userId, "1");
    } catch {}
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

          <div class="header-center-title">Student Portal</div>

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

    document.getElementById("brand-home-link")?.addEventListener("click", () => renderWelcomePage());
    document.getElementById("brand-home-link")?.addEventListener("keydown", (e) => {
      if (e.key === "Enter" || e.key === " ") renderWelcomePage();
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
        saveCachedState(currentSession?.user?.id, currentProfile, workflowState);
        renderHome();
      });
    });

    document.getElementById("menu-cert")?.addEventListener("click", async () => {
      dropdown.classList.remove("open");
      if (!workflowState?.steps?.quizCompleted && !lastAttempt) {
        alert("Complete Step 1 and Step 2 (Knowledge Challenge) first to unlock your certificate.");
        return;
      }
      renderCertificateView(lastAttempt || workflowState?.attempt);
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
    if (cleanupPipeline) {
      cleanupPipeline();
      cleanupPipeline = null;
    }
    appRoot.innerHTML = renderHeader(onBack);
    window.lucide?.createIcons();
    bindHeaderEvents(onBack);
    return document.getElementById("page-main");
  }

  function renderWelcomePage() {
    saveViewState("welcome");
    const main = mountShell();
    const twoDone = Boolean(
      workflowState?.steps?.instagramCompleted && workflowState?.steps?.quizCompleted
    );
    const btnLabel = twoDone ? "View Achievement Status" : "Proceed to Unlock Certificate";

    main.innerHTML = `
      <div class="welcome-page anim-fade-up" id="welcome-page">
        <div class="welcome-top">
          <div class="welcome-carousel-wrap" id="welcome-carousel-mount"></div>
          <div class="welcome-copy-card">
            <h1>Unlock Your Certificate</h1>
            <p>Explore, participate and earn your personalised MindFulAI certificate.</p>
          </div>
          <div class="welcome-steps-strip" aria-label="How it works">
            <span class="welcome-step-pill pink">1. Connect</span>
            <span class="welcome-step-pill lav">2. 3-Min Quiz</span>
            <span class="welcome-step-pill mint">3. WhatsApp Cert</span>
          </div>
          <div class="welcome-cta-wrap">
            <button type="button" class="welcome-proceed-btn" id="welcome-proceed-btn">
              <span id="welcome-proceed-label">${btnLabel}</span>
              <i data-lucide="arrow-right"></i>
            </button>
          </div>
        </div>
        <footer class="welcome-footer" id="welcome-footer" aria-label="Our Learning Impact">
          <div class="impact-heading-row">
            <span class="impact-line" aria-hidden="true"></span>
            <span class="impact-heading-text">OUR LEARNING IMPACT</span>
            <span class="impact-line" aria-hidden="true"></span>
          </div>

          <div class="impact-counter-block">
            <div class="impact-number" id="impact-counter">${welcomeImpactAnimated ? "2,10,000+" : "0+"}</div>
            <div class="impact-label">STUDENTS EMPOWERED</div>
          </div>

          <div class="impact-columns">
            <div class="impact-col">
              <i data-lucide="graduation-cap" class="impact-icon" aria-hidden="true"></i>
              <strong>All-Mode Learning</strong>
              <span>Learning programmes</span>
            </div>
            <div class="impact-col">
              <i data-lucide="calendar" class="impact-icon" aria-hidden="true"></i>
              <strong>1 Day – 6 Months</strong>
              <span>Workshops &amp; courses</span>
            </div>
          </div>

          <div class="impact-divider" aria-hidden="true"></div>

          <div class="impact-award-row">
            <span class="impact-award-icon-wrap" aria-hidden="true">
              <i data-lucide="award" class="impact-award-icon"></i>
            </span>
            <div class="impact-award-text">
              <small>RECOGNISED AS</small>
              <strong>Global AI Pioneer 2026</strong>
            </div>
          </div>
        </footer>
      </div>
    `;

    cleanupCarousel = window.CarouselModule.renderCarousel(
      document.getElementById("welcome-carousel-mount")
    );
    window.lucide?.createIcons();

    const pageEl = document.getElementById("welcome-page");
    const proceedBtn = document.getElementById("welcome-proceed-btn");
    const reducedMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
    const footerEl = document.getElementById("welcome-footer");
    const counterEl = document.getElementById("impact-counter");

    function formatIndianCount(n) {
      return `${Math.round(n).toLocaleString("en-IN")}+`;
    }

    function activateImpactFooter() {
      if (!footerEl) return;
      footerEl.classList.add("is-visible");
      if (welcomeImpactAnimated || reducedMotion) {
        welcomeImpactAnimated = true;
        if (counterEl) counterEl.textContent = "2,10,000+";
        return;
      }
      welcomeImpactAnimated = true;
      const target = 210000;
      const duration = 1450;
      const start = performance.now();
      function tick(now) {
        const t = Math.min(1, (now - start) / duration);
        const eased = 1 - Math.pow(1 - t, 3);
        if (counterEl) counterEl.textContent = formatIndianCount(target * eased);
        if (t < 1) {
          requestAnimationFrame(tick);
        } else if (counterEl) {
          counterEl.textContent = "2,10,000+";
        }
      }
      requestAnimationFrame(tick);
    }

    if (footerEl) {
      if (reducedMotion || welcomeImpactAnimated || !("IntersectionObserver" in window)) {
        activateImpactFooter();
      } else {
        const observer = new IntersectionObserver(
          (entries) => {
            if (entries.some((e) => e.isIntersecting)) {
              observer.disconnect();
              activateImpactFooter();
            }
          },
          { threshold: 0.18 }
        );
        observer.observe(footerEl);
      }
    }

    proceedBtn?.addEventListener("click", () => {
      if (proceedBtn.disabled) return;
      proceedBtn.disabled = true;
      proceedBtn.classList.add("is-pressing");
      markWelcomeCompleted(currentSession?.user?.id);

      if (reducedMotion) {
        renderHome({ fromWelcome: true });
        return;
      }

      pageEl?.classList.add("is-leaving");
      setTimeout(() => {
        renderHome({ fromWelcome: true });
      }, 360);
    });
  }

  function renderHome({ fromWelcome = false } = {}) {
    saveViewState("home");
    const main = mountShell(() => renderWelcomePage());

    main.innerHTML = `<div id="journey-mount"></div>`;

    window.lucide?.createIcons();
    const unlockAnim = pendingJustUnlocked;
    pendingJustUnlocked = null;
    cleanupPipeline = window.JourneyModule.renderJourneyHome({
      container: document.getElementById("journey-mount"),
      user: currentSession.user,
      profile: currentProfile,
      progressState: workflowState,
      justUnlocked: unlockAnim,
      onStartQuiz: (stream) => handleStartStream(stream),
      onOpenCertificate: (attempt) => renderCertificateView(attempt || lastAttempt),
      onStateUpdated: (updated) => {
        workflowState = updated;
        if (updated?.attempt) lastAttempt = updated.attempt;
        saveCachedState(currentSession?.user?.id, currentProfile, workflowState);
      }
    });
    if (fromWelcome) {
      document.querySelector("#journey-mount .journey-home")?.classList.add("is-entering");
    }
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
      onCompleted: async (attempt) => {
        lastAttempt = attempt;
        try {
          workflowState = await window.apiFetch(`/api/workflow/progress?sessionId=${encodeURIComponent(window.CONFIG.sessionId || "default")}`, { method: "GET" });
        } catch {}
        saveCachedState(currentSession?.user?.id, currentProfile, workflowState);
        pendingJustUnlocked = "certificate";
        renderHome();
      },
      onBack: () => renderHome()
    });
  }

  function renderCertificateView(attempt) {
    const stream = attempt?.selected_stream || lastAttempt?.selected_stream;
    saveViewState("certificate", { stream });
    const main = mountShell(() => renderHome());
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
    if (currentSession?.user?.id === session.user.id && workflowState) {
      return;
    }
    const emailLower = (session.user?.email || "").toLowerCase();
    const isAdminSession = Boolean(
      session.user?.app_metadata?.role === "admin" ||
      session.user?.user_metadata?.is_admin ||
      emailLower === "admin@mindfulai.in" ||
      emailLower === "admin@minfulai.in"
    );
    if (isAdminSession) {
      clearCachedState(session.user?.id);
      await window.sb.auth.signOut();
      currentSession = null;
      currentProfile = null;
      window.AuthModule.renderAuthScreen(appRoot, "login", enterAuthenticatedApp);
      const alertBox = document.getElementById("auth-alert");
      if (alertBox) {
        alertBox.textContent = "Admin accounts cannot sign in to the Student Portal. Please use a student account.";
        alertBox.className = "alert-msg show error";
      }
      return;
    }
    currentSession = session;
    lastAttempt = null;
    workflowState = null;
    lastWaStatus = null;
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
    const cached = loadCachedState(session.user.id);
    let renderedFromCache = false;
    let renderedWelcomeEarly = false;
    const prevStepsJson = cached?.wf?.steps ? JSON.stringify(cached.wf.steps) : null;
    const prevName = cached?.profile?.full_name || null;

    if (cached?.profile) currentProfile = cached.profile;
    if (cached?.wf) workflowState = cached.wf;

    if (savedView?.view === "welcome" || !savedView) {
      renderedWelcomeEarly = true;
      renderWelcomePage();
    } else if (savedView?.view === "home") {
      if (cached?.wf) {
        renderedFromCache = true;
        renderHome();
      } else {
        const main = mountShell(() => renderWelcomePage());
        main.innerHTML = `
          <div class="journey-home">
            <div class="journey-skeleton-head"></div>
            <div class="journey-skeleton-card"></div>
          </div>
        `;
      }
    }

    try {
      const [profile, attemptsRes, wfRes] = await Promise.all([
        window.ProfileModule.fetchProfile(session.user),
        window.sb
          .from("quiz_attempts")
          .select("*")
          .eq("user_id", session.user.id)
          .eq("training_session_id", window.CONFIG.sessionId || "default")
          .order("started_at", { ascending: false })
          .limit(1),
        window.apiFetch(`/api/workflow/progress?sessionId=${encodeURIComponent(window.CONFIG.sessionId || "default")}`, { method: "GET" }).catch(() => null)
      ]);

      currentProfile = profile;
      if (currentProfile?.is_admin) {
        clearCachedState(session.user.id);
        await window.sb.auth.signOut();
        currentSession = null;
        currentProfile = null;
        window.AuthModule.renderAuthScreen(appRoot, "login", enterAuthenticatedApp);
        const alertBox = document.getElementById("auth-alert");
        if (alertBox) {
          alertBox.textContent = "Admin accounts cannot sign in to the Student Portal. Please use a student account.";
          alertBox.className = "alert-msg show error";
        }
        return;
      }
      if (wfRes) workflowState = wfRes;
      saveCachedState(session.user.id, currentProfile, workflowState);

      const latestAttempt = attemptsRes?.data?.[0] || wfRes?.attempt || null;
      if (latestAttempt?.status === "completed") {
        lastAttempt = latestAttempt;
      }

      if (hasWorkflowProgress(workflowState, latestAttempt)) {
        markWelcomeCompleted(session.user.id);
      }

      if (savedView?.view === "certificate" && lastAttempt) {
        renderCertificateView(lastAttempt);
      } else if (savedView?.view === "quiz" && (savedView.stream || latestAttempt?.selected_stream)) {
        renderQuizView(latestAttempt?.selected_stream || savedView.stream);
      } else if (latestAttempt?.status === "in_progress") {
        renderQuizView(latestAttempt.selected_stream);
      } else if (savedView?.view === "welcome" || !savedView) {
        const labelEl = document.getElementById("welcome-proceed-label");
        const twoDone = Boolean(
          workflowState?.steps?.instagramCompleted && workflowState?.steps?.quizCompleted
        );
        if (labelEl) {
          labelEl.textContent = twoDone ? "View Achievement Status" : "Proceed to Unlock Certificate";
        } else if (!renderedWelcomeEarly) {
          renderWelcomePage();
        }
      } else {
        const nextStepsJson = workflowState?.steps ? JSON.stringify(workflowState.steps) : null;
        if (!renderedFromCache || renderedWelcomeEarly || prevStepsJson !== nextStepsJson || prevName !== currentProfile?.full_name) {
          renderHome();
        }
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
        clearCachedState(currentSession?.user?.id);
        currentSession = null;
        currentProfile = null;
        lastAttempt = null;
        workflowState = null;
        lastWaStatus = null;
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
