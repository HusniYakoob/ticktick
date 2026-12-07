/* ============================================================
   Tick Tick — app.js
   Brand: Teal #0D4A4A + Lime #C8E63C
   ============================================================ */

$(function () {
  /* ── 1. DARK MODE ── */
  const html = document.documentElement;
  const dmBtn = document.getElementById("dmToggle");
  const dmIcon = document.getElementById("dmIcon");

  function applyTheme(t) {
    html.setAttribute("data-theme", t);
    localStorage.setItem("tt_theme", t);
    if (dmIcon) {
      dmIcon.className = t === "dark" ? "bi bi-sun-fill" : "bi bi-moon-fill";
    }
  }

  // Init
  applyTheme(localStorage.getItem("tt_theme") || "light");

  if (dmBtn) {
    dmBtn.addEventListener("click", function () {
      applyTheme(html.getAttribute("data-theme") === "dark" ? "light" : "dark");
    });
  }

  /* ── 2. HEADER SCROLL ── */
  const header = document.getElementById("ttHeader");
  function onScroll() {
    if (header) header.classList.toggle("scrolled", window.scrollY > 0);
    const scrollBtn = document.getElementById("scrollTop");
    if (scrollBtn) scrollBtn.classList.toggle("visible", window.scrollY > 400);
  }
  window.addEventListener("scroll", onScroll, { passive: true });
  onScroll();

  /* ── 3. SCROLL TO TOP ── */
  const scrollTopBtn = document.getElementById("scrollTop");
  if (scrollTopBtn) {
    scrollTopBtn.addEventListener("click", function () {
      window.scrollTo({ top: 0, behavior: "smooth" });
    });
  }

  /* ── 4. SEARCH OVERLAY ── */
  const overlay = document.getElementById("searchOverlay");
  const trigger = document.getElementById("searchTrigger");
  const closeBtn = document.getElementById("searchClose");
  const searchInput = document.getElementById("liveSearch");

  function openSearch() {
    if (!overlay) return;
    loadIndex();
    overlay.classList.add("open");
    setTimeout(function () {
      if (searchInput) searchInput.focus();
    }, 200);
    document.body.style.overflow = "hidden";
  }
  function closeSearch() {
    if (!overlay) return;
    overlay.classList.remove("open");
    document.body.style.overflow = "";
    if (searchInput) searchInput.value = "";
    $("#searchResults").empty().hide();
  }

  if (trigger) trigger.addEventListener("click", openSearch);
  if (closeBtn) closeBtn.addEventListener("click", closeSearch);
  if (overlay) {
    overlay.addEventListener("click", function (e) {
      if (e.target === overlay) closeSearch();
    });
  }
  document.addEventListener("keydown", function (e) {
    if (e.key === "Escape") closeSearch();
    if ((e.ctrlKey || e.metaKey) && e.key === "k") {
      e.preventDefault();
      openSearch();
    }
  });

  /* ── 5. LIVE SEARCH (static index built with the site) ── */
  var searchTimer;
  var indexPromise;
  function loadIndex() {
    if (!indexPromise) {
      indexPromise = fetch("/search.json").then(function (r) {
        if (!r.ok) throw new Error("search index");
        return r.json();
      });
      indexPromise.catch(function () { indexPromise = null; });
    }
    return indexPromise;
  }
  function render(results, q) {
    var $results = $("#searchResults");
    $results.empty();
    if (!results.length) {
      $results.html('<div class="tt-search-no-result">No results for "' + $("<span>").text(q).html() + '"</div>');
    } else {
      $.each(results, function (i, r) {
        $results.append(
          $("<a>").addClass("tt-search-result-item").attr("href", r.url).on("click", closeSearch).append(
            $("<img>").addClass("tt-search-result-img").attr({ src: r.image, alt: r.name }),
            $("<div>").append(
              $("<span>").addClass("tt-search-result-name").text(r.name),
              $("<span>").addClass("tt-search-result-meta").text(r.brand_name + " · " + r.model),
            ),
          ),
        );
      });
    }
    $results.show();
  }
  if (searchInput) {
    $(searchInput).on("input", function () {
      clearTimeout(searchTimer);
      var q = $(this).val().trim();
      var $results = $("#searchResults");

      if (q.length < 2) {
        $results.empty().hide();
        return;
      }

      searchTimer = setTimeout(function () {
        loadIndex().then(
          function (rows) {
            var needle = q.toLowerCase();
            var hits = rows.filter(function (r) {
              return (r.name + "\n" + r.model + "\n" + r.brand_name).toLowerCase().indexOf(needle) !== -1;
            }).slice(0, 8);
            render(hits, q);
          },
          function () {
            $results
              .html('<div class="tt-search-no-result">Search unavailable. Please try again.</div>')
              .show();
          },
        );
      }, 280);
    });
  }

  /* ── 6. MOBILE NAV ── */
  const menuBtn = document.getElementById("menuBtn");
  const mobileNav = document.getElementById("mobileNav");
  const backdrop = document.getElementById("navBackdrop");

  function toggleMenu(open) {
    if (!mobileNav) return;
    mobileNav.classList.toggle("open", open);
    if (backdrop) backdrop.classList.toggle("open", open);
    if (menuBtn) menuBtn.classList.toggle("open", open);
    document.body.style.overflow = open ? "hidden" : "";
  }

  if (menuBtn)
    menuBtn.addEventListener("click", function () {
      toggleMenu(!mobileNav.classList.contains("open"));
    });
  if (backdrop)
    backdrop.addEventListener("click", function () {
      toggleMenu(false);
    });

  /* ── 7. PRODUCT GALLERY THUMBS ── */
  $(document).on("click", ".tt-thumb", function () {
    var src = $(this).data("src");
    var $main = $("#mainImg");
    $main.css("opacity", 0);
    setTimeout(function () {
      $main.attr("src", src).css("opacity", 1);
    }, 200);
    $(".tt-thumb").removeClass("active");
    $(this).addClass("active");
  });

  /* ── 8. SCROLL REVEAL ── */
  if ("IntersectionObserver" in window) {
    var revealObserver = new IntersectionObserver(
      function (entries) {
        entries.forEach(function (entry) {
          if (entry.isIntersecting) {
            var el = entry.target;
            var delay = el.style.getPropertyValue("--delay") || "0ms";
            el.style.transitionDelay = delay;
            el.classList.add("revealed");
            revealObserver.unobserve(el);
          }
        });
      },
      { threshold: 0.1, rootMargin: "0px 0px -48px 0px" },
    );

    document.querySelectorAll(".tt-reveal").forEach(function (el) {
      revealObserver.observe(el);
    });
  } else {
    // Fallback: show all immediately
    document.querySelectorAll(".tt-reveal").forEach(function (el) {
      el.classList.add("revealed");
    });
  }

  /* ── 9. GALLERY TRANSITION (CSS) ── */
  var mainImg = document.getElementById("mainImg");
  if (mainImg) {
    mainImg.style.transition = "opacity 0.2s ease";
  }
});
