@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ============================================
echo  自建 OK影视 源 - 本地服务
echo ============================================
echo.

rem 查找局域网 IPv4 地址
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4"') do (
    set IP=%%a
    set IP=!IP: =!
    echo  可用地址: http://!IP!:8000/config.json
)
echo  本机地址:  http://127.0.0.1:8000/config.json
echo.

where python >nul 2>nul
if %errorlevel%==0 (
    echo  使用 Python 启动服务（端口 8000）...
    echo  按 Ctrl+C 停止服务
    echo ============================================
    python -m http.server 8000
) else (
    echo  [错误] 未检测到 Python，请先安装 Python 3。
    echo  安装后重新双击本脚本。
    pause
)
