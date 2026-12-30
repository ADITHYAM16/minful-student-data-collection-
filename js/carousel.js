window.CarouselModule = (function () {
  function esc(val) {
    return String(val ?? "").replace(/[&<>"']/g, (c) => `&#${c.charCodeAt(0)};`);
  }

  function renderStaggerWords(text, startIndex, className) {
    const words = String(text || "").trim().split(/\s+/).filter(Boolean);
    return words
      .map(
        (word, i) =>
          `<span class="stagger-word ${className}" style="--i:${startIndex + i}">${esc(word)}</span>`
      )
      .join(" ");
  }

  function renderCarousel(container) {
    const slides = window.CONFIG?.slideshow || [];
    if (!slides.length || !container) return () => { };

    let activeIndex = 0;
    let timerId = null;
    let startX = 0;
    let isDragging = false;
    const prefersReducedMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches;

    container.innerHTML = `
      <div class="carousel-section">
        <div class="stacked-carousel" id="stacked-carousel" aria-roledescription="carousel" aria-label="Campus training highlights">
          ${slides
        .map((s, idx) =>
          s.fullCard && s.image
            ? `
            <article class="slide-card is-full-card" data-index="${idx}" data-pos="hidden">
              <img class="slide-full-image" src="${esc(s.image)}" alt="${esc(s.heading)}${s.description ? ` — ${esc(s.description)}` : ""}" draggable="false" decoding="async" fetchpriority="${idx === 0 ? "high" : "low"}">
              ${s.pillShine
              ? `<span class="slide-pill-shine tone-${esc(s.pillShine.tone || "light")}" style="left:${Number(s.pillShine.left)}%;top:${Number(s.pillShine.top)}%;width:${Number(s.pillShine.width)}%;height:${Number(s.pillShine.height)}%;" aria-hidden="true"></span>`
              : ""
            }
              ${s.staggerText
              ? `<div class="slide-stagger-overlay" aria-hidden="true">
                      <div class="slide-stagger-heading">${renderStaggerWords(s.staggerText.heading, 0, "is-heading")}</div>
                      <div class="slide-stagger-sub">${renderStaggerWords(s.staggerText.subheading, String(s.staggerText.heading || "").trim().split(/\s+/).filter(Boolean).length, "is-sub")}</div>
                    </div>`
              : ""
            }
            </article>
          `
            : `
            <article class="slide-card theme-${esc(s.theme || "lavender")}" data-index="${idx}" data-pos="hidden">
              <div class="slide-top">
                <span class="slide-badge">${esc(s.badge)}</span>
                <span class="slide-icon-box"><i data-lucide="${esc(s.icon || "sparkles")}"></i></span>
              </div>
              ${s.image ? `<img class="slide-media" src="${esc(s.image)}" alt="${esc(s.heading)}">` : ""}
              <div class="slide-content">
                <h3>${esc(s.heading)}</h3>
                <p>${esc(s.description)}</p>
              </div>
            </article>
          `
        )
        .join("")}
        </div>
        <div class="carousel-dots" role="tablist" aria-label="Slide pagination">
          ${slides
        .map(
          (_, idx) => `
            <button type="button" class="carousel-dot ${idx === 0 ? "active" : ""}" data-dot="${idx}" aria-label="Go to slide ${idx + 1}"></button>
          `
        )
        .join("")}
        </div>
      </div>
    `;

    window.lucide?.createIcons();

    const cards = Array.from(container.querySelectorAll(".slide-card"));
    const dots = Array.from(container.querySelectorAll(".carousel-dot"));
    const track = container.querySelector("#stacked-carousel");

    function updatePositions() {
      const total = cards.length;
      cards.forEach((card, i) => {
        const diff = (i - activeIndex + total) % total;
        if (diff === 0) card.dataset.pos = "0";
        else if (diff === 1) card.dataset.pos = "1";
        else if (diff === 2) card.dataset.pos = "2";
        else card.dataset.pos = "hidden";
      });
      dots.forEach((dot, i) => {
        dot.classList.toggle("active", i === activeIndex);
        dot.setAttribute("aria-selected", i === activeIndex ? "true" : "false");
      });
    }

    function next() {
      activeIndex = (activeIndex + 1) % slides.length;
      updatePositions();
    }

    function prev() {
      activeIndex = (activeIndex - 1 + slides.length) % slides.length;
      updatePositions();
    }

    function stopAuto() {
      if (timerId) {
        clearInterval(timerId);
        timerId = null;
      }
    }

    function startAuto() {
      if (prefersReducedMotion) return;
      stopAuto();
      timerId = setInterval(next, 4000);
    }

    dots.forEach((dot) => {
      dot.addEventListener("click", () => {
        activeIndex = Number(dot.dataset.dot);
        updatePositions();
        startAuto();
      });
    });

    track.addEventListener("pointerdown", (e) => {
      startX = e.clientX;
      isDragging = true;
      stopAuto();
    });

    track.addEventListener("pointerup", (e) => {
      if (!isDragging) return;
      isDragging = false;
      const dx = e.clientX - startX;
      if (Math.abs(dx) > 40) {
        if (dx < 0) next();
        else prev();
      }
      startAuto();
    });

    track.addEventListener("pointercancel", () => {
      isDragging = false;
      startAuto();
    });

    track.addEventListener("mouseenter", stopAuto);
    track.addEventListener("mouseleave", startAuto);

    updatePositions();
    startAuto();

    return () => stopAuto();
  }

  return { renderCarousel };
})();
