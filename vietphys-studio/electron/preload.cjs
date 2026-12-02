'use strict';
const { contextBridge, ipcRenderer, webUtils } = require('electron');
const call = (name) => (...args) => ipcRenderer.invoke(name, ...args);

contextBridge.exposeInMainWorld('vps', {
  init: call('app:init'),
  close: call('app:close'),
  newWindow: call('app:new-window'),
  titleColor: call('app:title-color'),
  onCloseRequest: (fn) => ipcRenderer.on('app:close-request', () => fn()),
  setSettings: call('settings:set'),
  openDialog: call('file:open-dialog'),
  saveDialog: call('file:save-dialog'),
  readFile: call('file:read'),
  listDir: call('file:list'),
  writeFile: call('file:write'),
  addRecent: call('file:recent'),
  showInFolder: call('file:show'),
  openExternal: call('file:open-external'),
  message: call('dialog:message'),
  library: { list: call('library:list'), save: call('library:save'), remove: call('library:remove') },
  recovery: { save: call('recovery:save'), clear: call('recovery:clear'), list: call('recovery:list') },
  typst: {
    preview: call('typst:preview'), exportPdf: call('typst:export'),
    exportProject: call('typst:export-project'), snippet: call('typst:snippet'), fragments: call('typst:fragments'), thumb: call('typst:thumb'),
  },
  project: { scan: call('project:scan') },
  bank: { list: call('bank:list'), save: call('bank:save'), remove: call('bank:remove'), used: call('bank:used') },
  resolveTyp: call('typst:resolve'),
  image: { metafiles: call('image:metafiles') },
  edit: call('edit:do'),
  pathOf: (file) => webUtils.getPathForFile(file),
});
