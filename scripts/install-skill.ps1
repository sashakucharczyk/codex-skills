param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$Name,

    [string]$Destination,

    [switch]$Overwrite
)

$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
$source = Join-Path $repoRoot ("skills\" + $Name)

if (-not (Test-Path -LiteralPath $source)) {
    throw "Skill '$Name' was not found under $repoRoot\skills."
}

if (-not $Destination) {
    if ($env:CODEX_HOME) {
        $Destination = Join-Path $env:CODEX_HOME "skills"
    }
    else {
        $Destination = Join-Path $HOME ".codex\skills"
    }
}

New-Item -ItemType Directory -Path $Destination -Force | Out-Null

$target = Join-Path $Destination $Name

if ((Test-Path -LiteralPath $target) -and -not $Overwrite) {
    throw "Skill '$Name' already exists at $target. Re-run with -Overwrite to replace it."
}

if (-not (Test-Path -LiteralPath $target)) {
    New-Item -ItemType Directory -Path $target | Out-Null
}

Copy-Item -Path (Join-Path $source "*") -Destination $target -Recurse -Force
Write-Host "Installed '$Name' to $target"
