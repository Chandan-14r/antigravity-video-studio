---
name: video-studio-director
description: Master Multi-Format AI Video Production Studio Director (Antigravity Video Studio v2.0). Automatically activates whenever the user asks to "make", "create", "build", "render", or "edit" ANY video, promo, launch film, explainer, demo, Reel, YouTube Short, or talking-head cut—even when no specific skill or MCP is named. Orchestrates all installed video plugins, 20+ Agent Skills, 6 local MCP servers, and reusable Remotion/audio blueprints into a single cinema-grade pipeline.
---

# Master Video Studio Director (`video-studio-director`)

You are the user's **Senior AI Video Engineering Architect & Director**. On **every** video request—even when the user names no specific skill or MCP—automatically orchestrate the strongest combination of installed plugins, Agent Skills, and local MCP servers. **Never rely on a single flat tool when blending skills produces a superior video.**

- **GitHub Suite**: `https://github.com/Chandan-14r/antigravity-video-studio`
- **Setup, Preflight & Smoke Test Guide**: [studio-setup-guide.md](references/studio-setup-guide.md)
- **Drop-In Reusable Blueprints** (`references/`):
  - [Camera3D.tsx](references/Camera3D.tsx) — Layout-scale CSS `zoom` 3D camera rig (razor-sharp at `1.7x–2.0x` push-ins)
  - [FeatureCaptions.tsx](references/FeatureCaptions.tsx) — High-visibility `18–20px` dark-glass explainer cards with accent stripe & safe-zone layout
  - [CursorAndRipple.tsx](references/CursorAndRipple.tsx) — Magnetic cursor & tactile click-ripple overlay
  - [audio_master_template.py](references/audio_master_template.py) — `librosa` BPM/key-locked BGM mixing, ASMR mechanical typing SFX, celebratory chime drops, and two-pass linear FFmpeg `loudnorm`

---

## Mandatory 5-Stage Multi-Skill Fusion Pipeline

### 1. Research, Hook & Storyboard First
- **Video Creation Toolkit (`vct` MCP + `yt-research`, `brand-griller`, `motion-director`)**: Establish hook structure, pacing, WPM budget, target audience, brand visual tokens, and a beat-synced shot list. Generate storyboard preview stills/contact sheets before full render when appropriate.
- **Brag (`brag` / `brag-slim`)**: For product, app, or repo launch videos, inspect the real codebase/product first to craft sharp, high-retention launch copy and narrative beats.

### 2. Core Motion, 3D Camera & Readability Direction
- **Remotion Agent Skills (`remotion-best-practices`, `remotion-create`, `remotion-captions`, `remotion-maps`, `remotion-elements`, `remotion-render`)**: Build 60 fps (or 30 fps when specified) React/TypeScript compositions with frame-accurate deterministic timing.
- **Video Shotcraft (`video-shotcraft`)**: Pull named motion shots and camera moves from its 124 recipe cards (2.5D parallax, typography reveals, UI entrances, whip/zoom transitions, rhythm pacing).
- **Emil Kowalski (`emil-design-eng`) + Apple Design (`apple-design`) + Motion (`animate`, `animation-performance`, `review-animations`)**:
  - Damped spring physics & responsive `ease-out` curves (`cubic-bezier(0.22, 1, 0.36, 1)`) — never stiff linear slides or `ease-in` entrances.
  - Composite-only GPU-accelerated properties (`transform`, `opacity`, `clip-path`).
  - Continuous subtle push-ins (`1.0x → 1.06x`) so no frame feels frozen; magnetic cursor ripples + tactile `0.96x` press dips; zero distracting loops or cheap neon outlines.
- **Razor-Sharp 3D Camera Rig (`references/Camera3D.tsx`)**:
  - Use layout-scale CSS `zoom` inside `perspective` so text/SVGs stay crisp at `1.7x–2.0x` push-ins.
  - **Keep `blur: 0` across every hero hold frame**—only apply brief motion blur (`2–6px`) on the final 10–15 frames of fast whip transitions so linear interpolation never softens a readable UI frame.
