@echo off
echo ========================================
echo Consumer Behavior Simulator - Backend
echo ========================================
echo.

REM Kill any process using port 8000
echo Checking for processes on port 8000...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr :8000 ^| findstr LISTENING 2^>nul') do (
    echo Found process %%a using port 8000, stopping it...
    taskkill /F /PID %%a >nul 2>&1
    timeout /t 1 >nul
)

echo.
echo Starting backend server on http://localhost:8000
echo Press Ctrl+C to stop the server
echo.

cd /d "%~dp0backend"
C:\Users\vinod\AppData\Local\Programs\Python\Python311\python.exe main.py
