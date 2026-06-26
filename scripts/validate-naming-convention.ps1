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
} else {
    $errors += "Skills root not found: $SkillsRoot"
}

foreach ($skillFile in $skillFiles) {
    $skillRoot = Split-Path -Parent $skillFile.FullName
    $refDir = Join-Path $skillRoot "references"
    if (-not (Test-Path $refDir -PathType Container)) { continue }

    $items = Get-ChildItem -Path $refDir -Recurse -File | Where-Object {
        $_.FullName -notmatch '\\\.git\\'
    }

    foreach ($item in $items) {
        $name = [System.IO.Path]::GetFileNameWithoutExtension($item.Name)
        if ($name -eq "") {
            continue
        }
        
        if ($name -notmatch "^[a-z0-9]+(?:-[a-z0-9]+)*$") {
            $errors += "Invalid naming convention in references/ (must be kebab-case): $($item.FullName)"
        }
    }
    
    $scriptsDir = Join-Path $skillRoot "scripts"
    if (Test-Path $scriptsDir -PathType Container) {
        $scriptItems = Get-ChildItem -Path $scriptsDir -Recurse -File | Where-Object {
            $_.FullName -notmatch '\\\.git\\'
        }
        foreach ($item in $scriptItems) {
            $name = [System.IO.Path]::GetFileNameWithoutExtension($item.Name)
            if ($name -eq "") {
                continue
            }
            if ($name -notmatch "^[a-z0-9]+(?:-[a-z0-9]+)*$") {
                $errors += "Invalid naming convention in scripts/ (must be kebab-case): $($item.FullName)"
            }
        }
    }
}

if ($errors.Count -gt 0) {
    $errors | ForEach-Object { Write-Host "ERROR: $_" -ForegroundColor Red }
    exit 1
}

Write-Host "Naming convention validation passed." -ForegroundColor Green
