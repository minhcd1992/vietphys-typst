'use strict';
const { app, BrowserWindow, dialog, ipcMain, shell, Menu } = require('electron');
const fs = require('node:fs');
const fsp = require('node:fs/promises');
const path = require('node:path');
const { createTypst } = require('./typst.cjs');

if (process.env.VPS_USER_DATA) app.setPath('userData', process.env.VPS_USER_DATA);
const resourceDir = app.isPackaged ? process.resourcesPath : path.join(__dirname, '..', 'resources');
const dataDir = app.getPath('userData');
const buildRoot = path.join(dataDir, 'build');
const recoveryDir = path.join(dataDir, 'recovery');
for (const d of [buildRoot, recoveryDir]) fs.mkdirSync(d, { recursive: true });

const typst = createTypst({ resourceDir, dataDir });
const settingsFile = path.join(dataDir, 'settings.json');
let settings = { recent: [], libraryDir: '', ...readJson(settingsFile, {}) };

function readJson(file, fallback) {
  try { return JSON.parse(fs.readFileSync(file, 'utf8')); } catch { return fallback; }
}
function saveSettings() { fs.writeFileSync(settingsFile, JSON.stringify(settings, null, 2)); }
function addRecent(file) {
  settings.recent = [file, ...settings.recent.filter((f) => f !== file)].slice(0, 15);
  saveSettings();
}

const isDoc = (p) => /\.vps$/i.test(p) && fs.existsSync(p);
const argDoc = (argv) => argv.slice(1).find((a) => isDoc(a));

// ---------- Cửa sổ ----------
const pendingOpen = new Map();
const allowClose = new Set();

function createWindow(openPath) {
  const win = new BrowserWindow({
    width: 1500, height: 900, minWidth: 960, minHeight: 600, show: false, backgroundColor: '#eef1f6',
    icon: path.join(__dirname, '..', 'assets', 'icon.png'),
    titleBarStyle: 'hidden',
    titleBarOverlay: { color: '#1d3b7a', symbolColor: '#ffffff', height: 38 },
    webPreferences: { preload: path.join(__dirname, 'preload.cjs'), contextIsolation: true, nodeIntegration: false, sandbox: true, spellcheck: false },
  });
  const id = win.webContents.id;
  if (openPath) pendingOpen.set(id, openPath);
  win.once('ready-to-show', () => { if (!process.env.VPS_TEST) win.maximize(); win.show(); });
  win.loadFile(path.join(__dirname, '..', 'out', 'index.html'));
  win.webContents.setWindowOpenHandler(({ url }) => { if (/^https?:/.test(url)) shell.openExternal(url); return { action: 'deny' }; });
  win.webContents.on('will-navigate', (e) => e.preventDefault());
  win.on('close', (e) => {
    if (allowClose.has(id) || win.webContents.isDestroyed() || win.webContents.isCrashed()) return;
    e.preventDefault();
    win.webContents.send('app:close-request');
  });
  win.on('closed', () => {
    allowClose.delete(id);
    fsp.rm(path.join(buildRoot, 'w' + process.pid + '-' + id), { recursive: true, force: true }).catch(() => {});
  });
  return win;
}

const winOf = (e) => BrowserWindow.fromWebContents(e.sender);
const buildDir = (e, sub) => path.join(buildRoot, 'w' + process.pid + '-' + e.sender.id, sub || 'preview');

// ---------- IPC ----------
const handle = (name, fn) => ipcMain.handle(name, fn);

handle('app:init', async (e) => {
  const openPath = pendingOpen.get(e.sender.id) || null;
  pendingOpen.delete(e.sender.id);
  if (settings.libraryDir) await typst.useLibrary(settings.libraryDir);
  return { settings: { ...settings, recent: settings.recent.filter((f) => fs.existsSync(f)) }, openPath, version: app.getVersion(), typst: await typst.version(), fonts: await typst.fontList() };
});
handle('app:close', (e) => { allowClose.add(e.sender.id); winOf(e).close(); });
handle('app:new-window', () => { createWindow(); });
handle('app:title-color', (e, color, symbol) => { try { winOf(e).setTitleBarOverlay({ color, symbolColor: symbol }); } catch { /* không hỗ trợ */ } });
handle('settings:set', async (e, patch) => {
  Object.assign(settings, patch);
  saveSettings();
  if ('libraryDir' in patch) return typst.useLibrary(patch.libraryDir);
  return { ok: true };
});

handle('file:open-dialog', async (e, { filters, multi, dir }) => {
  const r = await dialog.showOpenDialog(winOf(e), { filters, properties: [dir ? 'openDirectory' : 'openFile', ...(multi ? ['multiSelections'] : [])] });
  return r.canceled ? null : (multi ? r.filePaths : r.filePaths[0]);
});
handle('file:save-dialog', async (e, { defaultPath, filters }) => {
  const r = await dialog.showSaveDialog(winOf(e), { defaultPath, filters });
  return r.canceled ? null : r.filePath;
});
handle('file:read', async (e, file, encoding) => fsp.readFile(file, encoding || 'utf8'));
// Ghi qua tệp tạm rồi đổi tên để không hỏng tài liệu khi mất điện giữa chừng.
handle('file:write', async (e, file, data, encoding) => {
  const tmp = file + '.tmp-' + process.pid;
  try {
    await fsp.writeFile(tmp, data, encoding || 'utf8');
    await fsp.rename(tmp, file);
    return { ok: true };
  } catch (err) {
    await fsp.rm(tmp, { force: true }).catch(() => {});
    return { ok: false, error: err.code === 'EBUSY' || err.code === 'EPERM' ? 'Tệp đang mở trong chương trình khác: ' + file : err.message };
  }
});
handle('file:recent', (e, file) => { addRecent(file); return settings.recent; });
handle('file:show', (e, file) => shell.showItemInFolder(file));
handle('file:open-external', (e, file) => shell.openPath(file));
handle('dialog:message', async (e, opts) => (await dialog.showMessageBox(winOf(e), { noLink: true, ...opts })).response);

