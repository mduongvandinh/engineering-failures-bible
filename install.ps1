# Engineering Failures Bible — Windows Install Script
# Compatible with: Claude Code, Google Antigravity, Cursor, Codex CLI
#
# Usage:
#   .\install.ps1                    # Install all skills for all platforms
#   .\install.ps1 -Platform claude   # Install for Claude Code only
#   .\install.ps1 -Skills rust,go    # Install specific languages only

param(
    [ValidateSet("all", "claude", "antigravity")]
    [string[]]$Platform = @("all"),

    [ValidateSet("all", "rust", "go", "php", "nodejs", "dotnet", "java")]
    [string[]]$Skills = @("all")
)

$ErrorActionPreference = "Stop"

# Directories
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$SkillsSrc = Join-Path $ScriptDir "skills"

$ClaudeDir = Join-Path $env:USERPROFILE ".claude\skills"
$AntigravityDir = Join-Path $env:USERPROFILE ".gemini\antigravity\skills"

# Skill mapping
$SkillMap = @{
    "rust"    = "engineering-failures-rust"
    "go"      = "engineering-failures-go"
    "php"     = "engineering-failures-php"
    "nodejs"  = "engineering-failures-nodejs"
    "dotnet"  = "engineering-failures-dotnet"
    "java"    = "engineering-failures-java-springboot"
}

# Resolve platforms
$Platforms = @()
if ($Platform -contains "all") {
    $Platforms = @("claude", "antigravity")
} else {
    $Platforms = $Platform
}

# Resolve skills
$SelectedSkills = @()
if ($Skills -contains "all") {
    $SelectedSkills = $SkillMap.Values
} else {
    foreach ($s in $Skills) {
        if ($SkillMap.ContainsKey($s)) {
            $SelectedSkills += $SkillMap[$s]
        }
    }
}

Write-Host "========================================" -ForegroundColor Cyan
Write-Host " Engineering Failures Bible - Installer" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Platforms: $($Platforms -join ', ')" -ForegroundColor Green
Write-Host "Skills:    $($SelectedSkills.Count) language(s)" -ForegroundColor Green
Write-Host ""

$installCount = 0

foreach ($p in $Platforms) {
    switch ($p) {
        "claude" {
            $TargetDir = $ClaudeDir
            Write-Host "[Claude Code] Installing to $TargetDir" -ForegroundColor Yellow
        }
        "antigravity" {
            $TargetDir = $AntigravityDir
            Write-Host "[Antigravity] Installing to $TargetDir" -ForegroundColor Yellow
        }
    }

    if (-not (Test-Path $TargetDir)) {
        New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
    }

    foreach ($skill in $SelectedSkills) {
        $Src = Join-Path $SkillsSrc $skill
        $Dest = Join-Path $TargetDir $skill

        if (-not (Test-Path $Src)) {
            Write-Host "  [SKIP] $skill - source not found" -ForegroundColor Red
            continue
        }

        # Remove old installation
        if (Test-Path $Dest) {
            Remove-Item -Recurse -Force $Dest
        }

        # Copy skill folder
        Copy-Item -Recurse -Path $Src -Destination $Dest
        Write-Host "  [OK] $skill" -ForegroundColor Green
        $installCount++
    }
    Write-Host ""
}

Write-Host "========================================" -ForegroundColor Green
Write-Host " Done! Installed $installCount skill(s)." -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Quick start:"
Write-Host "  Claude Code:  /ef-rust, /ef-go, /ef-php, /ef-node, /ef-dotnet, /ef-java"
Write-Host "  Antigravity:  Same commands work automatically"
Write-Host ""
