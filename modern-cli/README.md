# modern-cli

Modern Rust-based CLI tool replacements managed via [Scoop](https://scoop.sh).

## Scripts

| Script | Purpose |
|--------|---------|
| `setup.cmd` | Full one-shot setup: installs vcredist140 (via choco), Scoop + scoop-search, and all tools below |
| `elevate.ps1` | Run any command + args elevated (UAC) — `.\elevate.ps1 .\setup.cmd` |
| `get-scoop.ps1` | Install Scoop via official bootstrap + scoop-search (idempotent) |
| `rust-highlights.ps1` | Install all tools below via Scoop (idempotent) |

## Tools

| Tool | Replaces | Purpose |
|------|----------|---------|
| `dust` | `du` | Disk usage analyzer |
| `bat` | `cat` | File viewer with syntax highlighting |
| `eza` | `ls` | Directory listing with colours/icons |
| `fd` | `find` | Fast file search |
| `hyperfine` | — | Command benchmarking |
| `ripgrep` | `grep` | Fast content search |

## Dependencies

- **Chocolatey** — used for `vcredist140` (VC++ runtime, covers VS 2015-2026). Install via `..\winget-dev\choco-mise.cmd` if missing.
- **Scoop** — installed by `get-scoop.ps1` via the official bootstrap.
- **Git** — installed by `get-scoop.ps1` via `scoop install git` if missing (required for scoop self-updates).

## Usage

```cmd
.\setup.cmd
```

Runs elevated only for the choco step (per-command UAC via `Start-Process -Verb RunAs`). Everything else runs unelevated. All steps are idempotent — safe to re-run.
