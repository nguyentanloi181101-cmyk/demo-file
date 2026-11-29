(() => {
  const selector = '.item-slot > img';
  const crops = new Map();

  function trim(img) {
    if (!img.complete || !img.naturalWidth || !CSS.supports('object-view-box', 'inset(1px)')) return;
    const src = img.currentSrc || img.src;
    if (!crops.has(src)) {
      let crop = '';
      try {
        const canvas = document.createElement('canvas');
        const w = canvas.width = img.naturalWidth, h = canvas.height = img.naturalHeight;
        const ctx = canvas.getContext('2d', { willReadFrequently: true });
        ctx.drawImage(img, 0, 0);
        const alpha = ctx.getImageData(0, 0, w, h).data;
        let left = w, top = h, right = -1, bottom = -1;
        for (let y = 0; y < h; y++) {
          for (let x = 0; x < w; x++) {
            if (!alpha[(y * w + x) * 4 + 3]) continue;
            left = Math.min(left, x);
            right = Math.max(right, x);
            top = Math.min(top, y);
            bottom = Math.max(bottom, y);
          }
        }
        if (right >= left && bottom >= top && (left || top || right < w - 1 || bottom < h - 1)) {
          crop = `inset(${top}px ${w - 1 - right}px ${h - 1 - bottom}px ${left}px)`;
        }
      } catch {
        // Images whose pixels are unavailable to Canvas keep their original viewport.
      }
      if (crops.size >= 256) crops.delete(crops.keys().next().value);
      crops.set(src, crop);
    }
    img.style.setProperty('object-view-box', crops.get(src));
  }

  document.addEventListener('load', event => {
    if (event.target instanceof HTMLImageElement && event.target.matches(selector)) trim(event.target);
  }, true);

  const observer = new MutationObserver(records => {
    for (const { addedNodes } of records) {
      for (const node of addedNodes) {
        if (!(node instanceof Element)) continue;
        if (node.matches(selector)) trim(node);
        node.querySelectorAll(selector).forEach(trim);
      }
    }
  });
  observer.observe(document.body, { childList: true, subtree: true });

  window.itemSlotHTML = (icon, className = '') =>
    `<span class="item-slot ${className}">${icon || ''}</span>`;
  window.itemQuantityHTML = (quantity, suffix = '') =>
    `<span class="item-quantity">x${quantity}${suffix}</span>`;
})();
