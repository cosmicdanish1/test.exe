# Postman Clone Installer Launchers

This folder contains several ways to launch the Postman Clone installer:

## 🚀 Quick Start Options

### Option 1: Batch File (Recommended)
**File:** `Postman-Clone-Installer.bat`
- Double-click to run
- Shows a nice console interface
- Checks for Node.js and required files
- Easy to use and understand

### Option 2: PowerShell Script
**File:** `run-installer.ps1`
- Right-click → "Run with PowerShell"
- More detailed error checking
- Colored output

### Option 3: VBScript
**File:** `Postman-Clone-Installer.vbs`
- Double-click to run
- Silent execution (no console window)
- Shows error messages in popup dialogs

## 🔧 Converting to .exe

If you want a true `.exe` file, you can convert any of these using:

### For Batch Files:
1. Download **Bat To Exe Converter** (free)
2. Open the tool
3. Select `Postman-Clone-Installer.bat`
4. Choose an icon (optional)
5. Click "Convert"

### For VBScript:
1. Download **VBS to EXE Converter** (free)
2. Select `Postman-Clone-Installer.vbs`
3. Choose an icon (optional)
4. Click "Convert"

## 📋 Requirements

Before running any launcher, make sure you have:
- ✅ Node.js installed (https://nodejs.org/)
- ✅ All installer files in the same folder:
  - `installer.js`
  - `installer.html`
  - `package.json`
  - `node_modules/` folder

## 🎯 How It Works

1. **Launcher checks** for Node.js installation
2. **Verifies** all required files are present
3. **Runs** `npx electron installer.js`
4. **Opens** the installer UI where you can:
   - Set frontend port (default: 3000)
   - Set backend port (default: 5000)
   - Click "Install" to start the installation
   - Watch progress with a beautiful UI

## 🚨 Troubleshooting

### "Node.js is not installed"
- Download and install Node.js from https://nodejs.org/
- Restart your computer after installation

### "installer.js not found"
- Make sure you're running the launcher from the project folder
- Check that all files are present

### "Permission denied"
- Right-click the launcher → "Run as administrator"

## 📁 File Structure

```
postman-electron-app/
├── Postman-Clone-Installer.bat     ← Main launcher
├── Postman-Clone-Installer.vbs     ← Alternative launcher
├── run-installer.ps1               ← PowerShell launcher
├── installer.js                    ← Installer logic
├── installer.html                  ← Installer UI
├── package.json                    ← Dependencies
└── node_modules/                   ← Node.js packages
```

## 🎉 Success!

After installation, you'll have:
- Frontend running on your chosen port (e.g., http://localhost:3000)
- Backend running on your chosen port (e.g., http://localhost:5000)
- Desktop shortcut to start the app
- All files in `Postman-Clone-Installed/` folder

Enjoy using Postman Clone! 🚀

