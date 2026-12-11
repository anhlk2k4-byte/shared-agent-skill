[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"
$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$SkillsRoot = Join-Path $RepoRoot "skills"
$Failures = 0
$Count = 0

foreach ($folder in Get-ChildItem -Path $SkillsRoot -Directory) {
    $Count++
    $file = Join-Path $folder.FullName "SKILL.md"
    if (-not (Test-Path $file)) {
        Write-Error "FAIL: $($folder.Name) missing SKILL.md" -ErrorAction Continue
        $Failures++
        continue
    }

    $content = Get-Content -Raw -Path $file
    if ($content -notmatch '(?ms)\A---\s*\r?\n.*?^name:\s*[a-z0-9-]+\s*$.*?^description:\s*.+?\r?\n---') {
        Write-Error "FAIL: $($folder.Name) invalid/missing frontmatter name or description" -ErrorAction Continue
        $Failures++
        continue
    }

    if ($content.Length -gt 20000) {
        Write-Warning "WARN: $($folder.Name) SKILL.md exceeds 20,000 characters; consider splitting references."
    }

    Write-Host "PASS: $($folder.Name)"
}

Write-Host "Checked $Count skills; failures: $Failures"
if ($Count -eq 0 -or $Failures -gt 0) { exit 1 }
exit 0
