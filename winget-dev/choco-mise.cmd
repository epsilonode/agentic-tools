@echo off
REM choco-mise.cmd — Install Chocolatey and mise
REM
REM Installs Chocolatey (package manager) and mise (dev tool version manager).

setlocal EnableDelayedExpansion

choco --version >nul 2>&1
if errorlevel 1 (
    echo Installing Chocolatey...
    @"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -InputFormat None -ExecutionPolicy Bypass -Command "[System.Net.ServicePointManager]::SecurityProtocol = 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))" && (
        echo Chocolatey installed.
    ) || (
        echo Failed to install Chocolatey.
        exit /b 1
    )
) else (
    for /f "tokens=*" %%v in ('choco --version 2^>nul') do echo Chocolatey already installed (%%v)
)

mise --version >nul 2>&1
if errorlevel 1 (
    echo Installing mise...
    @"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "winget install --id jdx.mise --accept-package-agreements --accept-source-agreements" && (
        echo mise installed.
    ) || (
        echo Failed to install mise.
        exit /b 1
    )
) else (
    for /f "tokens=*" %%v in ('mise --version 2^>nul') do echo mise already installed (%%v)
)

echo Done.
