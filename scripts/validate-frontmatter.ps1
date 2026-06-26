param(
    [string]$SkillsRoot = "."
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Get-FrontmatterBlock {
    param([string]$Content)
    if ($Content -notmatch "(?s)^---\s*\r?\n(.*?)\r?\n---") {
        return $null
    }
    return $Matches[1]
}

function Convert-FrontmatterToMap {
    param([string]$Block)
    $result = @{}
    foreach ($line in ($Block -split "`r?`n")) {
        if ($line -match "^\s*([a-zA-Z0-9_-]+)\s*:\s*(.+?)\s*$") {
            $result[$Matches[1]] = $Matches[2]
        }
    }
    return $result
}

function Test-RequiredHeaders {
    param(
        [string]$Content,
        [string]$Path
    )

    $requiredHeaders = @(
        '## Skill Overview',
        '## Workflow Sequence',
        '## Pre-stage Checkpoint',
        '## Core Operation Flow',
        '## Additional Instructions'
    )

    foreach ($header in $requiredHeaders) {
        if (-not $Content.Contains($header)) {
            return "Missing required markdown section '$header' in $Path"
        }
    }

    return $null
}

$skillFiles = @()
if (Test-Path $SkillsRoot -PathType Container) {
    $skillFiles = @(Get-ChildItem -Path $SkillsRoot -Filter SKILL.md -Recurse -File |
        Where-Object { $_.FullName -notmatch '[\\/]references[\\/]example-agent[\\/]skills[\\/]' })
}
if (-not $skillFiles) {
    Write-Error "No SKILL.md files found under '$SkillsRoot'."
}

$errors = @()
foreach ($file in $skillFiles) {
    $content = Get-Content -Raw $file.FullName
    $frontmatter = Get-FrontmatterBlock -Content $content
    if (-not $frontmatter) {
        $errors += "Missing YAML frontmatter: $($file.FullName)"
        continue
    }

    $meta = Convert-FrontmatterToMap -Block $frontmatter
    if (-not $meta.ContainsKey("name")) {
        $errors += "Missing 'name' in frontmatter: $($file.FullName)"
    } elseif ($meta["name"] -notmatch "^[a-z0-9]+(?:-[a-z0-9]+)*$") {
        $errors += "Invalid skill name format '$($meta["name"])' in $($file.FullName)"
    }

    if (-not $meta.ContainsKey("description")) {
        $errors += "Missing 'description' in frontmatter: $($file.FullName)"
    } elseif ($meta["description"].Length -lt 10 -and $meta["description"] -notmatch '^[>|]$') {
        $errors += "Description too short in $($file.FullName)"
    }

    $headerError = Test-RequiredHeaders -Content $content -Path $file.FullName
    if ($headerError) {
        $errors += $headerError
    }

    $skillRoot = Split-Path -Parent $file.FullName
    foreach ($requiredDir in @("assets", "references", "scripts")) {
        $requiredPath = Join-Path $skillRoot $requiredDir
        if (-not (Test-Path $requiredPath -PathType Container)) {
            $errors += "Missing required directory '$requiredDir' in $skillRoot"
        }
    }
}

if ($errors.Count -gt 0) {
    $errors | ForEach-Object { Write-Host "ERROR: $_" -ForegroundColor Red }
    exit 1
}

Write-Host "Frontmatter validation passed for $($skillFiles.Count) skill files." -ForegroundColor Green

