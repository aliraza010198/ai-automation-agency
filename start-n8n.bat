@echo off
title n8n - AI Automation Tool
color 0A
echo.
echo  ================================
echo   Starting n8n Automation Tool
echo  ================================
echo.
echo  n8n will open at: http://localhost:5678
echo  Wait 20-30 seconds for first launch.
echo  Press Ctrl+C to stop.
echo.
timeout /t 3 /nobreak >nul
start "" "http://localhost:5678"
call n8n start
pause
