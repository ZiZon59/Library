#Requires -Version 5.1
[CmdletBinding(SupportsShouldProcess)]
param(
    [string]$Destination = (Join-Path $HOME '.agents/skills')
)

$ErrorActionPreference = 'Stop'
& (Join-Path $PSScriptRoot 'install-skills.ps1') -Destination $Destination -WhatIf:$WhatIfPreference
