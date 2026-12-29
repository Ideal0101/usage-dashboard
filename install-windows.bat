@echo off
chcp 65001 >nul
echo ============================================
echo   Usage Dashboard - Antigravity 一键安装
echo ============================================
echo.

where node >nul 2>nul
if errorlevel 1 (
    echo [错误] 未检测到 Node.js，请先安装 Node.js 18+：https://nodejs.org/
    pause
    exit /b 1
)

set "SRC=%~dp0usage-dashboard"
set "DST=%USERPROFILE%\.gemini\config\plugins\usage-dashboard"

if not exist "%SRC%\plugin.json" (
    echo [错误] 未找到插件目录：%SRC%
    echo 请先完整解压压缩包后再双击运行本脚本。
    pause
    exit /b 1
)

if not exist "%USERPROFILE%\.gemini\config\plugins" (
    mkdir "%USERPROFILE%\.gemini\config\plugins"
)

echo 正在安装到：%DST%
xcopy "%SRC%" "%DST%" /E /I /Y /Q >nul

if errorlevel 1 (
    echo [错误] 复制文件失败，请检查目录权限。
    pause
    exit /b 1
)

echo.
echo [完成] 安装成功！
echo 请重启 Antigravity（或在 Plugins 页面启用 Usage Dashboard），
echo 然后点击左侧栏「使用统计」即可使用。
echo.
pause
