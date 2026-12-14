// Electron main process entry point
import { app, BrowserWindow, ipcMain } from 'electron';
import path from 'path';
import { fileURLToPath } from 'url';
import { createServer } from 'http';
import { readFile, writeFile, stat } from 'fs/promises';
import { existsSync, mkdirSync } from 'fs';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

const isDev = process.env.NODE_ENV === 'development' || process.argv.includes('--dev');
let mainWindow;
let staticServer = null;

// Process-level error handlers
process.on('uncaughtException', (error) => {
  console.error('Uncaught exception in main process:', error);
});

process.on('unhandledRejection', (reason, promise) => {
  console.error('Unhandled rejection in main process:', reason);
});

console.log('Electron main process starting...');
console.log('Environment:', {
  isDev,
  platform: process.platform,
  arch: process.arch,
  nodeVersion: process.version,
  electronVersion: process.versions.electron,
  __dirname
});

function guessMime(filePath) {
  const ext = path.extname(filePath).toLowerCase();
  switch (ext) {
    case '.html': return 'text/html; charset=utf-8';
    case '.js': return 'application/javascript; charset=utf-8';
    case '.css': return 'text/css; charset=utf-8';
    case '.json': return 'application/json; charset=utf-8';
    case '.svg': return 'image/svg+xml';
    case '.png': return 'image/png';
    case '.jpg':
    case '.jpeg': return 'image/jpeg';
    case '.gif': return 'image/gif';
    case '.dae': return 'model/vnd.collada+xml';
    case '.stl': return 'model/stl';
    case '.urdf': return 'text/plain; charset=utf-8';
    default: return 'application/octet-stream';
  }
}

async function createWindow() {
  console.log('Creating browser window...');

  mainWindow = new BrowserWindow({
    width: 1280,
    height: 800,
    show: false, // show after load to avoid white flash
    backgroundColor: '#000000', // black background to avoid white flash
    webPreferences: {
    contextIsolation: true,
    nodeIntegration: false,
    sandbox: false,
    preload: path.join(__dirname, 'preload.cjs')
  }
  });

  // Hide menu bar
  mainWindow.setMenu(null);

  // Forward renderer console messages to main process stdout
  mainWindow.webContents.on('console-message', (event, level, message, line, sourceId) => {
    console.log(`[Renderer Console] ${message}`);
  });

  // Show window once page is ready
  mainWindow.once('ready-to-show', () => {
    console.log('Window ready to show');
    mainWindow.show();
  });

  // Page load error listener
  mainWindow.webContents.on('did-fail-load', (event, errorCode, errorDescription, validatedURL) => {
    console.error('Failed to load page:', { errorCode, errorDescription, validatedURL });
  });

  // Handle window.open() — open fullscreen viewer in a new Electron window
  mainWindow.webContents.setWindowOpenHandler(({ url }) => {
    console.log('[WindowOpenHandler] Opening new window for:', url);

    const fullscreenWin = new BrowserWindow({
      width: 1920,
      height: 1080,
      fullscreen: true,
      backgroundColor: '#000000',
      webPreferences: {
        contextIsolation: true,
        nodeIntegration: false,
        sandbox: false,
        preload: path.join(__dirname, 'preload.cjs'),
      },
    });

    fullscreenWin.setMenu(null);

    fullscreenWin.webContents.on('console-message', (event, level, message) => {
      console.log(`[FullscreenWin] ${message}`);
    });

    fullscreenWin.on('closed', () => {
      console.log('[WindowOpenHandler] Fullscreen window closed');
    });

    fullscreenWin.loadURL(url);
    return { action: 'deny' }; // prevent default system browser
  });

  if (isDev) {
    console.log('Running in development mode, connecting to http://localhost:5173');
    try {
      await mainWindow.loadURL('http://localhost:5173');
      console.log('Development URL loaded successfully');
    } catch (error) {
      console.error('Failed to load development URL:', error);
    }
  } else {
    console.log('Running in production mode, starting static server...');
    // Start local static server in production to avoid fetch failures over file://
    const distDir = path.join(__dirname, '..', 'dist');
    console.log('Looking for dist directory at:', distDir);

    if (!existsSync(distDir)) {
      console.error('[StaticServer] dist directory not found:', distDir);
      throw new Error(`dist directory not found: ${distDir}`);
    }

    staticServer = createServer(async (req, res) => {
      try {
        let reqPath = decodeURIComponent((req.url || '').split('?')[0]);
        console.log('[StaticServer] Request:', reqPath);

        if (reqPath === '/' || reqPath === '') reqPath = '/index.html';

        // Prevent path traversal
        reqPath = reqPath.replace(/\\/g, '/').replace(/\.\./g, '');

        const fsPath = path.join(distDir, reqPath);
        let filePath = fsPath;

        // Ensure file path is within dist directory
        const normalizedPath = path.normalize(filePath);
        const normalizedDist = path.normalize(distDir);
        if (!normalizedPath.startsWith(normalizedDist)) {
          console.warn('[StaticServer] Path traversal attempt blocked:', reqPath);
          res.writeHead(403);
          res.end('Forbidden');
          return;
        }

        try {
          const s = await stat(filePath);
          if (s.isDirectory()) {
            filePath = path.join(filePath, 'index.html');
          }
        } catch (statError) {
          // Fall back to index.html (SPA routing)
          console.log('[StaticServer] File not found, serving index.html');
          filePath = path.join(distDir, 'index.html');
        }

        const data = await readFile(filePath);
        const mimeType = guessMime(filePath);

        res.setHeader('Content-Type', mimeType);
        res.setHeader('Cache-Control', 'no-cache');
        res.writeHead(200);
        res.end(data);

        console.log('[StaticServer] Served:', filePath, 'as', mimeType);
      } catch (e) {
        console.error('[StaticServer] Error serving file:', e);
        res.writeHead(404);
        res.end('Not Found');
      }
    });

    // Try preferred port first for consistent origin (localStorage persistence),
    // fall back to random port if 5173 is occupied.
    let port = 5173;
    try {
      await new Promise((resolve, reject) => {
        staticServer.listen(port, '127.0.0.1', (err) => {
          if (err) reject(err);
          else resolve();
        });
      });
      console.log('[StaticServer] Listening on preferred port', port);
    } catch {
      await new Promise((resolve, reject) => {
        staticServer.listen(0, '127.0.0.1', (err) => {
          if (err) reject(err);
          else resolve();
        });
      });
      const address = staticServer.address();
      port = typeof address === 'object' && address ? address.port : 0;
      console.log('[StaticServer] Port 5173 occupied, using random port', port);
    }
    const url = `http://127.0.0.1:${port}/index.html`;

    console.log('[StaticServer] Server started successfully');
    console.log('[StaticServer] Serving dist at', url);
    console.log('[StaticServer] Dist directory:', distDir);

    try {
      await mainWindow.loadURL(url);
      console.log('[StaticServer] URL loaded successfully');
    } catch (error) {
      console.error('[StaticServer] Failed to load URL:', error);
      throw error;
    }
  }

  mainWindow.on('closed', () => {
    console.log('Window closed');
    mainWindow = null;

    // Close static server
    if (staticServer) {
      staticServer.close(() => {
        console.log('[StaticServer] Server closed');
      });
      staticServer = null;
    }
  });
}

