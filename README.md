<div align="center">

<img src="assets/hero-banner.jpg" alt="Antigravity Video Studio" width="100%" />

# 🎬 Antigravity Video Studio

**The 100% Free, Local-First, Multi-Format AI Video Production Studio for Google Antigravity.**

One installer. **20+ Agent Skills.** **6 Local MCP Servers.** **Zero Paid Video-Model APIs.**

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Google Antigravity](https://img.shields.io/badge/Google%20Antigravity-Native%20Studio-6366f1.svg)](#quick-start)
[![Remotion + HyperFrames](https://img.shields.io/badge/Engines-Remotion%20%7C%20HyperFrames%20%7C%20Manim%20%7C%20Blender-0ea5e9.svg)](#what-gets-installed)
[![Cost: $0](https://img.shields.io/badge/API%20Cost-%240%20Local--First-10b981.svg)](#quick-start)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-f59e0b.svg)](https://github.com/Chandan-14r/antigravity-video-studio/pulls)

</div>

---

## Why This Exists

Most AI video workflows either burn paid API credits or lock you into a single flat tool. **Antigravity Video Studio** wires the best open-source video plugins, motion-design skills, 3D engines, math animators, and local voice/transcription MCP servers into one unified **`video-studio-director`** skill.

Whenever you ask Antigravity to **make, create, build, render, or edit *any* video**, the director automatically fuses the strongest tools for each shot—no manual switching, no cloud subscriptions, no watermarked slop.

---

## Architecture — 5-Stage Multi-Skill Fusion Pipeline

<img src="assets/pipeline-architecture.jpg" alt="5-Stage AI Video Production Pipeline" width="100%" />

1. **Research, Hook & Storyboard** — **Video Creation Toolkit** + **Brag** inspect your repo/product, lock visual tokens, craft punchy hooks, and build a beat-synced shot list.
2. **Core Motion & Camera Direction** — **Remotion Agent Skills** (60 fps React compositions) + **Video Shotcraft** (124 recipe cards) + **Emil Kowalski & Apple Design** (damped springs, composite-only GPU transforms, zero stiff linear slides).
3. **Hybrid Visual Superpowers** — Blend authentic **3D-framed UI captures**, **Three.js / React Three Fiber** (`3d-web-experience`), **Blender CGI** (`blender-mcp`), **Manim CE** math/CS explainers, **Code Film** HTML/Canvas interstitials, and **Faceless Shorts** 9:16 vertical layouts.
4. **Local Voice, Captions & Beat Sync** — Zero-cost local narration (`local-voice-mcp`: NeuTTS / Piper / Faster-Whisper) or **Higgs Audio v3**, word-level synced **Remotion Captions**, **`librosa` beat-sync**, dynamic BGM energy arc with `-6 dB` vocal-pocket ducking, and subtle UI foley SFX.
5. **Mastering & Mandatory Auto-QA** — **`kinocut`** / FFmpeg two-pass loudness normalization (`-14 LUFS`, `-1.0 dBTP`, BT.709 H.264), optional **Invideo MCP** export (Premiere/Final Cut/Resolve), plus mandatory `ffprobe`/`ebur128` checks and **6–8 keyframe visual inspection** before delivery.

---

## Supported Output Formats

<img src="assets/formats-showcase.jpg" alt="Multi-Format Video Showcase" width="100%" />

| Format | Primary Stack |
| :--- | :--- |
| **Product Launch Films (16:9)** | `brag` + `remotion-*` + `video-shotcraft` + `emil-design-eng` + `apple-design` |
| **Reels / TikTok / YouTube Shorts (9:16)** | `faceless-shorts` + `local-voice` + `remotion-captions` + `librosa` beat sync |
| **3D CGI & Product Flythroughs** | `blender-mcp` (`mcp-for-blender`) + `3d-web-experience` (Three.js / R3F) |
| **Math, CS & Architecture Explainers** | `manim-server` (Manim CE 3Blue1Brown-style) + `code-film` |
| **Kinetic Typography & Interstitials** | `code-film` (deterministic HTML/SVG/Canvas → headless Chrome/Edge → FFmpeg) |
| **Talking-Head Rough Cuts** | `video-creation-toolkit` (`talking-head-cut`, local Whisper silence/retake removal) |

---

## Quick Start

### Prerequisites
- **Node.js 22+** & `npm`/`npx`
- **Python 3.12** (auto-installed via `uv` if missing)
- **`uv` / `uvx`**
- **FFmpeg & `ffprobe`** on `PATH`
- **Chrome or Edge** (for HTML / HyperFrames / Code Film capture)
- *Optional:* **Blender** (`winget install BlenderFoundation.Blender`), **LaTeX/MiKTeX** (only for Manim `MathTex`)

### Windows (One Command)

```powershell
git clone https://github.com/Chandan-14r/antigravity-video-studio.git
cd antigravity-video-studio
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

### macOS / Linux

```bash
git clone https://github.com/Chandan-14r/antigravity-video-studio.git
cd antigravity-video-studio
bash ./scripts/install.sh
```

Then **restart/reload Google Antigravity** so the `video-creation-toolkit` plugin, all skills, and all MCP servers activate.

> **Gotcha fixed automatically:** `manim-mcp-server` uses the v1 `FastMCP` API, which was removed in `mcp>=2`. Both installers automatically pin `"mcp[cli]>=1.20,<2"` inside `manim-mcp-server/.venv`.

---

## What Gets Installed

### Bundled Custom Skills (`skills/`)
- **[`video-studio-director`](skills/video-studio-director/SKILL.md)** — Master auto-activating multi-skill orchestrator (v2.0) with reusable `references/` blueprints (`Camera3D.tsx`, `FeatureCaptions.tsx`, `CursorAndRipple.tsx`, `audio_master_template.py`, and `studio-setup-guide.md`).
- **[`code-film`](skills/code-film/SKILL.md)** — Deterministic 10–30s HTML/SVG/Canvas → MP4 workflow.
- **[`blender-mcp`](skills/blender-mcp/SKILL.md)** — `bpy` scripting, lighting, camera flythroughs, and alpha compositing.

### Upstream Plugins & Skills Wired Automatically
- **Plugin**: [`Domush/antigravity-plugin-video-creation-toolkit`](https://github.com/Domush/antigravity-plugin-video-creation-toolkit) (`vct` MCP + 6 skills + QC Studio sidecar)
- **Remotion**: [`remotion-dev/skills`](https://github.com/remotion-dev/skills) (14 skills)
- **Shotcraft**: [`Vincentwei1021/video-shotcraft`](https://github.com/Vincentwei1021/video-shotcraft) (124 motion recipe cards)
- **Launch Copy**: [`latent-spaces/brag`](https://github.com/latent-spaces/brag) (`brag` + `brag-slim`)
- **Vertical Shorts**: [`Danyal-Ahmad/faceless-short-standalone`](https://github.com/Danyal-Ahmad/faceless-short-standalone)
- **3D Web**: [`davila7/claude-code-templates`](https://github.com/davila7/claude-code-templates) (`3d-web-experience`)
- **Motion Craft**: `emil-design-eng` & `apple-design` (deduplicated cleanly if already installed)

### MCP Servers (`config/mcp_config.example.json`)
| Server | Purpose | Cost |
| :--- | :--- | :---: |
| **`vct`** | Bundled plugin MCP (research, scripts, Higgs Audio v3, beat sync, QA) | Free / Local |
| **`kinocut`** | Guardrailed FFmpeg + HyperFrames/Remotion editing (`uvx --from kinocut kino --mcp`) | Free / Local |
| **`manim-server`** | [`abhiemj/manim-mcp-server`](https://github.com/abhiemj/manim-mcp-server) (Manim CE 3Blue1Brown clips) | Free / Local |
| **`local-voice`** | [`GodfatherTHR/local-voice-mcp`](https://github.com/GodfatherTHR/local-voice-mcp) (NeuTTS / Piper / Faster-Whisper) | Free / Local |
| **`blender`** | [`ahujasid/mcp-for-blender`](https://github.com/ahujasid/mcp-for-blender) (`uvx mcp-for-blender`) | Free / Local |
| **`invideo`** | Remote cloud timeline handoff (`disabled: true` by default) | Optional |

---

## Try This Prompt

After reloading Antigravity, paste:

> `"Make a 15-second 9:16 launch Reel for a local AI coding assistant: hook with kinetic typography, explain a 3-step RAG pipeline with a quick animation, show a crisp 3D-framed UI card, add upbeat local narration with synced word captions, beat-sync the cuts, and run the full frame + loudness QA gate."`

---

## Credits

This project orchestrates the awesome open-source work of:
- [Domush](https://github.com/Domush/antigravity-plugin-video-creation-toolkit) • [Remotion](https://github.com/remotion-dev/skills) • [Vincentwei1021](https://github.com/Vincentwei1021/video-shotcraft) • [latent-spaces](https://github.com/latent-spaces/brag) • [Danyal-Ahmad](https://github.com/Danyal-Ahmad/faceless-short-standalone) • [KyaniteLabs](https://github.com/KyaniteLabs/kinocut) • [ahujasid](https://github.com/ahujasid/mcp-for-blender) • [abhiemj](https://github.com/abhiemj/manim-mcp-server) • [GodfatherTHR](https://github.com/GodfatherTHR/local-voice-mcp) • [davila7](https://github.com/davila7/claude-code-templates)

---

## License

MIT © [Chandan-14r](https://github.com/Chandan-14r)
