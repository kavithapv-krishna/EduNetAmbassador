@echo off
title DentiAI - Launching...
color 0A

echo.
echo  =========================================
echo     DentiAI - Local AI Dental Platform
echo  =========================================
echo.

:: ---- Set project root ----
set "PROJECT_DIR=%~dp0"
set "BACKEND_DIR=%PROJECT_DIR%backend"
set "VENV_DIR=%BACKEND_DIR%\venv"

:: ---- Step 1: Start Ollama ----
echo [1/3] Starting Ollama (Local AI)...
tasklist /FI "IMAGENAME eq ollama.exe" 2>NUL | find /I "ollama.exe" >NUL
if %ERRORLEVEL%==0 (
    echo       Ollama is already running. Skipping.
) else (
    start "" /MIN "ollama" ollama serve
    timeout /t 3 /nobreak >nul
    echo       Ollama started.
)
echo.

:: ---- Step 2: Start Django Backend ----
echo [2/3] Starting Django Backend (port 8000)...
if exist "%VENV_DIR%\Scripts\activate.bat" (
    start "DentiAI Backend" cmd /k "cd /d "%BACKEND_DIR%" && call "%VENV_DIR%\Scripts\activate.bat" && python manage.py runserver 127.0.0.1:8000"
) else (
    start "DentiAI Backend" cmd /k "cd /d "%BACKEND_DIR%" && python manage.py runserver 127.0.0.1:8000"
)
echo       Backend starting at http://127.0.0.1:8000
timeout /t 4 /nobreak >nul
echo.

:: ---- Step 3: Start Vite Frontend ----
echo [3/3] Starting React Frontend (port 5173)...
start "DentiAI Frontend" cmd /k "cd /d "%PROJECT_DIR%" && npm run dev"
echo       Frontend starting at http://localhost:5173
timeout /t 4 /nobreak >nul
echo.

:: ---- Open Browser ----
echo  Opening browser...
timeout /t 2 /nobreak >nul
start "" "http://localhost:5173"

echo.
echo  =========================================
echo   DentiAI is running!
echo   Frontend : http://localhost:5173
echo   Backend  : http://127.0.0.1:8000
echo   Ollama   : http://127.0.0.1:11434
echo  =========================================
echo.
echo   Close the two cmd windows to stop the servers.
echo   Press any key to close this launcher...
pause >nul
