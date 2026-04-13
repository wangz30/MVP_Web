@echo off
title OPC Website Server

echo ========================================
echo   OPC Website HTTP Server
echo ========================================
echo.

REM Try to find Python in common locations
set PYTHON_FOUND=

REM Check PATH first
python --version >nul 2>&1
if %errorlevel% == 0 (
    set PYTHON_CMD=python
    set PYTHON_FOUND=yes
    goto :start_server
)

REM Try python3
python3 --version >nul 2>&1
if %errorlevel% == 0 (
    set PYTHON_CMD=python3
    set PYTHON_FOUND=yes
    goto :start_server
)

REM Check common Python installation paths
if exist "C:\Python39\python.exe" (
    set PYTHON_CMD=C:\Python39\python.exe
    set PYTHON_FOUND=yes
    goto :start_server
)

if exist "C:\Python38\python.exe" (
    set PYTHON_CMD=C:\Python38\python.exe
    set PYTHON_FOUND=yes
    goto :start_server
)

if exist "C:\Python37\python.exe" (
    set PYTHON_CMD=C:\Python37\python.exe
    set PYTHON_FOUND=yes
    goto :start_server
)

if exist "%LOCALAPPDATA%\Programs\Python\Python39\python.exe" (
    set PYTHON_CMD=%LOCALAPPDATA%\Programs\Python\Python39\python.exe
    set PYTHON_FOUND=yes
    goto :start_server
)

if exist "%LOCALAPPDATA%\Programs\Python\Python38\python.exe" (
    set PYTHON_CMD=%LOCALAPPDATA%\Programs\Python\Python38\python.exe
    set PYTHON_FOUND=yes
    goto :start_server
)

if exist "%LOCALAPPDATA%\Programs\Python\Python311\python.exe" (
    set PYTHON_CMD=%LOCALAPPDATA%\Programs\Python\Python311\python.exe
    set PYTHON_FOUND=yes
    goto :start_server
)

if exist "%LOCALAPPDATA%\Programs\Python\Python310\python.exe" (
    set PYTHON_CMD=%LOCALAPPDATA%\Programs\Python\Python310\python.exe
    set PYTHON_FOUND=yes
    goto :start_server
)

REM Check if py launcher is available
py --version >nul 2>&1
if %errorlevel% == 0 (
    set PYTHON_CMD=py
    set PYTHON_FOUND=yes
    goto :start_server
)

REM Not found
echo [ERROR] Python not found
echo.
echo Please install Python or add it to PATH
echo.
echo Download: https://www.python.org/downloads/
echo.
echo ========================================
pause
goto :end

:start_server
if "%PYTHON_FOUND%"=="yes" (
    echo [OK] Python found: %PYTHON_CMD%
    %PYTHON_CMD% --version
    echo.
    echo Starting HTTP server...
    echo.
    echo Access URL: http://localhost:8080/
    echo.
    echo Press Ctrl+C to stop server
    echo ========================================
    echo.
    cd /d %~dp0
    %PYTHON_CMD% -m http.server 8080
)

:end
