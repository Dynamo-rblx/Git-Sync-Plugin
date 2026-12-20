let timer;
let activeTrigger = null; // 1. Track the currently highlighted trigger

function clearHighlights() {
  activeTrigger = null; // 2. Reset the active trigger when highlights clear
  document
    .querySelectorAll('.nav-highlight')
    .forEach(link => link.classList.remove('nav-highlight'));
}

document.addEventListener('click', event => {
  const trigger = event.target.closest('[data-highlight-pages]');
  if (!trigger) return;

  const pages = new Set(trigger.dataset.highlightPages.trim().split(/\s+/));
  const matchedLinks = [];

  // Find all matching sidebar links first
  document
    .querySelectorAll('[data-slot="sidebar-menu"] a[href]')
    .forEach(link => {
      const path = new URL(link.href).pathname;
      const page = path
        .replace(/\/index\.html$/, '')
        .replace(/\/$/, '')
        .split('/')
        .pop()
        .replace(/\.html$/, '');

      if (pages.has(page)) {
        matchedLinks.push(link);
      }
    });

  // 3. If this trigger is already active and only matches 1 page, navigate to it
  if (activeTrigger === trigger && matchedLinks.length === 1) {
    clearTimeout(timer);
    clearHighlights();
    window.location.href = matchedLinks[0].href;
    return;
  }

  // Otherwise, run the normal highlight behavior
  clearTimeout(timer);
  clearHighlights();

  activeTrigger = trigger; // 4. Save this trigger as active
  matchedLinks.forEach(link => link.classList.add('nav-highlight'));

  timer = setTimeout(clearHighlights, 2000);
});
