@echo off
echo ========================================
echo Consumer Behavior Simulator - Frontend
echo ========================================
echo.

cd /d "%~dp0frontend"

REM Check if node_modules exists
if not exist "node_modules" (
    echo node_modules not found. Installing packages...
    echo This may take a few minutes...
    echo.
    call npm install
    echo.
    echo Packages installed!
    echo.
) else (
    echo Packages already installed.
    echo.
)

echo Starting frontend development server...
echo Frontend will be available at http://localhost:3000
echo Press Ctrl+C to stop the server
echo.

call npm run dev
