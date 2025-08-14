@echo off
echo Using original frontend and backend directories...
echo.
echo Frontend: F:\test\postman-electron-app\frontend
echo Backend: F:\test\postman-electron-app\backend
echo.
echo Starting Postman Clone with original directories...
cd /d "F:\test\postman-electron-app"
npm install --legacy-peer-deps
npm run dev
pause
