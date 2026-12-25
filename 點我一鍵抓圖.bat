@echo off
chcp 65001 >nul
echo 正在啟動高醫組織學 665 片一鍵抓圖與瘦身腳本...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0sync_all_images.ps1"
echo.
pause
