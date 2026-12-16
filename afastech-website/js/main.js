// AFASTECH site — shared behaviour: mobile nav, current-page marking, footer year.
(function () {
  "use strict";

  // Dropdown menu functionality - ONLY on mobile (max-width: 1080px)
  function initializeDropdowns() {
    // Only attach click handlers on mobile
    if (window.innerWidth > 1080) return;

    document.querySelectorAll(".nav-dropdown").forEach(function (dropdown) {
      var trigger = dropdown.querySelector(".nav-trigger");
      if (!trigger) return;

      trigger.addEventListener("click", function (e) {
        e.preventDefault();
        var isExpanded = trigger.getAttribute("aria-expanded") === "true";
        
        // Close all other dropdowns
        document.querySelectorAll(".nav-dropdown").forEach(function (other) {
          if (other !== dropdown) {
            other.classList.remove("active");
            var otherTrigger = other.querySelector(".nav-trigger");
            if (otherTrigger) {
              otherTrigger.setAttribute("aria-expanded", "false");
            }
          }
        });

        // Toggle current dropdown
        if (isExpanded) {
          dropdown.classList.remove("active");
          trigger.setAttribute("aria-expanded", "false");
        } else {
          dropdown.classList.add("active");
          trigger.setAttribute("aria-expanded", "true");
        }
      });

      // Close dropdown when clicking a menu item
      dropdown.querySelectorAll(".nav-menu a").forEach(function (link) {
        link.addEventListener("click", function () {
          dropdown.classList.remove("active");
          trigger.setAttribute("aria-expanded", "false");
        });
      });
    });

    // Close dropdowns when clicking outside
    document.addEventListener("click", function (e) {
      if (!e.target.closest(".nav-dropdown")) {
        document.querySelectorAll(".nav-dropdown").forEach(function (dropdown) {
          dropdown.classList.remove("active");
          var trigger = dropdown.querySelector(".nav-trigger");
          if (trigger) {
            trigger.setAttribute("aria-expanded", "false");
          }
        });
      }
    });

    // Keyboard navigation for dropdowns
    document.querySelectorAll(".nav-dropdown").forEach(function (dropdown) {
      var trigger = dropdown.querySelector(".nav-trigger");
      var menu = dropdown.querySelector(".nav-menu");
      if (!trigger || !menu) return;

      trigger.addEventListener("keydown", function (e) {
        if (e.key === "ArrowDown") {
          e.preventDefault();
          dropdown.classList.add("active");
          trigger.setAttribute("aria-expanded", "true");
          var firstLink = menu.querySelector("a");
          if (firstLink) firstLink.focus();
        }
      });

      menu.querySelectorAll("a").forEach(function (link, index) {
        link.addEventListener("keydown", function (e) {
          if (e.key === "ArrowDown") {
            e.preventDefault();
            var nextLink = menu.querySelectorAll("a")[index + 1];
            if (nextLink) nextLink.focus();
          } else if (e.key === "ArrowUp") {
            e.preventDefault();
            if (index === 0) {
              trigger.focus();
              dropdown.classList.remove("active");
              trigger.setAttribute("aria-expanded", "false");
            } else {
              var prevLink = menu.querySelectorAll("a")[index - 1];
              if (prevLink) prevLink.focus();
            }
          } else if (e.key === "Escape") {
            e.preventDefault();
            dropdown.classList.remove("active");
            trigger.setAttribute("aria-expanded", "false");
            trigger.focus();
          }
        });
      });
    });
  }

  // Initialize dropdowns on page load
  initializeDropdowns();

  // Re-initialize dropdowns on resize if viewport changes
  var resizeTimer;
  var lastBreakpoint = window.innerWidth > 1080 ? "desktop" : "mobile";
  window.addEventListener("resize", function () {
    clearTimeout(resizeTimer);
    resizeTimer = setTimeout(function () {
      var currentBreakpoint = window.innerWidth > 1080 ? "desktop" : "mobile";
      if (currentBreakpoint !== lastBreakpoint) {
        lastBreakpoint = currentBreakpoint;
        // Reset all dropdowns when breakpoint changes
        document.querySelectorAll(".nav-dropdown").forEach(function (dropdown) {
          dropdown.classList.remove("active");
          var trigger = dropdown.querySelector(".nav-trigger");
          if (trigger) trigger.setAttribute("aria-expanded", "false");
        });
        // Re-initialize for new viewport
        initializeDropdowns();
      }
    }, 250);
  });

  // Mark current page in nav using body[data-page]
  var page = document.body.getAttribute("data-page");
  if (page) {
    document.querySelectorAll(".main-nav a[data-nav]").forEach(function (link) {
      if (link.getAttribute("data-nav") === page) {
        link.setAttribute("aria-current", "page");
      }
    });
  }

  function initializeInstitutionalMenu() {
    var header = document.querySelector(".site-header");
    var actions = header && header.querySelector(".nav-actions");
    var nav = header && header.querySelector(".main-nav");
    var toggle = header && header.querySelector(".nav-toggle");
    if (!header || !actions) return;

    // Mobile navigation toggle for smaller screens
    if (toggle && nav) {
      toggle.addEventListener("click", function (e) {
        e.preventDefault();
        nav.classList.toggle("open");
        toggle.setAttribute("aria-expanded", nav.classList.contains("open") ? "true" : "false");
      });

      // Close nav when clicking a link
      nav.querySelectorAll("a").forEach(function (link) {
        link.addEventListener("click", function () {
          nav.classList.remove("open");
          toggle.setAttribute("aria-expanded", "false");
        });
      });
    }

    var trigger = document.createElement("button");
    trigger.type = "button";
    trigger.className = "institutional-menu-trigger";
    trigger.setAttribute("aria-haspopup", "dialog");
    trigger.setAttribute("aria-controls", "institutional-menu");
    trigger.setAttribute("aria-expanded", "false");
    trigger.innerHTML = '<span class="menu-trigger-icon" aria-hidden="true"><i></i><i></i></span><span>Menu</span>';
    if (toggle) toggle.replaceWith(trigger);
    else actions.appendChild(trigger);

    var dialog = document.createElement("div");
    dialog.id = "institutional-menu";
    dialog.className = "institutional-menu";
    dialog.setAttribute("role", "dialog");
    dialog.setAttribute("aria-modal", "true");
    dialog.setAttribute("aria-label", "Site navigation menu");
    dialog.hidden = true;
    dialog.innerHTML =
      '<div class="institutional-menu-backdrop" data-menu-close></div>' +
      '<div class="institutional-menu-panel">' +
        '<div class="institutional-menu-top">' +
          '<a class="institutional-menu-brand" href="index.html"><img src="assets/afastech-crest.jpg" alt=""><span><strong>AFASTECH</strong><small>Afadjato Senior High Technical School</small></span></a>' +
          '<button class="institutional-menu-close" type="button" aria-label="Close menu" data-menu-close><span aria-hidden="true">&times;</span> Close</button>' +
        '</div>' +
        '<div class="institutional-menu-body">' +
          '<nav class="institutional-menu-tabs" aria-label="Main sections">' +
            '<button type="button" data-menu-tab="academics" aria-expanded="true">Academics</button>' +
            '<button type="button" data-menu-tab="admissions" aria-expanded="false">Admissions</button>' +
            '<button type="button" data-menu-tab="school" aria-expanded="false">School Life</button>' +
            '<button type="button" data-menu-tab="media" aria-expanded="false">News &amp; Events</button>' +
          '</nav>' +
          '<div class="institutional-menu-content">' +
            '<section class="institutional-menu-section is-active" data-menu-section="academics">' +
              '<p class="institutional-menu-kicker">AFASTECH</p><h2>Academics</h2>' +
              '<a class="institutional-menu-feature" href="programmes.html">Explore all programmes <span aria-hidden="true">&rarr;</span></a>' +
              '<div class="institutional-menu-accordion">' +
                '<details open><summary>Our programmes</summary><div><a href="programmes.html#agric">Agricultural Science</a><a href="programmes.html#business">Business</a><a href="programmes.html#technical">Technical Skills</a><a href="programmes.html">General Arts &amp; Home Economics</a></div></details>' +
                '<details><summary>Student resources</summary><div><a href="portal-student.html">Student Portal</a><a href="first-year-registration.html">First Year Registration</a><a href="downloads/">Downloads</a></div></details>' +
                '<details><summary>Staff resources</summary><div><a href="portal-staff.html">Staff Portal</a><a href="events.html">School calendar and events</a></div></details>' +
              '</div>' +
            '</section>' +
            '<section class="institutional-menu-section" data-menu-section="admissions" hidden>' +
              '<p class="institutional-menu-kicker">JOIN AFASTECH</p><h2>Admissions</h2>' +
              '<a class="institutional-menu-feature" href="admissions.html">Start an application <span aria-hidden="true">&rarr;</span></a>' +
              '<div class="institutional-menu-accordion">' +
                '<details open><summary>Apply</summary><div><a href="admissions.html">Application process</a><a href="first-year-registration.html">First Year Subject Registration</a></div></details>' +
                '<details><summary>Before you apply</summary><div><a href="programmes.html">Choose a programme</a><a href="contact.html">Admissions enquiries</a></div></details>' +
              '</div>' +
            '</section>' +
            '<section class="institutional-menu-section" data-menu-section="school" hidden>' +
              '<p class="institutional-menu-kicker">OUR COMMUNITY</p><h2>School Life</h2>' +
              '<a class="institutional-menu-feature" href="about.html">Discover AFASTECH <span aria-hidden="true">&rarr;</span></a>' +
              '<div class="institutional-menu-accordion">' +
                '<details open><summary>About the school</summary><div><a href="about.html">History and identity</a><a href="about.html#leadership">Leadership</a><a href="about.html">Values and mission</a></div></details>' +
                '<details><summary>Visit and contact</summary><div><a href="contact.html">Contact AFASTECH</a><a href="contact.html">Location and directions</a></div></details>' +
              '</div>' +
            '</section>' +
            '<section class="institutional-menu-section" data-menu-section="media" hidden>' +
              '<p class="institutional-menu-kicker">STAY INFORMED</p><h2>News &amp; Events</h2>' +
              '<a class="institutional-menu-feature" href="news.html">Read the latest news <span aria-hidden="true">&rarr;</span></a>' +
              '<div class="institutional-menu-accordion">' +
                '<details open><summary>School updates</summary><div><a href="news.html">News and media</a><a href="events.html">Upcoming events</a></div></details>' +
              '</div>' +
            '</section>' +
          '</div>' +
          '<aside class="institutional-menu-quick"><p>Quick links</p><a href="portal-student.html">Student Portal</a><a href="portal-staff.html">Staff Portal</a><a href="admissions.html">Apply Now</a><a href="contact.html">Contact</a></aside>' +
        '</div>' +
      '</div>';
    document.body.appendChild(dialog);

    var lastFocused = null;
    function openMenu() {
      lastFocused = document.activeElement;
      dialog.hidden = false;
      trigger.setAttribute("aria-expanded", "true");
      document.body.classList.add("menu-open");
      dialog.querySelector(".institutional-menu-close").focus();
    }
    function closeMenu() {
      dialog.hidden = true;
      trigger.setAttribute("aria-expanded", "false");
      document.body.classList.remove("menu-open");
      if (lastFocused) lastFocused.focus();
    }
    trigger.addEventListener("click", openMenu);
    dialog.querySelectorAll("[data-menu-close]").forEach(function (control) {
      control.addEventListener("click", closeMenu);
    });
    dialog.querySelectorAll("[data-menu-tab]").forEach(function (tab) {
      tab.addEventListener("click", function () {
        var sectionName = tab.getAttribute("data-menu-tab");
        dialog.querySelectorAll("[data-menu-tab]").forEach(function (item) {
          item.setAttribute("aria-expanded", item === tab ? "true" : "false");
        });
        dialog.querySelectorAll("[data-menu-section]").forEach(function (section) {
          var active = section.getAttribute("data-menu-section") === sectionName;
          section.hidden = !active;
          section.classList.toggle("is-active", active);
        });
      });
    });
    document.addEventListener("keydown", function (event) {
      if (dialog.hidden) return;
      if (event.key === "Escape") closeMenu();
      if (event.key !== "Tab") return;
      var focusable = Array.prototype.slice.call(dialog.querySelectorAll("a, button, summary"))
        .filter(function (element) { return !element.closest("[hidden]"); });
      var first = focusable[0];
      var last = focusable[focusable.length - 1];
      if (event.shiftKey && document.activeElement === first) { event.preventDefault(); last.focus(); }
      else if (!event.shiftKey && document.activeElement === last) { event.preventDefault(); first.focus(); }
    });
  }
  initializeInstitutionalMenu();

  // Footer year
  document.querySelectorAll("[data-year]").forEach(function (el) {
    el.textContent = new Date().getFullYear();
  });

  // Homepage feature carousel
  var carousel = document.querySelector("[data-home-carousel]");
  if (carousel) {
    var slides = Array.prototype.slice.call(carousel.querySelectorAll("[data-home-slide]"));
    var pagination = Array.prototype.slice.call(carousel.querySelectorAll("[data-carousel-go]"));
    var stage = carousel.querySelector(".home-carousel-stage");
    var currentLabel = carousel.querySelector("[data-carousel-current]");
    var pauseButton = carousel.querySelector("[data-carousel-pause]");
    var currentIndex = 0;
    var timer = null;
    var userPaused = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
    var pointerInside = false;
    var focusInside = false;
    var rotationDelay = 7000;

    function updatePausedState() {
      carousel.classList.toggle("is-paused", userPaused || pointerInside || focusInside);
      if (pauseButton) {
        pauseButton.textContent = userPaused ? "Play" : "Pause";
        pauseButton.setAttribute(
          "aria-label",
          userPaused ? "Start automatic slide rotation" : "Pause automatic slide rotation"
        );
      }
    }

    function stopRotation() {
      if (timer !== null) {
        window.clearTimeout(timer);
        timer = null;
      }
    }

    function scheduleRotation() {
      stopRotation();
      if (userPaused || pointerInside || focusInside || document.hidden || slides.length < 2) return;
      timer = window.setTimeout(function () {
        showSlide((currentIndex + 1) % slides.length);
        scheduleRotation();
      }, rotationDelay);
    }

    function showSlide(index) {
      if (!Number.isInteger(index) || index < 0 || index >= slides.length) return;
      currentIndex = index;
      slides.forEach(function (slide, slideIndex) {
        var isActive = slideIndex === currentIndex;
        slide.hidden = false;
        slide.inert = !isActive;
        slide.classList.toggle("is-active", isActive);
        slide.setAttribute("aria-hidden", isActive ? "false" : "true");
      });
      pagination.forEach(function (button, buttonIndex) {
        button.setAttribute("aria-pressed", buttonIndex === currentIndex ? "true" : "false");
      });
      if (currentLabel) currentLabel.textContent = String(currentIndex + 1).padStart(2, "0");
    }

    function sizeStage() {
      if (!stage) return;
      var tallestSlide = 0;
      stage.style.minHeight = "0px";
      slides.forEach(function (slide) {
        var position = slide.style.position;
        var visibility = slide.style.visibility;
        slide.style.position = "relative";
        slide.style.visibility = "hidden";
        tallestSlide = Math.max(tallestSlide, slide.getBoundingClientRect().height);
        slide.style.position = position;
        slide.style.visibility = visibility;
      });
      stage.style.minHeight = Math.ceil(tallestSlide) + "px";
    }

    showSlide(currentIndex);
    carousel.classList.add("is-enhanced");
    updatePausedState();
    sizeStage();
    if (document.fonts && document.fonts.ready) document.fonts.ready.then(sizeStage);

    var resizeScheduled = false;
    window.addEventListener("resize", function () {
      if (resizeScheduled) return;
      resizeScheduled = true;
      window.requestAnimationFrame(function () {
        sizeStage();
        resizeScheduled = false;
      });
    });

    pagination.forEach(function (button) {
      button.addEventListener("click", function () {
        showSlide(Number(button.getAttribute("data-carousel-go")));
        scheduleRotation();
      });
    });

    var previousButton = carousel.querySelector("[data-carousel-previous]");
    var nextButton = carousel.querySelector("[data-carousel-next]");
    if (previousButton) {
      previousButton.addEventListener("click", function () {
        showSlide((currentIndex - 1 + slides.length) % slides.length);
        scheduleRotation();
      });
    }
    if (nextButton) {
      nextButton.addEventListener("click", function () {
        showSlide((currentIndex + 1) % slides.length);
        scheduleRotation();
      });
    }

    if (pauseButton) {
      pauseButton.addEventListener("click", function () {
        userPaused = !userPaused;
        updatePausedState();
        scheduleRotation();
      });
    }

    carousel.addEventListener("mouseenter", function () {
      pointerInside = true;
      updatePausedState();
      stopRotation();
    });
    carousel.addEventListener("mouseleave", function () {
      pointerInside = false;
      updatePausedState();
      scheduleRotation();
    });
    carousel.addEventListener("focusin", function () {
      focusInside = true;
      updatePausedState();
      stopRotation();
    });
    carousel.addEventListener("focusout", function (event) {
      if (carousel.contains(event.relatedTarget)) return;
      focusInside = false;
      updatePausedState();
      scheduleRotation();
    });
    document.addEventListener("visibilitychange", scheduleRotation);

    scheduleRotation();
  }
})();
