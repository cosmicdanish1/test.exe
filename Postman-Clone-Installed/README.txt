# Postman Clone - Installed Application

## Quick Start
1. Double-click "start-app.bat" to run the application
2. Or run "create-shortcut.bat" to create a desktop shortcut

## Configuration
- Frontend Port: 3000
- Backend Port: 5000
- Install Date: 13/8/2025

## Access URLs
- Frontend: http://localhost:3000
- Backend: http://localhost:5000

## Requirements
- Node.js must be installed
- Ports 3000 and 5000 must be available

## Troubleshooting
If the app doesn't start, make sure:
1. Node.js is installed (node --version)
2. Ports are not in use by other applications
3. You have internet connection for npm install
4. Check installer.log for detailed error information

## Dependency Issues
If you see npm ERESOLVE errors:
- The installer uses --legacy-peer-deps to resolve conflicts
- This is normal for TypeScript/ESLint projects
- The app will work correctly despite the warnings

## Logs
- Installer log: installer.log
- Application logs will be shown in the command windows

Enjoy using Postman Clone!
