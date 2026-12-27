@echo off
setlocal
title CalmStudy AI — Local Serverpod Host

echo ========================================================
echo   CalmStudy AI (Serverpod + Flutter Web + Focus Guard)
echo ========================================================
echo.

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0start.ps1" %*
pause