app.whenReady()
  .then(() => {
    console.log('App is ready, creating window...');
    return createWindow();
  })
  .catch((error) => {
    console.error('Failed to create window:', error);
    app.quit();
  });

app.on('window-all-closed', () => {
  console.log('All windows closed');
  if (process.platform !== 'darwin') {
    app.quit();
  }
});

app.on('activate', () => {
  console.log('App activated');
  if (BrowserWindow.getAllWindows().length === 0) {
    createWindow().catch((error) => {
      console.error('Failed to create window on activate:', error);
    });
  }
});

app.on('before-quit', () => {
  console.log('App is quitting...');
  if (staticServer) {
    staticServer.close();
  }
});

// Ensure config directory exists
const ensureConfigDir = (configDir) => {
  if (!existsSync(configDir)) {
    mkdirSync(configDir, { recursive: true });
    console.log('Created config directory:', configDir);
  }
};

// IPC: save host IP to file
ipcMain.handle('save-host-ip', async (event, ip) => {
  try {
    console.log('Saving host IP to file:', ip);
    const configDir = path.join(app.getPath('userData'), 'config');
    const ipConfigFile = path.join(configDir, 'ip.json');
    
    ensureConfigDir(configDir);
    
    const config = {
      hostIP: ip,
      updatedAt: new Date().toISOString()
    };
    
    await writeFile(ipConfigFile, JSON.stringify(config, null, 2));
    console.log('IP saved successfully to:', ipConfigFile);
    return { success: true, ip };
  } catch (error) {
    console.error('Error saving IP:', error);
    return { success: false, error: error.message };
  }
});

// IPC: load host IP from file
ipcMain.handle('load-host-ip', async (event) => {
  try {
    const configDir = path.join(app.getPath('userData'), 'config');
    const ipConfigFile = path.join(configDir, 'ip.json');
    
    console.log('Loading host IP from file:', ipConfigFile);
    
    if (existsSync(ipConfigFile)) {
      const data = await readFile(ipConfigFile, 'utf8');
      const config = JSON.parse(data);
      console.log('IP loaded successfully:', config.hostIP);
      return { success: true, ip: config.hostIP };
    } else {
      console.log('IP config file not found, returning default');
      return { success: false, error: 'File not found' };
    }
  } catch (error) {
    console.error('Error loading IP:', error);
    return { success: false, error: error.message };
  }
});

// IPC: save keyboard shortcuts to file
ipcMain.handle('save-shortcuts', async (event, shortcuts) => {
  try {
    const configDir = path.join(app.getPath('userData'), 'config');
    ensureConfigDir(configDir);
    await writeFile(
      path.join(configDir, 'shortcuts.json'),
      JSON.stringify({ shortcuts: shortcuts || {}, updatedAt: new Date().toISOString() }, null, 2),
    );
    console.log('Shortcuts saved');
    return { success: true };
  } catch (error) {
    console.error('Error saving shortcuts:', error);
    return { success: false, error: error.message };
  }
});

// IPC: load keyboard shortcuts from file
ipcMain.handle('load-shortcuts', async (event) => {
  try {
    const shortcutsFile = path.join(app.getPath('userData'), 'config', 'shortcuts.json');
    if (existsSync(shortcutsFile)) {
      const data = await readFile(shortcutsFile, 'utf8');
      const config = JSON.parse(data);
      return { success: true, shortcuts: config.shortcuts || {} };
    }
    return { success: false };
  } catch (error) {
    console.error('Error loading shortcuts:', error);
    return { success: false, error: error.message };
  }
});
