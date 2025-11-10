# Quick Start Guide

## Prerequisites

- **Python 3.11** installed (found at: `C:\Users\vinod\AppData\Local\Programs\Python\Python311\`)
- **Node.js 18+** installed

## Step 1: Start the Backend (FastAPI)

### Option A: Using the Startup Script (Windows)
1. Double-click `start-backend.bat` or run it from command prompt

### Option B: Manual Setup
1. Open a terminal/command prompt
2. Navigate to the backend folder:
   ```bash
   cd backend
   ```
3. Run the server directly (packages are already installed):
   ```bash
   C:\Users\vinod\AppData\Local\Programs\Python\Python311\python.exe main.py
   ```

✅ **Backend is running** when you see: `Uvicorn running on http://0.0.0.0:8000`

You can test it by opening: http://localhost:8000 in your browser (you should see API documentation)

## Step 2: Start the Frontend (Next.js)

### Option A: Using the Startup Script (Windows)
1. Open a **new** terminal/command prompt window
2. Double-click `start-frontend.bat` or run it from command prompt

### Option B: Manual Setup
1. Open a **new** terminal/command prompt (keep the backend running!)
2. Navigate to the frontend folder:
   ```bash
   cd frontend
   ```
3. Install dependencies (first time only):
   ```bash
   npm install
   ```
4. Start the development server:
   ```bash
   npm run dev
   ```

✅ **Frontend is running** when you see: `Ready on http://localhost:3000`

## Step 3: Open the Application

1. Open your web browser
2. Navigate to: **http://localhost:3000**
3. You should see the Consumer Behavior Simulator interface

## Using the Application

1. **Enter a Prompt**: Describe any consumer behavior scenario in the large prompt box
   - Examples:
     - "How do millennials in urban areas respond to social media campaigns for new smartphones?"
     - "Simulate consumer behavior for a $50 product with 20% discount"
     - "What is the engagement rate for luxury brand launches among high-income consumers?"

2. **Run Simulation**: Click the "Run Simulation" button

3. **View Results**: 
   - See conversion rate, engagement rate, and sentiment metrics
   - Explore interactive charts showing consumer behavior patterns

## Troubleshooting

### Backend won't start
- Make sure Python 3.11 is installed at: `C:\Users\vinod\AppData\Local\Programs\Python\Python311\`
- Packages are already installed, so you can run directly with: `C:\Users\vinod\AppData\Local\Programs\Python\Python311\python.exe backend\main.py`
- Make sure port 8000 is not in use by another application

### Frontend won't start
- Make sure Node.js is installed: `node --version`
- Make sure port 3000 is not in use
- Delete `node_modules` folder and `package-lock.json`, then run `npm install` again

### CORS Errors
- Make sure backend is running on port 8000
- Make sure frontend is running on port 3000
- Check that backend CORS is configured correctly (already done in main.py)

### API Connection Failed
- Verify backend is running: Open http://localhost:8000
- Check browser console for errors (F12 → Console tab)
- Make sure both servers are running simultaneously

## Stopping the Servers

- **Backend**: Press `Ctrl+C` in the backend terminal
- **Frontend**: Press `Ctrl+C` in the frontend terminal

## Next Steps

- Read the full [README.md](README.md) for more details
- Explore the code to understand how the simulation works
- Modify simulation parameters in `backend/main.py` to adjust behavior
