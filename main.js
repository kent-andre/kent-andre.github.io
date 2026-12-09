/* Kent Andre Aguilar — portfolio interactions (no libraries) */
(() => {
  const reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  const finePointer = window.matchMedia('(hover: hover) and (pointer: fine)').matches;
  const $ = (sel, root = document) => root.querySelector(sel);
  const $$ = (sel, root = document) => [...root.querySelectorAll(sel)];

  /* ---------- Scroll: progress bar, header, parallax, marquee, process ---------- */
  const progress = $('.progress');
  const topbar = $('.topbar');
  const heroWord = $('.hero-word');
  const heroPhoto = $('.hero-photo');
  const hero = $('.hero');
  const marqueeRows = $$('[data-marquee]');
  const marquee = $('.marquee');
  const badge = $('[data-spin]');

  /* line that fills as you scroll + items that light up when the line reaches them */
  const tracks = [
    { list: $('.steps'), fill: $('.steps-fill'), items: $$('.step'), offset: 24 },
    { list: $('.timeline'), fill: $('.timeline-fill'), items: $$('.tl-item'), offset: 32 },
  ].filter((t) => t.list);

  /* statement: wrap each word so it can light up */
  const statement = $('[data-words]');
  let words = [];
  if (statement) {
    const accent = ['Kent,', 'systems'];
    statement.innerHTML = statement.textContent.trim().split(/\s+/)
      .map((w) => `<span class="w${accent.includes(w) ? ' w--red' : ''}">${w}</span>`)
      .join(' ');
    words = $$('.w', statement);
    if (reduceMotion) words.forEach((w) => w.classList.add('is-lit'));
  }

  let ticking = false;

  function onScroll() {
    const y = window.scrollY;
    const max = document.documentElement.scrollHeight - window.innerHeight;
    const vh = window.innerHeight;

    progress.style.transform = `scaleX(${max > 0 ? y / max : 0})`;
    topbar.classList.toggle('is-scrolled', y > 24);

    if (!reduceMotion && y < hero.offsetHeight) {
      heroWord.style.transform = `translateY(${y * 0.35}px)`;
      heroPhoto.style.transform = `translateY(${y * -0.08}px)`;
    }

    if (!reduceMotion && marquee) {
      const rect = marquee.getBoundingClientRect();
      if (rect.bottom > 0 && rect.top < vh) {
        const shift = (vh - rect.top) * 0.25;
        marqueeRows.forEach((row) => {
          row.style.transform = `translateX(${shift * Number(row.dataset.marquee)}px)`;
        });
      }
    }

    const line = vh * 0.6;
    tracks.forEach(({ list, fill, items, offset }) => {
      const rect = list.getBoundingClientRect();
      if (rect.bottom < -vh || rect.top > vh * 2) return;
      const amount = Math.min(1, Math.max(0, (line - rect.top) / rect.height));
      fill.style.setProperty('--fill', amount.toFixed(3));
      items.forEach((item) => {
        item.classList.toggle('is-active', item.getBoundingClientRect().top + offset < line);
      });
    });

    if (words.length && !reduceMotion) {
      const rect = statement.getBoundingClientRect();
      const amount = (vh * 0.85 - rect.top) / (vh * 0.45);
      const lit = Math.round(Math.min(1, Math.max(0, amount)) * words.length);
      words.forEach((w, i) => w.classList.toggle('is-lit', i < lit));
    }

    if (badge && !reduceMotion) {
      badge.style.transform = `rotate(${y * 0.12}deg)`;
    }

    ticking = false;
  }

  window.addEventListener('scroll', () => {
    if (!ticking) {
      ticking = true;
      requestAnimationFrame(onScroll);
    }
  }, { passive: true });
  window.addEventListener('resize', onScroll);
  onScroll();

  /* ---------- Active nav link ---------- */
  const navLinks = $$('.nav a');
  const sectionObserver = new IntersectionObserver((entries) => {
    entries.forEach((entry) => {
      if (entry.isIntersecting) {
        navLinks.forEach((a) => a.classList.toggle('is-current', a.getAttribute('href') === `#${entry.target.id}`));
      }
    });
  }, { rootMargin: '-45% 0px -50% 0px' });
  ['work', 'about', 'process', 'contact'].forEach((id) => {
    const el = document.getElementById(id);
    if (el) sectionObserver.observe(el);
  });

  /* ---------- Reveal on scroll ---------- */
  const revealObserver = new IntersectionObserver((entries) => {
    entries.forEach((entry) => {
      if (entry.isIntersecting) {
        entry.target.classList.add('is-in');
        revealObserver.unobserve(entry.target);
      }
    });
  }, { threshold: 0.15 });
  $$('[data-reveal]').forEach((el) => revealObserver.observe(el));

  /* ---------- Count-up stats ---------- */
  $$('[data-count]').forEach((el) => {
    const target = Number(el.dataset.count);
    if (reduceMotion) return;
    const start = performance.now() + 700;
    const duration = 1200;
    el.textContent = '00';
    const step = (now) => {
      const t = Math.min(1, Math.max(0, (now - start) / duration));
      const eased = 1 - Math.pow(1 - t, 3);
      el.textContent = String(Math.round(target * eased)).padStart(2, '0');
      if (t < 1) requestAnimationFrame(step);
    };
    requestAnimationFrame(step);
  });

  /* ---------- Hero: cursor glow ---------- */
  if (finePointer && !reduceMotion) {
    const glow = $('.hero-glow');
    hero.addEventListener('pointermove', (e) => {
      const r = hero.getBoundingClientRect();
      glow.style.transform = `translate(${e.clientX - r.left}px, ${e.clientY - r.top}px)`;
      hero.classList.add('has-glow');
    });
    hero.addEventListener('pointerleave', () => hero.classList.remove('has-glow'));
  }

  /* ---------- Magnetic buttons ---------- */
  if (finePointer && !reduceMotion) {
    $$('[data-magnetic]').forEach((btn) => {
      btn.addEventListener('pointermove', (e) => {
        const r = btn.getBoundingClientRect();
        const x = (e.clientX - r.left - r.width / 2) * 0.25;
        const y = (e.clientY - r.top - r.height / 2) * 0.35;
        btn.style.transform = `translate(${x}px, ${y}px)`;
      });
      btn.addEventListener('pointerleave', () => { btn.style.transform = ''; });
    });
  }

  /* ---------- Profile photo tilts toward the cursor ---------- */
  if (finePointer && !reduceMotion) {
    $$('[data-tilt]').forEach((el) => {
      const area = el.parentElement;
      area.addEventListener('pointermove', (e) => {
        const r = area.getBoundingClientRect();
        const x = (e.clientX - r.left) / r.width - 0.5;
        const y = (e.clientY - r.top) / r.height - 0.5;
        el.style.transform = `perspective(900px) rotateY(${x * 10}deg) rotateX(${y * -10}deg)`;
      });
      area.addEventListener('pointerleave', () => { el.style.transform = ''; });
    });
  }

  /* ---------- Project "View" badge follows cursor ---------- */
  if (finePointer) {
    $$('.project-shot').forEach((shot) => {
      const badge = $('.view-badge', shot);
      shot.addEventListener('pointermove', (e) => {
        const r = shot.getBoundingClientRect();
        badge.style.setProperty('--x', `${e.clientX - r.left}px`);
        badge.style.setProperty('--y', `${e.clientY - r.top}px`);
      });
    });
  }

  /* ---------- Project filter ---------- */
  const filterButtons = $$('.filter button');
  const pill = $('.filter-pill');
  const projects = $$('.project');

  function movePill(btn) {
    pill.style.transform = `translateX(${btn.offsetLeft}px) scaleX(${btn.offsetWidth / 100})`;
  }

  filterButtons.forEach((btn) => {
    btn.addEventListener('click', () => {
      const type = btn.dataset.filter;
      filterButtons.forEach((b) => {
        b.classList.toggle('is-active', b === btn);
        b.setAttribute('aria-pressed', String(b === btn));
      });
      movePill(btn);

      projects.forEach((card) => {
        const show = type === 'all' || card.dataset.type === type;
        if (show && card.classList.contains('is-hidden')) {
          card.classList.remove('is-hidden');
          card.classList.add('is-hiding');
          requestAnimationFrame(() => requestAnimationFrame(() => card.classList.remove('is-hiding')));
        } else if (!show && !card.classList.contains('is-hidden')) {
          card.classList.add('is-hiding');
          setTimeout(() => card.classList.add('is-hidden'), reduceMotion ? 0 : 300);
        }
      });
    });
  });
  const activeFilter = $('.filter button.is-active');
  if (activeFilter) {
    movePill(activeFilter);
    document.fonts && document.fonts.ready.then(() => movePill($('.filter button.is-active')));
    window.addEventListener('resize', () => movePill($('.filter button.is-active')));
  }

  /* ---------- Case study panel ---------- */
  const dialog = $('.case');
  const caseBody = $('.case-body');
  let lastTrigger = null;

  function openCase(card) {
    const tpl = document.getElementById(`case-${card.dataset.case}`);
    if (!tpl || !dialog.showModal) return false;
    caseBody.replaceChildren(tpl.content.cloneNode(true));

    const actions = document.createElement('div');
    actions.className = 'case-actions';
    actions.innerHTML = `<a class="btn" href="${card.href}" target="_blank" rel="noopener">
      <span>View code on GitHub</span>
      <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 17L17 7M8 7h9v9"/></svg></a>`;
    caseBody.append(actions);

    lastTrigger = card;
    dialog.showModal();
    document.documentElement.classList.add('is-locked');
    $('.case-inner', dialog).scrollTop = 0;
    requestAnimationFrame(() => dialog.classList.add('is-open'));
    return true;
  }

  function closeCase() {
    dialog.classList.remove('is-open');
    document.documentElement.classList.remove('is-locked');
    setTimeout(() => {
      dialog.close();
      if (lastTrigger) lastTrigger.focus();
    }, reduceMotion ? 0 : 400);
  }

  projects.forEach((card) => {
    card.addEventListener('click', (e) => {
      if (e.metaKey || e.ctrlKey || e.shiftKey) return; // let people open GitHub in a new tab
      if (openCase(card)) e.preventDefault();
    });
  });
  $('.case-close').addEventListener('click', closeCase);
  dialog.addEventListener('cancel', (e) => { e.preventDefault(); closeCase(); });
  dialog.addEventListener('click', (e) => { if (e.target === dialog) closeCase(); });

  /* ---------- Mobile menu ---------- */
  const menuBtn = $('.menu-btn');
  const menu = $('#menu');

  function setMenu(open) {
    menuBtn.setAttribute('aria-expanded', String(open));
    document.documentElement.classList.toggle('is-locked', open);
    if (open) {
      menu.hidden = false;
      requestAnimationFrame(() => requestAnimationFrame(() => menu.classList.add('is-open')));
    } else {
      menu.classList.remove('is-open');
      setTimeout(() => { menu.hidden = true; }, reduceMotion ? 0 : 300);
    }
  }
  menuBtn.addEventListener('click', () => setMenu(menuBtn.getAttribute('aria-expanded') !== 'true'));
  $$('a', menu).forEach((a) => a.addEventListener('click', () => setMenu(false)));
  document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape' && menuBtn.getAttribute('aria-expanded') === 'true') setMenu(false);
  });

  /* ---------- Copy email + toast ---------- */
  const toast = $('.toast');
  let toastTimer;
  function showToast(text) {
    toast.textContent = text;
    toast.classList.add('is-on');
    clearTimeout(toastTimer);
    toastTimer = setTimeout(() => toast.classList.remove('is-on'), 2000);
  }
  $$('[data-copy]').forEach((btn) => {
    btn.addEventListener('click', async () => {
      try {
        await navigator.clipboard.writeText(btn.dataset.copy);
        showToast('Email copied ✓');
      } catch {
        showToast(btn.dataset.copy);
      }
    });
  });

  /* ---------- Local time in the Philippines ---------- */
  const clock = $('[data-clock]');
  if (clock) {
    const fmt = new Intl.DateTimeFormat('en-PH', {
      hour: 'numeric', minute: '2-digit', timeZone: 'Asia/Manila',
    });
    const tick = () => { clock.textContent = `${fmt.format(new Date())} local time`; };
    tick();
    setInterval(tick, 30000);
  }
})();
