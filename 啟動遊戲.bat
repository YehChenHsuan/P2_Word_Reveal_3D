@echo off
chcp 65001 > nul
title P2 猜字大挑戰 3D - 免安裝啟動器
echo ================================================================
echo   🎮 正在啟動 P2 猜字大挑戰 3D (Word Reveal Quiz)...
echo ================================================================
echo.

where python >nul 2>nul
if %errorlevel% equ 0 (
    echo [OK] 偵測到 Python 環境，正在啟動靜態伺服器 (Port 8080)...
    start http://localhost:8080
    python -m http.server 8080
    goto :end
)

where node >nul 2>nul
if %errorlevel% equ 0 (
    echo [OK] 偵測到 Node.js 環境，正在啟動靜態伺服器 (Port 8080)...
    start http://localhost:8080
    npx -y serve -l 8080 .
    goto :end
)

echo [提示] 直接以瀏覽器開啟 index.html...
start "" "index.html"

:end
pause
