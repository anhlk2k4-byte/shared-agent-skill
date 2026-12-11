[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"
$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$SkillNames = @(Get-ChildItem (Join-Path $RepoRoot "skills") -Directory | Select-Object -ExpandProperty Name)
$Targets = @(
    (Join-Path $HOME ".agents\skills"),
    (Join-Path $HOME ".gemini\config\skills")
)
$Failures = 0

foreach ($target in $Targets) {
    Write-Host "`nChecking $target"
    foreach ($name in $SkillNames) {
        $manifest = Join-Path (Join-Path $target $name) "SKILL.md"
        if (Test-Path $manifest) {
            Write-Host "PASS: $name"
        } else {
            Write-Host "MISSING: $name"
            $Failures++
        }
    }
}

if ($Failures -gt 0) {
    Write-Host "`n$Failures installed skill manifest(s) missing."
    exit 1
}
Write-Host "`nAll expected global skill manifests are present."
exit 0
