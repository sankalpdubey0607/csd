@echo off
echo Starting Consumer Behavior Simulator Backend...
echo.

REM Check if port 8000 is in use and kill it
echo Checking if port 8000 is already in use...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr :8000 ^| findstr LISTENING') do (
    echo Port 8000 is in use by PID %%a, killing it...
    taskkill /F /PID %%a >nul 2>&1
    timeout /t 1 >nul
)

echo Starting backend server...
cd backend
C:\Users\vinod\AppData\Local\Programs\Python\Python311\python.exe main.py
pause
     netstat -ano | findstr :8000
     taskkill /F /PID <PID>
     C:\Users\vinod\AppData\Local\Programs\Python\Python311\python.exe "D:\Consumer simulation app\backend\main.py"
     
