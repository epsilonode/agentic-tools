@echo off
REM F5.cmd
REM Refresh environment variables in the current cmd.exe session.

echo | set /p dummy="Refreshing environment variables from registry for cmd.exe. Please wait..."

goto main

:SetFromReg
    "%WinDir%\System32\Reg" QUERY "%~1" /v "%~2" > "%TEMP%\_f5_envset.tmp" 2>NUL
    for /f "usebackq skip=2 tokens=2,*" %%A IN ("%TEMP%\_f5_envset.tmp") do (
        set "tempvar=%%B"
        set "__tempvar=!tempvar:"=!"

        if /I NOT "%%~A"=="REG_EXPAND_SZ" (
            set "tempvar=!tempvar:%%=%%%%!"
        )

        if NOT "!__tempvar!" == "!tempvar!" (
            set "tempvar=!tempvar:|=^|!"
            set "tempvar=!tempvar:&=^&!"
        )

        echo/set "%~3=!tempvar!"
    )
    goto :EOF

:GetRegEnv
    "%WinDir%\System32\Reg" QUERY "%~1" > "%TEMP%\_f5_envget.tmp"
    for /f "usebackq skip=2" %%A IN ("%TEMP%\_f5_envget.tmp") do (
        if /I not "%%~A"=="Path" (
            call :SetFromReg "%~1" "%%~A" "%%~A"
        )
    )
    goto :EOF

:main
    setlocal EnableDelayedExpansion
    echo/@echo off >"%TEMP%\_f5_env.cmd"

    call :GetRegEnv "HKLM\System\CurrentControlSet\Control\Session Manager\Environment" >> "%TEMP%\_f5_env.cmd"
    call :GetRegEnv "HKCU\Environment" >> "%TEMP%\_f5_env.cmd"

    call :SetFromReg "HKLM\System\CurrentControlSet\Control\Session Manager\Environment" Path Path_HKLM >> "%TEMP%\_f5_env.cmd"
    call :SetFromReg "HKCU\Environment" Path Path_HKCU >> "%TEMP%\_f5_env.cmd"

    endlocal

    echo/set "Path=%%Path_HKLM%%;%%Path_HKCU%%" >> "%TEMP%\_f5_env.cmd"

    del /f /q "%TEMP%\_f5_envset.tmp" 2>nul
    del /f /q "%TEMP%\_f5_envget.tmp" 2>nul

    set "OriginalUserName=%USERNAME%"
    set "OriginalArchitecture=%PROCESSOR_ARCHITECTURE%"

    call "%TEMP%\_f5_env.cmd"

    del /f /q "%TEMP%\_f5_env.cmd" 2>nul

    set "USERNAME=%OriginalUserName%"
    set "PROCESSOR_ARCHITECTURE=%OriginalArchitecture%"

    echo | set /p dummy="Finished."
    echo .
