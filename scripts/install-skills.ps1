#Requires -Version 5.1
[CmdletBinding(SupportsShouldProcess)]
param(
    [ValidateNotNullOrEmpty()]
    [string]$Destination = (Join-Path $HOME '.agents/skills')
)

$ErrorActionPreference = 'Stop'
$sourceRoot = Join-Path (Split-Path -Parent $PSScriptRoot) 'skills'
$targetRoot = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Destination)
$codexHome = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME '.codex' }
$legacyRoot = Join-Path $codexHome 'skills'
$isDefault = $targetRoot.TrimEnd('\','/') -eq (Join-Path $HOME '.agents/skills')

# Each skill gets one flat link. Refuse ambiguous names before creating anything.
$skills = @(Get-ChildItem -LiteralPath $sourceRoot -Filter SKILL.md -File -Recurse |
    ForEach-Object { $_.Directory } | Sort-Object FullName)
$duplicates = @($skills | Group-Object Name | Where-Object { $_.Count -gt 1 })
if ($duplicates.Count) {
    throw "Duplicate skill folder names: $($duplicates.Name -join ', ')"
}
if (!$skills.Count) {
    Write-Output 'No skills found.'
    return
}

foreach ($skill in $skills) {
    $source = $skill.FullName
    $target = Join-Path $targetRoot $skill.Name
    $existing = Get-Item -LiteralPath $target -Force -ErrorAction SilentlyContinue
    if ($existing) {
        if ($existing.LinkType -and ($existing.Target -contains $source)) {
            Write-Output "[OK] $target"
        } else {
            Write-Warning "[SKIP] Already exists: $target"
        }
        continue
    }
    if ($isDefault) {
        $legacy = Join-Path $legacyRoot $skill.Name
        if (Test-Path -LiteralPath $legacy) {
            Write-Warning "[SKIP] Existing Codex skill: $legacy"
            continue
        }
    }
    if (!$PSCmdlet.ShouldProcess($target, "Link to $source")) { continue }
    [System.IO.Directory]::CreateDirectory($targetRoot) | Out-Null
    try {
        $link = New-Item -ItemType SymbolicLink -Path $target -Target $source -ErrorAction Stop
    } catch {
        if ($env:OS -ne 'Windows_NT' -or (Test-Path -LiteralPath $target)) { throw }
        Write-Verbose "Symbolic link unavailable. Trying a Windows directory junction."
        $link = New-Item -ItemType Junction -Path $target -Target $source -ErrorAction Stop
    }
    if (!(Test-Path -LiteralPath (Join-Path $target 'SKILL.md') -PathType Leaf)) {
        throw "Cannot read SKILL.md through $target"
    }
    Write-Output "[$($link.LinkType)] $target -> $source"
}
