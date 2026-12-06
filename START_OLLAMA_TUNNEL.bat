@echo off
title DentiAI - Ollama Cloudflare Tunnel
color 0B
echo.
echo =======================================================
echo    DentiAI - Exposing Local Ollama to Cloud
echo =======================================================
echo.
echo  Starting Cloudflare Tunnel for Ollama (port 11434)...
echo  Keep this window open while using the live website!
echo.

cloudflared tunnel --url http://localhost:11434 --http-host-header "localhost"
pause
