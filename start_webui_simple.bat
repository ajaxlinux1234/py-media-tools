@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

echo ========================================
echo    Start Stable Diffusion WebUI
echo ========================================
echo.

REM Get project root directory
set "SCRIPT_DIR=%~dp0"
for %%I in ("%SCRIPT_DIR%..") do set "PROJECT_ROOT=%%~fI"

REM Change to project root
pushd "%PROJECT_ROOT%" >nul 2>&1

REM Check if stable-diffusion-webui exists
if not exist "stable-diffusion-webui" (
    echo [ERROR] Directory not found: %cd%\stable-diffusion-webui
    echo [INFO] Please install first:
    echo        1. Download: https://github.com/AUTOMATIC1111/stable-diffusion-webui/archive/refs/heads/master.zip
    echo        2. Extract to: %cd%\stable-diffusion-webui\
    echo        3. Or install Git and run: git clone https://github.com/AUTOMATIC1111/stable-diffusion-webui.git
    echo.
    popd >nul 2>&1
    pause
    exit /b 1
)

echo Starting Stable Diffusion WebUI...
echo URL: http://127.0.0.1:7860
echo Stop: Press Ctrl+C in this window
echo.

pushd "stable-diffusion-webui" >nul 2>&1
if exist webui.bat (
    call webui.bat --autolaunch
) else (
    echo [ERROR] webui.bat not found. Please check repository integrity.
)
popd >nul 2>&1

echo.
echo WebUI process ended.
popd >nul 2>&1
pause
