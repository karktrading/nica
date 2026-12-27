@echo off
setlocal
cd /d "%~dp0"
title NICA Software System Check
py -3.14 NICA_SYSTEM_CHECK.py
if errorlevel 1 (
  echo.
  echo Some checks need attention. Read the messages above.
) else (
  echo.
  echo All automated checks passed.
)
pause
