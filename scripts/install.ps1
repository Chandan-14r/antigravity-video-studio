# Antigravity Video Studio — One-Command Windows Installer (PowerShell 5.1+)
# Sets up the 100% free, local-first multi-format AI video production stack for Google Antigravity.

$ErrorActionPreference = "Continue"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoRoot = Split-Path -Parent $ScriptDir

$PluginDir = "$env:USERPROFILE\.gemini\config\plugins\video-creation-toolkit"
$SkillsDir = "$env:USERPROFILE\.gemini\config\skills"
$McpsDir   = "$env:USERPROFILE\.gemini\antigravity\video-studio-mcps"
$McpConfig = "$env:USERPROFILE\.gemini\config\mcp_config.json"

Write-Host "`n=== [1/6] Preflight Check ===" -ForegroundColor Cyan
foreach ($cmd in @("node", "npm", "npx", "git", "uv", "uvx", "ffmpeg", "ffprobe")) {
    $found = Get-Command $cmd -ErrorAction SilentlyContinue
    if ($found) {
        Write-Host ("  [OK]      {0,-10} {1}" -f $cmd, $found.Source) -ForegroundColor Green
    } else {
        Write-Host ("  [MISSING] {0,-10} Please install and add to PATH." -f $cmd) -ForegroundColor Yellow
    }
}

$py312 = (uv python find 3.12 2>$null)
if (-not $py312) {
    Write-Host "  [INFO] Python 3.12 not found via uv — installing CPython 3.12..." -ForegroundColor Yellow
    uv python install 3.12
    $py312 = (uv python find 3.12)
}
Write-Host ("  [OK]      python3.12 {0}" -f $py312) -ForegroundColor Green

Write-Host "`n=== [2/6] Installing Video Creation Toolkit Plugin ===" -ForegroundColor Cyan
New-Item -ItemType Directory -Force -Path (Split-Path $PluginDir) | Out-Null
if (-not (Test-Path $PluginDir)) {
    git clone --depth 1 https://github.com/Domush/antigravity-plugin-video-creation-toolkit.git $PluginDir
} else {
    Write-Host "  [SKIP] Already installed at $PluginDir" -ForegroundColor DarkGray
}

Write-Host "`n=== [3/6] Cloning Companion Skills & MCP Servers ===" -ForegroundColor Cyan
New-Item -ItemType Directory -Force -Path $McpsDir, $SkillsDir | Out-Null
$repos = @(
    @{ Name = "manim-mcp-server"; Url = "https://github.com/abhiemj/manim-mcp-server.git" },
    @{ Name = "local-voice-mcp";  Url = "https://github.com/GodfatherTHR/local-voice-mcp.git" },
    @{ Name = "video-shotcraft";  Url = "https://github.com/Vincentwei1021/video-shotcraft.git" },
    @{ Name = "brag";             Url = "https://github.com/latent-spaces/brag.git" },
    @{ Name = "faceless-shorts";  Url = "https://github.com/Danyal-Ahmad/faceless-short-standalone.git" },
    @{ Name = "mcp-for-blender";  Url = "https://github.com/ahujasid/mcp-for-blender.git" }
)
foreach ($r in $repos) {
    $dest = Join-Path $McpsDir $r.Name
    if (-not (Test-Path $dest)) {
        Write-Host "  Cloning $($r.Name)..."
        git clone --depth 1 $r.Url $dest
    } else {
        Write-Host "  [SKIP] $($r.Name) already cloned." -ForegroundColor DarkGray
    }
}

Write-Host "`n=== [4/6] Installing Agent Skills into $SkillsDir ===" -ForegroundColor Cyan
# Copy bundled custom skills from this repo
foreach ($s in @("video-studio-director", "code-film", "blender-mcp")) {
    Copy-Item -Path (Join-Path $RepoRoot "skills\$s") -Destination (Join-Path $SkillsDir $s) -Recurse -Force
    Write-Host "  [OK] $s" -ForegroundColor Green
}

# Copy upstream skills
Copy-Item -Path "$McpsDir\brag\skills\brag" -Destination "$SkillsDir\brag" -Recurse -Force
Copy-Item -Path "$McpsDir\brag\skills\brag-slim" -Destination "$SkillsDir\brag-slim" -Recurse -Force
robocopy "$McpsDir\video-shotcraft" "$SkillsDir\video-shotcraft" /E /XD .git /NFL /NDL /NJH /NJS | Out-Null
robocopy "$McpsDir\faceless-shorts" "$SkillsDir\faceless-shorts" /E /XD .git /NFL /NDL /NJH /NJS | Out-Null

