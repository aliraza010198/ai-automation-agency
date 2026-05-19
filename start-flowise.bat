@echo off
title Flowise - AI Chatbot Builder
color 0B
echo.
echo  ================================
echo   Starting Flowise Chatbot Tool
echo  ================================
echo.
echo  Flowise will open at: http://localhost:3000
echo  Wait 20-30 seconds for first launch.
echo  Press Ctrl+C to stop.
echo.
timeout /t 3 /nobreak >nul
start "" "http://localhost:3000"
call flowise start
pause
