#Requires -Version 5.1
[CmdletBinding()]
param(
    [ValidateNotNullOrEmpty()]
    [string]$Destination = (Join-Path $HOME '.agents/skills')
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
if (!(Test-Path -LiteralPath (Join-Path $root '.git'))) {
    throw 'Use a Git clone of Library to run this update.'
}
$branch = git -C $root symbolic-ref --short HEAD
if ($LASTEXITCODE -ne 0 -or $branch -ne 'main') {
    throw 'Switch to main before updating Library.'
}
$changes = git -C $root status --porcelain
if ($LASTEXITCODE -ne 0 -or $changes) {
    throw 'Check git status. Commit or stash local changes, including untracked files, before updating.'
}
git -C $root pull --ff-only --no-rebase --no-autostash origin main
if ($LASTEXITCODE -ne 0) {
    throw 'Git pull failed. No new skill links were created.'
}
& (Join-Path $PSScriptRoot 'install-skills.ps1') -Destination $Destination
