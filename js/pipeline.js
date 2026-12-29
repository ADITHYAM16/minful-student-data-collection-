window.PipelineModule = (function () {
  function esc(val) {
    return String(val ?? "").replace(/[&<>"']/g, (c) => `&#${c.charCodeAt(0)};`);
  }

  function pendingIgKey(userId) {
    return `mindfulai_ig_pending_${userId}`;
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
          <p style="font-size:0.9rem;margin-bottom:12px">Select your area of interest to start the 5-question Knowledge Challenge.</p>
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

  function renderConfetti(container) {
    if (!container || window.matchMedia("(prefers-reduced-motion: reduce)").matches) return;
    const colors = ["#7355E8", "#29966C", "#F59E0B", "#3B82F6", "#EC4899"];
    let html = "";
    for (let i = 0; i < 18; i++) {
      const left = 5 + ((i * 19) % 90);
      const delay = ((i % 5) * 0.12).toFixed(2);
      const color = colors[i % colors.length];
      html += `<span class="confetti-dot" style="left:${left}%;top:0;background:${color};animation-delay:${delay}s"></span>`;
    }
    container.innerHTML = html;
  }

  function renderPipeline({
    container,
    user,
    profile,
    progressState,
    onStartQuiz,
    onOpenCertificate,
    onStateUpdated
  }) {
    const cfg = window.CONFIG;
    const sessionId = cfg.sessionId || "default";
    let state = progressState;
    let igWaiting = Boolean(sessionStorage.getItem(pendingIgKey(user.id))) ||
      (state?.steps?.instagramInitiated && !state?.steps?.instagramCompleted);
    let igInitPromise = null;
    let checklistRevealed = Boolean(
      igWaiting ||
      state?.steps?.instagramCompleted ||
      state?.steps?.quizCompleted ||
      state?.steps?.certificateDelivered
    );
    let isCompletingIg = false;
    let cleanupReturnListeners = null;

    function draw() {
      if (cleanupReturnListeners) {
        cleanupReturnListeners();
        cleanupReturnListeners = null;
      }

      const s1Done = Boolean(state?.steps?.instagramCompleted);
      const s2Done = Boolean(state?.steps?.quizCompleted);
      const s3Done = Boolean(state?.steps?.certificateDelivered);
      const completedCount = state?.completedCount ?? ((s1Done ? 1 : 0) + (s2Done ? 1 : 0) + (s3Done ? 1 : 0));
      const pct = state?.progressPct ?? (completedCount === 0 ? 0 : completedCount === 1 ? 33 : completedCount === 2 ? 67 : 100);

      const s1Status = s1Done ? "done" : "active";
      const s2Status = s2Done ? "done" : s1Done ? "active" : "locked";
      const s3Status = s3Done ? "done" : s2Done ? "active" : "locked";

      container.innerHTML = `
        <section class="pipeline-section" aria-label="Certificate Achievement Pipeline">
          <div class="pipeline-header">
            <button type="button" class="unlock-cue-btn" id="unlock-cue-btn" aria-expanded="${checklistRevealed ? "true" : "false"}" aria-controls="pipeline-body">
              <span>Unlock Your Certificate</span>
              <span class="scroll-arrow-circle"><i data-lucide="chevron-down"></i></span>
            </button>
            <p class="pipeline-lead">To get your certificate, follow the steps below.</p>
            <p class="pipeline-sub">Complete these three simple steps to receive your personalised MindFulAI certificate.</p>
            ${
              checklistRevealed
                ? ""
                : `
                  <div class="unlock-highlights" id="unlock-highlights">
                    <div class="unlock-chip">
                      <i data-lucide="instagram"></i>
                      <strong>Connect</strong>
                      <small>Campus updates</small>
                    </div>
                    <div class="unlock-chip blue">
                      <i data-lucide="clock"></i>
                      <strong>3 Minutes</strong>
                      <small>5 quick questions</small>
                    </div>
                    <div class="unlock-chip mint">
                      <i data-lucide="award"></i>
                      <strong>Certificate</strong>
                      <small>Sent on WhatsApp</small>
                    </div>
                  </div>
                `
            }
          </div>

          <div class="pipeline-body ${checklistRevealed ? "revealed" : ""}" id="pipeline-body">
            <div class="overall-progress-card">
            <div class="overall-progress-top">
              <strong>Your Progress</strong>
              <span class="overall-progress-count ${completedCount === 3 ? "all-done" : ""}">${completedCount} of 3 completed</span>
            </div>
            <div class="overall-bar-track" role="progressbar" aria-valuenow="${pct}" aria-valuemin="0" aria-valuemax="100">
              <div class="overall-bar-fill" style="width:${pct}%"></div>
            </div>
          </div>

          <div class="pipeline-list">
            <!-- STEP 1 -->
            <div class="pipeline-row" id="pipeline-step-1">
              <div class="step-rail">
                <span class="step-circle ${s1Status}">${s1Done ? `<i data-lucide="check"></i>` : "1"}</span>
                <span class="step-line ${s1Done ? "done" : ""}"></span>
              </div>
              <article class="step-card ${s1Status}">
                <div class="step-card-head">
                  <span class="step-icon-box"><i data-lucide="instagram"></i></span>
                  <span class="step-status-pill ${s1Status}">${s1Done ? "Completed" : "Step 1"}</span>
                </div>
                <h3>Connect with MindFulAI</h3>
                <p class="step-desc">Explore our official Instagram page and discover our latest innovations, training programmes and opportunities.</p>
                ${
                  s1Done
                    ? ""
                    : `<div class="step-actions"><button type="button" id="btn-step1-ig"><i data-lucide="instagram"></i> Proceed to Instagram</button></div>`
                }
              </article>
            </div>

            <!-- STEP 2 -->
            <div class="pipeline-row" id="pipeline-step-2">
              <div class="step-rail">
                <span class="step-circle ${s2Status}">${s2Done ? `<i data-lucide="check"></i>` : "2"}</span>
                <span class="step-line ${s2Done ? "done" : ""}"></span>
              </div>
              <article class="step-card ${s2Status}">
                <div class="step-card-head">
                  <span class="step-icon-box"><i data-lucide="brain"></i></span>
                  <span class="step-status-pill ${s2Status}">
                    ${s2Done ? "Completed" : s1Done ? "Unlocked" : `<i data-lucide="lock"></i> Locked`}
                  </span>
                </div>
                <h3>Complete the Knowledge Challenge</h3>
                <p class="step-desc">Challenge yourself with five interesting questions and complete the quiz within three minutes.</p>
                ${
                  s2Done
                    ? `<p style="font-size:0.86rem;color:#29966C;font-weight:600">Score recorded (${esc(state?.attempt?.selected_stream || "Completed")} · ${state?.attempt?.score ?? 0}/${state?.attempt?.total_questions ?? 5})</p>`
                    : s1Done
                    ? `<div class="step-actions"><button type="button" id="btn-step2-quiz"><i data-lucide="play"></i> Proceed to Quiz</button></div>`
                    : `<div class="step-lock-note"><i data-lucide="lock"></i> Complete Step 1 to unlock.</div>`
                }
              </article>
            </div>

            <!-- STEP 3 -->
            <div class="pipeline-row" id="pipeline-step-3">
              <div class="step-rail">
                <span class="step-circle ${s3Status}">${s3Done ? `<i data-lucide="check"></i>` : "3"}</span>
              </div>
              <article class="step-card ${s3Status}">
                <div class="step-card-head">
                  <span class="step-icon-box"><i data-lucide="award"></i></span>
                  <span class="step-status-pill ${s3Status}">
                    ${s3Done ? "Delivered" : s2Done ? "Unlocked" : `<i data-lucide="lock"></i> Locked`}
                  </span>
                </div>
                <h3>Claim Your Certificate</h3>
                <p class="step-desc">Receive your personalised MindFulAI Certificate of Participation directly on WhatsApp.</p>
                ${
                  !s2Done
                    ? `<div class="step-lock-note"><i data-lucide="lock"></i> Complete the Knowledge Challenge to unlock your certificate.</div>`
                    : s3Done
                    ? renderCelebrationHtml()
                    : `<div class="step-actions"><button type="button" id="btn-step3-claim"><i data-lucide="award"></i> Get My Certificate</button></div>`
                }
              </article>
            </div>
          </div>
          </div>
        </section>
      `;

      window.lucide?.createIcons();
      bindEvents();

      if (s3Done) {
        renderConfetti(container.querySelector("#confetti-burst"));
        bindCelebrationEvents();
      }
    }

    function renderCelebrationHtml() {
      return `
        <div class="celebration-card">
          <div class="confetti-burst" id="confetti-burst" aria-hidden="true"></div>
          <img src="${esc(cfg.logo)}" alt="${esc(cfg.org)}" style="height:40px;margin-bottom:10px"><br>
          <div class="check-circle anim-pulse-check"><i data-lucide="check"></i></div>
          <h3 style="font-size:1.25rem;margin-bottom:8px">Congratulations, ${esc(profile.full_name || "Student")}!</h3>
          <p style="font-size:0.9rem;margin-bottom:8px">
            You have successfully completed all three steps. Your personalised certificate has been delivered to your WhatsApp number.
          </p>
          <p style="font-size:0.84rem;color:#777284">
            Thank you for being part of the MindFulAI learning experience. Keep learning, keep innovating and keep moving forward.
          </p>
          <div class="celebration-summary">
            <div class="celebration-item"><i data-lucide="check-circle-2"></i> Instagram visit completed</div>
            <div class="celebration-item"><i data-lucide="check-circle-2"></i> Knowledge Challenge completed</div>
            <div class="celebration-item"><i data-lucide="check-circle-2"></i> Certificate delivered</div>
          </div>
          <button type="button" class="btn-outline btn-full" id="btn-dl-cert-again">
            <i data-lucide="download"></i> Download Certificate Again
          </button>
          <canvas id="celeb-canvas" width="3508" height="2480" style="display:none" aria-hidden="true"></canvas>
        </div>
      `;
    }

    function bindCelebrationEvents() {
      const btn = container.querySelector("#btn-dl-cert-again");
      if (!btn) return;
      btn.onclick = async () => {
        btn.disabled = true;
        btn.textContent = "Preparing download…";
        try {
          const res = await window.apiFetch("/api/certificate/issue", {
            method: "POST",
            body: JSON.stringify({ sessionId, attemptId: state?.attempt?.id })
          });
          const canvas = container.querySelector("#celeb-canvas");
          await window.CertificateModule.drawCertificate(canvas, { certificate: res.certificate, profile });
          const blob = await window.CertificateModule.canvasToBlob(canvas, "image/png", 0.95);
          if (blob) {
            const safeName = `${res.certificate.student_name}_${res.certificate.department}`.replace(/[^\p{L}\p{M}\p{N}]+/gu, "_");
            const url = URL.createObjectURL(blob);
            const a = document.createElement("a");
            a.href = url;
            a.download = `Certificate_${safeName}.png`;
            document.body.appendChild(a);
            a.click();
            a.remove();
            setTimeout(() => URL.revokeObjectURL(url), 1500);
          }
        } finally {
          btn.disabled = false;
          btn.innerHTML = `<i data-lucide="download"></i> Download Certificate Again`;
          window.lucide?.createIcons();
        }
      };
    }

    async function completeInstagramVisit() {
      if (isCompletingIg || state?.steps?.instagramCompleted) return;
      isCompletingIg = true;
      try {
        if (igInitPromise) {
          await igInitPromise.catch(() => {});
        }
        const updated = await window.apiFetch("/api/workflow/progress", {
          method: "POST",
          body: JSON.stringify({ action: "instagram_complete", sessionId })
        });
        sessionStorage.removeItem(pendingIgKey(user.id));
        igWaiting = false;
        state = updated;
        onStateUpdated?.(updated);
        draw();
        setTimeout(() => {
          document.getElementById("pipeline-step-2")?.scrollIntoView({ behavior: "smooth", block: "center" });
        }, 160);
      } catch {
        // Retry on next focus/visibility event if network was briefly unavailable
      } finally {
        isCompletingIg = false;
      }
    }

    function bindEvents() {
      const cueBtn = container.querySelector("#unlock-cue-btn");
      const bodyEl = container.querySelector("#pipeline-body");
      const igBtn = container.querySelector("#btn-step1-ig");
      const quizBtn = container.querySelector("#btn-step2-quiz");
      const claimBtn = container.querySelector("#btn-step3-claim");

      function revealChecklist(shouldScroll = false) {
        if (!checklistRevealed) {
          checklistRevealed = true;
          bodyEl?.classList.add("revealed");
          cueBtn?.setAttribute("aria-expanded", "true");
          const hl = container.querySelector("#unlock-highlights");
          if (hl) hl.style.display = "none";
        }
        if (shouldScroll) {
          bodyEl?.scrollIntoView({ behavior: "smooth", block: "start" });
        }
      }

      cueBtn?.addEventListener("click", () => revealChecklist(true));

      if (!checklistRevealed) {
        let touchY = 0;
        const onScroll = () => { if (window.scrollY > 24) revealChecklist(false); };
        const onWheel = (e) => { if (e.deltaY > 0) revealChecklist(false); };
        const onTouchStart = (e) => { touchY = e.touches[0]?.clientY || 0; };
        const onTouchMove = (e) => { if (touchY - (e.touches[0]?.clientY || 0) > 20) revealChecklist(false); };
        window.addEventListener("scroll", onScroll, { passive: true });
        container.addEventListener("wheel", onWheel, { passive: true });
        container.addEventListener("touchstart", onTouchStart, { passive: true });
        container.addEventListener("touchmove", onTouchMove, { passive: true });
      }

      igBtn?.addEventListener("click", () => {
        igBtn.disabled = true;
        igBtn.textContent = "Opening Instagram…";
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
      });

      function attachReturnListeners() {
        if (cleanupReturnListeners || state?.steps?.instagramCompleted) return;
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
        cleanupReturnListeners = () => {
          document.removeEventListener("visibilitychange", onReturn);
          window.removeEventListener("focus", onFocusOrPage);
          window.removeEventListener("pageshow", onFocusOrPage);
        };
      }

      if (igWaiting && !state?.steps?.instagramCompleted) {
        attachReturnListeners();
      }

      quizBtn?.addEventListener("click", () => {
        openStreamModal({
          onSelect: (stream) => onStartQuiz(stream)
        });
      });

      claimBtn?.addEventListener("click", () => {
        onOpenCertificate?.(state?.attempt);
      });
    }

    draw();
    return () => {
      if (cleanupReturnListeners) cleanupReturnListeners();
    };
  }

  return { renderPipeline };
})();
