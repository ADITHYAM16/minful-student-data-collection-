window.QuizModule = (function () {
  const RING_CIRCUMFERENCE = 2 * Math.PI * 11; // r = 11

  function esc(val) {
    return String(val ?? "").replace(/[&<>"']/g, (c) => `&#${c.charCodeAt(0)};`);
  }

  function formatMMSS(sec) {
    const s = Math.max(0, Math.ceil(sec));
    const m = Math.floor(s / 60);
    const r = s % 60;
    return `${String(m).padStart(2, "0")}:${String(r).padStart(2, "0")}`;
  }

  function formatDuration(sec) {
    const s = Math.max(1, Math.round(sec || 0));
    const m = Math.floor(s / 60);
    const r = s % 60;
    return m > 0 ? `${m}m ${r}s` : `${r}s`;
  }

  async function startQuiz({ root, profile, stream, onCompleted, onBack }) {
    let timerInterval = null;
    const stopTimer = () => {
      if (timerInterval) {
        clearInterval(timerInterval);
        timerInterval = null;
      }
    };

    root.innerHTML = `
      <div class="quiz-page">
        <div class="quiz-shell anim-fade-up">
          <div class="quiz-card" style="text-align:center;padding:40px 20px">
            <p>Preparing your knowledge challenge…</p>
          </div>
        </div>
      </div>
    `;

    let data;
    try {
      data = await window.apiFetch("/api/quiz/start", {
        method: "POST",
        body: JSON.stringify({
          stream,
          sessionId: window.CONFIG.sessionId || "default",
          fullName: profile.full_name,
          academicYear: profile.academic_year,
          department: profile.department
        })
      });
    } catch (err) {
      const msg = err.message === "Failed to fetch"
        ? "Unable to connect. Please check your internet connection and try again."
        : (err.message || "The knowledge challenge is temporarily unavailable. Please try again shortly.");
      root.innerHTML = `
        <div class="quiz-page">
          <div class="quiz-shell anim-fade-up">
            <div class="quiz-card">
              <div class="alert-msg show error">${esc(msg)}</div>
              <div style="display:grid;gap:10px">
                <button type="button" class="btn-full" id="quiz-retry-load">Retry</button>
                <button type="button" class="btn-outline btn-full" id="quiz-back-home">Return to Home</button>
              </div>
            </div>
          </div>
        </div>
      `;
      root.querySelector("#quiz-retry-load").onclick = () => startQuiz({ root, profile, stream, onCompleted, onBack });
      root.querySelector("#quiz-back-home").onclick = onBack;
      return;
    }

    const { attempt, questions, savedResponses, serverNow, stats } = data;
    if (attempt.status === "completed") {
      renderResult({ root, profile, attempt, stats, onContinue: onCompleted });
      return;
    }

    const totalDuration = attempt.duration_seconds || 180;
    const serverOffsetMs = serverNow ? Date.parse(serverNow) - Date.now() : 0;
    const expiresAtMs = attempt.expires_at
      ? Date.parse(attempt.expires_at)
      : Date.now() + serverOffsetMs + totalDuration * 1000;

    function getRemainingSeconds() {
      const approxServerNow = Date.now() + serverOffsetMs;
      return Math.max(0, (expiresAtMs - approxServerNow) / 1000);
    }

    const answers = { ...savedResponses };
    let currentIndex = 0;
    const firstUnanswered = questions.findIndex((q) => answers[q.id] === undefined);
    if (firstUnanswered >= 0) currentIndex = firstUnanswered;

    let isSubmitting = false;
    let isLocked = false;

    async function persistAnswer(questionId, originalIndex) {
      answers[questionId] = originalIndex;
      try {
        await Promise.all([
          window.sb
            .from("quiz_attempt_questions")
            .update({
              selected_option: originalIndex,
              answered_at: new Date().toISOString()
            })
            .eq("attempt_id", attempt.id)
            .eq("question_id", questionId),
          window.sb
            .from("quiz_responses")
            .upsert(
              {
                attempt_id: attempt.id,
                question_id: questionId,
                selected_answer: originalIndex,
                answered_at: new Date().toISOString()
              },
              { onConflict: "attempt_id,question_id" }
            )
        ]);
      } catch {
        // Non-blocking; final submit sends saved answers
      }
    }

    function updateTimerUI() {
      const timerEl = root.querySelector("#quiz-timer");
      const textEl = root.querySelector("#quiz-timer-text");
      const ringEl = root.querySelector("#quiz-timer-ring");
      if (!timerEl || !textEl || !ringEl) return 0;

      const rem = getRemainingSeconds();
      textEl.textContent = formatMMSS(rem);

      const ratio = Math.max(0, Math.min(1, rem / totalDuration));
      ringEl.style.strokeDasharray = String(RING_CIRCUMFERENCE);
      ringEl.style.strokeDashoffset = String(RING_CIRCUMFERENCE * (1 - ratio));

      timerEl.classList.remove("amber", "red", "pulse");
      if (rem <= 30) {
        timerEl.classList.add("red");
        if (rem <= 10 && rem > 0) timerEl.classList.add("pulse");
      } else if (rem <= 60) {
        timerEl.classList.add("amber");
      }

      return rem;
    }

    async function submitAttempt(reason = "manual") {
      if (isSubmitting) return;
      isSubmitting = true;
      isLocked = true;
      stopTimer();

      root.querySelectorAll(".quiz-option, #quiz-prev, #quiz-next").forEach((el) => {
        el.disabled = true;
      });

      const errBox = root.querySelector("#quiz-err");
      if (reason === "timeout" && errBox) {
        errBox.textContent = "Time's up! Preparing your results…";
        errBox.className = "alert-msg show info";
      } else {
        const nextBtn = root.querySelector("#quiz-next");
        if (nextBtn) nextBtn.textContent = "Submitting…";
      }

      try {
        const result = await window.apiFetch("/api/quiz/complete", {
          method: "POST",
          body: JSON.stringify({
            attemptId: attempt.id,
            answers,
            submissionReason: reason
          })
        });
        renderResult({
          root,
          profile,
          attempt: result.attempt,
          stats: result.stats,
          onContinue: onCompleted
        });
      } catch (err) {
        isSubmitting = false;
        const msg = err.message === "Failed to fetch"
          ? "Unable to connect. Your quiz is locked and answers are saved. Tap Retry to finalise."
          : (err.message || "Could not submit quiz. Please retry.");
        if (errBox) {
          errBox.innerHTML = `${esc(msg)} <button type="button" class="text-link-btn" id="quiz-retry-submit" style="min-height:auto;padding:0 6px">Retry</button>`;
          errBox.className = "alert-msg show error";
          root.querySelector("#quiz-retry-submit")?.addEventListener("click", () => submitAttempt(reason));
        }
        if (reason === "manual" && getRemainingSeconds() > 0) {
          isLocked = false;
          root.querySelectorAll(".quiz-option, #quiz-prev, #quiz-next").forEach((el) => {
            el.disabled = false;
          });
          const nextBtn = root.querySelector("#quiz-next");
          if (nextBtn) nextBtn.textContent = currentIndex === questions.length - 1 ? "Submit Quiz" : "Next Question";
        }
      }
    }

    function renderQuestion() {
      const q = questions[currentIndex];
      const total = questions.length;
      const selectedOrig = answers[q.id];
      const isLast = currentIndex === total - 1;
      const tones = ["tone-a", "tone-b", "tone-c", "tone-d"];

      root.innerHTML = `
        <div class="quiz-page">
          <div class="quiz-shell anim-fade-up">
            <div class="quiz-header-bar">
              <h1 class="quiz-challenge-title">Knowledge Challenge</h1>
              <div class="quiz-timer" id="quiz-timer" aria-live="polite" aria-label="Remaining time">
                <span class="timer-ring">
                  <svg class="ring-svg" viewBox="0 0 28 28" aria-hidden="true">
                    <circle class="ring-track" cx="14" cy="14" r="11"></circle>
                    <circle class="ring-progress" id="quiz-timer-ring" cx="14" cy="14" r="11"></circle>
                  </svg>
                  <i data-lucide="clock"></i>
                </span>
                <span id="quiz-timer-text">03:00</span>
              </div>
            </div>

            <div class="quiz-card">
              <div class="quiz-counter-row">
                <span class="quiz-step-text">Question ${currentIndex + 1} of ${total}</span>
              </div>

              <div class="quiz-segments" role="progressbar" aria-valuenow="${currentIndex + 1}" aria-valuemin="1" aria-valuemax="${total}">
                ${questions
                  .map((item, idx) => {
                    const cls = idx === currentIndex ? "current" : answers[item.id] !== undefined ? "done" : "";
                    return `<div class="quiz-seg ${cls}"></div>`;
                  })
                  .join("")}
              </div>

              <h2 class="quiz-question-title">${esc(q.question_text)}</h2>

              <div class="quiz-options">
                ${q.options
                  .map((opt, idx) => {
                    const isSel = selectedOrig === opt.originalIndex;
                    const letter = "ABCD"[idx];
                    return `
                      <button type="button" class="quiz-option ${isSel ? "selected" : ""}" data-orig="${opt.originalIndex}" aria-pressed="${isSel ? "true" : "false"}">
                        <span class="option-letter ${tones[idx]}">${letter}</span>
                        <span class="option-text">${esc(opt.text)}</span>
                        <span class="option-check"><i data-lucide="check-circle-2"></i></span>
                      </button>
                    `;
                  })
                  .join("")}
              </div>

              <div id="quiz-err" class="alert-msg" role="alert"></div>

              <div class="quiz-nav">
                <button type="button" class="btn-outline" id="quiz-prev">Back</button>
                <button type="button" id="quiz-next">${isLast ? "Submit Quiz" : "Next Question"}</button>
              </div>
            </div>
          </div>
        </div>
      `;

      window.lucide?.createIcons();
      const remNow = updateTimerUI();
      if (remNow <= 0) {
        submitAttempt("timeout");
        return;
      }

      root.querySelectorAll(".quiz-option").forEach((btn) => {
        btn.addEventListener("click", () => {
          if (isLocked) return;
          const origIdx = Number(btn.dataset.orig);
          persistAnswer(q.id, origIdx);
          root.querySelectorAll(".quiz-option").forEach((b) => {
            const match = Number(b.dataset.orig) === origIdx;
            b.classList.toggle("selected", match);
            b.setAttribute("aria-pressed", match ? "true" : "false");
          });
          const segs = root.querySelectorAll(".quiz-seg");
          if (segs[currentIndex]) segs[currentIndex].classList.add("done");
          const errBox = root.querySelector("#quiz-err");
          if (errBox) errBox.className = "alert-msg";
        });
      });

      root.querySelector("#quiz-prev").onclick = () => {
        if (isLocked) return;
        if (currentIndex === 0) {
          stopTimer();
          onBack();
        } else {
          currentIndex -= 1;
          renderQuestion();
        }
      };

      root.querySelector("#quiz-next").onclick = async () => {
        if (isLocked) return;
        const errBox = root.querySelector("#quiz-err");
        if (answers[q.id] === undefined) {
          errBox.textContent = "Please select an answer to continue.";
          errBox.className = "alert-msg show error";
          return;
        }

        if (!isLast) {
          currentIndex += 1;
          renderQuestion();
          return;
        }

        const missing = questions.findIndex((item) => answers[item.id] === undefined);
        if (missing >= 0) {
          currentIndex = missing;
          renderQuestion();
          return;
        }

        submitAttempt("manual");
      };
    }

    renderQuestion();

    // Start single server-synced countdown interval
    timerInterval = setInterval(() => {
      const rem = updateTimerUI();
      if (rem <= 0) {
        submitAttempt("timeout");
      }
    }, 250);
  }

  function renderResult({ root, profile, attempt, stats, onContinue }) {
    const total = stats?.totalQuestions ?? attempt.total_questions ?? 5;
    const correct = stats?.correctCount ?? attempt.score ?? 0;
    const answered = stats?.answeredCount ?? total;
    const incorrect = stats?.incorrectCount ?? Math.max(0, answered - correct);
    const unanswered = stats?.unansweredCount ?? Math.max(0, total - answered);
    const pct = stats?.percentage ?? Math.round((correct / total) * 100);
    const timeTaken = stats?.timeTakenSeconds ?? 0;
    const isTimeout = attempt.submission_reason === "timeout";

    const scoreCircumference = 2 * Math.PI * 52;
    const offset = scoreCircumference * (1 - Math.max(0, Math.min(1, correct / total)));

    root.innerHTML = `
      <div class="quiz-page">
        <div class="quiz-shell anim-fade-up">
          <div class="result-card">
            <div class="score-ring-wrap">
              <svg viewBox="0 0 124 124" aria-hidden="true">
                <circle class="score-ring-bg" cx="62" cy="62" r="52"></circle>
                <circle class="score-ring-fg" id="score-ring-fg" cx="62" cy="62" r="52"
                  stroke-dasharray="${scoreCircumference}"
                  stroke-dashoffset="${scoreCircumference}"></circle>
              </svg>
              <div class="score-ring-center">
                <strong>${correct}/${total}</strong>
                <small>${pct}%</small>
              </div>
            </div>

            <h2>Challenge Completed!</h2>
            <p style="margin-top:8px">
              Great effort, <strong>${esc(profile.full_name || "Student")}</strong>! Thank you for participating in the MindFulAI Knowledge Challenge.
            </p>

            ${
              isTimeout
                ? `<div class="result-timeout-banner">Your time has ended. Your saved answers have been successfully evaluated.</div>`
                : ""
            }

            <div class="result-metrics">
              <div class="result-metric">
                <small>Score</small>
                <strong>${correct} / ${total} (${pct}%)</strong>
              </div>
              <div class="result-metric">
                <small>Questions Answered</small>
                <strong>${answered} / ${total}</strong>
              </div>
              <div class="result-metric mint">
                <small>Correct Answers</small>
                <strong>${correct}</strong>
              </div>
              <div class="result-metric">
                <small>Incorrect Answers</small>
                <strong>${incorrect}</strong>
              </div>
              <div class="result-metric">
                <small>Unanswered</small>
                <strong>${unanswered}</strong>
              </div>
              <div class="result-metric">
                <small>Time Taken</small>
                <strong>${formatDuration(timeTaken)}</strong>
              </div>
            </div>

            <button type="button" class="btn-full" id="get-my-cert-btn">
              <i data-lucide="award"></i> Get My Certificate
            </button>
          </div>
        </div>
      </div>
    `;

    window.lucide?.createIcons();
    requestAnimationFrame(() => {
      const fg = root.querySelector("#score-ring-fg");
      if (fg) fg.style.strokeDashoffset = String(offset);
    });

    root.querySelector("#get-my-cert-btn").onclick = () => onContinue(attempt);
  }

  return { startQuiz };
})();
