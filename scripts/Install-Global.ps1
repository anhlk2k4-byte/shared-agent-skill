[CmdletBinding()]
param(
    [switch]$WhatIf
)

$ErrorActionPreference = "Stop"
$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$SkillsRoot = Join-Path $RepoRoot "skills"

$Targets = @(
    (Join-Path $HOME ".agents\skills"),
    (Join-Path $HOME ".gemini\config\skills")
)

if (-not (Test-Path $SkillsRoot)) {
    throw "Skills directory not found: $SkillsRoot"
}

foreach ($target in $Targets) {
    New-Item -ItemType Directory -Force -Path $target | Out-Null
    foreach ($source in Get-ChildItem -Path $SkillsRoot -Directory) {
        $sourceSkill = Join-Path $source.FullName "SKILL.md"
        if (-not (Test-Path $sourceSkill)) {
            throw "Missing SKILL.md: $sourceSkill"
        }

        $destination = Join-Path $target $source.Name
        if ($WhatIf) {
            Write-Host "[WhatIf] Copy $($source.FullName) -> $destination"
            continue
        }

        New-Item -ItemType Directory -Force -Path $destination | Out-Null
        Copy-Item -Path (Join-Path $source.FullName "*") -Destination $destination -Recurse -Force
        Write-Host "Installed $($source.Name) -> $destination"
    }
}

if ($WhatIf) {
    Write-Host "Preview complete; no skill files were copied."
} else {
    Write-Host "Global installation complete. Existing unrelated skill folders were left untouched."
}
