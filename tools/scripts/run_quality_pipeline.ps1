param(
    [switch]$FullAudit,
    [switch]$SkipBuild,
    [string]$HumanOverrideReason
)

$ErrorActionPreference = 'Stop'
$OutputEncoding = [System.Text.UTF8Encoding]::new($false)
[Console]::OutputEncoding = $OutputEncoding

$projectRoot = (Get-Item -LiteralPath $PSScriptRoot).Parent.Parent.FullName
$engine = Join-Path $env:USERPROFILE '.gemini\quality-engine\run_pipeline_core.ps1'
if (-not (Test-Path -LiteralPath $engine -PathType Leaf)) {
    throw "Global quality engine script was not found at '$engine'."
}

if ($args.Count -gt 0) {
    throw "Unexpected arguments: $args"
}

Push-Location $projectRoot
try {
    $manifestPath = Join-Path $projectRoot "project_manifest.json"
    $LASTEXITCODE = 0
    & $engine -ManifestPath $manifestPath @PSBoundParameters
    exit $LASTEXITCODE
} finally {
    Pop-Location
}
