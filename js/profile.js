window.ProfileModule = (function () {
  const YEARS = ["First Year", "Second Year", "Third Year", "Fourth Year", "Other"];

  const ENGINEERING_DEPTS = [
    "Computer Science and Engineering",
    "Information Technology",
    "Artificial Intelligence and Data Science",
    "Artificial Intelligence and Machine Learning",
    "Electronics and Communication Engineering",
    "Electrical and Electronics Engineering",
    "Mechanical Engineering",
    "Civil Engineering",
    "Cyber Security",
    "Biomedical Engineering"
  ];

  const MEDICAL_DEPTS = [
    "MBBS",
    "BDS",
    "Nursing",
    "Pharmacy",
    "Physiotherapy",
    "Medical Laboratory Technology",
    "Allied Health Sciences",
    "Radiology and Imaging Technology",
    "Biomedical Engineering"
  ];

  function esc(val) {
    return String(val ?? "").replace(/[&<>"']/g, (c) => `&#${c.charCodeAt(0)};`);
  }

  async function fetchProfile(user) {
    const maxAttempts = 2;
    let lastError = null;

    for (let attempt = 1; attempt <= maxAttempts; attempt++) {
      try {
        const uid = user?.id;
        if (!uid) {
          throw new Error("Your session is not active. Please sign in again.");
        }

        const { data, error } = await window.sb
          .from("profiles")
          .select("*")
          .eq("id", uid)
          .maybeSingle();

        if (!error && data) {
          return data;
        }

        // If profile is missing or direct query needs backend recovery, call /api/profile/me
        const recovered = await window.apiFetch("/api/profile/me", { method: "GET" });
        if (recovered?.profile) {
          return recovered.profile;
        }

        throw new Error(error?.message || "Unable to load student profile.");
      } catch (err) {
        lastError = err;
        const isNetwork = err?.message === "Failed to fetch" || /network/i.test(err?.message || "");
        if (isNetwork && attempt < maxAttempts) {
          await new Promise((r) => setTimeout(r, 600));
          continue;
        }
        break;
      }
    }

    if (lastError?.message === "Failed to fetch") {
      throw new Error("Unable to connect. Please check your internet connection and try again.");
    }
    throw lastError || new Error("Unable to load student profile.");
  }

  function getDepartmentList(stream) {
    const primary = stream === "Medical" ? MEDICAL_DEPTS : ENGINEERING_DEPTS;
    const secondary = stream === "Medical" ? ENGINEERING_DEPTS : MEDICAL_DEPTS;
    return Array.from(new Set([...primary, ...secondary]));
  }

  function openAcademicModal({ profile, stream, onSaved, onCancel }) {
    const modalRoot = document.getElementById("modal-root");
    const depts = getDepartmentList(stream);
    const currentDept = profile.department || "";

    modalRoot.innerHTML = `
      <div class="modal-backdrop open" id="acad-backdrop" role="dialog" aria-modal="true" aria-labelledby="acad-title">
        <div class="modal-sheet">
          <div class="modal-head">
            <h3 id="acad-title">Academic Details</h3>
            <button type="button" class="modal-close" id="acad-close" aria-label="Close">
              <i data-lucide="x"></i>
            </button>
          </div>

          <div class="notice-box">
            Please enter your department correctly. Your registered name and department will appear on your certificate.
          </div>

          <div class="name-preview-bar">
            <div>
              <small style="display:block;color:var(--text-sec)">Certificate Name Preview</small>
              <strong id="acad-name-preview">${esc(profile.full_name || "Student")}</strong>
            </div>
            <button type="button" class="text-link-btn" id="acad-edit-name-btn">Edit name</button>
          </div>

          <div class="field-group" id="acad-name-edit-wrap" style="display:none">
            <label class="field-label" for="acad-full-name">Full Name</label>
            <input id="acad-full-name" type="text" maxlength="100" value="${esc(profile.full_name || "")}">
          </div>

          <div id="acad-alert" class="alert-msg" role="alert"></div>

          <form id="acad-form" novalidate>
            <div class="field-group">
              <label class="field-label" for="acad-year">Year of Study</label>
              <select id="acad-year" required>
                <option value="">Select year of study</option>
                ${YEARS.map((y) => `<option value="${esc(y)}" ${profile.academic_year === y ? "selected" : ""}>${esc(y)}</option>`).join("")}
              </select>
            </div>

            <div class="field-group">
              <label class="field-label" for="acad-college">College Name</label>
              <input id="acad-college" type="text" maxlength="150" value="${esc(profile.college_name || "")}" placeholder="Enter your college name" required>
            </div>

            <div class="field-group">
              <label class="field-label" for="acad-dept">Department</label>
              <input id="acad-dept" type="text" list="acad-dept-list" maxlength="100" value="${esc(currentDept)}" placeholder="Enter your department name" required>
              <datalist id="acad-dept-list">
                ${depts.map((d) => `<option value="${esc(d)}">`).join("")}
              </datalist>
            </div>

            <button type="submit" class="btn-full" id="acad-save-btn">Save & Start ${esc(stream)} Challenge</button>
          </form>
        </div>
      </div>
    `;

    window.lucide?.createIcons();

    const close = () => {
      modalRoot.innerHTML = "";
      onCancel?.();
    };

    modalRoot.querySelector("#acad-close").onclick = close;
    modalRoot.querySelector("#acad-backdrop").onclick = (e) => {
      if (e.target.id === "acad-backdrop") close();
    };

    const nameWrap = modalRoot.querySelector("#acad-name-edit-wrap");
    const nameInput = modalRoot.querySelector("#acad-full-name");
    const namePreview = modalRoot.querySelector("#acad-name-preview");
    modalRoot.querySelector("#acad-edit-name-btn").onclick = () => {
      nameWrap.style.display = nameWrap.style.display === "none" ? "block" : "none";
      nameInput.focus();
    };
    nameInput.addEventListener("input", () => {
      namePreview.textContent = nameInput.value.trim() || "Student";
    });

    const collegeInput = modalRoot.querySelector("#acad-college");
    const deptInput = modalRoot.querySelector("#acad-dept");

    modalRoot.querySelector("#acad-form").addEventListener("submit", async (e) => {
      e.preventDefault();
      const alertBox = modalRoot.querySelector("#acad-alert");
      const showErr = (msg) => {
        alertBox.textContent = msg;
        alertBox.className = "alert-msg show error";
      };

      const fullName = nameInput.value.trim();
      const academicYear = modalRoot.querySelector("#acad-year").value.trim();
      const collegeName = collegeInput.value.trim();
      const department = deptInput.value.trim();

      if (!fullName) return showErr("Full name cannot be empty.");
      if (!academicYear) return showErr("Please select your year of study.");
      if (!collegeName) return showErr("Please enter your college name.");
      if (!department) return showErr("Please enter your department.");

      const btn = modalRoot.querySelector("#acad-save-btn");
      btn.disabled = true;
      btn.textContent = "Saving…";

      try {
        let savedProfile = null;
        const { data, error } = await window.sb
          .from("profiles")
          .upsert(
            {
              id: profile.id,
              email: profile.email || "",
              phone_number: profile.phone_number || "",
              country_code: profile.country_code || "+91",
              full_name: fullName,
              academic_year: academicYear,
              department,
              college_name: collegeName
            },
            { onConflict: "id" }
          )
          .select("*")
          .single();

        if (!error && data) {
          savedProfile = data;
        } else {
          const res = await window.apiFetch("/api/profile/me", {
            method: "PUT",
            body: JSON.stringify({
              full_name: fullName,
              academic_year: academicYear,
              department,
              college_name: collegeName
            })
          });
          savedProfile = res?.profile;
        }

        if (!savedProfile) throw new Error("Could not verify saved academic details.");
        modalRoot.innerHTML = "";
        onSaved(savedProfile);
      } catch (err) {
        const msg = err.message === "Failed to fetch"
          ? "Unable to connect. Please check your internet connection and try again."
          : (err.message || "Could not save academic details.");
        showErr(msg);
        btn.disabled = false;
        btn.textContent = `Save & Start ${stream} Challenge`;
      }
    });
  }

  function openProfileModal(profile, onUpdated) {
    const modalRoot = document.getElementById("modal-root");
    modalRoot.innerHTML = `
      <div class="modal-backdrop open" id="prof-backdrop" role="dialog" aria-modal="true">
        <div class="modal-sheet">
          <div class="modal-head">
            <h3>My Profile</h3>
            <button type="button" class="modal-close" id="prof-close" aria-label="Close"><i data-lucide="x"></i></button>
          </div>
          <div id="prof-alert" class="alert-msg" role="alert"></div>
          <form id="prof-form" novalidate>
            <div class="field-group">
              <label class="field-label" for="p-name">Full Name</label>
              <input id="p-name" type="text" maxlength="100" value="${esc(profile.full_name)}" required>
            </div>
            <div class="field-group">
              <label class="field-label">Email Address</label>
              <input type="email" value="${esc(profile.email)}" disabled>
            </div>
            <div class="field-group">
              <label class="field-label" for="p-phone">Phone Number</label>
              <input id="p-phone" type="tel" maxlength="10" value="${esc(profile.phone_number)}">
            </div>
            <div class="field-group">
              <label class="field-label" for="p-year">Year of Study</label>
              <select id="p-year">
                <option value="">Not set</option>
                ${YEARS.map((y) => `<option value="${esc(y)}" ${profile.academic_year === y ? "selected" : ""}>${esc(y)}</option>`).join("")}
              </select>
            </div>
            <div class="field-group">
              <label class="field-label" for="p-dept">Department</label>
              <input id="p-dept" type="text" maxlength="100" value="${esc(profile.department || "")}" placeholder="Enter your department">
            </div>
            <button type="submit" class="btn-full" id="prof-save">Save Changes</button>
          </form>
        </div>
      </div>
    `;

    window.lucide?.createIcons();
    const close = () => { modalRoot.innerHTML = ""; };
    modalRoot.querySelector("#prof-close").onclick = close;
    modalRoot.querySelector("#prof-backdrop").onclick = (e) => { if (e.target.id === "prof-backdrop") close(); };

    modalRoot.querySelector("#prof-form").addEventListener("submit", async (e) => {
      e.preventDefault();
      const fullName = modalRoot.querySelector("#p-name").value.trim();
      const phone = modalRoot.querySelector("#p-phone").value.replace(/\D/g, "");
      const academicYear = modalRoot.querySelector("#p-year").value.trim() || null;
      const department = modalRoot.querySelector("#p-dept").value.trim() || null;
      const alertBox = modalRoot.querySelector("#prof-alert");

      if (!fullName) {
        alertBox.textContent = "Full name is required.";
        alertBox.className = "alert-msg show error";
        return;
      }

      const btn = modalRoot.querySelector("#prof-save");
      btn.disabled = true;
      btn.textContent = "Saving…";

      try {
        const { data, error } = await window.sb
          .from("profiles")
          .update({
            full_name: fullName,
            phone_number: phone,
            academic_year: academicYear,
            department
          })
          .eq("id", profile.id)
          .select("*")
          .single();

        if (error) throw error;
        onUpdated(data);
        close();
      } catch (err) {
        alertBox.textContent = err.message || "Update failed.";
        alertBox.className = "alert-msg show error";
        btn.disabled = false;
        btn.textContent = "Save Changes";
      }
    });
  }

  return { fetchProfile, openAcademicModal, openProfileModal };
})();
