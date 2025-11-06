const { app, BrowserWindow, globalShortcut } = require('electron');
const path = require('path');

let mainWindow;

function createWindow() {
    mainWindow = new BrowserWindow({
        width: 1400,
        height: 900,
        webPreferences: {
            nodeIntegration: false,
            contextIsolation: true
        },
        title: 'Keyboard Tester'
    });

    mainWindow.loadFile('index.html');

    // Open DevTools in development (optional)
    // mainWindow.webContents.openDevTools();

    // Disable menu bar
    mainWindow.setMenuBarVisibility(false);

    // Register global shortcuts to capture more keys
    // This helps capture F-keys and other special keys
    const keysToCapture = [
        'F1', 'F2', 'F3', 'F4', 'F5', 'F6', 'F7', 'F8', 'F9', 'F10', 'F11', 'F12',
        'CommandOrControl+R', 'CommandOrControl+Shift+R', 'CommandOrControl+W'
    ];

    keysToCapture.forEach(key => {
        globalShortcut.register(key, () => {
            // Prevent default behavior, let the app handle it
            mainWindow.webContents.send('key-pressed', key);
        });
    });

    mainWindow.on('closed', () => {
        mainWindow = null;
    });
}

app.on('ready', createWindow);

app.on('window-all-closed', () => {
    if (process.platform !== 'darwin') {
        app.quit();
    }
});

app.on('activate', () => {
    if (mainWindow === null) {
        createWindow();
    }
});

app.on('will-quit', () => {
    // Unregister all shortcuts
    globalShortcut.unregisterAll();
});
