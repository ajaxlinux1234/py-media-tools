@echo off
setlocal enabledelayedexpansion

echo ========================================
echo      影视片段还原工具
echo ========================================
echo.

REM 检查参数
if "%1"=="" (
    echo 用法: restore_video.bat input_video.mp4 [style] [output]
    echo.
    echo 参数说明:
    echo   input_video.mp4  - 输入视频文件路径
    echo   style           - 风格类型 ^(可选^): cartoon, vintage, colorize, enhance
    echo   output          - 输出文件路径 ^(可选^)
    echo.
    echo 示例:
    echo   restore_video.bat movie.mp4
    echo   restore_video.bat movie.mp4 cartoon
    echo   restore_video.bat movie.mp4 vintage output.mp4
    echo.
    pause
    exit /b 1
)

REM 检查输入文件是否存在
if not exist "%1" (
    echo 错误: 输入文件不存在: %1
    echo.
    pause
    exit /b 1
)

REM 设置默认参数
set INPUT_FILE=%1
set STYLE=%2
set OUTPUT_FILE=%3

if "%STYLE%"=="" set STYLE=cartoon
if "%OUTPUT_FILE%"=="" (
    for %%f in ("%INPUT_FILE%") do (
        set OUTPUT_FILE=output\%%~nf_restored.mp4
    )
)

echo 输入文件: %INPUT_FILE%
echo 风格类型: %STYLE%
echo 输出文件: %OUTPUT_FILE%
echo.

REM 检查 Python 环境
python --version >nul 2>&1
if errorlevel 1 (
    echo 错误: 未找到 Python，请先安装 Python 3.8+
    echo.
    pause
    exit /b 1
)

REM 检查依赖
echo 检查依赖包...
python -c "import cv2, PIL, numpy, requests, tqdm, colorama, yaml" >nul 2>&1
if errorlevel 1 (
    echo 错误: 缺少必要的依赖包
    echo 请运行: pip install -r requirements.txt
    echo.
    pause
    exit /b 1
)

echo 开始处理...
echo.

REM 执行还原
python main.py restore "%INPUT_FILE%" -o "%OUTPUT_FILE%" -s %STYLE%

if errorlevel 1 (
    echo.
    echo ❌ 处理失败！请检查错误信息
) else (
    echo.
    echo ✅ 处理完成！
    echo 输出文件: %OUTPUT_FILE%
    
    REM 询问是否打开输出目录
    set /p OPEN_DIR="是否打开输出目录? (y/N): "
    if /i "!OPEN_DIR!"=="y" (
        for %%f in ("%OUTPUT_FILE%") do (
            explorer "%%~dpf"
        )
    )
)

echo.
pause
