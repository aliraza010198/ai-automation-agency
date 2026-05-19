@echo off
title AI Business Tools Launcher
color 0A
echo.
echo  ============================================
echo    Ali Raza  -  AI Automation Business Tools
echo  ============================================
echo.
echo  Starting:
echo   [1] n8n      --  http://localhost:5678
echo   [2] Flowise  --  http://localhost:3000
echo.
echo  Please wait 30-40 seconds for both to load...
echo.

:: Start n8n in a new window
start "n8n Automation" cmd /k "color 0A && echo. && echo  n8n running at http://localhost:5678 && echo  Press Ctrl+C to stop && echo. && n8n start"

:: Wait 8 seconds then start Flowise (avoids port conflicts on startup)
timeout /t 8 /nobreak >nul
start "Flowise Chatbots" cmd /k "color 0B && echo. && echo  Flowise running at http://localhost:3000 && echo  Press Ctrl+C to stop && echo. && flowise start"

:: Wait for servers to be ready, then open browser tabs
timeout /t 25 /nobreak >nul
start "" "http://localhost:5678"
timeout /t 3 /nobreak >nul
start "" "http://localhost:3000"

echo.
echo  Both tools are starting in separate windows.
echo  Browser tabs will open automatically.
echo.
echo  To stop: close the n8n and Flowise windows.
echo.
pause
