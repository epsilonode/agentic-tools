param(
    [Switch] $RunAsAdmin
)

$ErrorActionPreference = 'Stop'

# Refresh PATH from registry so scoop shims are visible if installed previously
$env:Path = [Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' +
           [Environment]::GetEnvironmentVariable('Path', 'User')

function Test-Command {
    param([String] $Command)
    return [Boolean](Get-Command $Command -ErrorAction SilentlyContinue)
}

# ── Check if already installed ─────────────────────────────────────────────────
if (Test-Command 'scoop') {
    Write-Output "Scoop is already installed."
    exit 0
}

Write-Output "Installing Scoop..."

# ── Run the official bootstrap installer ───────────────────────────────────────
$installArgs = if ($RunAsAdmin) { " -RunAsAdmin" } else { "" }
iex "& {$(irm get.scoop.sh)}$installArgs"

# ── Refresh PATH from registry so `scoop` is available immediately ─────────────
$env:Path = [Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' +
           [Environment]::GetEnvironmentVariable('Path', 'User')

# ── Ensure main bucket is present (official installer extracts it as a zip,    ─
#    which may fail or be incomplete; `scoop bucket add` is fallback)            ─
$scoopRoot = if ($env:SCOOP) { $env:SCOOP } else { "$env:USERPROFILE\scoop" }
if (-not (Test-Path "$scoopRoot\buckets\main\bucket")) {
    Write-Output "Adding main bucket..."
    scoop bucket add main https://github.com/ScoopInstaller/Main
}

# ── Install git if missing (required for scoop updates) ────────────────────────
if (-not (Test-Command 'git')) {
    Write-Output "Installing git..."
    scoop install git
}

# ── Install scoop-search (required for UniGetUI search) ────────────────────────
scoop install scoop-search

Write-Output "Done!"
