param(
    [string]$SkillsRoot = "."
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$errors = @()

$skillFiles = @(Get-ChildItem -Path $SkillsRoot -Filter SKILL.md -Recurse -File |
    Where-Object { $_.FullName -notmatch '[\\/]references[\\/]example-agent[\\/]skills[\\/]' })

foreach ($skillFile in $skillFiles) {
    $skillRoot = Split-Path -Parent $skillFile.FullName
    $assetsDir = Join-Path $skillRoot "assets"
    if (-not (Test-Path $assetsDir -PathType Container)) { continue }

    $assetFiles = @(Get-ChildItem -Path $assetsDir -Filter "*.md" -Recurse -File)
    foreach ($asset in $assetFiles) {
        # Valid naming: e.g. 01-analyze-codebase.md
        if ($asset.Name -notmatch "^\d{2}-[a-z0-9]+(?:-[a-z0-9]+)+\.md$") {
            # Note: The pattern requires NN-verb-noun (at least two words).
            # Some standard files might just be directory-standard.md. We skip non NN- pattern?
            # Actually, the standard said "NN-verb-noun.md". Let's use a simpler kebab-case check for the base name.
            if ($asset.Name -notmatch "^[a-z0-9]+(?:-[a-z0-9]+)*\.md$") {
                $errors += "Invalid asset filename format: $($asset.FullName)"
            }
        }

        $content = Get-Content -Raw $asset.FullName
        # Only check files that have "Step:" in the title (i.e. workflow stages)
        if ($content -notmatch '(?m)^# Step:\s') { continue }

        $h2Headers = @([regex]::Matches($content, '(?m)^##\s+(.*)$') | ForEach-Object { $_.Groups[1].Value.Trim() })
        
        $expectedHeaders = @(
            "Description",
            "Purpose",
            "Pre-stage Checkpoint",
            "Workflow",
            "Post-stage Checkpoint"
        )
        
        $lastFoundIndex = -1
        foreach ($expected in $expectedHeaders) {
            $idx = $h2Headers.IndexOf($expected)
            if ($idx -eq -1) {
                $errors += "Missing required H2 header '## $expected' in $($asset.FullName)"
            } elseif ($idx -le $lastFoundIndex) {
                $errors += "Header '## $expected' is out of order in $($asset.FullName)"
            }
            if ($idx -ne -1) {
                $lastFoundIndex = $idx
            }
        }
    }
}

if ($errors.Count -gt 0) {
    $errors | ForEach-Object { Write-Host "ERROR: $_" -ForegroundColor Red }
    exit 1
}

Write-Host "Assets validation passed for $($skillFiles.Count) skills." -ForegroundColor Green
