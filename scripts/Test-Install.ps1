[CmdletBinding(DefaultParameterSetName = "Global")]
param(
    [Parameter(Mandatory = $true, ParameterSetName = "Project")]
    [ValidateNotNullOrEmpty()]
    [string]$ProjectPath
)

$ErrorActionPreference = "Stop"
$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$SkillsRoot = Join-Path $RepoRoot "skills"
$SkillFolders = @(Get-ChildItem -Path $SkillsRoot -Directory)
$Failures = 0

if ($SkillFolders.Count -eq 0) {
    throw "No skill folders found: $SkillsRoot"
}

if ($PSCmdlet.ParameterSetName -eq "Project") {
    if (-not (Test-Path $ProjectPath -PathType Container)) {
        throw "Project directory does not exist: $ProjectPath"
    }
    $ProjectRoot = (Resolve-Path $ProjectPath).Path
    $Targets = @([pscustomobject]@{
        Label = "Project-local"
        Path = Join-Path $ProjectRoot ".agents\skills"
    })
} else {
    $Targets = @(
        [pscustomobject]@{ Label = "Codex global"; Path = Join-Path $HOME ".agents\skills" },
        [pscustomobject]@{ Label = "Antigravity global"; Path = Join-Path $HOME ".gemini\config\skills" }
    )
}

foreach ($target in $Targets) {
    Write-Host "`nChecking $($target.Label): $($target.Path)"
    foreach ($skill in $SkillFolders) {
        $manifest = Join-Path (Join-Path $target.Path $skill.Name) "SKILL.md"
        if (-not (Test-Path $manifest -PathType Leaf)) {
            Write-Host "FAIL: $($skill.Name) missing SKILL.md"
            $Failures++
            continue
        }

        $content = Get-Content -Raw -Encoding utf8 -LiteralPath $manifest
        $frontMatter = [regex]::Match($content, '(?s)\A---\r?\n(?<body>.*?)\r?\n---(?:\r?\n|\z)')
        if (-not $frontMatter.Success) {
            Write-Host "FAIL: $($skill.Name) missing valid YAML frontmatter delimiters"
            $Failures++
            continue
        }

        $body = $frontMatter.Groups["body"].Value
        $nameMatch = [regex]::Match($body, '(?m)^name:\s*(?<value>[a-z0-9-]+)\s*$')
        $descriptionMatch = [regex]::Match($body, '(?m)^description:\s*(?<value>\S.*)$')
        if (-not $nameMatch.Success -or -not $descriptionMatch.Success) {
            Write-Host "FAIL: $($skill.Name) frontmatter requires a valid name and non-empty description"
            $Failures++
            continue
        }

        if ($nameMatch.Groups["value"].Value -ne $skill.Name) {
            Write-Host "FAIL: $($skill.Name) manifest name is '$($nameMatch.Groups['value'].Value)'"
            $Failures++
            continue
        }

        Write-Host "PASS: $($skill.Name) manifest is valid"
    }
}

if ($Failures -gt 0) {
    Write-Host "`n$Failures installed skill manifest(s) failed validation."
    exit 1
}
Write-Host "`nAll expected skill manifests passed validation."
exit 0
