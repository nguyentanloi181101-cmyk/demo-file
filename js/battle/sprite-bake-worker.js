/* Decode, resize and sharpen off the battle thread. */
function sharpen(ctx, w, h) {
    const source = ctx.getImageData(0, 0, w, h);
    const result = ctx.createImageData(w, h);
    const src = source.data, dst = result.data;
    for (let y = 0; y < h; y++) {
      for (let x = 0; x < w; x++) {
        const at = (y * w + x) * 4;
        const left = x ? at - 4 : -1, right = x + 1 < w ? at + 4 : -1;
        const up = y ? at - w * 4 : -1, down = y + 1 < h ? at + w * 4 : -1;
        for (let c = 0; c < 3; c++) {
          dst[at + c] = 1.36 * src[at + c] - .09 * (
            (left < 0 ? 0 : src[left + c]) + (right < 0 ? 0 : src[right + c]) +
            (up < 0 ? 0 : src[up + c]) + (down < 0 ? 0 : src[down + c]));
        }
        dst[at + 3] = src[at + 3];
      }
    }
    ctx.putImageData(result, 0, 0);
}

self.onmessage = async ({ data: { src, cols, rows, w, h } }) => {
  const start = performance.now();
  const frames = [];
  let sheet;
  if (typeof OffscreenCanvas !== 'function' || typeof createImageBitmap !== 'function') {
    self.postMessage({ failed: 'Worker canvas APIs unavailable', unsupported: true });
    return;
  }
  try {
    const response = await fetch(src);
    if (!response.ok) throw new Error(String(response.status));
    const blob = await response.blob();
    sheet = await createImageBitmap(blob);
    const cw = sheet.width / cols, ch = sheet.height / rows;
    const canvas = new OffscreenCanvas(w, h);
    const ctx = canvas.getContext('2d', { colorSpace: 'srgb', willReadFrequently: true });
    ctx.imageSmoothingEnabled = true;
    ctx.imageSmoothingQuality = 'high';
    for (let i = 0; i < cols * rows; i++) {
      ctx.clearRect(0, 0, w, h);
      ctx.drawImage(sheet, (i % cols) * cw, Math.floor(i / cols) * ch, cw, ch, 0, 0, w, h);
      sharpen(ctx, w, h);
      frames.push(await createImageBitmap(canvas));
    }
    self.postMessage({ frames, ms: performance.now() - start }, frames);
  } catch {
    for (const frame of frames) frame.close();
    self.postMessage({ failed: 'Sprite bank could not be baked',
      unsupported: !!sheet });
  } finally {
    sheet?.close();
  }
};
