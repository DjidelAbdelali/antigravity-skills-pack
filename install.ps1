$destAgy = Join-Path $env:USERPROFILE ".gemini\config\skills"
$destClaude = Join-Path $env:USERPROFILE ".claude\skills"
New-Item -ItemType Directory -Path $destAgy -Force | Out-Null
New-Item -ItemType Directory -Path $destClaude -Force | Out-Null

$src = Join-Path $PSScriptRoot "skills"
Copy-Item -Path (Join-Path $src "*") -Destination $destAgy -Recurse -Force
Copy-Item -Path (Join-Path $src "*") -Destination $destClaude -Recurse -Force

Write-Host "Installed skills to:" -ForegroundColor Green
Write-Host " - $destAgy"
Write-Host " - $destClaude"
