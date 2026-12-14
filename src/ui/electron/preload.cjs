// Electron preload script — safely expose APIs from main to renderer via contextBridge
const { contextBridge, ipcRenderer } = require('electron');

contextBridge.exposeInMainWorld('electronAPI', {
  // Save host IP to file
  saveHostIP: (ip) => {
    return ipcRenderer.invoke('save-host-ip', ip);
  },
  // Load host IP from file
  loadHostIP: () => {
    return ipcRenderer.invoke('load-host-ip');
  },
  // Save keyboard shortcuts to file
  saveShortcuts: (shortcuts) => {
    return ipcRenderer.invoke('save-shortcuts', shortcuts);
  },
  // Load keyboard shortcuts from file
  loadShortcuts: () => {
    return ipcRenderer.invoke('load-shortcuts');
  },
  // Expose basic system info for debugging
  getSystemInfo: () => {
    return {
      platform: process.platform,
      version: process.version
    };
  }
});