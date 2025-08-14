const { app, BrowserWindow } = require('electron');
const path = require('path');
const { spawn, exec } = require('child_process');
const isDev = !app.isPackaged;

let mainWindow;
let backendProcess;

function startBackend() {
  return new Promise((resolve, reject) => {
    const isProduction = !isDev;
    const backendPath = isProduction 
      ? path.join(process.resourcesPath, 'app')
      : path.join(__dirname, 'backend');
    
    const serverPath = path.join(backendPath, 'dist', 'server.js');

    const command = isProduction ? process.execPath : 'node';
    const args = isProduction ? [serverPath] : [serverPath];
    const options = {
      cwd: backendPath,
      shell: true,
      env: {
        ...process.env,
        NODE_ENV: isProduction ? 'production' : 'development',
        PORT: 5000,
        ...(isProduction ? { ELECTRON_RUN_AS_NODE: '1' } : {})
      }
    };

    console.log(`Starting backend: ${command} ${args.join(' ')}`);
    
    backendProcess = spawn(command, args, options);

    backendProcess.stdout.on('data', (data) => {
      const output = data.toString();
      console.log(`Backend: ${output}`);
      if (/on port\s+\d+/i.test(output) || /Server\s+is\s+running/i.test(output)) {
        resolve();
      }
    });

    backendProcess.stderr.on('data', (data) => {
      console.error(`Backend Error: ${data}`);
    });

    backendProcess.on('error', (error) => {
      console.error('Failed to start backend:', error);
      reject(error);
    });
  });
}

function createWindow() {
  // Start backend server and wait for it to be ready
  startBackend().then(() => {
    // Create the browser window
    mainWindow = new BrowserWindow({
      width: 1200,
      height: 800,
      webPreferences: {
        nodeIntegration: true,
        contextIsolation: false,
        webSecurity: !isDev
      },
      show: false
    });

    // Load the frontend
    const frontendUrl = isDev 
      ? 'http://localhost:5173' 
      : `file://${path.join(__dirname, 'frontend', 'dist', 'index.html')}`;
    
    mainWindow.loadURL(frontendUrl);
    
    // Show window when page is loaded
    mainWindow.once('ready-to-show', () => {
      mainWindow.show();
      if (isDev) {
        mainWindow.webContents.openDevTools();
      }
    });

    mainWindow.on('closed', function () {
      mainWindow = null;
    });
  }).catch(err => {
    console.error('Failed to start application:', err);
    app.quit();
  });
}

app.whenReady().then(createWindow);

// Quit when all windows are closed
app.on('window-all-closed', () => {
  if (process.platform !== 'darwin') {
    if (backendProcess) backendProcess.kill();
    app.quit();
  }
});

app.on('activate', () => {
  if (mainWindow === null) createWindow();
});

// Handle backend process exit
process.on('exit', () => {
  if (backendProcess) backendProcess.kill();
});
