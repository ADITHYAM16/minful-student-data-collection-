window.JourneyModule = (function () {
  function esc(val) {
    return String(val ?? "").replace(/[&<>"']/g, (c) => `&#${c.charCodeAt(0)};`);
  }

  function pendingIgKey(userId) {
    return `mindfulai_ig_pending_${userId}`;
  }

  function svgInstagram() {
    return `
      <svg class="anim-phone-tilt" width="54" height="54" viewBox="0 0 54 54" fill="none" aria-hidden="true">
        <defs>
          <linearGradient id="igPhoneGrad" x1="15" y1="8" x2="39" y2="46" gradientUnits="userSpaceOnUse">
            <stop offset="0%" stop-color="#FFFFFF"/>
            <stop offset="100%" stop-color="#FCEEF6"/>
          </linearGradient>
        </defs>
        <ellipse cx="27" cy="48" rx="14" ry="3.2" fill="#C45A98" opacity="0.18"/>
        <rect x="16" y="8" width="22" height="37" rx="5.5" fill="url(#igPhoneGrad)" stroke="#C45A98" stroke-width="2.2"/>
        <rect x="18.5" y="12.5" width="17" height="26.5" rx="3" fill="#FFF7FB" stroke="#F0C7DF" stroke-width="1"/>
        <rect x="23.5" y="10" width="7" height="1.5" rx="0.75" fill="#C45A98" opacity="0.55"/>
        <rect x="21.5" y="19.5" width="11" height="11" rx="3.2" stroke="#C45A98" stroke-width="2"/>
        <circle cx="27" cy="25" r="2.6" stroke="#C45A98" stroke-width="1.8"/>
        <circle cx="30.2" cy="21.8" r="0.85" fill="#C45A98"/>
        <circle cx="42" cy="14" r="4.2" fill="#C45A98"/>
        <circle cx="42" cy="14" r="1.5" fill="#FFFFFF"/>
        <circle cx="10.5" cy="20" r="2.4" fill="#C45A98" opacity="0.5"/>
      </svg>
    `;
  }

  function svgQuizEmblem() {
    return `
      <div class="quiz-emblem-mini" aria-hidden="true">
        <span>QUIZ</span>
        <span>GAME</span>
      </div>
    `;
  }

  function svgCertificate() {
    return `
      <svg class="anim-cert-tilt" width="56" height="56" viewBox="0 0 56 56" fill="none" aria-hidden="true">
        <defs>
          <linearGradient id="certCardGrad" x1="12" y1="12" x2="44" y2="38" gradientUnits="userSpaceOnUse">
            <stop offset="0%" stop-color="#FFFFFF"/>
            <stop offset="100%" stop-color="#FFF7E2"/>
          </linearGradient>
          <linearGradient id="goldMedalGrad" x1="32" y1="22" x2="44" y2="36" gradientUnits="userSpaceOnUse">
            <stop offset="0%" stop-color="#F6DC97"/>
            <stop offset="100%" stop-color="#C69A42"/>
          </linearGradient>
        </defs>
        <ellipse cx="28" cy="46.5" rx="15" ry="3.2" fill="#C69A42" opacity="0.18"/>
        <rect x="11" y="13" width="32" height="24" rx="4" fill="url(#certCardGrad)" stroke="#C69A42" stroke-width="2"/>
        <rect x="14.5" y="16.5" width="25" height="17" rx="2" stroke="#D6B36A" stroke-width="1" stroke-dasharray="2 2"/>
        <path d="M17.5 21.5h12M17.5 25.5h9M17.5 29.5h7" stroke="#C69A42" stroke-width="1.8" stroke-linecap="round" opacity="0.75"/>
        <path d="M35 32l-2.5 9.5 4.5-2.3 4.5 2.3L39 32" fill="#D6B36A" stroke="#A67E2E" stroke-width="1.2" stroke-linejoin="round"/>
        <circle cx="37" cy="27.5" r="6" fill="url(#goldMedalGrad)" stroke="#A67E2E" stroke-width="1.5"/>
        <path d="M37 24.4l.8 1.6 1.8.3-1.3 1.2.3 1.8-1.6-.8-1.6.8.3-1.8-1.3-1.2 1.8-.3.8-1.6Z" fill="#FFFFFF"/>
        <path d="M10 10l1 2 2 1-2 1-1 2-1-2-2-1 2-1 1-2Z" fill="#D6B36A"/>
      </svg>
    `;
  }

  function svgAchievementShield() {
    return `
      <span class="achievement-shield" aria-hidden="true">
        <svg width="28" height="30" viewBox="0 0 28 30" fill="none">
          <defs>
            <linearGradient id="shieldMetalGrad" x1="4" y1="2" x2="24" y2="28" gradientUnits="userSpaceOnUse">
              <stop offset="0%" stop-color="#B99EF2"/>
              <stop offset="50%" stop-color="#7956C9"/>
              <stop offset="100%" stop-color="#5838A8"/>
            </linearGradient>
          </defs>
          <path d="M14 2L4 6.2v7.6c0 6.4 4.3 12.1 10 14.2 5.7-2.1 10-7.8 10-14.2V6.2L14 2Z" fill="url(#shieldMetalGrad)" stroke="#FFFFFF" stroke-width="2"/>
          <path d="M9.5 14.8l3.2 3.2 5.8-6.2" stroke="#FFFFFF" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"/>
        </svg>
      </span>
    `;
  }

  function renderRoadSegment(id, direction, animate) {
    // Left-to-right or right-to-left winding curve
    const d =
      direction === "ltr"
        ? "M 88 4 C 88 46, 272 42, 272 88"
        : "M 272 4 C 272 46, 88 42, 88 88";
    return `
      <svg class="road-segment ${animate ? "is-drawing" : ""}" viewBox="0 0 360 92" preserveAspectRatio="none" aria-hidden="true">
        <defs>
          <linearGradient id="roadLavGrad" x1="0" y1="0" x2="0" y2="1">
            <stop offset="0%" stop-color="#9C7CE3"/>
            <stop offset="100%" stop-color="#7956C9"/>
          </linearGradient>
          <path id="${id}-path" d="${d}" />
        </defs>
        <path class="road-shadow" d="${d}" />
        <path class="road-base" d="${d}" />
        <path class="road-lavender" d="${d}" />
        <path class="road-dash" d="${d}" />
        <circle class="road-particle" r="4.5">
          <animateMotion dur="3.6s" repeatCount="indefinite" rotate="auto">
            <mpath href="#${id}-path"/>
          </animateMotion>
        </circle>
      </svg>
    `;
  }

  function renderGoldParticles(container) {
    if (!container || window.matchMedia("(prefers-reduced-motion: reduce)").matches) return;
    let html = "";
    for (let i = 0; i < 12; i++) {
      const left = 10 + ((i * 23) % 80);
      const delay = ((i % 4) * 0.25).toFixed(2);
      html += `<span class="gold-particle" style="left:${left}%;bottom:10px;animation-delay:${delay}s"></span>`;
    }
    container.innerHTML = html;
  }

  function openStreamModal({ onSelect }) {
    const modalRoot = document.getElementById("modal-root");
    modalRoot.innerHTML = `
      <div class="modal-backdrop open" id="stream-backdrop" role="dialog" aria-modal="true" aria-labelledby="stream-modal-title">
        <div class="modal-sheet">
          <div class="modal-head">
            <h3 id="stream-modal-title">Choose Your Stream</h3>
            <button type="button" class="modal-close" id="stream-close" aria-label="Close"><i data-lucide="x"></i></button>
          </div>
          <p style="font-size:0.9rem;margin-bottom:12px">Select your area of interest to start the 5-question Quiz Challenge.</p>
          <div class="stream-modal-grid">
            <button type="button" class="stream-pick-card" data-pick-stream="Engineering">
              <strong>Engineering</strong>
              <span>Explore IT, artificial intelligence, programming and emerging technologies.</span>
            </button>
            <button type="button" class="stream-pick-card medical" data-pick-stream="Medical">
              <strong>Medical</strong>
              <span>Explore human biology, healthcare and medical science.</span>
            </button>
          </div>
        </div>
      </div>
    `;
    window.lucide?.createIcons();

    const close = () => { modalRoot.innerHTML = ""; };
    modalRoot.querySelector("#stream-close").onclick = close;
    modalRoot.querySelector("#stream-backdrop").onclick = (e) => {
      if (e.target.id === "stream-backdrop") close();
    };
    modalRoot.querySelectorAll("[data-pick-stream]").forEach((btn) => {
      btn.addEventListener("click", () => {
        const stream = btn.dataset.pickStream;
        close();
        onSelect(stream);
      });
    });
  }

  function renderJourneyFooter() {
    return `
      <footer class="journey-footer">
        <p class="journey-footer-thanks">Thank you! For more details</p>
        <a class="journey-footer-btn" href="https://mindfulai.co.in/" target="_blank" rel="noopener noreferrer">
          <span>Visit mindfulai.co.in</span>
          <i data-lucide="external-link"></i>
        </a>
      </footer>
    `;
  }

  function renderJourneyHome({
    container,
    user,
    profile,
    progressState,
    justUnlocked = null,
    onStartQuiz,
    onOpenCertificate,
    onStateUpdated
  }) {
    const cfg = window.CONFIG;
    const sessionId = cfg.sessionId || "default";
    let state = progressState;
    let pendingReveal = justUnlocked; // "quiz" | "certificate" | null
    let igWaiting = Boolean(sessionStorage.getItem(pendingIgKey(user.id))) ||
      (state?.steps?.instagramInitiated && !state?.steps?.instagramCompleted);
    let igInitPromise = null;
    let isCompletingIg = false;
    let cleanupListeners = null;

    const firstName = String(profile?.full_name || "Explorer").trim().split(/\s+/)[0];

    function draw() {
      if (cleanupListeners) {
        cleanupListeners();
        cleanupListeners = null;
      }

      const s1Done = Boolean(state?.steps?.instagramCompleted);
      const s2Done = Boolean(state?.steps?.quizCompleted);
      const s3Done = Boolean(state?.steps?.certificateDelivered);

      // Initial state: ONLY Milestone 1 (Instagram) is visible — zero roads, zero locked nodes
      if (!s1Done) {
        container.innerHTML = `
          <div class="journey-home anim-fade-up">
            <div class="journey-welcome">
              <span class="journey-eyebrow">EXPLORE • LEARN • ACHIEVE</span>
              <h1>Hi, ${esc(firstName)}</h1>
              <p class="journey-subtitle">Complete the adventure to unlock certificate</p>
            </div>

            <div class="prog-map-stage">
              <div class="prog-single-wrap">
                <button type="button" class="milestone-platform theme-pink is-active" id="node-m1"
                  aria-label="View Instagram to begin your adventure">
                  ${svgInstagram()}
                </button>
                <h2>View Instagram</h2>
                <p>Tap to begin your adventure.</p>
                <button type="button" class="btn-full" id="cta-m1" style="max-width:260px">
                  Explore Instagram
                </button>
              </div>
            </div>

            ${renderJourneyFooter()}
          </div>
        `;

        window.lucide?.createIcons();
        bindInitialEvents();
        return;
      }

      const revealQuiz = pendingReveal === "quiz";
      const revealCert = pendingReveal === "certificate";
      pendingReveal = null;

      container.innerHTML = `
        <div class="journey-home anim-fade-up">
          <div class="journey-welcome">
            <span class="journey-eyebrow">EXPLORE • LEARN • ACHIEVE</span>
            <h1>Hi, ${esc(firstName)}</h1>
            <p class="journey-subtitle">Complete the adventure to unlock certificate</p>
          </div>

          <div class="prog-map-stage">
            <!-- Milestone 1 (Left) -->
            <div class="prog-node-row left" id="prog-row-1">
              <div class="prog-plat-col">
                <button type="button" class="milestone-platform theme-pink ${revealQuiz ? "is-compressing" : ""}" id="node-m1"
                  aria-label="View Instagram. Milestone Achieved">
                  ${svgInstagram()}
                  ${svgAchievementShield()}
                </button>
              </div>
              <div class="prog-text-col">
                <span class="milestone-tag achieved">Milestone Achieved</span>
                <h3>View Instagram</h3>
                <p>Connected with MindFulAI</p>
              </div>
            </div>

            <!-- Road 1 (Only exists after Step 1 completed) -->
            ${renderRoadSegment("road-1", "ltr", revealQuiz)}

            <!-- Milestone 2 (Right) -->
            <div class="prog-node-row right" id="prog-row-2">
              <div class="prog-text-col">
                <span class="milestone-tag ${s2Done ? "achieved" : "quiz"}">${s2Done ? "Milestone Achieved" : "Unlocked"}</span>
                <h3>Quiz Challenge</h3>
                <p>5 questions • 3 minutes</p>
                ${
                  s2Done
                    ? ""
                    : `<button type="button" class="node-action-link" id="cta-m2">Participate in Quiz</button>`
                }
              </div>
              <div class="prog-plat-col">
                <button type="button" class="milestone-platform theme-quiz ${s2Done ? (revealCert ? "is-compressing" : "") : "is-active"} ${revealQuiz ? "is-revealing" : ""}" id="node-m2"
                  ${s2Done ? "disabled" : ""}
                  aria-label="Quiz Challenge. ${s2Done ? "Milestone Achieved" : "Participate in Quiz"}">
                  ${svgQuizEmblem()}
                  ${s2Done ? svgAchievementShield() : ""}
                </button>
              </div>
            </div>

            ${
              s2Done
                ? `
                  <!-- Road 2 (Only exists after Quiz completed) -->
                  ${renderRoadSegment("road-2", "rtl", revealCert)}

                  <!-- Milestone 3 (Left) -->
                  <div class="prog-node-row left" id="prog-row-3">
                    <div class="prog-plat-col">
                      <button type="button" class="milestone-platform theme-gold ${s3Done ? "" : "is-active"} ${revealCert ? "is-revealing" : ""}" id="node-m3"
                        aria-label="Certificate Unlocked. Get on WhatsApp">
                        ${svgCertificate()}
                        ${s3Done ? svgAchievementShield() : ""}
                      </button>
                    </div>
                    <div class="prog-text-col">
                      <span class="milestone-tag ${s3Done ? "achieved" : "gold"}">${s3Done ? "Milestone Achieved" : "Unlocked"}</span>
                      <h3>Certificate Unlocked</h3>
                      <p>Your achievement is ready.</p>
                      <button type="button" class="node-action-link gold" id="cta-m3">Get on WhatsApp</button>
                    </div>
                  </div>
                `
                : ""
            }
          </div>

          ${renderJourneyFooter()}
        </div>
      `;

      window.lucide?.createIcons();
      bindProgressiveEvents({ s2Done });

      if (revealQuiz) {
        setTimeout(() => {
          document.getElementById("prog-row-2")?.scrollIntoView({ behavior: "smooth", block: "center" });
        }, 1600);
      } else if (revealCert) {
        setTimeout(() => {
          document.getElementById("prog-row-3")?.scrollIntoView({ behavior: "smooth", block: "center" });
        }, 1500);
      }
    }

    async function completeInstagramVisit() {
      if (isCompletingIg || state?.steps?.instagramCompleted) return;
      isCompletingIg = true;
      try {
        if (igInitPromise) await igInitPromise.catch(() => {});
        const updated = await window.apiFetch("/api/workflow/progress", {
          method: "POST",
          body: JSON.stringify({ action: "instagram_complete", sessionId })
        });
        sessionStorage.removeItem(pendingIgKey(user.id));
        igWaiting = false;
        state = updated;
        pendingReveal = "quiz";
        onStateUpdated?.(updated);
        draw();
      } catch {
        // Retry automatically on next visibility/focus event
      } finally {
        isCompletingIg = false;
      }
    }

    function attachReturnListeners() {
      if (cleanupListeners || state?.steps?.instagramCompleted) return;
      const onReturn = () => {
        if (document.visibilityState === "visible" && sessionStorage.getItem(pendingIgKey(user.id))) {
          completeInstagramVisit();
        }
      };
      const onFocusOrPage = () => {
        if (sessionStorage.getItem(pendingIgKey(user.id))) {
          completeInstagramVisit();
        }
      };
      document.addEventListener("visibilitychange", onReturn);
      window.addEventListener("focus", onFocusOrPage);
      window.addEventListener("pageshow", onFocusOrPage);
      cleanupListeners = () => {
        document.removeEventListener("visibilitychange", onReturn);
        window.removeEventListener("focus", onFocusOrPage);
        window.removeEventListener("pageshow", onFocusOrPage);
      };
    }

    function triggerInstagram(btnEl) {
      const m1 = container.querySelector("#node-m1");
      if (m1) {
        const ripple = document.createElement("span");
        ripple.className = "touch-ripple";
        m1.appendChild(ripple);
        setTimeout(() => ripple.remove(), 600);
      }
      if (btnEl) {
        btnEl.disabled = true;
        btnEl.textContent = "Opening Instagram…";
      }
      sessionStorage.setItem(pendingIgKey(user.id), "1");
      igWaiting = true;
      window.open(cfg.instagramUrl, "_blank", "noopener,noreferrer");
      igInitPromise = window.apiFetch("/api/workflow/progress", {
        method: "POST",
        body: JSON.stringify({ action: "instagram_initiate", sessionId })
      }).then((updated) => {
        state = updated;
        onStateUpdated?.(updated);
      }).catch(() => {});
      attachReturnListeners();
    }

    function bindInitialEvents() {
      const m1 = container.querySelector("#node-m1");
      const cta = container.querySelector("#cta-m1");
      m1?.addEventListener("click", () => triggerInstagram(cta));
      cta?.addEventListener("click", () => triggerInstagram(cta));
      if (igWaiting) attachReturnListeners();
    }

    function bindProgressiveEvents({ s2Done }) {
      const m2 = container.querySelector("#node-m2");
      const cta2 = container.querySelector("#cta-m2");
      const m3 = container.querySelector("#node-m3");
      const cta3 = container.querySelector("#cta-m3");
      const openCert = container.querySelector("#cta-open-cert");

      const startQuizFlow = () => openStreamModal({ onSelect: (stream) => onStartQuiz(stream) });
      const openCertFlow = () => onOpenCertificate?.(state?.attempt);

      if (!s2Done) {
        m2?.addEventListener("click", startQuizFlow);
        cta2?.addEventListener("click", startQuizFlow);
      } else {
        m3?.addEventListener("click", openCertFlow);
        cta3?.addEventListener("click", openCertFlow);
        openCert?.addEventListener("click", openCertFlow);
      }
    }

    draw();
    return () => {
      if (cleanupListeners) cleanupListeners();
    };
  }

  return { renderJourneyHome };
})();
