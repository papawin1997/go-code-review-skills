# Install Claude Code custom skills to $env:USERPROFILE\.claude\commands\

$commandsDir = Join-Path $env:USERPROFILE ".claude\commands"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

Write-Host "Installing Claude Code skills to $commandsDir ..."

if (-not (Test-Path $commandsDir)) {
    New-Item -ItemType Directory -Force -Path $commandsDir | Out-Null
}

Get-ChildItem -Path $scriptDir -Recurse -Filter "*.md" | Where-Object { $_.Name -ne "README.md" } | ForEach-Object {
    $dest = Join-Path $commandsDir $_.Name
    Copy-Item -Path $_.FullName -Destination $dest -Force
    Write-Host "  Installed: $($_.Name)"
}

Write-Host ""
Write-Host "Done! Restart Claude Code and use /go-code-review to get started."
