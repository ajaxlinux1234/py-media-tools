@echo off
setlocal enabledelayedexpansion

echo ========================================
echo      创建演示视频工具
echo ========================================
echo.

echo 选择演示类型:
echo 1. 卡通风格演示 (cartoon)
echo 2. 复古风格演示 (vintage)
echo 3. 上色效果演示 (colorize)
echo 4. 细节增强演示 (enhance)
echo.

set /p CHOICE="请选择 (1-4): "

set STYLE=cartoon
if "%CHOICE%"=="1" set STYLE=cartoon
if "%CHOICE%"=="2" set STYLE=vintage
if "%CHOICE%"=="3" set STYLE=colorize
if "%CHOICE%"=="4" set STYLE=enhance

if "%CHOICE%"=="" set CHOICE=1

echo.
echo 将创建 %STYLE% 风格的演示视频...
echo.

REM 检查 Python 环境
python --version >nul 2>&1
if errorlevel 1 (
    echo 错误: 未找到 Python
    pause
    exit /b 1
)

echo 正在生成演示内容...
python main.py demo --style %STYLE%

if errorlevel 1 (
    echo.
    echo ❌ 演示创建失败！
    echo 可能原因:
    echo   - Stable Diffusion WebUI 未启动
    echo   - 缺少必要依赖
    echo   - 配置文件错误
    echo.
    echo 建议:
    echo   1. 先运行 start_webui.bat 启动 WebUI
    echo   2. 运行 check_system.bat 检查环境
) else (
    echo.
    echo ✅ 演示视频创建完成！
    echo 输出位置: output\demo_%STYLE%.mp4
    echo.
    
    REM 询问是否播放演示
    set /p PLAY="是否播放演示视频? (y/N): "
    if /i "!PLAY!"=="y" (
        if exist "output\demo_%STYLE%.mp4" (
            start "" "output\demo_%STYLE%.mp4"
        )
    )
    
    REM 询问是否打开输出目录
    set /p OPEN_DIR="是否打开输出目录? (y/N): "
    if /i "!OPEN_DIR!"=="y" (
        explorer "output"
    )
)

echo.
pause
