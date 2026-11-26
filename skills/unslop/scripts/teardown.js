// unslop reference teardown: paste into a browser tool's JS runner (or DevTools console)
// on a site you admire. Returns the real design values so you can learn from them
// instead of guessing. Run it at a 1440px-wide viewport.
(() => {
  const pick = (el) => {
    if (!el) return null;
    const c = getComputedStyle(el);
    return {
      tag: el.tagName, text: (el.innerText || '').trim().slice(0, 70),
      font: c.fontFamily.split(',')[0].replace(/"/g, ''), size: c.fontSize, weight: c.fontWeight,
      lineHeight: c.lineHeight, tracking: c.letterSpacing, color: c.color,
    };
  };
  const buttons = [...document.querySelectorAll('a,button')]
    .filter((b) => { const r = b.getBoundingClientRect(); return r.height >= 28 && r.height <= 64 && r.width < 320 && b.innerText.trim(); })
    .slice(0, 4).map((b) => { const c = getComputedStyle(b); return { text: b.innerText.trim().slice(0, 30), height: Math.round(b.getBoundingClientRect().height), radius: c.borderRadius, bg: c.backgroundColor, size: c.fontSize, weight: c.fontWeight }; });
  const all = [...document.querySelectorAll('body *')];
  const sectionBgs = [...new Set([...document.querySelectorAll('section, main > div, body > div > div')]
    .map((s) => getComputedStyle(s).backgroundColor).filter((b) => b !== 'rgba(0, 0, 0, 0)'))].slice(0, 8);
  return {
    url: location.href,
    pageBg: getComputedStyle(document.body).backgroundColor,
    bodyFont: getComputedStyle(document.body).fontFamily.split(',')[0],
    fontsLoaded: [...new Set([...document.fonts].map((f) => f.family))].filter((f) => !/fallback/i.test(f)),
    headings: [...document.querySelectorAll('h1,h2,h3')].slice(0, 10).map(pick),
    paragraphs: [...document.querySelectorAll('p')].filter((p) => p.innerText.length > 50).slice(0, 3).map(pick),
    buttons,
    sectionBackgrounds: sectionBgs,
    motionAndInteractivity: {
      canvases: document.querySelectorAll('canvas').length,
      videos: document.querySelectorAll('video').length,
      stickyElements: all.filter((e) => getComputedStyle(e).position === 'sticky').length,
      lottieOrRive: document.querySelectorAll('lottie-player, dotlottie-player, canvas[data-rive], [class*="rive"]').length,
    },
    images: document.querySelectorAll('img, picture, svg').length,
    pageHeight: document.documentElement.scrollHeight,
  };
})();
