param(
    [string]$AgentRoot = "."
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Test-JsonFile {
    param([string]$Path)
    try {
        Get-Content -Raw $Path | ConvertFrom-Json | Out-Null
        return $true
    } catch {
        Write-Host "ERROR: Invalid JSON in $Path" -ForegroundColor Red
        return $false
    }
}

$files = @()
if (Test-Path $AgentRoot -PathType Container) {
    $files = @(Get-ChildItem -Path $AgentRoot -Filter "*.json" -Recurse -File |
        Where-Object { $_.FullName -notmatch '\\\.git\\' } |
        Select-Object -ExpandProperty FullName)
} else {
    Write-Host "ERROR: Agent root not found: $AgentRoot" -ForegroundColor Red
    exit 1
}

if ($files.Count -eq 0) {
    Write-Host "ERROR: No JSON schema or metadata files found under $AgentRoot" -ForegroundColor Red
    exit 1
}

$ok = $true
foreach ($file in $files) {
    if (-not (Test-JsonFile -Path $file)) {
        $ok = $false
    }
}

if (-not $ok) {
    exit 1
}

Write-Host "Schema JSON validation passed for $($files.Count) files." -ForegroundColor Green
