param(
  [ValidateSet("claude", "antigravity", "both", "")]
  [string]$Target = "",
  [string[]]$Skills = @("all"),
  [switch]$DryRun,
  [switch]$Force
)

$ErrorActionPreference = "Stop"
$RepoRoot = $PSScriptRoot
$SkillsDir = Join-Path $RepoRoot "skills"
$HomeBase = if ($env:HOME -and $env:HOME.Trim()) { $env:HOME } else { $env:USERPROFILE }

if ([string]::IsNullOrWhiteSpace($Target)) {
  if ([Environment]::UserInteractive -and -not [Console]::IsInputRedirected) {
    $choice = Read-Host "Select target: 1) Antigravity  2) Claude Code  3) Both [3]"
    if ([string]::IsNullOrWhiteSpace($choice)) { $choice = "3" }
    switch ($choice) {
      "1" { $Target = "antigravity" }
      "2" { $Target = "claude" }
      "3" { $Target = "both" }
      default { throw "Invalid choice: $choice" }
    }
  } else {
    $Target = "both"
  }
}

$Dests = @()
switch ($Target) {
  "antigravity" { $Dests += (Join-Path $HomeBase ".gemini\config\skills") }
  "claude"      { $Dests += (Join-Path $HomeBase ".claude\skills") }
  "both"        {
    $Dests += (Join-Path $HomeBase ".gemini\config\skills")
    $Dests += (Join-Path $HomeBase ".claude\skills")
  }
}

$FlatSkills = @()
foreach ($item in $Skills) {
  foreach ($part in ($item -split ",")) {
    $trimmed = $part.Trim()
    if ($trimmed) { $FlatSkills += $trimmed }
  }
}

$Selected = @()
if ($FlatSkills.Count -eq 1 -and $FlatSkills[0] -eq "all") {
  foreach ($d in (Get-ChildItem $SkillsDir -Directory)) {
    if (Test-Path (Join-Path $d.FullName "SKILL.md")) {
      $Selected += $d.Name
    }
  }
} else {
  foreach ($s in $FlatSkills) {
    $skillFile = Join-Path $SkillsDir (Join-Path $s "SKILL.md")
    if (-not (Test-Path $skillFile)) {
      throw "Unknown skill: $s"
    }
    $Selected += $s
  }
}

if ($Selected.Count -eq 0) {
  throw "No skills selected."
}

$Timestamp = Get-Date -Format "yyyyMMddHHmmss"

foreach ($destRoot in $Dests) {
  if ($DryRun) {
    Write-Host "[DRY-RUN] Ensure directory: $destRoot"
  } else {
    New-Item -ItemType Directory -Path $destRoot -Force | Out-Null
  }

  foreach ($s in $Selected) {
    $src = Join-Path $SkillsDir $s
    $dst = Join-Path $destRoot $s

    if (Test-Path $dst) {
      if (-not $Force) {
        Write-Host "SKIP (already exists, use -Force to overwrite with backup): $dst"
        continue
      }
      $bakDir = Join-Path (Split-Path -Parent $destRoot) "skills-backups"
      $bak = Join-Path $bakDir "$s.bak.$Timestamp"
      if ($DryRun) {
        Write-Host "[DRY-RUN] Backup $dst -> $bak"
      } else {
        New-Item -ItemType Directory -Path $bakDir -Force | Out-Null
        Move-Item -Path $dst -Destination $bak -Force
        Write-Host "Backup created: $bak"
      }
    }

    if ($DryRun) {
      Write-Host "[DRY-RUN] Copy $src -> $dst"
    } else {
      Copy-Item -Path $src -Destination $dst -Recurse -Force
      Write-Host "Installed: $dst"
    }
  }
}
