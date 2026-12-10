@echo off
title SWAT4 T2050 Drivers Installer (Windows 7)
color 0A

:: --- Self-elevate to Administrator ---
net session >nul 2>&1
if not "%errorlevel%"=="0" (
    echo Requesting administrator rights...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

setlocal
cd /d "%~dp0"
echo ============================================================
echo  SWAT 4 - T2050 / Windows 7 Drivers Installer
echo  Intel GMA 950 graphics driver + DirectX 9.0c legacy runtime
echo ============================================================
echo.

:: --- Detect architecture ---
set "ARCH=32"
if /i "%PROCESSOR_ARCHITECTURE%"=="AMD64" set "ARCH=64"
if /i "%PROCESSOR_ARCHITEW6432%"=="AMD64" set "ARCH=64"
echo Detected Windows %ARCH%-bit
echo.

if not exist "Drivers" mkdir "Drivers"

:: --- Intel GMA driver selection ---
if "%ARCH%"=="64" (
    set "IGFX_URL=https://downloadmirror.intel.com/29370/eng/win7_64_1512754.exe"
    set "IGFX_FILE=Drivers\win7_64_1512754.exe"
) else (
    set "IGFX_URL=https://downloadmirror.intel.com/29369/eng/win7_1512754.exe"
    set "IGFX_FILE=Drivers\win7_1512754.exe"
)

echo [1/2] Intel GMA 950 graphics driver (945GM, Windows 7)...
if not exist "%IGFX_FILE%" (
    echo Downloading from official Intel mirror...
    powershell -Command "try { Invoke-WebRequest -Uri '%IGFX_URL%' -OutFile '%IGFX_FILE%' -UserAgent 'Mozilla/5.0 (Windows NT 6.1)' -UseBasicParsing } catch { exit 1 }"
)
if exist "%IGFX_FILE%" (
    if "%ARCH%"=="32" (
        for /f "delims=" %%H in ('powershell -Command "(Get-FileHash -Algorithm SHA256 '%IGFX_FILE%').Hash"') do set "HASH=%%H"
        if /i not "%HASH%"=="9AB0C2D0506026120DBABA02D337F4B8E453176295429AABA718777E0A369666" (
            echo WARNING: SHA256 mismatch - file may be corrupt or wrong download.
            echo Expected: 9AB0C2D0506026120DBABA02D337F4B8E453176295429AABA718777E0A369666
            echo Got:      %HASH%
            echo Installation of graphics driver aborted.
            goto :DXPART
        )
        echo SHA256 verified OK.
    )
    echo Installing graphics driver silently - please wait...
    start /wait "" "%IGFX_FILE%" /S
    echo Graphics driver install step finished.
) else (
    echo Intel mirror download failed - trying HP package fallback...
    if not exist "Drivers\sp51279.exe" (
        powershell -Command "try { Invoke-WebRequest -Uri 'https://ftp.hp.com/pub/softpaq/sp51001-51500/sp51279.exe' -OutFile 'Drivers\sp51279.exe' -UserAgent 'Mozilla/5.0 (Windows NT 6.1)' -UseBasicParsing } catch { exit 1 }"
    )
    if exist "Drivers\sp51279.exe" (
        echo Running HP Intel driver package - follow any window that opens...
        start /wait "" "Drivers\sp51279.exe" /s
    ) else (
        echo ERROR: Could not download graphics driver.
        echo Manual download: https://www.intel.com/content/www/us/en/download/19533/intel-graphics-media-accelerator-driver-for-windows-7-exe.html
    )
)

:DXPART
echo.
echo [2/2] DirectX End-User Runtimes June 2010 (DX9 legacy files)...
if not exist "Drivers\directx_Jun2010_redist.exe" (
    echo Downloading from Microsoft...
    powershell -Command "try { Invoke-WebRequest -Uri 'https://download.microsoft.com/download/8/4/a/84a35bf1-dafe-4ae8-82af-ad2ae20b6b14/directx_Jun2010_redist.exe' -OutFile 'Drivers\directx_Jun2010_redist.exe' -UserAgent 'Mozilla/5.0 (Windows NT 6.1)' -UseBasicParsing } catch { exit 1 }"
)
if exist "Drivers\directx_Jun2010_redist.exe" (
    if exist "C:\DXRedistJune2010" rmdir /s /q "C:\DXRedistJune2010"
    mkdir "C:\DXRedistJune2010"
    echo Extracting DirectX redist...
    start /wait "" "Drivers\directx_Jun2010_redist.exe" /T:C:\DXRedistJune2010 /Q
    if exist "C:\DXRedistJune2010\DXSETUP.exe" (
        echo Installing DirectX silently...
        start /wait "" "C:\DXRedistJune2010\DXSETUP.exe" /silent
        echo DirectX install step finished.
    ) else (
        echo ERROR: DXSETUP.exe not found after extraction.
    )
) else (
    echo ERROR: Could not download DirectX redist.
    echo Manual download: https://www.microsoft.com/en-us/download/details.aspx?id=8109
)

echo.
echo ============================================================
echo  DONE.
echo  RESTART the computer now before launching the game.
echo  Then: copy Arabic pack Content, then T2050 preset Swat4.ini
echo  (see README_T2050_Win7_AR.md), launch Swat4.exe and click Yes
echo  on the hardware dialog the first time.
echo ============================================================
pause
endlocal