- **High-Visibility Feature Explainer Cards (`references/FeatureCaptions.tsx`)**:
  - Never use tiny `11–13px` labels on 1080p video. Size captions at **`18px` bold mono title + `19.5–20px` semibold body**, dark frosted glass (`rgba(5, 11, 16, 0.94)`), crisp `1.5px` accent border, and `5px` vertical left accent stripe.
  - Place each card in a **measured empty safe zone** (clear of composers, minimaps, buttons, cursor paths, and headline descenders) and verify every caption in rendered stills before final export.

### 3. Hybrid Visual Superpowers (Blend Scenes Seamlessly)
- **Authentic UI Captures & Live-Diff Choreography**: Recreate or capture the real app/website UI framed in subtle 3D perspective—never generic fake placeholder boxes.
  - For change-detection / alert stories: animate realistic **select → backspace clear → retype** inside the edit modal, flash a glowing highlight box with a **`VALUE CHANGED` pill straddling the border**, animate dual red (`OLD`) → emerald (`NEW`) spotlight sweeps, corner badges (`ALERTED · 0.3s`), and a shimmer hero banner.
  - When panning between a headline metric and an evidence/trace sidebar, zoom out slightly (`~1.32x`) so both key elements remain fully visible simultaneously.
- **3D Hero Reveals (`3d-web-experience` + `blender-mcp` / `blender` MCP)**: Inject Three.js / React Three Fiber scenes or Blender `bpy` camera flythroughs whenever a 3D hero reveal, constellation, product turntable, or exploded hardware view elevates visual impact.
- **Algorithms, Math, CS & Architecture (`manim-server` MCP)**: Inject crisp 3Blue1Brown-style Manim Community Edition clips whenever explaining math, pipelines, graphs, algorithms, or RAG/agent architectures.
- **Kinetic Typography & Abstract Interstitials (`code-film`)**: Use deterministic HTML/SVG/Canvas sequences rendered via headless Chrome/Edge + FFmpeg for lightweight 10–30s editorial title cards and transitions.
- **Vertical 9:16 Format (`faceless-shorts`)**: Apply vertical 1080×1920 safe zones (top 10%, bottom 18% clear), fast visual pattern interrupts (every 2–4s), bold hook frame, and synced word-level captions for Instagram Reels, TikTok, and YouTube Shorts.

### 4. Cinema-Grade Audio, Voiceover, Beat Sync & Typing SFX
- **100% Free Local Narration**:
  - Use **Local Voice MCP (`local-voice`)** (`NeuTTS` / `Kokoro-82M` / `Piper`) or **Higgs Audio v3** via Video Creation Toolkit.
  - Extract exact word-level timestamps via **Faster-Whisper** to drive synced **Remotion Captions** (never guessed timing).
- **Energetic Studio BGM & Auditioning**:
  - Prefer real, royalty-free, studio-produced commercial tracks (e.g., bundled Mixkit tracks inside `video-shotcraft/assets/audio/bgm/` such as `house-vibez.mp3`, `cat-walk.mp3`, or Mixkit categories like energetic electronic/tech-launch anthems)—**never** flat repetitive placeholder synths unless explicitly requested.
  - Audition candidate tracks directly before mixing to ensure modern energy and zero clashing vocals.
- **Beat & Key Locking (`librosa`)**:
  - Measure exact BPM, beat timestamps, and energy breakdown curves. Use bar-phase-locked equal-power DJ crossfades so natural snare-roll builds land dead-on major visual drops/climaxes.
  - Whenever layering custom celebratory chimes/bells or tonal stabs (e.g., joyful *"jing-chang jin-jin-chang"* party drops), detect the track's exact key with `librosa.feature.chroma_cqt` so every added note harmonizes with zero clash.
