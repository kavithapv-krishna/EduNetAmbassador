@echo off
title DentiAI - Stopping...
color 0C
echo.
echo  Stopping DentiAI servers...
echo.

:: Kill backend
taskkill /FI "WINDOWTITLE eq DentiAI Backend*" /T /F >nul 2>&1
echo  [1/2] Django backend stopped.

:: Kill frontend
taskkill /FI "WINDOWTITLE eq DentiAI Frontend*" /T /F >nul 2>&1
echo  [2/2] React frontend stopped.

echo.
echo  All DentiAI servers stopped.
echo  (Ollama keeps running in background - stop it from Task Manager if needed.)
echo.
timeout /t 3 /nobreak >nul