# Download 3d-web-experience SKILL.md
New-Item -ItemType Directory -Force -Path "$SkillsDir\3d-web-experience" | Out-Null
Invoke-WebRequest -Uri "https://raw.githubusercontent.com/davila7/claude-code-templates/main/cli-tool/components/skills/creative-design/3d-web-experience/SKILL.md" -OutFile "$SkillsDir\3d-web-experience\SKILL.md" -UseBasicParsing

# Install Remotion Agent Skills into SkillsDir
Push-Location $env:TEMP
npx -y skills add remotion-dev/skills -y
Pop-Location
if (Test-Path "$env:TEMP\.agents\skills") {
    Get-ChildItem "$env:TEMP\.agents\skills" -Directory | ForEach-Object {
        $target = Join-Path $SkillsDir $_.Name
        if (Test-Path $target) { Remove-Item $target -Recurse -Force }
        Move-Item $_.FullName $target -Force
    }
}

Write-Host "`n=== [5/6] Setting Up Python 3.12 Virtual Environments ===" -ForegroundColor Cyan
if (-not (Test-Path "$McpsDir\manim-mcp-server\.venv\Scripts\python.exe")) {
    uv venv --python $py312 "$McpsDir\manim-mcp-server\.venv"
}
# Pin mcp<2 because manim-mcp-server uses FastMCP (v1 API)
uv pip install --python "$McpsDir\manim-mcp-server\.venv\Scripts\python.exe" manim "mcp[cli]>=1.20,<2"

if (-not (Test-Path "$McpsDir\vct-venv\Scripts\python.exe")) {
    uv venv --python $py312 "$McpsDir\vct-venv"
}
uv pip install --python "$McpsDir\vct-venv\Scripts\python.exe" -r "$PluginDir\tools\python\requirements.txt"

if (-not (Test-Path "$McpsDir\local-voice-mcp\.venv\Scripts\python.exe")) {
    uv venv --python $py312 "$McpsDir\local-voice-mcp\.venv"
}
uv pip install --python "$McpsDir\local-voice-mcp\.venv\Scripts\python.exe" -r "$McpsDir\local-voice-mcp\requirements.txt"

Write-Host "`n=== [6/6] Registering MCP Servers in $McpConfig ===" -ForegroundColor Cyan
New-Item -ItemType Directory -Force -Path (Split-Path $McpConfig) | Out-Null
$uvxPath = (Get-Command uvx -ErrorAction SilentlyContinue).Source
if (-not $uvxPath) { $uvxPath = "uvx" }

if (Test-Path $McpConfig) {
    $cfg = Get-Content $McpConfig -Raw | ConvertFrom-Json
} else {
    $cfg = [PSCustomObject]@{ mcpServers = [PSCustomObject]@{} }
}
if (-not $cfg.mcpServers) { $cfg | Add-Member -NotePropertyName mcpServers -NotePropertyValue ([PSCustomObject]@{}) -Force }

$servers = @{
    "kinocut" = @{
        command = $uvxPath
        args    = @("--from", "kinocut", "kino", "--mcp")
    }
    "blender" = @{
        command = $uvxPath
        args    = @("mcp-for-blender")
    }
    "manim-server" = @{
        command = "$McpsDir\manim-mcp-server\.venv\Scripts\python.exe"
        args    = @("$McpsDir\manim-mcp-server\src\manim_server.py")
        env     = @{
            MANIM_EXECUTABLE = "$McpsDir\manim-mcp-server\.venv\Scripts\manim.exe"
        }
    }
    "local-voice" = @{
        command = "$McpsDir\local-voice-mcp\.venv\Scripts\python.exe"
        args    = @("$McpsDir\local-voice-mcp\server.py")
    }
    "invideo" = @{
        command  = "npx"
        args     = @("-y", "mcp-remote", "https://mcp.invideo.io/mcp")
        disabled = $true
    }
}

foreach ($k in $servers.Keys) {
    $cfg.mcpServers | Add-Member -NotePropertyName $k -NotePropertyValue $servers[$k] -Force
}
$cfg | ConvertTo-Json -Depth 10 | Set-Content -Path $McpConfig -Encoding UTF8

Write-Host "`nDone! Reload Google Antigravity to activate all plugins, skills, and MCP servers." -ForegroundColor Green
Write-Host "Optional: download local voice models with:" -ForegroundColor DarkGray
Write-Host "  `"$McpsDir\local-voice-mcp\.venv\Scripts\python.exe`" `"$McpsDir\local-voice-mcp\download_models.py`"" -ForegroundColor DarkGray
