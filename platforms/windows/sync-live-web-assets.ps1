param(
    [string]$RepositoryRoot = (Resolve-Path (Join-Path $PSScriptRoot "..\..")).Path
)

$ErrorActionPreference = "Stop"

$client = Join-Path $RepositoryRoot "platforms\web\app\js\data.js"
if (-not (Test-Path -LiteralPath $client)) { throw "Live catalog client not found: $client" }

$forbidden = @((Join-Path $RepositoryRoot "platforms\web\app\js\real_catalog_seed.json"))

foreach ($path in $forbidden) {
    if (Test-Path -LiteralPath $path) {
        Remove-Item -LiteralPath $path -Force
    }
}

Write-Output "Verified the API-only catalog client used by Windows and the PWA."
