@echo off
chcp 65001 > nul
title 匯率看板全自動啟動器

echo ========================================
echo        STARTING EXCHANGE RATE APP
echo ========================================

:: 檢查有沒有安裝 Python
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo 【❌ 錯誤】這台電腦尚未安裝 Python！
    echo 請先至官網下載並安裝 Python，並記得勾選 "Add Python to PATH"。
    pause
    exit
)

echo [1/3] Checking and Installing Dependencies...
echo 正在檢查並自動安裝/更新必要的 Python 套件...
python -m pip install --upgrade pip
python -m pip install -r requirements.txt

echo.
echo [2/3] Launching Python Backend...
start /b python app.py

echo.
echo [3/3] Opening Web Interface with Chrome...
timeout /t 3 > nul
start chrome "%~dp0index.html"

echo ========================================
echo 🎉 Done! Please check your Chrome browser.
echo 🛑 NOTE: DO NOT close this window.
echo ========================================