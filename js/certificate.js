window.CertificateModule = (function () {
  function esc(val) {
    return String(val ?? "").replace(/[&<>"']/g, (c) => `&#${c.charCodeAt(0)};`);
  }

  function loadImage(src) {
    return new Promise((resolve) => {
      if (!src) return resolve(null);
      const img = new Image();
      img.crossOrigin = "anonymous";
      img.onload = () => resolve(img);
      img.onerror = () => resolve(null);
      img.src = src;
    });
  }

  async function drawCertificate(canvas, { certificate, profile }) {
    const cfg = window.CONFIG;
    const ctx = canvas.getContext("2d");
    const W = 3508;
    const H = 2480;
    canvas.width = W;
    canvas.height = H;

    const studentName = certificate.student_name || profile.full_name || "Student";
    const department = certificate.department || profile.department || "";

    await Promise.all([
      document.fonts.load(`700 120px "Playfair Display"`, studentName),
      document.fonts.load(`600 60px "Plus Jakarta Sans"`, studentName + department),
      document.fonts.load(`400 44px "Inter"`, studentName + department)
    ]).catch(() => {});

    // Ivory background
    ctx.fillStyle = "#FFFDF8";
    ctx.fillRect(0, 0, W, H);

    // Subtle corner accents
    ctx.fillStyle = "#F5F2FC";
    ctx.fillRect(100, 100, W - 200, 26);
    ctx.fillRect(100, H - 126, W - 200, 26);

    // Navy & muted gold borders
    ctx.strokeStyle = "#1B2A4A";
    ctx.lineWidth = 28;
    ctx.strokeRect(86, 86, W - 172, H - 172);

    ctx.strokeStyle = "#B8974A";
    ctx.lineWidth = 8;
    ctx.strokeRect(136, 136, W - 272, H - 272);

    ctx.textAlign = "center";

    function fitText(text, y, startSize, fontFamily, color, maxWidth = 2850, cx = W / 2, weight = "400") {
      let size = startSize;
      do {
        ctx.font = `${weight} ${size}px ${fontFamily}`;
        size -= 3;
      } while (ctx.measureText(text).width > maxWidth && size > 26);
      ctx.fillStyle = color;
      ctx.fillText(text, cx, y, maxWidth);
    }

    // Company Logo
    const logo = await loadImage(cfg.logo);
    if (logo) {
      const h = 210;
      const w = Math.min(680, (logo.width * h) / logo.height);
      ctx.drawImage(logo, W / 2 - w / 2, 210, w, h);
    }

    const serif = `"Playfair Display", Georgia, serif`;
    const sans = `"Plus Jakarta Sans", "Manrope", sans-serif`;
    const body = `"Inter", sans-serif`;

    fitText(cfg.org, 520, 72, sans, "#1B2A4A", 2850, W / 2, "700");
    fitText(cfg.certTitle || "CERTIFICATE OF PARTICIPATION", 730, 128, serif, "#1B2A4A", 2850, W / 2, "700");
    fitText("This certificate is proudly presented to", 900, 56, body, "#475467", 2850, W / 2, "400");

    // Student Full Name (supports long names)
    fitText(studentName, 1130, 172, serif, "#8A6D24", 2900, W / 2, "700");

    // Decorative divider under name
    ctx.strokeStyle = "#B8974A";
    ctx.lineWidth = 4;
    ctx.beginPath();
    ctx.moveTo(W / 2 - 520, 1185);
    ctx.lineTo(W / 2 + 520, 1185);
    ctx.stroke();

    // Student Department
    fitText(department, 1290, 64, sans, "#17171E", 2850, W / 2, "600");

    fitText(
      "for actively participating in the Campus Training and Knowledge Engagement Programme",
      1460,
      52,
      body,
      "#344054",
      2850,
      W / 2,
      "400"
    );
    fitText(`conducted by ${cfg.org}.`, 1550, 52, body, "#344054", 2850, W / 2, "400");

    fitText(cfg.programme, 1700, 56, sans, "#1B2A4A", 2850, W / 2, "600");
    fitText(`${profile.college_name || cfg.college}  •  ${cfg.eventDate}`, 1795, 48, body, "#475467", 2850, W / 2, "400");

    // Signatories (if configured)
    const signatories = cfg.signatories || [];
    for (const [i, sig] of signatories.entries()) {
      const cx = (W * (i + 1)) / (signatories.length + 1);
      const sigImg = await loadImage(sig.image);
      if (sigImg) {
        ctx.drawImage(sigImg, cx - 180, 1890, 360, 140);
      }
      fitText("______________________", 2050, 44, body, "#64748B", 700, cx, "400");
      fitText(sig.name, 2120, 48, sans, "#172033", 700, cx, "600");
      fitText(sig.title, 2185, 40, body, "#64748B", 700, cx, "400");
    }

    const issuedFormatted = new Date(certificate.issued_at || Date.now()).toLocaleDateString("en-IN", {
      dateStyle: "long"
    });
    fitText(
      `Certificate ID: ${certificate.certificate_number}    •    Issued: ${issuedFormatted}`,
      2300,
      40,
      body,
      "#64748B",
      2850,
      W / 2,
      "500"
    );
  }

  function canvasToBlob(canvas, type = "image/png", quality = 0.95) {
    return new Promise((resolve) => canvas.toBlob(resolve, type, quality));
  }

  async function uploadCertificateToStorage(canvas, { userId, sessionId, certificate }) {
    if (certificate.certificate_file_path) return certificate.certificate_file_path;
    const path = `${userId}/${sessionId}/${certificate.id}.png`;
    const blob = await canvasToBlob(canvas, "image/png", 0.95);
    if (!blob) return null;

    const { error } = await window.sb.storage
      .from("student-certificates")
      .upload(path, blob, { contentType: "image/png", upsert: true });

    if (error) return null;

    // Record path via issue endpoint
    try {
      await window.apiFetch("/api/certificate/issue", {
        method: "POST",
        body: JSON.stringify({ sessionId, filePath: path })
      });
    } catch {
      // Non-fatal
    }
    return path;
  }

  async function renderCertificateScreen({ root, user, profile, attempt, onFinish }) {
    const sessionId = window.CONFIG.sessionId || "default";
    let waStatus = null;

    root.innerHTML = `
      <div class="cert-shell anim-fade-up">
        <canvas id="cert-canvas" width="3508" height="2480" style="display:none" aria-hidden="true"></canvas>

        <div id="whatsapp-mount"></div>
      </div>
    `;

    window.lucide?.createIcons();

    const canvas = root.querySelector("#cert-canvas");
    const safeName = (profile.full_name || "Student").replace(/[^\p{L}\p{M}\p{N}]+/gu, "_");

    // Issue certificate & upload PNG to Supabase Storage in the background
    const certReadyPromise = (async () => {
      const issueData = await window.apiFetch("/api/certificate/issue", {
        method: "POST",
        body: JSON.stringify({
          sessionId,
          attemptId: attempt?.id
        })
      });
      const certificate = issueData.certificate;
      await drawCertificate(canvas, { certificate, profile });
      await uploadCertificateToStorage(canvas, { userId: user.id, sessionId, certificate });
      return certificate;
    })();

    // Mount WhatsApp form immediately; it awaits certReadyPromise on submit if still finishing
    const tempCert = {
      id: null,
      student_name: profile.full_name || "Student",
      department: profile.department || ""
    };

    window.WhatsAppModule?.renderWhatsAppSection({
      container: root.querySelector("#whatsapp-mount"),
      certificate: tempCert,
      getCertificate: () => certReadyPromise,
      profile,
      getCanvasBlob: () => canvasToBlob(canvas, "image/png", 0.95),
      fileName: `Certificate_${safeName}.png`,
      onStatusChange: (status) => {
        waStatus = status;
      }
    });
  }

  return { renderCertificateScreen, drawCertificate, canvasToBlob, uploadCertificateToStorage };
})();
