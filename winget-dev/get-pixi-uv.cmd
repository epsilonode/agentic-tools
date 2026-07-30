@echo off
setlocal enabledelayedexpansion

echo === Installing pixi via winget ===
winget install --id prefix-dev.pixi --accept-package-agreements --accept-source-agreements
if !errorlevel! neq 0 (
    echo pixi install failed ^(may already be installed^)
)

echo === Installing uv via winget ===
winget install --id astral-sh.uv --accept-package-agreements --accept-source-agreements
if !errorlevel! neq 0 (
    echo uv install failed ^(may already be installed^)
)

echo === Done ===
echo Run "pixi --version" and "uv --version" to verify.
