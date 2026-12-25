---
name: code-film
description: Create 10–30 second code-only animated short films, kinetic typography reels, and abstract interstitials using HTML/SVG/Canvas rendered directly to MP4 via headless Chrome/Edge + FFmpeg with zero paid video-model API. Use when building crisp geometric motion, algorithmic art, editorial title sequences, or lightweight interstitial clips.
---

# Code Film — Deterministic HTML/SVG/Canvas → MP4

Build 10–30 second short films, title sequences, and kinetic interstitials purely in code (HTML + CSS + SVG + Canvas 2D/WebGL), captured deterministically frame-by-frame via headless Chrome/Edge CDP and encoded to H.264 MP4 with FFmpeg. Zero paid video-model APIs required.

## Core Principles

1. **Deterministic Clock (`window.__setFrame(frameIndex, fps)`)**: Never use `requestAnimationFrame` delta drift or `Date.now()` for final capture. Drive every animation state strictly from `t = frameIndex / fps` so every frame is reproducible at 30 or 60 fps.
2. **Composite-Only Motion**: Animate `transform`, `opacity`, `clip-path`, or Canvas draws. Avoid animating `box-shadow`, `filter: blur()` on large DOM layers, or layout-thrashing properties.
3. **Physical Easing**: Use damped spring math or crisp `cubic-bezier(0.22, 1, 0.36, 1)` ease-out curves for entrances; never linear slides for hero typography or cards.
4. **Typography & Safe Zones**: Load crisp local/system or bundled fonts cleanly before frame 0 (`await document.fonts.ready`). Keep essential text inside the 90% title-safe zone (and for 9:16 vertical, keep bottom 18% and top 10% clear for platform UI overlays).
5. **Color & Contrast**: Target WCAG AA+ legibility. Encode output with BT.709 color tags (`-colorspace bt709 -color_primaries bt709 -color_trc bt709 -pix_fmt yuv420p`) so colors match Chrome identically.

## Standard Pipeline

1. **Single-file Scene (`scene.html`)**: Fixed canvas (`1920x1080` landscape or `1080x1920` vertical), exposing:
   ```js
   window.__durationSec = 12;
   window.__fps = 60;
   window.__renderFrame = (t) => { /* pure function of t in seconds */ };
   ```
2. **Frame Capture**: Use Video Creation Toolkit's `tools/node/browser_capture.mjs` (or headless Chrome/Edge CDP screenshot stream) to render PNG frames cleanly to a temp folder.
3. **FFmpeg Encode**:
   ```bash
   ffmpeg -y -framerate 60 -i frames/frame_%05d.png \
     -c:v libx264 -preset medium -crf 18 -pix_fmt yuv420p \
     -colorspace bt709 -color_primaries bt709 -color_trc bt709 \
     -movflags +faststart out.mp4
   ```
4. **QA Gate**: Extract 6–8 keyframes with FFmpeg and inspect for clipping, overflow, font fallback, blank first frames, or jagged motion before handing off.
