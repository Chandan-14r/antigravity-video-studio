# Antigravity Video Studio — Setup, Preflight & Smoke Test Reference

Repository: `https://github.com/Chandan-14r/antigravity-video-studio`

## One-Command Setup

### Windows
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

---

## 6-Phase Architecture Checklist

### Phase 1 — Prerequisites
- Node.js 22+ & `npm` / `npx`
- Python 3.12 (recommended for all video MCP venvs)
- `uv` / `uvx`
- Git
- `ffmpeg` & `ffprobe` on `PATH`
- Chrome or Edge (for HTML / HyperFrames / Code Film headless capture)
- Manim Community Edition (installed inside `manim-mcp-server/.venv`)
- *Optional*: Blender (`winget install BlenderFoundation.Blender`) for 3D CGI flythroughs
- *Optional*: LaTeX (`pdflatex` / MiKTeX) only for Manim `Tex`/`MathTex`

### Phase 2 — Video Creation Toolkit Plugin
- Source: `https://github.com/Domush/antigravity-plugin-video-creation-toolkit`
- Provides `vct` MCP + 6 skills (`brand-griller`, `motion-director`, `talking-head-cut`, `video-creation-toolkit`, `visual-qa-learner`, `yt-research`)
- Python deps in `vct-venv`: `faster-whisper`, `librosa`, `yt-dlp`, `opencv-python-headless`, `pillow`, `numpy`
- Verify under **Antigravity → Customizations → Plugins**.

### Phase 3 — Agent Skills (`~/.gemini/config/skills/`)
- **Master Director**: `video-studio-director`
- **Remotion (14 skills)**: `npx skills add remotion-dev/skills` (`remotion-best-practices`, `remotion-create`, `remotion-captions`, `remotion-maps`, `remotion-elements`, `remotion-render`, etc.)
- **Product Launch Commercials**: `video-shotcraft` (`Vincentwei1021`), `brag` + `brag-slim` (`latent-spaces`)
- **Vertical 9:16 Reels / Shorts**: `faceless-shorts` (`Danyal-Ahmad`)
- **Code-Only Short Films**: `code-film`
- **Fluid UI Motion & 3D Web**: `emil-design-eng`, `apple-design`, `3d-web-experience` (`davila7/claude-code-templates`)
- **Blender Workflow**: `blender-mcp`

### Phase 4 — MCP Servers (`mcp_config.json`)
```json
{
  "mcpServers": {
    "kinocut": { "command": "uvx", "args": ["--from", "kinocut", "kino", "--mcp"] },
    "blender": { "command": "uvx", "args": ["mcp-for-blender"] },
    "manim-server": {
      "command": "<MANIM_VENV_PYTHON>",
      "args": ["<MANIM_MCP_SERVER>/src/manim_server.py"],
      "env": { "MANIM_EXECUTABLE": "<MANIM_EXECUTABLE>" }
    },
    "local-voice": {
      "command": "<LOCAL_VOICE_VENV_PYTHON>",
      "args": ["<LOCAL_VOICE_MCP>/server.py"]
    },
    "invideo": {
      "command": "npx",
      "args": ["-y", "mcp-remote", "https://mcp.invideo.io/mcp"],
      "disabled": true
    }
  }
}
```
> **Compatibility note:** `manim-mcp-server` uses the v1 `FastMCP` API removed in `mcp>=2`. Pin `"mcp[cli]>=1.20,<2"` inside `manim-mcp-server/.venv`.

### Phase 5 — Master Orchestrator
- `video-studio-director/SKILL.md` auto-activates on any video request and fuses all installed plugins, skills, MCP servers, and reusable `references/` blueprints.

### Phase 6 — Optional Manual Steps & Smoke Test
- Download local voice models once for offline TTS/STT:
  ```powershell
  & "$env:USERPROFILE\.gemini\antigravity\video-studio-mcps\local-voice-mcp\.venv\Scripts\python.exe" "$env:USERPROFILE\.gemini\antigravity\video-studio-mcps\local-voice-mcp\download_models.py"
  ```
- Blender add-on (if using 3D CGI): install `addon.py` from `mcp-for-blender`, then click **Connect** on port `9876`.
- **Multi-Skill Fusion Smoke-Test Prompt**:
  > `"Make a 15-second 9:16 launch Reel for a local AI coding assistant: hook with kinetic typography, explain a 3-step RAG pipeline with a quick animation, show a crisp 3D-framed UI card, add upbeat local narration with synced word captions, beat-sync the cuts, and run the full frame + loudness QA gate."`
