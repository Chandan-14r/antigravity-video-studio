#!/usr/bin/env bash
set -euo pipefail

# Antigravity Video Studio — macOS / Linux Installer
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PLUGIN_DIR="$HOME/.gemini/config/plugins/video-creation-toolkit"
SKILLS_DIR="$HOME/.gemini/config/skills"
MCPS_DIR="$HOME/.gemini/antigravity/video-studio-mcps"
MCP_CONFIG="$HOME/.gemini/config/mcp_config.json"

echo "=== [1/5] Checking prerequisites ==="
for cmd in node npm npx git uv uvx ffmpeg ffprobe; do
  if command -v "$cmd" >/dev/null 2>&1; then
    echo "  [OK] $cmd -> $(command -v "$cmd")"
  else
    echo "  [MISSING] $cmd"
  fi
done

mkdir -p "$(dirname "$PLUGIN_DIR")" "$SKILLS_DIR" "$MCPS_DIR"

echo "=== [2/5] Installing Video Creation Toolkit plugin ==="
[ -d "$PLUGIN_DIR" ] || git clone --depth 1 https://github.com/Domush/antigravity-plugin-video-creation-toolkit.git "$PLUGIN_DIR"

echo "=== [3/5] Cloning companion repos ==="
clone_if_missing() {
  local name="$1" url="$2"
  [ -d "$MCPS_DIR/$name" ] || git clone --depth 1 "$url" "$MCPS_DIR/$name"
}
clone_if_missing manim-mcp-server https://github.com/abhiemj/manim-mcp-server.git
clone_if_missing local-voice-mcp  https://github.com/GodfatherTHR/local-voice-mcp.git
clone_if_missing video-shotcraft  https://github.com/Vincentwei1021/video-shotcraft.git
clone_if_missing brag             https://github.com/latent-spaces/brag.git
clone_if_missing faceless-shorts  https://github.com/Danyal-Ahmad/faceless-short-standalone.git
clone_if_missing mcp-for-blender  https://github.com/ahujasid/mcp-for-blender.git

echo "=== [4/5] Installing skills ==="
for s in video-studio-director code-film blender-mcp; do
  rm -rf "$SKILLS_DIR/$s"
  cp -R "$REPO_ROOT/skills/$s" "$SKILLS_DIR/$s"
done
cp -R "$MCPS_DIR/brag/skills/brag" "$SKILLS_DIR/brag"
cp -R "$MCPS_DIR/brag/skills/brag-slim" "$SKILLS_DIR/brag-slim"
cp -R "$MCPS_DIR/video-shotcraft" "$SKILLS_DIR/video-shotcraft"
cp -R "$MCPS_DIR/faceless-shorts" "$SKILLS_DIR/faceless-shorts"
mkdir -p "$SKILLS_DIR/3d-web-experience"
curl -fsSL "https://raw.githubusercontent.com/davila7/claude-code-templates/main/cli-tool/components/skills/creative-design/3d-web-experience/SKILL.md" -o "$SKILLS_DIR/3d-web-experience/SKILL.md"

echo "=== [5/5] Creating Python 3.12 virtual environments ==="
uv python install 3.12
uv venv --python 3.12 "$MCPS_DIR/manim-mcp-server/.venv"
uv pip install --python "$MCPS_DIR/manim-mcp-server/.venv/bin/python" manim "mcp[cli]>=1.20,<2"

uv venv --python 3.12 "$MCPS_DIR/vct-venv"
uv pip install --python "$MCPS_DIR/vct-venv/bin/python" -r "$PLUGIN_DIR/tools/python/requirements.txt"

uv venv --python 3.12 "$MCPS_DIR/local-voice-mcp/.venv"
uv pip install --python "$MCPS_DIR/local-voice-mcp/.venv/bin/python" -r "$MCPS_DIR/local-voice-mcp/requirements.txt"

echo "Done! See config/mcp_config.example.json to merge MCP servers into $MCP_CONFIG."
