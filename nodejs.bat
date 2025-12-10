@echo off
chcp 65001 >nul
title Node.js 安装 (winget)
color 0A

echo.
echo ====================================
echo     Node.js Winget 安装器
echo ====================================
echo.

:: 检查 winget 是否可用
where winget >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ winget 不可用
    echo.
    echo 请确保：
    echo 1. Windows 10 版本 1709 或更高
    echo 2. 已安装 App Installer
    echo.
    echo 可以从此处安装：https://aka.ms/getwinget
    pause
    exit /b 1
)

echo.
echo 选择要安装的版本：
echo 1. Node.js LTS（推荐）
echo 2. Node.js 最新版
echo.

set /p VERSION="请选择 (1-2): "

if "%VERSION%"=="1" (
    echo.
    echo 📦 正在安装 Node.js LTS 版本...
    winget install --id OpenJS.NodeJS.LTS -e --accept-package-agreements --accept-source-agreements
) else if "%VERSION%"=="2" (
    echo.
    echo 📦 正在安装 Node.js 最新版本...
    winget install --id OpenJS.NodeJS -e --accept-package-agreements --accept-source-agreements
) else (
    echo ❌ 无效选择
    pause
    exit /b 1
)

if %errorlevel% neq 0 (
    echo ❌ 安装失败！
    pause
    exit /b 1
)

echo.
echo ✅ 安装成功！
echo.
echo 验证安装：
node --version
npm --version
echo.

pause