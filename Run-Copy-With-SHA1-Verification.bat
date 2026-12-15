@echo off
title Folder Copy + SHA1 Checksum Verification

echo.
echo ==========================================
echo   FOLDER COPY + SHA1 CHECKSUM VERIFICATION
echo ==========================================
echo.

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Copy-With-SHA1-Verification.ps1"

echo.
echo ==========================================
echo   PROCESS FINISHED
echo ==========================================
echo.
pause