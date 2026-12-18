@echo off
cd /d "%~dp0"
set "PY="
py --version >nul 2>nul && set "PY=py"
if not defined PY (python --version >nul 2>nul && set "PY=python")
if not defined PY set "PY=C:\Users\Lenovo\AppData\Local\Programs\Python\Python315\python.exe"
start "" "http://127.0.0.1:8932"
"%PY%" -m http.server 8932 --bind 127.0.0.1
if errorlevel 1 pause