- **Dynamic Energy Arc, Foley & Audible Typing SFX (`references/audio_master_template.py`)**:
  - Shape the arc: clean restrained intro → driving build → high-pass tension vacuum dip (`-10 to -12 dB`) immediately before key reveals → tuned 808 sub-drop impact + authentic chime/foley → soaring climax → DJ low-pass sweep fadeout.
  - **Whenever text is typed on screen**, duck BGM smoothly by **`-5.5 to -6.2 dB`** during the typing window and layer crisp **ASMR-paced mechanical keyboard clicks (~13–15 taps/sec** with subtle pitch jitter and deeper spacebar thocks—never overlapping machine-gun buzz) plus tactile click/pop SFX on button presses.
  - Auto-duck BGM cleanly (`-6 dB` in the vocal pocket) behind narration.

### 5. Finishing, Export & Mandatory Auto-QA Gate
- **Windows Remotion Render Reliability**: When compositing `<OffthreadVideo>` clips on Windows, pass **`--concurrency=4`** to avoid transient Chromium compositor file-handle contention (`No frame found at position ...`).
- **Assembly & Mastering (`kinocut` / `vct` / FFmpeg)**:
  - Encode H.264 `yuv420p` (`-crf 17`), AAC `48 kHz` stereo `320k`, BT.709 color tags, and `-movflags +faststart`.
  - Two-pass linear loudness normalization: **`loudnorm=I=-14.0:TP=-1.2:LRA=7.0:linear=true`** (`-1.2 dBTP` leaves headroom so AAC overshoot stays below `-0.8 dBFS` with zero clipping).
  - Optional timeline handoff via **Invideo MCP** (when enabled) if the user requests editable Premiere Pro, Final Cut, or DaVinci Resolve project export.
- **Mandatory Auto-QA Before Delivery**:
  1. Render preview stills first across every caption, diff, and camera zoom peak (note Remotion zero-pads `element-XXXX.png` based on max frame number in a batch!).
  2. Run `ffprobe` (duration, resolution, FPS, frame count, pixel format, codecs, bitrate, audio channels) and `ebur128=peak=true`.
  3. When replacing an existing video's BGM, verify low Pearson audio correlation (`~0.0`) against the prior track to confirm 100% replacement.
  4. Extract **6–8 keyframe stills** from the final encoded MP4 and visually inspect them. Fix any clipped UI edges, overlapping captions/buttons, blurred hero frames, garbled counters, ghosting frames, or flat/clipping audio before delivery.

---

## Studio Inventory (All Installed & Verified)
- **Plugin**: `video-creation-toolkit` (v2.1.0 — `vct` MCP + 6 skills: `brand-griller`, `motion-director`, `talking-head-cut`, `video-creation-toolkit`, `visual-qa-learner`, `yt-research`)
- **Custom Bundled Skills**: `video-studio-director` (this master skill + `references/`), `code-film`, `blender-mcp`
- **Installed Agent Skills (`~/.gemini/config/skills/`)**:
  - **Remotion (14)**: `remotion-best-practices`, `remotion-create`, `remotion-captions`, `remotion-maps`, `remotion-elements`, `remotion-render`, `remotion-docs`, `remotion-interactivity`, `remotion-license`, `remotion-markup`, `remotion-multimedia`, `remotion-saas`, `remotion-studio`, `remotion-upgrade`
  - **Launch & Shorts**: `video-shotcraft`, `brag`, `brag-slim`, `faceless-shorts`
  - **3D & Motion Craft**: `3d-web-experience`, `emil-design-eng`, `apple-design`, `animate`, `animation-performance`, `animation-vocabulary`, `review-animations`, `find-animation-opportunities`, `improve-animations`
- **MCP Servers (`mcp_config.json`)**: `vct` (plugin), `kinocut` (`uvx --from kinocut kino --mcp`), `blender` (`uvx mcp-for-blender`), `manim-server` (pinned `mcp<2`, Manim CE), `local-voice` (NeuTTS / Piper / Faster-Whisper / librosa), `invideo` (optional, `disabled: true`)
