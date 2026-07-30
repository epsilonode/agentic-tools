@echo off
REM allow-ps1.cmd — Set PowerShell execution policy to RemoteSigned
REM
REM Usage:
REM   allow-ps1          — set for CurrentUser (no admin required)
REM   allow-ps1 /admin   — set for LocalMachine (requires admin, all users)

setlocal EnableDelayedExpansion

set "SCOPE=CurrentUser"
set "ADMIN_FLAG=0"

if /I "%~1"=="/admin" set "ADMIN_FLAG=1"

if "!ADMIN_FLAG!"=="1" (
    net session >nul 2>&1
    if errorlevel 1 (
        echo This must be run as administrator for the /admin flag.
        echo Right-click and select "Run as administrator".
        exit /b 1
    )
    set "SCOPE=LocalMachine"
)

echo Setting PowerShell execution policy to RemoteSigned for scope: !SCOPE!

powershell -Command "Set-ExecutionPolicy RemoteSigned -Scope !SCOPE! -Force"

if errorlevel 1 (
    echo Failed to set execution policy.
    exit /b 1
)

echo Done. Use "Get-ExecutionPolicy -List" to verify.

if "!ADMIN_FLAG!"=="1" (
    echo You may now close this administrator window.
)
