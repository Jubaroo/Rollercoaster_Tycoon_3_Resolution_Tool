@echo off
setlocal enabledelayedexpansion
title RCT3 Resolution Zenith
mode con: cols=85 lines=32
color 0B

:: --- PATH DEFINITIONS ---
:: Rollercoaster Tycoon 3 stores its options in the user's AppData folder.
set "RCT3_DIR=%APPDATA%\Frontier\RCT3"
set "FILE_PATH=%RCT3_DIR%\options.txt"
set "BACKUP_PATH=%RCT3_DIR%\options.txt.bak"

:MENU
cls
echo  ___________________________________________________________________________________
echo ^|                                                                                 ^|
echo ^|                          RCT3 RESOLUTION ZENITH v1.0                            ^|
echo ^|                      Modern Display Optimization Protocol                       ^|
echo ^|___________________________________________________________________________________^|
echo.

:: Detect Current Configuration
if exist "%FILE_PATH%" (
    :: Use PowerShell to safely extract the current resolution from options.txt
    for /f "tokens=*" %%I in ('powershell -NoProfile -Command "if (Select-String -Path '%FILE_PATH%' -Pattern 'Resolution (\d+ \d+)') { (Select-String -Path '%FILE_PATH%' -Pattern 'Resolution (\d+ \d+)').Matches.Value } else { 'Unknown' }"') do set "CURR_RES=%%I"
    echo    [DATABASE] Connected  ^|  [ACTIVE CONFIG] !CURR_RES!
) else (
    echo    [DATABASE] Disconnected ^| [ERROR] options.txt not found.
    echo    Please run the game at least once to generate the configuration file.
)

if exist "%BACKUP_PATH%" (echo    [RECOVERY] Original settings are archived.) else (echo    [RECOVERY] No archive found.)

echo.
echo    WIDESCREEN MASTER TIERS:
echo    ---------------------------------------------------------------------------------
echo    [1] 1440p Quad HD    - 2560 x 1440  (Optimal Balance)
echo    [2] 2160p Ultra HD   - 3840 x 2160  (4K High Fidelity)
echo    [3] 2880p 5K Master  - 5120 x 2880  (Extreme Density)
echo.
echo    ULTRAWIDE ^& CINEMATIC TIERS:
echo    ---------------------------------------------------------------------------------
echo    [4] UWQHD (21:9)     - 3440 x 1440  (Ultrawide Standard)
echo    [5] UW4K  (21:9)     - 3840 x 1600  (Large Format Ultrawide)
echo    [6] DQHD  (32:9)     - 5120 x 1440  (Super Ultrawide)
echo.
echo    SYSTEM OPERATIONS:
echo    ---------------------------------------------------------------------------------
echo    [C] CUSTOM - Manual resolution entry
echo    [R] REVERT - Restore original archived settings
echo    [L] LAUNCH - Execute game via Steam
echo    [X] EXIT   - Close Zenith
echo.
echo  ___________________________________________________________________________________
set /p choice=" > ENTER SELECTION: "

if /i "%choice%"=="1" set "W=2560" & set "H=1440" & goto APPLY
if /i "%choice%"=="2" set "W=3840" & set "H=2160" & goto APPLY
if /i "%choice%"=="3" set "W=5120" & set "H=2880" & goto APPLY
if /i "%choice%"=="4" set "W=3440" & set "H=1440" & goto APPLY
if /i "%choice%"=="5" set "W=3840" & set "H=1600" & goto APPLY
if /i "%choice%"=="6" set "W=5120" & set "H=1440" & goto APPLY
if /i "%choice%"=="c" goto CUSTOM
if /i "%choice%"=="r" goto RESTORE
if /i "%choice%"=="l" goto LAUNCH
if /i "%choice%"=="x" exit
goto MENU

:CUSTOM
echo.
echo [ZENITH CUSTOM ENTRY]
set /p W=" > ENTER WIDTH: "
set /p H=" > ENTER HEIGHT: "
goto APPLY

:APPLY
:: Check if the game is already running to avoid write conflicts
tasklist /FI "IMAGENAME eq RCT3.exe" 2>NUL | find /I /N "RCT3.exe">NUL
if "%ERRORLEVEL%"=="0" (
    echo.
    echo [CRITICAL ERROR] PROCESS CONFLICT: RCT3.exe IS ACTIVE.
    echo Please terminate the application before applying protocols.
    pause
    goto MENU
)

:: Create a backup if it doesn't exist
if not exist "%BACKUP_PATH%" copy /y "%FILE_PATH%" "%BACKUP_PATH%" >nul

:: Perform the resolution replacement using PowerShell regex
powershell -NoProfile -Command ^
    "$path = '%FILE_PATH%'; ^
    $content = Get-Content $path; ^
    $newContent = $content -replace 'Resolution \d+ \d+', 'Resolution %W% %H%'; ^
    $newContent | Set-Content $path -Encoding Ascii"

echo.
echo [SUCCESS] CONFIGURATION UPDATED TO %W%x%H%.
timeout /t 2 >nul
goto MENU

:RESTORE
if exist "%BACKUP_PATH%" (
    copy /y "%BACKUP_PATH%" "%FILE_PATH%" >nul
    echo.
    echo [SUCCESS] ORIGINAL ARCHIVE RESTORED.
) else (
    echo.
    echo [ERROR] NO ARCHIVE FOUND.
)
pause
goto MENU

:LAUNCH
echo.
echo Initializing RCT3 via Steam Protocol...
start steam://rungameid/1368820
exit
