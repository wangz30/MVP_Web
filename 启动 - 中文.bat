@echo off
chcp 936 >nul
title OPC 网站服务器

echo ========================================
echo   OPC 网站 HTTP 服务器
echo ========================================
echo.

REM Check Python
python --version >nul 2>&1
if %errorlevel% == 0 (
    echo [OK] 检测到 Python
    echo.
    echo 正在启动 HTTP 服务器...
    echo.
    echo 访问地址：http://localhost:8080/
    echo.
    echo 按 Ctrl+C 停止服务器
    echo ========================================
    echo.
    cd /d %~dp0
    python -m http.server 8080
    goto :end
)

REM Check Node.js
node --version >nul 2>&1
if %errorlevel% == 0 (
    echo [OK] 检测到 Node.js
    echo.
    echo 正在安装 http-server...
    npm install -g http-server >nul 2>&1
    
    echo 正在启动 HTTP 服务器...
    echo.
    echo 访问地址：http://localhost:8080/
    echo.
    echo 按 Ctrl+C 停止服务器
    echo ========================================
    echo.
    cd /d %~dp0
    http-server -p 8080
    goto :end
)

echo [错误] 未检测到 Python 或 Node.js
echo.
echo 请安装以下任一环境：
echo.
echo 选项 1: Python（推荐）
echo   下载地址：https://www.python.org/downloads/
echo.
echo 选项 2: Node.js
echo   下载地址：https://nodejs.org/
echo.
echo ========================================
pause

:end