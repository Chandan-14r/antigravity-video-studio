---
name: blender-mcp
description: Control Blender 3D via MCP for Blender (ahujasid/mcp-for-blender) to execute bpy Python scripts, build procedural 3D hero scenes, animate camera flythroughs, configure PBR lighting/HDRIs, and capture viewport or headless Cycles/EEVEE renders for video production.
---

# Blender MCP Workflow (`mcp-for-blender`)

Use this skill whenever a video needs a 3D hero reveal, exploded hardware animation, architectural flythrough, product turntable, or physical CGI shot.

## Prerequisites & Connection

- **MCP Server**: `blender` configured via `uvx mcp-for-blender` in `mcp_config.json`.
- **Blender Add-on**: `<HOME>/.gemini/antigravity/video-studio-mcps/mcp-for-blender/addon.py` installed in Blender (`Edit → Preferences → Add-ons → Install…` → enable **Blender MCP** → sidebar `N` → **BlenderMCP** → **Connect to Claude/MCP** on port `9876`).
- **Headless Fallback**: When Blender is installed without an active GUI socket, run `blender --background --python script.py` to render PNG sequences directly into the project's render folder.

## Best Practices for Video Shots

1. **Frame Rate & Color**: Match the master video FPS (30 or 60) and set View Transform to **AgX** (or **Filmic** on Blender 3.x) for clean highlight roll-off.
2. **Smooth Camera Moves**: Animate cameras along Bezier curves or with **ease-out** F-curve handles. Avoid linear camera pans. Use subtle depth of field (`f-stop 2.8–4.0`) focused on the hero object.
3. **Three-Point + Rim Lighting**: Key area light (warm or neutral), soft fill light, and a crisp rim light separating the subject from a dark studio cyclorama.
4. **Fast Iteration**: Capture viewport preview screenshots via MCP **before** committing to full animation renders. Use **EEVEE Next** for fast motion previews and **Cycles** (with denoising enabled) for hero finals.
5. **Alpha Compositing**: When overlaying 3D elements on top of Remotion or HyperFrames scenes, render with `scene.render.film_transparent = True` and output PNG RGBA sequences.
6. **Non-Destructive Scripting**: Keep each scene script idempotent (clear temporary objects or build inside a dedicated collection) and save `.blend` checkpoints so shots can be tweaked without rebuilding.
