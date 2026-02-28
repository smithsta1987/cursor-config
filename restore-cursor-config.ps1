# Restore Cursor config. Run from this folder: .\restore-cursor-config.ps1 -SourcePath .

param(
    [Parameter(Mandatory=$false)]
    [string]$SourcePath = (Split-Path -Parent $MyInvocation.MyCommand.Path)
)

$SourcePath = [System.IO.Path]::GetFullPath($SourcePath)
$userCursor = Join-Path $env:USERPROFILE ".cursor"
New-Item -ItemType Directory -Force -Path $userCursor | Out-Null

if (Test-Path (Join-Path $SourcePath "global-rules")) {
    $dest = Join-Path $userCursor "rules"
    New-Item -ItemType Directory -Force -Path $dest | Out-Null
    Copy-Item (Join-Path $SourcePath "global-rules\*") $dest -Recurse -Force
    Write-Host "Restored: global-rules"
}

if (Test-Path (Join-Path $SourcePath "skills-cursor")) {
    $dest = Join-Path $userCursor "skills-cursor"
    Copy-Item (Join-Path $SourcePath "skills-cursor") $dest -Recurse -Force
    Write-Host "Restored: skills-cursor"
}

if (Test-Path (Join-Path $SourcePath "settings.json")) {
    $destDir = Join-Path $env:APPDATA "Cursor\User"
    New-Item -ItemType Directory -Force -Path $destDir | Out-Null
    Copy-Item (Join-Path $SourcePath "settings.json") (Join-Path $destDir "settings.json") -Force
    Write-Host "Restored: settings.json"
}

Write-Host "Restore done. Restart Cursor."
