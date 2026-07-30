@echo off
setlocal
set "SCRIPT_DIR=%~dp0"
set "PWSH=powershell"

echo ========================================
echo   Modern CLI Toolchain Setup
echo ========================================
echo.

REM ── Check and set execution policy if needed ─────────────────────────────────
%PWSH% -NoProfile -Command ^
    "$ep = Get-ExecutionPolicy; " ^
    "if ($ep -notin @('Unrestricted','RemoteSigned','ByPass')) { " ^
    "    Write-Host 'Setting execution policy to RemoteSigned...'; " ^
    "    Set-ExecutionPolicy RemoteSigned -Scope CurrentUser -Force; " ^
    "} else { " ^
    "    Write-Host ('Execution policy: ' + $ep); " ^
    "}"
if %errorlevel% neq 0 (
    echo Failed to set execution policy.
    pause
    exit /b 1
)

REM ── Install vcredist140 via Chocolatey (if not already installed) ────────────
REM    (required by ripgrep, bat; covers VS 2015-2026)
echo.
echo Step 1/3: Visual C++ Redistributable (vcredist140)
choco --version >nul 2>&1
if errorlevel 1 (
    echo Chocolatey not found.
    echo Run scripts in ..\winget-dev\ to install it first:
    echo   ..\winget-dev\choco-mise.cmd
    echo.
    echo Then re-run this setup.
    echo.
    pause
    exit /b 1
)
choco list vcredist140 --local-only --limit-output 2>nul | findstr /i vcredist140 >nul
if errorlevel 1 (
    %PWSH% -NoProfile -ExecutionPolicy Bypass -Command "$a = [Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent(); $admin = $a.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator); if ($admin) { choco install vcredist140 -y } else { Write-Host 'Elevating choco...'; $p = Start-Process choco -ArgumentList 'install vcredist140 -y' -Verb RunAs -Wait -PassThru; exit $p.ExitCode }"
    if errorlevel 1 (
        echo Failed to install vcredist140. Continuing anyway...
    )
) else (
    echo vcredist140 already installed.
)

REM ── Install Scoop (if not already installed) then Rust CLI tools ─────────────
REM    Run both in a single PowerShell session so PATH changes persist.
echo Step 2/3: Scoop
%PWSH% -NoProfile -ExecutionPolicy Bypass -Command ^
    "& '%SCRIPT_DIR%get-scoop.ps1'; " ^
    "Write-Host '---'; " ^
    "& '%SCRIPT_DIR%rust-highlights.ps1'"
if %errorlevel% neq 0 (
    echo.
    echo Some packages may have failed. Check output above.
)

echo.
echo ========================================
echo   Setup complete!
echo ========================================
pause
