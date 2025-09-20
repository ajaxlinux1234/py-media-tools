@echo off
setlocal enabledelayedexpansion

echo ========================================
echo      批量影视片段还原工具
echo ========================================
echo.

REM 检查参数
if "%1"=="" (
    echo 用法: batch_restore.bat input_directory [style] [pattern]
    echo.
    echo 参数说明:
    echo   input_directory - 包含视频文件的输入目录
    echo   style          - 风格类型 ^(可选^): cartoon, vintage, colorize, enhance
    echo   pattern        - 文件匹配模式 ^(可选^): *.mp4, *.avi 等
    echo.
    echo 示例:
    echo   batch_restore.bat videos\
    echo   batch_restore.bat videos\ cartoon
    echo   batch_restore.bat videos\ vintage "*.avi"
    echo.
    pause
    exit /b 1
)

REM 检查输入目录是否存在
if not exist "%1" (
    echo 错误: 输入目录不存在: %1
    echo.
    pause
    exit /b 1
)

REM 设置默认参数
set INPUT_DIR=%1
set STYLE=%2
set PATTERN=%3

if "%STYLE%"=="" set STYLE=cartoon
if "%PATTERN%"=="" set PATTERN=*.mp4

echo 输入目录: %INPUT_DIR%
echo 风格类型: %STYLE%
echo 文件模式: %PATTERN%
echo 输出目录: output\batch_output\
echo.

REM 检查目录中是否有匹配的文件
set FILE_COUNT=0
for %%f in ("%INPUT_DIR%\%PATTERN%") do (
    set /a FILE_COUNT+=1
)

if %FILE_COUNT%==0 (
    echo 警告: 在 %INPUT_DIR% 中未找到匹配 %PATTERN% 的文件
    echo.
    pause
    exit /b 1
)

echo 找到 %FILE_COUNT% 个匹配的文件
echo.

REM 确认处理
set /p CONFIRM="确认开始批量处理? (y/N): "
if /i not "!CONFIRM!"=="y" (
    echo 取消处理
    pause
    exit /b 0
)

echo.
echo 开始批量处理...
echo ================
echo.

REM 记录开始时间
set START_TIME=%TIME%

REM 执行批量处理
python main.py batch "%INPUT_DIR%" -o "output\batch_output" -s %STYLE% --pattern "%PATTERN%"

REM 记录结束时间
set END_TIME=%TIME%

echo.
echo ================
echo 批量处理完成！
echo 开始时间: %START_TIME%
echo 结束时间: %END_TIME%
echo.

REM 询问是否打开输出目录
set /p OPEN_DIR="是否打开输出目录? (y/N): "
if /i "!OPEN_DIR!"=="y" (
    if exist "output\batch_output" (
        explorer "output\batch_output"
    )
)

echo.
pause
