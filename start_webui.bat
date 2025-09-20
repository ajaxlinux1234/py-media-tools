@echo off
setlocal enabledelayedexpansion

REM ---------------------------------------------------------
REM  启动 Stable Diffusion WebUI（兼容任意运行目录）
REM ---------------------------------------------------------
echo ========================================
echo    启动 Stable Diffusion WebUI
echo ========================================
echo.

REM 计算项目根目录（本脚本所在目录的上一级）
set "SCRIPT_DIR=%~dp0"
for %%I in ("%SCRIPT_DIR%..") do set "PROJECT_ROOT=%%~fI"

REM 切换到项目根目录
pushd "%PROJECT_ROOT%" >nul 2>&1

REM 再次确认当前目录
REM echo 当前目录: %cd%

REM 检查 stable-diffusion-webui 目录是否存在
if not exist "stable-diffusion-webui" (
    echo [错误] 未找到目录: %cd%\stable-diffusion-webui
    echo [提示] 请先运行 install.py 或手动克隆仓库：
    echo         git clone https://github.com/AUTOMATIC1111/stable-diffusion-webui.git
    echo.
    popd >nul 2>&1
    pause
    exit /b 1
)

echo 正在启动 Stable Diffusion WebUI...
echo 打开地址: http://127.0.0.1:7860
echo 关闭方法: 在该窗口按 Ctrl+C 停止服务
echo.

pushd "stable-diffusion-webui" >nul 2>&1
if exist webui.bat (
    call webui.bat --autolaunch
) else (
    echo [错误] 未找到 webui.bat，请确认仓库完整。
)
popd >nul 2>&1

echo.
echo WebUI 进程已结束。
popd >nul 2>&1
pause
