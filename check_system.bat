@echo off
echo ========================================
echo      系统环境检查工具
echo ========================================
echo.

echo 🔍 检查系统环境...
echo.

REM 检查 Python
echo [1/6] 检查 Python...
python --version 2>nul
if errorlevel 1 (
    echo ❌ Python 未安装或未添加到 PATH
    echo    请从 https://python.org 下载并安装 Python 3.8+
) else (
    echo ✅ Python 已安装
    python -c "import sys; print(f'    版本: {sys.version}')"
)
echo.

REM 检查 FFmpeg
echo [2/6] 检查 FFmpeg...
ffmpeg -version >nul 2>&1
if errorlevel 1 (
    echo ❌ FFmpeg 未安装或未添加到 PATH
    echo    请运行 install.py 自动安装或手动下载
) else (
    echo ✅ FFmpeg 已安装
    for /f "tokens=3" %%a in ('ffmpeg -version 2^>^&1 ^| findstr "ffmpeg version"') do (
        echo     版本: %%a
        goto :ffmpeg_done
    )
    :ffmpeg_done
)
echo.

REM 检查 Python 依赖包
echo [3/6] 检查 Python 依赖包...
python -c "
import sys
packages = ['cv2', 'PIL', 'numpy', 'requests', 'tqdm', 'colorama', 'yaml']
missing = []
for pkg in packages:
    try:
        __import__(pkg)
        print(f'✅ {pkg}')
    except ImportError:
        print(f'❌ {pkg}')
        missing.append(pkg)
        
if missing:
    print(f'\n缺少依赖包: {missing}')
    print('请运行: pip install -r requirements.txt')
else:
    print('\n✅ 所有依赖包已安装')
" 2>nul
if errorlevel 1 (
    echo ❌ 无法检查依赖包，可能是 Python 环境问题
)
echo.

REM 检查 Stable Diffusion WebUI
echo [4/6] 检查 Stable Diffusion WebUI...
if exist "stable-diffusion-webui" (
    echo ✅ Stable Diffusion WebUI 目录存在
    if exist "stable-diffusion-webui\webui.bat" (
        echo ✅ WebUI 启动脚本存在
    ) else (
        echo ⚠️  WebUI 启动脚本不存在
    )
) else (
    echo ❌ Stable Diffusion WebUI 未安装
    echo    请运行 install.py 自动安装
)
echo.

REM 检查目录结构
echo [5/6] 检查目录结构...
set DIRS=input frames processed styled restored output temp
for %%d in (%DIRS%) do (
    if exist "%%d" (
        echo ✅ %%d\
    ) else (
        echo ⚠️  %%d\ ^(将自动创建^)
        mkdir "%%d" 2>nul
    )
)
echo.

REM 检查配置文件
echo [6/6] 检查配置文件...
if exist "config.yaml" (
    echo ✅ config.yaml 存在
    python -c "
import yaml
try:
    with open('config.yaml', 'r', encoding='utf-8') as f:
        config = yaml.safe_load(f)
    print('✅ 配置文件格式正确')
    print(f'    FPS: {config.get(\"fps\", \"未设置\")}')
    print(f'    分辨率: {config.get(\"resolution\", {}).get(\"width\", \"未设置\")}x{config.get(\"resolution\", {}).get(\"height\", \"未设置\")}')
except Exception as e:
    print(f'❌ 配置文件格式错误: {e}')
" 2>nul
) else (
    echo ❌ config.yaml 不存在
)
echo.

REM 测试系统状态
echo 🧪 测试系统状态...
python main.py status 2>nul
if errorlevel 1 (
    echo ⚠️  系统状态检查失败，可能存在配置问题
) else (
    echo ✅ 系统状态正常
)
echo.

echo ========================================
echo 检查完成！
echo.
echo 💡 提示:
echo   - 如果有 ❌ 项目，请按照提示解决
echo   - 如果有 ⚠️  项目，建议修复但不影响基本使用
echo   - 运行 install.py 可以自动安装大部分依赖
echo.
pause