// Mẫu tài liệu và hình dùng lại: bản đóng gói, bản trong repo thư viện (nếu chọn) và bản riêng của người dùng.
const KINDS = new Set(['templates', 'figures']);
function libraryDirs(kind) {
  if (!KINDS.has(kind)) throw new Error('kind');
  const repo = settings.libraryDir && path.join(settings.libraryDir, 'vietphys-studio', 'library', kind);
  return { bundled: path.join(resourceDir, 'library', kind), repo: repo || null, user: path.join(dataDir, kind) };
}
handle('library:list', (e, kind) => {
  const d = libraryDirs(kind), out = new Map();
  for (const origin of ['bundled', 'repo', 'user']) {
    const dir = d[origin];
    if (!dir || !fs.existsSync(dir)) continue;
    for (const f of fs.readdirSync(dir)) if (f.endsWith('.json')) out.set(f, { ...readJson(path.join(dir, f), {}), id: f, origin });
  }
  return [...out.values()].filter((x) => x.name);
});
handle('library:save', (e, kind, item, shared) => {
  const d = libraryDirs(kind), dir = shared && d.repo ? d.repo : d.user;
  fs.mkdirSync(dir, { recursive: true });
  const slug = (item.name || 'mau').normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/đ/gi, 'd').replace(/[^\w-]+/g, '-').replace(/^-+|-+$/g, '').toLowerCase() || 'mau';
  let id = slug + '.json';
  for (let n = 2; fs.existsSync(path.join(dir, id)); n++) id = slug + '-' + n + '.json';
  fs.writeFileSync(path.join(dir, id), JSON.stringify(item));
  return id;
});
handle('library:remove', (e, kind, id) => {
  const d = libraryDirs(kind);
  for (const dir of [d.user, d.repo]) { const f = dir && path.join(dir, path.basename(id)); if (f && fs.existsSync(f)) { fs.rmSync(f); return; } }
});

// Khôi phục khi app bị tắt đột ngột
handle('recovery:save', (e, data) => fsp.writeFile(path.join(recoveryDir, 'w' + e.sender.id + '-' + process.pid + '.json'), JSON.stringify(data)));
handle('recovery:clear', (e, name) => fsp.rm(path.join(recoveryDir, name ? path.basename(name) : 'w' + e.sender.id + '-' + process.pid + '.json'), { force: true }));
handle('recovery:list', (e) => fs.readdirSync(recoveryDir).filter((f) => f.endsWith('.json') && (f === `w${e.sender.id}-${process.pid}.json` || !f.endsWith('-' + process.pid + '.json')))
  .map((f) => ({ name: f, ...readJson(path.join(recoveryDir, f), {}) })));

// Typst
handle('typst:preview', async (e, { source, assets, inputs }) => {
  const dir = buildDir(e);
  await typst.writeProject(dir, source, assets);
  const [r, marks] = await Promise.all([typst.compile({ dir, inputs }), typst.positions({ dir, inputs })]);
  const pdf = r.ok ? await fsp.readFile(r.out) : null;
  return { ok: r.ok, pdf, marks, diagnostics: r.diagnostics, ms: r.ms };
});
handle('typst:export', async (e, { source, assets, inputs, out }) => {
  // Biên dịch ra tệp tạm trước: báo rõ khi PDF đích đang bị chương trình khác giữ.
  const dir = buildDir(e, 'export');
  const r = await typst.compile({ dir, source, assets, inputs });
  if (!r.ok) return r;
  try { await fsp.copyFile(r.out, out); } catch (err) {
    return { ok: false, diagnostics: [{ level: 'error', message: 'Không ghi được ' + path.basename(out) + (err.code === 'EBUSY' || err.code === 'EPERM' ? ' (tệp đang mở trong chương trình khác)' : ': ' + err.message), lines: [], hints: [] }] };
  }
  return { ...r, out };
});
handle('typst:export-project', async (e, { source, assets, out }) => {
  await fsp.writeFile(out, source, 'utf8');
  const names = Object.keys(assets || {});
  if (names.length) {
    const dir = path.join(path.dirname(out), 'assets');
    await fsp.mkdir(dir, { recursive: true });
    for (const n of names) await fsp.writeFile(path.join(dir, path.basename(n)), Buffer.from(assets[n], 'base64'));
  }
  return { ok: true };
});
handle('typst:thumb', async (e, { source, assets }) => {
  const r = await typst.compile({ dir: buildDir(e, 'thumb'), source, assets, inputs: { gv: 'false' }, format: 'png', extra: ['--pages', '1', '--ppi', '48'] });
  return r.ok ? fsp.readFile(r.out, 'base64') : null;
});
handle('typst:fragments', (e, opts) => typst.fragments(opts));
handle('typst:snippet', (e, opts) => typst.snippet(opts));

// ---------- Vòng đời ----------
Menu.setApplicationMenu(null);
const single = process.env.VPS_TEST || app.requestSingleInstanceLock();
if (!single) app.quit();
else {
  app.on('second-instance', (e, argv) => {
    const file = argDoc(argv);
    createWindow(file);
  });
  app.whenReady().then(() => createWindow(argDoc(process.argv)));
  app.on('window-all-closed', () => app.quit());
}
