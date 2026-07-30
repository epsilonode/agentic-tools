# puppet

Browser automation toolchain environment managed with [Pixi](https://pixi.sh).

## Quick start

```cmd
..\winget-dev\get-pixi-uv   # installs pixi and uv via winget (admin may be required)
                            # uv also pulls in Microsoft.VCRedist.2015+.x64 as a dependency
cd puppet
```

```powershell
pixi install              # installs conda deps (nodejs, pnpm)
pixi run setup            # installs npm global tools + exposes system-wide via pixi
```

> **Note:** After `get-pixi-uv`, refresh PATH to pick up pixi and uv via `..\f5\F5.cmd` or `. "..\f5\F5.ps1"`.
> - `..\f5\allow-ps1.cmd` sets execution policy to RemoteSigned so F5.ps1 can run.
> - `. "..\f5\F5.ps1"` (dot-source in PowerShell) refreshes env vars in the current session.
> - `F5.cmd` works only in **cmd.exe** — calling it from PowerShell spawns a child whose env changes are lost.
> - pixi is added to User PATH (`HKCU\Environment`) as `C:\Users\OmniX\AppData\Local\pixi\bin\`.

## What's inside

| Tool | Channel | Purpose |
|---|---|---|
| `nodejs` | conda-forge | JavaScript runtime (>=20) |
| `pnpm` | conda-forge | Fast, disk-space-efficient package manager |
| `pm2` | npm | Process manager (daemon/supervisor) |
| `playwright` | npm | Browser automation & testing |
| `puppeteer` | npm | Browser automation (Chrome/Chromium) |
| `agent-browser` | npm | Agentic browser tooling |
