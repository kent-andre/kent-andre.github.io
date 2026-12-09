/* Kent Andre Aguilar — hanging-scroll portfolio (no libraries) */
(() => {
  const reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  const finePointer = window.matchMedia('(hover: hover) and (pointer: fine)').matches;
  const $ = (sel, root = document) => root.querySelector(sel);
  const $$ = (sel, root = document) => [...root.querySelectorAll(sel)];
  const rand = (min, max) => min + Math.random() * (max - min);
  const clamp = (v, min, max) => Math.min(max, Math.max(min, v));
  const root = document.documentElement;

  /* ---------- Opening: unroll the scroll ---------- */
  const unroll = $('.unroll');
  const start = () => {
    root.classList.add('is-ready');
    if (!unroll) return;
    if (reduceMotion) { unroll.remove(); return; }
    unroll.classList.add('is-gone');
    unroll.addEventListener('transitionend', () => unroll.remove(), { once: true });
    setTimeout(() => unroll.remove(), 2500);
  };
  if (document.readyState === 'complete') start();
  else window.addEventListener('load', start, { once: true });
  setTimeout(start, 1800); // never wait on slow images

  /* ---------- Toast (fortune slip) ---------- */
  const toast = $('.toast');
  let toastTimer;
  function showToast(html, ms = 2600) {
    toast.innerHTML = html;
    toast.classList.add('is-on');
    clearTimeout(toastTimer);
    toastTimer = setTimeout(() => toast.classList.remove('is-on'), ms);
  }

  /* ---------- Lanterns: tap for a fortune, swing when you scroll ---------- */
  const fortunes = [
    ['福', 'Good fortune: your next build passes on the first try.'],
    ['喜', 'Joy: zero bugs in production this week.'],
    ['安', 'Peace: every migration runs clean.'],
    ['乐', 'Happiness: the client says “perfect, no changes.”'],
    ['财', 'Wealth: may your coffee never run out before the deadline.'],
  ];
  let fortuneIndex = 0;
  const lanterns = $$('.lantern');
  lanterns.forEach((lantern) => {
    lantern.addEventListener('click', () => {
      lantern.classList.toggle('is-lit');
      if (!lantern.classList.contains('is-lit')) return;
      const [char, text] = fortunes[fortuneIndex++ % fortunes.length];
      showToast(`<span class="cn">${char}</span>${text}`, 3200);
      if (!reduceMotion) {
        const r = lantern.getBoundingClientRect();
        burst(r.left + r.width / 2, r.top + r.height * 0.5, 9);
      }
    });
  });

  /* ---------- Falling plum petals ---------- */
  const petalLayer = $('.petals');
  const petalSvg = '<svg viewBox="0 0 20 20"><use href="#petal"/></svg>';
  if (!reduceMotion && petalLayer) {
    const count = window.innerWidth < 600 ? 7 : 13;
    for (let i = 0; i < count; i++) {
      const p = document.createElement('span');
      p.className = 'petal';
      p.style.cssText = `--x:${rand(0, 100)}vw;--s:${rand(11, 19)}px;--t:${rand(10, 18)}s;--d:${-rand(0, 18)}s;--drift:${rand(-90, 90)}px`;
      p.innerHTML = petalSvg;
      petalLayer.append(p);
    }
  }

  function burst(x, y, n = 7) {
    if (reduceMotion) return;
    for (let i = 0; i < n; i++) {
      const b = document.createElement('span');
      b.className = 'burst';
      const angle = rand(0, Math.PI * 2);
      const dist = rand(40, 110);
      b.style.cssText = `left:${x}px;top:${y}px;--bx:${Math.cos(angle) * dist}px;--by:${Math.sin(angle) * dist + 30}px;--br:${rand(-300, 300)}deg`;
      b.innerHTML = petalSvg;
      document.body.append(b);
      b.addEventListener('animationend', () => b.remove(), { once: true });
    }
  }

  /* tap empty paper: petals scatter from the spot */
  $('.paper').addEventListener('click', (e) => {
    if (e.target.closest('a, button, input, .pond, img')) return;
    if (String(window.getSelection())) return;
    burst(e.clientX, e.clientY);
  });

  /* ---------- Scroll: parallax sky, lantern swing, cords, nav progress ---------- */
  const sky = $('.sky');
  const navProgress = $('.contents-progress span');
  const tracks = [
    { list: $('.timeline'), fill: $('.timeline-cord span'), items: $$('.tl') },
    { list: $('.steps'), fill: $('.steps-brush span'), items: $$('.step') },
  ].filter((t) => t.list);

  let lastY = window.scrollY;
  let ticking = false;
  let settleTimer;

  function onScroll() {
    const y = window.scrollY;
    const vh = window.innerHeight;
    const max = root.scrollHeight - vh;

    if (navProgress) navProgress.style.setProperty('--p', (max > 0 ? y / max : 0).toFixed(3));

    if (!reduceMotion) {
      sky.style.setProperty('--sy', y.toFixed(0));

      const swing = clamp((y - lastY) * 0.6, -14, 14);
      lanterns.forEach((l, i) => l.style.setProperty('--swing', `${swing * (i % 2 ? 0.8 : 1)}deg`));
      clearTimeout(settleTimer);
      settleTimer = setTimeout(() => lanterns.forEach((l) => l.style.setProperty('--swing', '0deg')), 120);
    }
    lastY = y;

    const line = vh * 0.62;
    tracks.forEach(({ list, fill, items }) => {
      const rect = list.getBoundingClientRect();
      if (rect.bottom < -vh || rect.top > vh * 2) return;
      fill.style.setProperty('--fill', clamp((line - rect.top) / rect.height, 0, 1).toFixed(3));
      items.forEach((item) => item.classList.toggle('is-active', item.getBoundingClientRect().top + 24 < line));
    });

    ticking = false;
  }
  window.addEventListener('scroll', () => {
    if (!ticking) { ticking = true; requestAnimationFrame(onScroll); }
  }, { passive: true });
  window.addEventListener('resize', onScroll);
  onScroll();

  /* ---------- Reveal on scroll ---------- */
  const revealObserver = new IntersectionObserver((entries) => {
    entries.forEach((entry) => {
      if (!entry.isIntersecting) return;
      entry.target.classList.add('is-in');
      revealObserver.unobserve(entry.target);
    });
  }, { threshold: 0.15, rootMargin: '0px 0px -40px 0px' });
  $$('[data-reveal]').forEach((el) => revealObserver.observe(el));

  /* ---------- Current section in the contents panel ---------- */
  const navLinks = $$('.contents a');
  const navFor = { work: 'work', about: 'about', skills: 'skills', process: 'skills', contact: 'contact' };
  const sectionObserver = new IntersectionObserver((entries) => {
    entries.forEach((entry) => {
      if (!entry.isIntersecting) return;
      const id = navFor[entry.target.id];
      navLinks.forEach((a) => a.classList.toggle('is-current', a.getAttribute('href') === `#${id}`));
    });
  }, { rootMargin: '-45% 0px -50% 0px' });
  Object.keys(navFor).forEach((id) => {
    const el = document.getElementById(id);
    if (el) sectionObserver.observe(el);
  });

  /* ---------- Contents panel on smaller screens ---------- */
  const contents = $('#contents');
  const contentsBtn = $('.contents-btn');
  function setContents(open) {
    contentsBtn.setAttribute('aria-expanded', String(open));
    contents.classList.toggle('is-open', open);
  }
  contentsBtn.addEventListener('click', () => setContents(contentsBtn.getAttribute('aria-expanded') !== 'true'));
  navLinks.forEach((a) => a.addEventListener('click', () => setContents(false)));
  document.addEventListener('keydown', (e) => { if (e.key === 'Escape') setContents(false); });
  document.addEventListener('click', (e) => {
    if (!e.target.closest('#contents, .contents-btn')) setContents(false);
  });

  /* ---------- Moon gate photo tilts toward the cursor ---------- */
  if (finePointer && !reduceMotion) {
    $$('[data-tilt]').forEach((el) => {
      const area = el.parentElement;
      area.addEventListener('pointermove', (e) => {
        const r = area.getBoundingClientRect();
        const x = (e.clientX - r.left) / r.width - 0.5;
        const y = (e.clientY - r.top) / r.height - 0.5;
        el.style.transform = `perspective(900px) rotateY(${x * 12}deg) rotateX(${y * -12}deg)`;
      });
      area.addEventListener('pointerleave', () => { el.style.transform = ''; });
    });
  }

  /* ---------- Lucky coin ---------- */
  const coin = $('.coin');
  coin.addEventListener('click', () => {
    coin.classList.toggle('is-flipped');
    if (coin.classList.contains('is-flipped')) showToast('<span class="cn">招财进宝</span>May good fortune come in.');
  });

  /* ---------- Bamboo slips swing when tapped ---------- */
  $$('.bamboo button').forEach((slip) => {
    slip.addEventListener('click', () => {
      slip.classList.remove('is-swinging');
      void slip.offsetWidth; // restart the animation
      slip.classList.add('is-swinging');
    });
    slip.addEventListener('animationend', () => slip.classList.remove('is-swinging'));
  });

  /* ---------- Folding fan: opens when it scrolls into view, tap to fold ---------- */
  const fan = $('.fan');
  if (fan) {
    const segs = $('.fan-segs', fan);
    const total = 11;
    const spread = 150;
    const half = spread / total / 2 + 0.6;
    const rad = (d) => (d * Math.PI) / 180;
    const cx = 110;
    const cy = 120;
    const r = 108;
    const x1 = cx + r * Math.sin(rad(-half));
    const y1 = cy - r * Math.cos(rad(-half));
    const x2 = cx + r * Math.sin(rad(half));
    const y2 = cy - r * Math.cos(rad(half));
    const ix1 = cx + 34 * Math.sin(rad(-half));
    const iy1 = cy - 34 * Math.cos(rad(-half));
    const ix2 = cx + 34 * Math.sin(rad(half));
    const iy2 = cy - 34 * Math.cos(rad(half));
    let html = '';
    for (let k = 0; k < total; k++) {
      const a = -spread / 2 + (spread / total) * (k + 0.5);
      const fill = k % 2 ? '#f3e3c3' : '#b3241c';
      html += `<g class="fan-seg" style="--a:${a.toFixed(2)}deg;--k:${Math.abs(k - (total - 1) / 2)}">
        <path d="M${cx} ${cy}L${x1.toFixed(1)} ${y1.toFixed(1)}A${r} ${r} 0 0 1 ${x2.toFixed(1)} ${y2.toFixed(1)}Z" fill="#5a2e1a"/>
        <path d="M${ix1.toFixed(1)} ${iy1.toFixed(1)}L${x1.toFixed(1)} ${y1.toFixed(1)}A${r} ${r} 0 0 1 ${x2.toFixed(1)} ${y2.toFixed(1)}L${ix2.toFixed(1)} ${iy2.toFixed(1)}Z" fill="${fill}" stroke="#7a5218" stroke-width=".8"/>
        <path d="M${cx} ${cy - 96}a3 3 0 1 0 .1 0" fill="#e6c27a"/>
      </g>`;
    }
    segs.innerHTML = html;

    const setFan = (open) => {
      fan.classList.toggle('is-open', open);
      fan.setAttribute('aria-pressed', String(open));
    };
    if (reduceMotion) setFan(true);
    const fanObserver = new IntersectionObserver((entries) => {
      if (entries[0].isIntersecting) { setFan(true); fanObserver.disconnect(); }
    }, { threshold: 0.6 });
    fanObserver.observe(fan);
    fan.addEventListener('click', () => setFan(!fan.classList.contains('is-open')));
  }

  /* ---------- Koi pond ---------- */
  const pond = $('.pond');
  if (pond) {
    const fishEls = $$('.koi', pond);
    let size = pond.clientWidth;
    const fish = fishEls.map((el, i) => ({
      el,
      x: size * (0.3 + i * 0.2),
      y: size * (0.4 + (i % 2) * 0.2),
      a: rand(0, Math.PI * 2),
      speed: 0.9 + i * 0.15,
      tx: 0,
      ty: 0,
    }));
    const foods = [];
    let pointer = null;

    const inside = (x, y) => Math.hypot(x - size / 2, y - size / 2) < size * 0.38;
    function wander(f) {
      do { f.tx = rand(0, size); f.ty = rand(0, size); } while (!inside(f.tx, f.ty));
    }
    fish.forEach(wander);

    const draw = (f) => {
      f.el.style.transform = `translate(${f.x.toFixed(1)}px, ${f.y.toFixed(1)}px) rotate(${f.a.toFixed(3)}rad)`;
    };

    function step() {
      fish.forEach((f, i) => {
        let tx = f.tx;
        let ty = f.ty;
        let speed = f.speed;
        const food = foods[0];
        if (food) { tx = food.x; ty = food.y; speed *= 2.2; }
        else if (pointer) { tx = pointer.x + Math.cos(i * 2.1) * 30; ty = pointer.y + Math.sin(i * 2.1) * 30; speed *= 1.4; }

        const want = Math.atan2(ty - f.y, tx - f.x);
        let diff = want - f.a;
        diff = Math.atan2(Math.sin(diff), Math.cos(diff));
        f.a += clamp(diff, -0.06, 0.06);
        f.x += Math.cos(f.a) * speed;
        f.y += Math.sin(f.a) * speed;

        const dist = Math.hypot(tx - f.x, ty - f.y);
        if (food && dist < 12) {
          food.el.style.opacity = '0';
          setTimeout(() => food.el.remove(), 300);
          foods.shift();
        } else if (!food && !pointer && dist < 20) {
          wander(f);
        }
        draw(f);
      });
      if (running) requestAnimationFrame(step);
    }

    let running = false;
    if (reduceMotion) {
      fish.forEach(draw);
    } else {
      new IntersectionObserver((entries) => {
        const visible = entries[0].isIntersecting;
        if (visible && !running) { running = true; requestAnimationFrame(step); }
        if (!visible) running = false;
      }).observe(pond);
    }

    const local = (e) => {
      const r = pond.getBoundingClientRect();
      return { x: e.clientX - r.left, y: e.clientY - r.top };
    };
    if (finePointer) {
      pond.addEventListener('pointermove', (e) => { pointer = local(e); });
      pond.addEventListener('pointerleave', () => { pointer = null; fish.forEach(wander); });
    }
    pond.addEventListener('click', (e) => {
      const p = local(e);
      pond.classList.add('is-fed');
      const ripple = document.createElement('span');
      ripple.className = 'ripple';
      ripple.style.left = `${p.x}px`;
      ripple.style.top = `${p.y}px`;
      pond.append(ripple);
      ripple.addEventListener('animationend', () => ripple.remove(), { once: true });
      if (reduceMotion) { ripple.remove(); return; }
      const dot = document.createElement('span');
      dot.className = 'food';
      dot.style.left = `${p.x}px`;
      dot.style.top = `${p.y}px`;
      pond.append(dot);
      foods.push({ x: p.x, y: p.y, el: dot });
    });
    window.addEventListener('resize', () => {
      const next = pond.clientWidth;
      const k = next / size;
      fish.forEach((f) => { f.x *= k; f.y *= k; wander(f); });
      size = next;
    });
  }

  /* ---------- Case study letter ---------- */
  const dialog = $('.case');
  const caseBody = $('.case-body');
  let lastTrigger = null;

  function openCase(card) {
    const tpl = document.getElementById(`case-${card.dataset.case}`);
    if (!tpl || !dialog.showModal) return false;
    caseBody.replaceChildren(tpl.content.cloneNode(true));

    const actions = document.createElement('div');
    actions.className = 'case-actions';
    actions.innerHTML = `<a class="stamp-btn" href="${card.href}" target="_blank" rel="noopener">
      <span class="stamp-btn-cn" aria-hidden="true">代码</span><span>View code on GitHub</span></a>`;
    caseBody.append(actions);

    lastTrigger = card;
    dialog.showModal();
    root.classList.add('is-locked');
    $('.case-inner', dialog).scrollTop = 0;
    requestAnimationFrame(() => dialog.classList.add('is-open'));
    return true;
  }

  function closeCase() {
    dialog.classList.remove('is-open');
    root.classList.remove('is-locked');
    setTimeout(() => {
      dialog.close();
      if (lastTrigger) lastTrigger.focus();
    }, reduceMotion ? 0 : 350);
  }

  $$('[data-case]').forEach((card) => {
    card.addEventListener('click', (e) => {
      if (e.metaKey || e.ctrlKey || e.shiftKey) return; // let people open GitHub in a new tab
      if (openCase(card)) e.preventDefault();
    });
  });
  $('.case-close').addEventListener('click', closeCase);
  dialog.addEventListener('cancel', (e) => { e.preventDefault(); closeCase(); });
  dialog.addEventListener('click', (e) => { if (e.target === dialog) closeCase(); });

  /* ---------- Copy email ---------- */
  $$('[data-copy]').forEach((btn) => {
    btn.addEventListener('click', async () => {
      try {
        await navigator.clipboard.writeText(btn.dataset.copy);
        showToast('<span class="cn">好</span>Email copied', 2000);
      } catch {
        showToast(btn.dataset.copy, 2600);
      }
    });
  });

  /* ---------- Local time in the Philippines ---------- */
  const clock = $('[data-clock]');
  if (clock) {
    const fmt = new Intl.DateTimeFormat('en-PH', { hour: 'numeric', minute: '2-digit', timeZone: 'Asia/Manila' });
    const tick = () => { clock.textContent = `${fmt.format(new Date())} local time`; };
    tick();
    setInterval(tick, 30000);
  }
})();
