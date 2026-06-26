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

    $items = Get-ChildItem -Path $skillRoot -Recurse -File | Where-Object {
        $_.FullName -notmatch '\\\.git\\' -and $_.Name -ne 'SKILL.md'
    }

    foreach ($item in $items) {
        $name = [System.IO.Path]::GetFileNameWithoutExtension($item.Name)
        if ($name -eq "") {
            continue
        }
        
        $relativePath = $item.FullName.Substring($skillRoot.Length + 1).Replace('\', '/')
        
        if ($relativePath -match "^scripts/") {
            if ($name -notmatch "^[a-z0-9]+(?:-[a-z0-9]+)*$" -and $name -notmatch "^[a-z0-9_]+(?:\.cpython-\d+)?$") {
                $errors += "Invalid naming convention in scripts/ (must be kebab-case or snake_case): $($item.FullName)"
            }
        } else {
            if ($name -notmatch "^[a-z0-9]+(?:-[a-z0-9]+)*$") {
                $errors += "Invalid naming convention outside scripts/ (must be kebab-case): $($item.FullName)"
            }
        }
    }
}

if ($errors.Count -gt 0) {
    $errors | ForEach-Object { Write-Host "ERROR: $_" -ForegroundColor Red }
    exit 1
}

Write-Host "Naming convention validation passed." -ForegroundColor Green
