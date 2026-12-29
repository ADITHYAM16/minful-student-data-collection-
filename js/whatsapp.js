window.WhatsAppModule = (function () {
  function esc(val) {
    return String(val ?? "").replace(/[&<>"']/g, (c) => `&#${c.charCodeAt(0)};`);
  }

  function renderWhatsAppSection({ container, certificate, getCertificate, profile, getCanvasBlob, fileName, onStatusChange }) {
    if (!container) return;

    const prefillPhone = (profile.whatsapp_number || profile.phone_number || "").replace(/^91(?=\d{10}$)/, "");
    let isConfigured = null;
    let realtimeChannel = null;

    container.innerHTML = `
      <div class="wa-card">
        <div class="wa-head">
          <span class="wa-icon-badge"><i data-lucide="message-circle"></i></span>
          <div>
            <h3>Get Your Certificate on WhatsApp</h3>
            <p style="font-size:0.88rem">Enter your WhatsApp number to receive your personalised certificate.</p>
          </div>
        </div>

        <div id="wa-alert" class="alert-msg" role="alert"></div>

        <form id="wa-form" novalidate>
          <div class="field-group">
            <label class="field-label" for="wa-phone">WhatsApp Number</label>
            <div class="wa-phone-row">
              <select id="wa-cc" class="wa-cc-select" aria-label="Country code">
                <option value="+91" selected>+91 (IN)</option>
                <option value="+1">+1 (US)</option>
                <option value="+44">+44 (UK)</option>
                <option value="+971">+971 (UAE)</option>
                <option value="+65">+65 (SG)</option>
              </select>
              <input id="wa-phone" type="tel" inputmode="numeric" maxlength="14" value="${esc(prefillPhone)}" placeholder="Enter WhatsApp number" required>
            </div>
          </div>

          <label class="wa-consent-row">
            <input type="checkbox" id="wa-consent" ${profile.whatsapp_consent ? "checked" : ""}>
            <span>I agree to receive my personalised MindFulAI certificate on this WhatsApp number.</span>
          </label>

          <div id="wa-actions-box" style="display:grid;gap:10px">
            <button type="submit" class="btn-wa btn-full" id="wa-submit">
              <i data-lucide="send"></i> Send Certificate to WhatsApp
            </button>
            <button type="button" class="btn-wa btn-full" id="wa-share-btn" style="display:none">
              <i data-lucide="share-2"></i> Share Certificate on WhatsApp
            </button>
            <div id="wa-manual-links" style="display:none;gap:10px">
              <button type="button" class="btn-outline btn-full" id="wa-manual-dl">
                <i data-lucide="download"></i> Download Certificate
              </button>
              <a class="btn btn-wa btn-full" id="wa-open-app" href="https://wa.me/" target="_blank" rel="noopener noreferrer">
                <i data-lucide="external-link"></i> Open WhatsApp
              </a>
            </div>
          </div>
        </form>
      </div>
    `;

    window.lucide?.createIcons();

    const alertBox = container.querySelector("#wa-alert");
    const submitBtn = container.querySelector("#wa-submit");
    const shareBtn = container.querySelector("#wa-share-btn");
    const manualLinks = container.querySelector("#wa-manual-links");
    const manualDlBtn = container.querySelector("#wa-manual-dl");
    const openWaLink = container.querySelector("#wa-open-app");

    function setAlert(msg, type = "info") {
      alertBox.textContent = msg;
      alertBox.className = `alert-msg show ${type}`;
    }

    function applyDeliveryStatus(delivery) {
      if (!delivery) return;
      const st = delivery.delivery_status;
      if (st === "delivered" || st === "read") {
        setAlert("Certificate delivered successfully.", "success");
        onStatusChange?.("WhatsApp delivered");
      } else if (st === "sent" || st === "queued") {
        setAlert("Certificate submitted for delivery. Waiting for delivery confirmation.", "info");
        onStatusChange?.("WhatsApp submitted");
      } else if (st === "failed") {
        setAlert("Delivery failed. Please try again.", "error");
        showFallbackUI();
        onStatusChange?.("WhatsApp delivery failed");
      }
    }

    function showFallbackUI() {
      submitBtn.style.display = "none";
      shareBtn.style.display = "inline-flex";
      const cc = container.querySelector("#wa-cc")?.value.replace(/\D/g, "") || "91";
      const phone = container.querySelector("#wa-phone")?.value.replace(/\D/g, "") || "";
      if (openWaLink) {
        openWaLink.href = phone ? `https://wa.me/${cc}${phone}` : "https://wa.me/";
      }
    }

    function subscribeDeliveryUpdates(deliveryId) {
      if (!window.sb || realtimeChannel || !deliveryId) return;
      realtimeChannel = window.sb
        .channel(`wa-delivery-${deliveryId}`)
        .on(
          "postgres_changes",
          { event: "UPDATE", schema: "public", table: "whatsapp_deliveries", filter: `id=eq.${deliveryId}` },
          (payload) => applyDeliveryStatus(payload.new)
        )
        .subscribe();
    }

    // Check backend configuration & any existing delivery status
    (async () => {
      try {
        const resolvedCert = getCertificate ? await getCertificate() : certificate;
        const statusRes = await window.apiFetch(`/api/whatsapp/send-certificate?certificateId=${encodeURIComponent(resolvedCert.id)}`, {
          method: "GET"
        });
        isConfigured = Boolean(statusRes.configured);
        if (!isConfigured) {
          showFallbackUI();
        } else if (statusRes.delivery) {
          applyDeliveryStatus(statusRes.delivery);
          subscribeDeliveryUpdates(statusRes.delivery.id);
        }
      } catch {
        // Keep default UI; submit handles errors gracefully
      }
    })();

    manualDlBtn?.addEventListener("click", async () => {
      const blob = await getCanvasBlob();
      if (!blob) return;
      const url = URL.createObjectURL(blob);
      const a = document.createElement("a");
      a.href = url;
      a.download = fileName;
      document.body.appendChild(a);
      a.click();
      a.remove();
      setTimeout(() => URL.revokeObjectURL(url), 1500);
    });

    shareBtn.addEventListener("click", async () => {
      const cc = container.querySelector("#wa-cc").value;
      const phone = container.querySelector("#wa-phone").value.replace(/\D/g, "");
      const consent = container.querySelector("#wa-consent").checked;

      if (!consent) {
        setAlert("Please tick the consent checkbox to proceed.", "error");
        return;
      }
      if (cc === "+91" ? !/^[6-9]\d{9}$/.test(phone) : !/^\d{6,14}$/.test(phone)) {
        setAlert("Please enter a valid WhatsApp mobile number.", "error");
        return;
      }

      // Save consent & number in database via backend even in manual share mode
      try {
        const resolvedCert = getCertificate ? await getCertificate() : certificate;
        await window.apiFetch("/api/whatsapp/send-certificate", {
          method: "POST",
          body: JSON.stringify({
            certificateId: resolvedCert.id,
            countryCode: cc,
            phoneNumber: phone,
            consent
          })
        });
      } catch {
        // Continue to manual share
      }

      try {
        const blob = await getCanvasBlob();
        if (!blob) return;
        const file = new File([blob], fileName, { type: "image/png" });
        if (navigator.canShare?.({ files: [file] })) {
          await navigator.share({
            title: `${window.CONFIG.org} Certificate`,
            text: `Hello ${profile.full_name || ""}, here is your MindFulAI Campus Training Certificate of Participation.`,
            files: [file]
          });
          setAlert("Share sheet opened. Select WhatsApp to send your certificate.", "info");
          onStatusChange?.("Shared via device");
        } else {
          if (openWaLink) openWaLink.href = `https://wa.me/${cc.replace(/\D/g, "")}${phone}`;
          manualLinks.style.display = "grid";
          setAlert("Direct file sharing is not supported on this browser. Download your certificate and open WhatsApp to send it.", "info");
        }
      } catch {
        // User cancelled native share
      }
    });

    container.querySelector("#wa-form").addEventListener("submit", async (e) => {
      e.preventDefault();
      const cc = container.querySelector("#wa-cc").value;
      const phone = container.querySelector("#wa-phone").value.replace(/\D/g, "");
      const consent = container.querySelector("#wa-consent").checked;

      if (!consent) {
        setAlert("Please tick the consent checkbox to receive your certificate on WhatsApp.", "error");
        return;
      }

      if (cc === "+91" ? !/^[6-9]\d{9}$/.test(phone) : !/^\d{6,14}$/.test(phone)) {
        setAlert("Please enter a valid mobile number.", "error");
        return;
      }

      submitBtn.disabled = true;
      submitBtn.textContent = "Sending your certificate…";

      try {
        const resolvedCert = getCertificate ? await getCertificate() : certificate;
        const res = await window.apiFetch("/api/whatsapp/send-certificate", {
          method: "POST",
          body: JSON.stringify({
            certificateId: resolvedCert.id,
            countryCode: cc,
            phoneNumber: phone,
            consent
          })
        });

        if (res.configured === false) {
          showFallbackUI();
          shareBtn.click();
          return;
        }

        if (res.delivery) {
          applyDeliveryStatus(res.delivery);
          subscribeDeliveryUpdates(res.delivery.id);
        }
      } catch (err) {
        setAlert(err.message || "Unable to send via WhatsApp right now. You can share your certificate manually below.", "error");
        showFallbackUI();
        onStatusChange?.("WhatsApp delivery failed");
      } finally {
        submitBtn.disabled = false;
        submitBtn.innerHTML = `<i data-lucide="send"></i> Send Certificate to WhatsApp`;
        window.lucide?.createIcons();
      }
    });
  }

  return { renderWhatsAppSection };
})();
