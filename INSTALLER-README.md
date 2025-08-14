# 🚀 Postman Clone Installer

A simple and beautiful installer for the Postman Clone application.

## Features

✅ **Node.js Detection** - Automatically checks if Node.js is installed  
✅ **Port Configuration** - Set custom ports for frontend and backend  
✅ **Beautiful UI** - Modern gradient design with progress indicators  
✅ **Simple Setup** - Easy to use interface  

## How to Use

### Option 1: Run Installer Directly
1. Make sure Node.js is installed on your system
2. Double-click `run-installer.bat` to start the installer
3. Follow the on-screen instructions

### Option 2: Build Executable
1. Run the build script:
   ```bash
   node build-installer.js
   ```
2. Check the `installer-dist` folder for your executable
3. Run the generated `.exe` file

### Option 3: Manual Run
1. Install dependencies:
   ```bash
   npm install electron
   ```
2. Run the installer:
   ```bash
   npx electron installer.js
   ```

## What the Installer Does

1. **Checks Node.js** - Verifies Node.js is installed and shows version
2. **Configures Ports** - Allows you to set frontend (default: 3000) and backend (default: 5000) ports
3. **Installs Application** - Creates configuration files and shortcuts

## Files Created

- `app-config.json` - Application configuration with port settings
- `start-app.bat` - Script to start the application
- Desktop shortcut (if selected)

## Requirements

- Windows 10 or later
- Node.js 16+ installed
- At least 100MB free disk space

## Troubleshooting

**Node.js not found**: Download and install Node.js from https://nodejs.org/

**Port already in use**: Change the port numbers in the installer

**Installation fails**: Check that you have write permissions to the installation directory

## Next Steps

After installation, you can:
1. Run the application using the desktop shortcut
2. Modify `app-config.json` to change port settings
3. Use `start-app.bat` to launch the application manually
