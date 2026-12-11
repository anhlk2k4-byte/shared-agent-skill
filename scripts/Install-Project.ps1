[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$ProjectPath
)

$ErrorActionPreference = "Stop"
$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$SkillsRoot = Join-Path $RepoRoot "skills"

if (-not (Test-Path $ProjectPath -PathType Container)) {
    throw "Project directory does not exist: $ProjectPath"
}
$ProjectRoot = (Resolve-Path $ProjectPath).Path
$Target = Join-Path $ProjectRoot ".agents\skills"

New-Item -ItemType Directory -Force -Path $Target | Out-Null

foreach ($source in Get-ChildItem -Path $SkillsRoot -Directory) {
    if (-not (Test-Path (Join-Path $source.FullName "SKILL.md"))) {
        throw "Missing SKILL.md in $($source.FullName)"
    }
    $destination = Join-Path $Target $source.Name
    New-Item -ItemType Directory -Force -Path $destination | Out-Null
    Copy-Item -Path (Join-Path $source.FullName "*") -Destination $destination -Recurse -Force
    Write-Host "Installed $($source.Name)"
}

$ContextDir = Join-Path $ProjectRoot ".agent-context"
New-Item -ItemType Directory -Force -Path $ContextDir | Out-Null

$ProjectTemplate = Join-Path $RepoRoot "templates\project-context.md"
$ProjectMap = Join-Path $ContextDir "PROJECT.md"
if (-not (Test-Path $ProjectMap)) {
    Copy-Item $ProjectTemplate $ProjectMap
    Write-Host "Created .agent-context\PROJECT.md"
} else {
    Write-Host "Preserved existing .agent-context\PROJECT.md"
}

$AgentTemplate = Join-Path $RepoRoot "templates\AGENTS.md"
$AgentFile = Join-Path $ProjectRoot "AGENTS.md"
if (-not (Test-Path $AgentFile)) {
    Copy-Item $AgentTemplate $AgentFile
    Write-Host "Created AGENTS.md"
} else {
    Write-Host "Preserved existing AGENTS.md; merge template manually if needed."
}

Write-Host "Project installation complete: $ProjectRoot"
