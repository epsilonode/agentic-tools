# Modern CLI Tool Pack

Windows-native tooling monorepo for installing, exposing, and managing modern CLI tools across PowerShell, CMD, and Node.js environments.

This repo fulfills the conventions outlined in [`AGENTS.md`](AGENTS.md) and [`agentic-toolchain.md`](agentic-toolchain.md) — providing the package managers, runtimes, and CLI tools that agents and developers rely on.

## Folder: [`puppet/`](puppet/)

Browser automation toolchain managed with [Pixi](https://pixi.sh).

**Adds to PATH** (via `pixi global install` / `pnpm add -g` + F5 refresh):

| Tool | Source | Purpose |
|------|--------|---------|
| `node` | conda-forge | JavaScript runtime (v25) |
| `npm` | conda-forge | Node package manager |
| `npx` | conda-forge | Node package runner |
| `pnpm` | conda-forge | Fast, disk-efficient package manager |
| `pm2` | pnpm global | Process daemon / supervisor ([AGENTS.md](AGENTS.md#process-management)) |
| `playwright` | conda-forge | Browser automation & testing ([AGENTS.md](AGENTS.md#browser-validation)) |
| `puppeteer` | pnpm global | Chrome/Chromium browser automation |
| `agent-browser` | conda-forge | Agentic browser tooling |

**Also exposes** `PNPM_HOME = %USERPROFILE%\AppData\Local\pnpm` for global npm binaries.

## Folder: [`f5/`](f5/)

Shell environment variable refresh tools.

**Adds to PATH**: Nothing directly — refreshes PATH (and all other env vars) from the Windows registry into the current shell session. Required after any installer modifies `HKLM` or `HKCU\Environment`.

| Tool | Shell | Usage |
|------|-------|-------|
| `F5.cmd` | cmd.exe | Run directly in cmd |
| `F5.ps1` | PowerShell | Dot-source: `. "path\to\F5.ps1"` |
| `F5.sh` | Git Bash | Source: `source ./F5.sh` |
| `allow-ps1.cmd` | Admin cmd | Sets PowerShell execution policy to `RemoteSigned` |

## Folder: [`modern-cli/`](modern-cli/)

Modern Rust-based CLI tool replacements installed via [Scoop](https://scoop.sh).

**Adds to PATH** (via Scoop shims in `%USERPROFILE%\scoop\shims`):

| Tool | Replaces | Purpose |
|------|----------|---------|
| `rg` | `grep` | Fast recursive text search ([agentic-toolchain.md](agentic-toolchain.md#defaults)) |
| `fd` | `find` | Fast file/path search ([agentic-toolchain.md](agentic-toolchain.md#defaults)) |
| `bat` | `cat` | File viewer with syntax highlighting, paging ([agentic-toolchain.md](agentic-toolchain.md#defaults)) |
| `eza` | `ls` | Directory listing with colours and icons ([agentic-toolchain.md](agentic-toolchain.md#defaults)) |
| `dust` | `du` | Disk usage analyzer ([agentic-toolchain.md](agentic-toolchain.md#defaults)) |
| `hyperfine` | — | Command benchmarking ([agentic-toolchain.md](agentic-toolchain.md#defaults)) |

## Folder: [`winget-dev/`](winget-dev/)

Windows development tool bootstrapper installing package managers via winget.

**Adds to PATH** (via winget/choco, then F5 refresh):

| Tool | Source | Purpose |
|------|--------|---------|
| `pixi` | prefix-dev.pixi | Conda-based project environment manager |
| `uv` | astral-sh.uv | Fast Python package manager (`uvx`, `uvw` also added) |
| `choco` | chocolatey.chocolatey | Windows package manager |
| `mise` | jdx.mise | Dev tool version manager ([AGENTS.md](AGENTS.md#toolchain-rules)) |

Also automatically pulls in `Microsoft.VCRedist.2015+.x64` as a dependency of `uv`.

**Scripts:**

| Script | Installs |
|--------|----------|
| `get-pixi-uv.cmd` | Pixi and uv via winget |
| `choco-mise.cmd` | Chocolatey and mise (choco for Windows deps, mise for language tool versioning)

## Getting started

```cmd
winget-dev\get-pixi-uv   # one-time: install Pixi and uv via winget
winget-dev\choco-mise    # one-time: install Chocolatey and mise
```

Then follow each folder's README for its specific setup. After any install step, refresh your shell:

```powershell
. "f5\F5.ps1"            # PowerShell — dot-source required
```

or

```cmd
f5\F5.cmd                # cmd.exe
```

## Requirements

- Windows 10+
- PowerShell 5.1+
- [Scoop](https://scoop.sh/) (for `modern-cli` tools)
- winget (built-in on Windows 10+ — for `winget-dev` tools)
- Execution policy that allows local scripts (`RemoteSigned` recommended — run `f5\allow-ps1.cmd`)
