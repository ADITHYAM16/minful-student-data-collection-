window.AuthModule = (function () {
  function esc(val) {
    return String(val ?? "").replace(/[&<>"']/g, (c) => `&#${c.charCodeAt(0)};`);
  }

  function evaluateStrength(pw) {
    let score = 0;
    if (pw.length >= 8) score += 1;
    if (/[A-Z]/.test(pw) && /[a-z]/.test(pw)) score += 1;
    if (/\d/.test(pw)) score += 1;
    if (/[^A-Za-z0-9]/.test(pw)) score += 1;

    if (!pw) return { pct: 0, color: "#E5E2EE", label: "" };
    if (score <= 1) return { pct: 25, color: "#D92D20", label: "Weak — use 8+ characters with numbers & letters" };
    if (score === 2) return { pct: 55, color: "#F79009", label: "Fair — add uppercase or symbols" };
    if (score === 3) return { pct: 80, color: "#7355E8", label: "Good password" };
    return { pct: 100, color: "#359B72", label: "Strong password" };
  }

  function attachPasswordToggle(btn, input) {
    if (!btn || !input) return;
    btn.addEventListener("click", () => {
      const showing = input.type === "text";
      input.type = showing ? "password" : "text";
      btn.setAttribute("aria-label", showing ? "Show password" : "Hide password");
      btn.innerHTML = `<i data-lucide="${showing ? "eye" : "eye-off"}"></i>`;
      window.lucide?.createIcons();
    });
  }

  function renderAuthScreen(root, initialMode = "login", onAuthenticated) {
    const cfg = window.CONFIG;
    let mode = initialMode;

    function draw() {
      const isLogin = mode === "login";
      root.innerHTML = `
        <div class="auth-shell">
          <div class="auth-bg-shape one" aria-hidden="true"></div>
          <div class="auth-bg-shape two" aria-hidden="true"></div>

          <div class="auth-split">
            <div class="auth-brand-panel">
              <div class="auth-dots top-right" aria-hidden="true"></div>
              <div class="auth-dots bottom-left" aria-hidden="true"></div>
              <img class="auth-logo" src="${esc(cfg.logo)}" alt="${esc(cfg.org)} logo">
              <div class="auth-company-name">${esc(cfg.org)} Student Portal</div>
              <h1 class="auth-tagline-1">Learn Today. Lead Tomorrow.</h1>
              <p class="auth-tagline-2">Your journey towards a brighter future starts here.</p>
              <p class="auth-desktop-intro">
                Join our interactive campus training programme, test your knowledge across Engineering and Medical sciences, and earn your personalised certificate of participation.
              </p>
            </div>

            <div class="auth-card-wrap anim-fade-up">
              <div class="glass-card">
                ${isLogin ? renderLoginForm() : renderSignupForm()}
              </div>
            </div>
          </div>
        </div>
      `;

      window.lucide?.createIcons();
      bindEvents();
    }

    function renderLoginForm() {
      return `
        <h2>Welcome Back</h2>
        <p class="auth-sub">Sign in to continue your learning journey.</p>
        <div id="auth-alert" class="alert-msg" role="alert"></div>

        <form id="login-form" novalidate>
          <div class="field-group">
            <label class="field-label" for="login-email">Email Address</label>
            <input id="login-email" name="email" type="email" autocomplete="email" placeholder="you@college.edu" required>
          </div>

          <div class="field-group">
            <label class="field-label" for="login-password">Password</label>
            <div class="input-wrap">
              <input id="login-password" class="input-with-icon" name="password" type="password" autocomplete="current-password" placeholder="Enter your password" required>
              <button type="button" class="icon-toggle" id="toggle-login-pw" aria-label="Show password">
                <i data-lucide="eye"></i>
              </button>
            </div>
          </div>

          <div class="auth-row-between">
            <button type="button" class="text-link-btn" id="forgot-pw-btn">Forgot password?</button>
          </div>

          <button type="submit" class="btn-full" id="login-submit">Sign In</button>
        </form>

        <div class="auth-switch">
          New to ${esc(cfg.org)}?
          <button type="button" class="text-link-btn" id="switch-to-signup">Create Account</button>
        </div>
      `;
    }

    function renderSignupForm() {
      return `
        <h2>Create Your Account</h2>
        <p class="auth-sub">Take the first step towards your learning journey.</p>
        <div id="auth-alert" class="alert-msg" role="alert"></div>

        <form id="signup-form" novalidate>
          <div class="field-group">
            <label class="field-label" for="su-name">Full Name</label>
            <input id="su-name" name="fullName" type="text" autocomplete="name" maxlength="100" placeholder="Enter your full name" required>
          </div>

          <div class="field-group">
            <label class="field-label" for="su-email">Email Address</label>
            <input id="su-email" name="email" type="email" autocomplete="email" placeholder="you@college.edu" required>
          </div>

          <div class="field-group">
            <label class="field-label" for="su-phone">Phone Number</label>
            <div class="phone-prefix-wrap">
              <span class="phone-prefix-badge">+91</span>
              <input id="su-phone" name="phone" type="tel" inputmode="numeric" autocomplete="tel-national" maxlength="10" placeholder="10-digit mobile number" required>
            </div>
          </div>

          <div class="field-group">
            <label class="field-label" for="su-pw">Set Password</label>
            <div class="input-wrap">
              <input id="su-pw" class="input-with-icon" name="password" type="password" autocomplete="new-password" placeholder="Minimum 8 characters" required>
              <button type="button" class="icon-toggle" id="toggle-su-pw" aria-label="Show password">
                <i data-lucide="eye"></i>
              </button>
            </div>
            <div class="strength-bar"><div class="strength-fill" id="pw-strength-fill"></div></div>
            <small class="strength-label" id="pw-strength-label"></small>
          </div>

          <div class="field-group">
            <label class="field-label" for="su-pw2">Re-enter Password</label>
            <div class="input-wrap">
              <input id="su-pw2" class="input-with-icon" name="confirmPassword" type="password" autocomplete="new-password" placeholder="Confirm your password" required>
              <button type="button" class="icon-toggle" id="toggle-su-pw2" aria-label="Show password">
                <i data-lucide="eye"></i>
              </button>
            </div>
          </div>

          <div class="privacy-note">
            Your information is used solely for account management, training participation records, and personalised certificate issuance.
          </div>

          <button type="submit" class="btn-full" id="signup-submit">Create Account</button>
        </form>

        <div class="auth-switch">
          Already have an account?
          <button type="button" class="text-link-btn" id="switch-to-login">Sign In</button>
        </div>
      `;
    }

    function showAlert(msg, type = "error") {
      const box = root.querySelector("#auth-alert");
      if (!box) return;
      box.textContent = msg;
      box.className = `alert-msg show ${type}`;
    }

    function bindEvents() {
      if (mode === "login") {
        attachPasswordToggle(root.querySelector("#toggle-login-pw"), root.querySelector("#login-password"));

        root.querySelector("#switch-to-signup")?.addEventListener("click", () => {
          mode = "signup";
          draw();
        });

        root.querySelector("#forgot-pw-btn")?.addEventListener("click", async () => {
          const email = root.querySelector("#login-email")?.value.trim();
          if (!email || !/^\S+@\S+\.\S+$/.test(email)) {
            showAlert("Enter your registered email address first, then tap Forgot password.");
            return;
          }
          try {
            const { error } = await window.sb.auth.resetPasswordForEmail(email, {
              redirectTo: window.location.origin + window.location.pathname
            });
            if (error) throw error;
            showAlert("Password reset link sent to your email address. Please check your inbox.", "success");
          } catch (err) {
            showAlert(err.message || "Could not send password reset email.");
          }
        });

        root.querySelector("#login-form")?.addEventListener("submit", async (e) => {
          e.preventDefault();
          const email = root.querySelector("#login-email").value.trim();
          const password = root.querySelector("#login-password").value;

          if (!/^\S+@\S+\.\S+$/.test(email)) {
            showAlert("Please enter a valid email address.");
            return;
          }
          if (!password) {
            showAlert("Please enter your password.");
            return;
          }

          const btn = root.querySelector("#login-submit");
          btn.disabled = true;
          btn.textContent = "Signing in…";

          try {
            const { data, error } = await window.sb.auth.signInWithPassword({ email, password });
            if (error) throw error;
            if (!data.session) {
              showAlert("Please verify your email address before signing in.", "info");
              btn.disabled = false;
              btn.textContent = "Sign In";
              return;
            }
            onAuthenticated(data.session);
          } catch (err) {
            const msg = /invalid login credentials/i.test(err.message)
              ? "Incorrect email or password. Please check your details and try again."
              : (err.message || "Unable to sign in right now. Please try again.");
            showAlert(msg);
            btn.disabled = false;
            btn.textContent = "Sign In";
          }
        });
      } else {
        const pwInput = root.querySelector("#su-pw");
        const pw2Input = root.querySelector("#su-pw2");
        attachPasswordToggle(root.querySelector("#toggle-su-pw"), pwInput);
        attachPasswordToggle(root.querySelector("#toggle-su-pw2"), pw2Input);

        pwInput?.addEventListener("input", () => {
          const st = evaluateStrength(pwInput.value);
          const fill = root.querySelector("#pw-strength-fill");
          const lbl = root.querySelector("#pw-strength-label");
          if (fill) {
            fill.style.width = `${st.pct}%`;
            fill.style.backgroundColor = st.color;
          }
          if (lbl) lbl.textContent = st.label;
        });

        root.querySelector("#switch-to-login")?.addEventListener("click", () => {
          mode = "login";
          draw();
        });

        root.querySelector("#signup-form")?.addEventListener("submit", async (e) => {
          e.preventDefault();
          const fullName = root.querySelector("#su-name").value.trim();
          const email = root.querySelector("#su-email").value.trim().toLowerCase();
          const phone = root.querySelector("#su-phone").value.replace(/\D/g, "");
          const password = pwInput.value;
          const confirmPassword = pw2Input.value;

          if (!fullName) {
            showAlert("Please enter your full name.");
            return;
          }
          if (!/^\S+@\S+\.\S+$/.test(email)) {
            showAlert("Please enter a valid email address.");
            return;
          }
          if (!/^[6-9]\d{9}$/.test(phone)) {
            showAlert("Please enter a valid 10-digit mobile number.");
            return;
          }
          if (password.length < 8) {
            showAlert("Password must be at least 8 characters long.");
            return;
          }
          if (password !== confirmPassword) {
            showAlert("Passwords do not match. Please re-enter carefully.");
            return;
          }

          const btn = root.querySelector("#signup-submit");
          btn.disabled = true;
          btn.textContent = "Creating Account…";

          try {
            const { data, error } = await window.sb.auth.signUp({
              email,
              password,
              options: {
                data: {
                  full_name: fullName,
                  phone_number: phone,
                  country_code: "+91"
                }
              }
            });

            if (error) throw error;

            if (data.session) {
              onAuthenticated(data.session);
              return;
            }

            // Email confirmation is enabled on Supabase
            showAlert(
              "Account created! Please check your email inbox and click the verification link to sign in.",
              "info"
            );
            btn.disabled = false;
            btn.textContent = "Create Account";
          } catch (err) {
            showAlert(err.message || "Could not create account. Please try again.");
            btn.disabled = false;
            btn.textContent = "Create Account";
          }
        });
      }
    }

    draw();
  }

  return { renderAuthScreen };
})();
