# Modern CLI Tool Pack

PowerShell installer for a small set of Windows CLI tools via Scoop.

## Installs

- `dust`
- `bat`
- `eza`
- `fd`
- `hyperfine`
- `ripgrep` (`rg`)
- `vcredist2022`

## Requirements

- Windows PowerShell
- `scoop` installed and available on `PATH`
- Execution policy that allows local scripts, for example `RemoteSigned`

## Usage

From this directory:

```powershell
.\rust-highlights.ps1
```

The script installs Scoop packages only.

## Notes

- The script is idempotent for package installs.
- If `scoop` is missing, the script exits with an error.
- The installed commands are available via Scoop shims on `PATH`.
- `F5` assets live in `f5/`, with docs in `f5/F5.md`.
