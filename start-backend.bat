@echo off
echo Starting Consumer Behavior Simulator Backend...
cd backend
C:\Users\vinod\AppData\Local\Programs\Python\Python311\python.exe -m venv venv 2>nul
call venv\Scripts\activate.bat
C:\Users\vinod\AppData\Local\Programs\Python\Python311\python.exe -m pip install -r requirements.txt >nul 2>&1
C:\Users\vinod\AppData\Local\Programs\Python\Python311\python.exe main.py
