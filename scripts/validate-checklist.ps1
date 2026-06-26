param(
    [string]$SkillsRoot = "."
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$errors = @()

$skillFiles = @()
if (Test-Path $SkillsRoot -PathType Container) {
    $skillFiles = @(Get-ChildItem -Path $SkillsRoot -Filter SKILL.md -Recurse -File |
        Where-Object { $_.FullName -notmatch '[\\/]references[\\/]example-agent[\\/]skills[\\/]' })
}

foreach ($skillFile in $skillFiles) {
    $skillRoot = Split-Path -Parent $skillFile.FullName
    $checklistPath = Join-Path $skillRoot "references\checklist.md"
    
    if (-not (Test-Path $checklistPath -PathType Leaf)) {
        # Some skills might not have checklists initialized yet, but skill-scaffold enforces it for standard skills.
        # It's an error if references folder exists but no checklist.md.
        $referencesPath = Join-Path $skillRoot "references"
        if (Test-Path $referencesPath -PathType Container) {
             $errors += "Missing checklist file: $checklistPath"
        }
        continue
    }

    $content = Get-Content -Raw $checklistPath
    if ($content -notmatch '(?m)^[ \t]*-[ \t]+\[[ xX]\]') {
        $errors += "Checklist file must contain at least one markdown checkbox: $checklistPath"
    }
}

if ($errors.Count -gt 0) {
    $errors | ForEach-Object { Write-Host "ERROR: $_" -ForegroundColor Red }
    exit 1
}

Write-Host "Checklist validation passed for $($skillFiles.Count) skills." -ForegroundColor Green
