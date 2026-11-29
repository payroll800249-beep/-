@echo off
title Telbaji Launcher
cd /d "%~dp0"
where python >nul 2>nul
if %errorlevel%==0 (
  start "" cmd /c "timeout /t 2 >nul & start "" http://localhost:8000"
  echo Telbaji chalu hocche... browser e khulbe. Bandh korte ei window close korun.
  python -m http.server 8000
) else (
  echo Python nei - index.html sorasori khulche...
  start "" index.html
)
