# install-modern-cli.ps1
if (-not (Get-Command scoop -ErrorAction SilentlyContinue)) {
    Write-Error "Scoop is not installed. Install Scoop first from https://scoop.sh/"
    exit 1
}

$packages = @(
    "dust",
    "bat",
    "eza",
    "fd",
    "hyperfine",
    "ripgrep",
    "vcredist2022"
)

foreach ($pkg in $packages) {
    $installed = scoop list | Select-String -SimpleMatch $pkg
    if ($installed) {
        Write-Host "$pkg already installed"
    } else {
        Write-Host "Installing $pkg..."
        scoop install $pkg
    }
}
