@echo off
echo Starting Postman Clone...
echo Frontend will run on port 3000
echo Backend will run on port 5000
echo.

REM Change to the original project directory
cd /d "F:\test\postman-electron-app"

REM Install dependencies if needed
if not exist "node_modules" (
    echo Installing dependencies...
    npm install --legacy-peer-deps
)

REM Start backend in background
echo Starting backend on port 5000...
start "Backend" cmd /k "cd backend && npm install --legacy-peer-deps && npm run dev"

REM Wait a moment for backend to start
timeout /t 3 /nobreak >nul

REM Start frontend
echo Starting frontend on port 3000...
start "Frontend" cmd /k "cd frontend && npm install --legacy-peer-deps && npm run dev"

echo.
echo Postman Clone is starting...
echo Frontend: http://localhost:3000
echo Backend: http://localhost:5000
echo.
pause
