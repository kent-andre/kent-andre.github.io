/*
 * Tugon motion: small animations on top of the public pages and Check Status.
 * Load with: <script type="module" src="{{ asset('js/tugon-motion.js') }}"></script>
 *
 * Everything here is an extra: the pages already work without it.
 * Plain Web Animations API, no libraries, so nothing extra is downloaded on mobile data.
 * Design rules: transform and opacity only, 200-400ms, one easing curve, and
 * only the small team status dot is allowed to loop.
 */
const EASE = 'cubic-bezier(.2,.8,.2,1)';

/** True when the OS or the resident's Settings toggle asks for less motion. */
function reduced() {
    let r = window.matchMedia('(prefers-reduced-motion: reduce)').matches
        || document.documentElement.classList.contains('reduce-motion');
    try { r = r || localStorage.getItem('pabarang.reduceMotion') === '1'; } catch (e) {}
    return r;
}

/** Runs a short animation unless motion is reduced or the browser has no Web Animations. */
function play(el, keyframes, options = {}) {
    if (!el || reduced() || typeof el.animate !== 'function') { return null; }
    return el.animate(keyframes, { duration: 240, easing: EASE, fill: 'backwards', ...options });
}

const tugonMotion = {
    /** Buttons shrink slightly while held, so a tap on a slow phone still feels registered. */
    pressFeedback(selector) {
        document.querySelectorAll(selector).forEach((el) => {
            el.addEventListener('pointerdown', () => play(el, [{ transform: 'scale(1)' }, { transform: 'scale(.97)' }], { duration: 200, fill: 'forwards' }));
            const release = () => play(el, [{ transform: 'scale(.97)' }, { transform: 'scale(1)' }], { duration: 200 });
            el.addEventListener('pointerup', release);
            el.addEventListener('pointerleave', release);
        });
    },

    /** A short settle when something becomes selected. */
    pop(el) {
        play(el, [{ transform: 'scale(.96)' }, { transform: 'scale(1)' }]);
    },

    /** The "Concern submitted" card rises in. */
    revealCard(el) {
        play(el, [{ opacity: 0, transform: 'translateY(12px)' }, { opacity: 1, transform: 'none' }], { duration: 320 });
    },

    /** The tracking code fades in. Its text stays the real code for copying and screen readers. */
    typeIn(el) {
        play(el, [{ opacity: 0 }, { opacity: 1 }], { duration: 300, delay: 120 });
    },

    /** Copy icon turns into a check. */
    swapIcon(icon) {
        play(icon, [{ opacity: 0, transform: 'scale(.5)' }, { opacity: 1, transform: 'scale(1)' }], { duration: 200 });
    },

    /** Emergency team dot pulses only while the team is responding; status text fades on change. */
    teamStatus() {
        const pulses = new Map();
        const sync = (dot) => {
            let ring = dot.querySelector('.team-ring');
            if (!ring) {
                ring = document.createElement('span');
                ring.className = 'team-ring';
                dot.appendChild(ring);
            }
            pulses.get(dot)?.cancel();
            pulses.delete(dot);
            if (dot.dataset.status === 'responding' && !reduced() && typeof ring.animate === 'function') {
                pulses.set(dot, ring.animate(
                    [{ transform: 'scale(1)', opacity: 0.55 }, { transform: 'scale(2.6)', opacity: 0 }],
                    { duration: 1400, easing: 'ease-out', iterations: Infinity },
                ));
            }
        };
        document.querySelectorAll('[data-team-dot]').forEach((dot) => {
            sync(dot);
            new MutationObserver(() => sync(dot)).observe(dot, { attributes: true, attributeFilter: ['data-status'] });
        });
        document.querySelectorAll('[data-team-text]').forEach((text) => {
            new MutationObserver(() => {
                play(text, [{ opacity: 0, transform: 'translateY(4px)' }, { opacity: 1, transform: 'none' }], { duration: 220 });
            }).observe(text, { childList: true, characterData: true, subtree: true });
        });
    },

    /** Check Status: each reached step dot settles in turn. */
    drawSteps(stepsEl) {
        if (!stepsEl) { return; }
        [...stepsEl.querySelectorAll('.step.done .step-dot, .step.current .step-dot')].forEach((dot, i) => {
            play(dot, [{ opacity: 0, transform: 'scale(.6)' }, { opacity: 1, transform: 'scale(1)' }], { duration: 260, delay: 120 + i * 120 });
        });
    },
};

window.tugonMotion = tugonMotion;

// Page-level wiring. Each block only runs where its elements exist.
if (document.querySelector('.category-pill')) {
    tugonMotion.pressFeedback('.btn-pill');
    document.querySelectorAll('.category-pill .btn-check').forEach((input) => {
        input.addEventListener('change', () => tugonMotion.pop(input.nextElementSibling));
    });
}
if (document.querySelector('[data-team-dot]')) { tugonMotion.teamStatus(); }
