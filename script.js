const toggle = document.querySelector('.menu-toggle');
const nav = document.querySelector('.primary-nav');

if (toggle && nav) {
  const closeMenu = () => {
    toggle.setAttribute('aria-expanded', 'false');
    toggle.setAttribute('aria-label', 'Open menu');
    nav.classList.remove('is-open');
  };

  toggle.addEventListener('click', () => {
    const isOpen = toggle.getAttribute('aria-expanded') === 'true';
    toggle.setAttribute('aria-expanded', String(!isOpen));
    toggle.setAttribute('aria-label', isOpen ? 'Open menu' : 'Close menu');
    nav.classList.toggle('is-open', !isOpen);
  });

  nav.querySelectorAll('a').forEach((link) => link.addEventListener('click', closeMenu));
  document.addEventListener('keydown', (event) => {
    if (event.key === 'Escape') closeMenu();
  });
  window.addEventListener('resize', () => {
    if (window.innerWidth > 900) closeMenu();
  });
}

document.getElementById('year').textContent = new Date().getFullYear();

let scrollFrame = 0;
let restoreScrollBehavior = () => {};

function stopAnimatedScroll() {
  cancelAnimationFrame(scrollFrame);
  scrollFrame = 0;
  restoreScrollBehavior();
}

document.addEventListener('click', (event) => {
  if (!(event.target instanceof Element)) return;
  const link = event.target.closest('a[href^="#"]');
  if (!link || event.defaultPrevented || event.button !== 0 || event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;
  const target = document.getElementById(link.hash.slice(1));
  if (!target) return;

  event.preventDefault();
  stopAnimatedScroll();

  const root = document.documentElement;
  const previousBehavior = root.style.scrollBehavior;
  root.style.scrollBehavior = 'auto';
  restoreScrollBehavior = () => {
    root.style.scrollBehavior = previousBehavior;
    restoreScrollBehavior = () => {};
  };

  const start = window.scrollY;
  const offset = parseFloat(getComputedStyle(target).scrollMarginTop) || 0;
  const maxScroll = root.scrollHeight - window.innerHeight;
  const end = Math.max(0, Math.min(start + target.getBoundingClientRect().top - offset, maxScroll));
  const duration = 950;
  const startTime = performance.now();

  function step(now) {
    const progress = Math.min((now - startTime) / duration, 1);
    const eased = 1 - Math.pow(1 - progress, 3);
    window.scrollTo(0, start + (end - start) * eased);
    if (progress < 1) {
      scrollFrame = requestAnimationFrame(step);
    } else {
      stopAnimatedScroll();
      if (location.hash !== link.hash) history.pushState(null, '', link.hash);
    }
  }

  scrollFrame = requestAnimationFrame(step);
});

window.addEventListener('wheel', stopAnimatedScroll, { passive: true });
window.addEventListener('touchstart', stopAnimatedScroll, { passive: true });

