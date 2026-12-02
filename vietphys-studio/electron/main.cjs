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
  return { settings: { ...settings, recent: settings.recent.filter((f) => fs.existsSync(f)), projects: (settings.projects || []).filter((d) => fs.existsSync(d)) }, openPath, version: app.getVersion(), typst: await typst.version(), fonts: await typst.fontList() };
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
// Tên các tệp (không gồm thư mục con) trong một thư mục; thư mục không có thì trả mảng rỗng.
handle('file:list', async (e, dir) => { try { return (await fsp.readdir(dir, { withFileTypes: true })).filter((d) => d.isFile()).map((d) => d.name); } catch { return []; } });
// Cắt, sao chép, dán (giữ định dạng), dán chỉ chữ cho menu chuột phải: dùng đúng lệnh sửa của cửa sổ như phím tắt.
handle('edit:do', (e, action) => { if (['cut', 'copy', 'paste', 'pasteAndMatchStyle', 'selectAll', 'delete'].includes(action)) e.sender[action](); });
// Ảnh WMF/EMF trong tệp Word (công thức MathType, hình vẽ cũ) → PNG 300 dpi bằng System.Drawing của Windows.
// Gom cả loạt trong một lần gọi PowerShell; ảnh nào không đọc được trả null.
const META_PS = `param([string]$dir)
Add-Type -AssemblyName System.Drawing
Get-ChildItem -LiteralPath $dir -File | Where-Object { $_.Extension -in '.wmf', '.emf' } | ForEach-Object {
  try {
    $m = New-Object System.Drawing.Imaging.Metafile($_.FullName)
    $dpi = 300
    $W = [Math]::Max(1, [int]($m.Width / $m.HorizontalResolution * $dpi))
    $H = [Math]::Max(1, [int]($m.Height / $m.VerticalResolution * $dpi))
    $bmp = New-Object System.Drawing.Bitmap($W, $H)
    $bmp.SetResolution($dpi, $dpi)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = 'AntiAlias'; $g.TextRenderingHint = 'AntiAliasGridFit'; $g.InterpolationMode = 'HighQualityBicubic'
    $g.Clear([System.Drawing.Color]::Transparent)
    $g.DrawImage($m, 0, 0, $W, $H)
    $g.Dispose(); $bmp.Save($_.FullName + '.png', [System.Drawing.Imaging.ImageFormat]::Png); $bmp.Dispose(); $m.Dispose()
  } catch { }
}
`;
handle('image:metafiles', async (e, items) => {
  if (process.platform !== 'win32' || !Array.isArray(items) || !items.length) return (items || []).map(() => null);
  const zlib = require('node:zlib');
  const { execFile } = require('node:child_process');
  const dir = path.join(buildRoot, 'meta-' + process.pid + '-' + Date.now());
  await fsp.mkdir(dir, { recursive: true });
  try {
    const names = await Promise.all(items.map(async (it, i) => {
      let buf = Buffer.from(it.b64, 'base64');
      let ext = String(it.ext || '').toLowerCase();
      if (ext === 'wmz' || ext === 'emz') { try { buf = zlib.gunzipSync(buf); } catch { return null; } ext = ext === 'wmz' ? 'wmf' : 'emf'; }
      if (ext !== 'wmf' && ext !== 'emf') return null;
      const f = path.join(dir, i + '.' + ext);
      await fsp.writeFile(f, buf);
      return f;
    }));
    const ps = path.join(dir, 'conv.ps1');
    await fsp.writeFile(ps, '﻿' + META_PS, 'utf8');
    await new Promise((res) => execFile('powershell.exe', ['-NoProfile', '-NonInteractive', '-ExecutionPolicy', 'Bypass', '-File', ps, dir], { windowsHide: true, timeout: 180000 }, () => res()));
    return await Promise.all(names.map((f) => (f ? fsp.readFile(f + '.png', 'base64').catch(() => null) : null)));
  } finally { fsp.rm(dir, { recursive: true, force: true }).catch(() => {}); }
});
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

// ---------- Dự án: một thư mục gồm nhiều tệp .typ ----------
// Gốc Typst của một tệp: thư mục gần nhất có typst.toml hoặc .git (như khi biên dịch với --root).
function typstRoot(file) {
  for (let d = path.dirname(file); path.dirname(d) !== d; d = path.dirname(d)) if (fs.existsSync(path.join(d, 'typst.toml')) || fs.existsSync(path.join(d, '.git'))) return d;
  return path.dirname(file);
}
// Đường dẫn trong #include/#import: tương đối theo tệp, hoặc bắt đầu bằng "/" là tính từ gốc.
function resolveTyp(from, rel) {
  const p = rel.startsWith('/') ? path.join(typstRoot(from), rel) : path.resolve(path.dirname(from), rel);
  return fs.existsSync(p) ? p : null;
}
const SKIP_DIRS = new Set(['node_modules', '.git', '.kiem-tra', 'out', 'release', 'dist', 'xuat', '__pycache__', '.typst-packages', 'resources']);
const stripComments = (s) => s.replace(/\/\*[\s\S]*?\*\//g, '').replace(/(^|[^:"])\/\/[^\n]*/g, '$1');
function scanProject(dir) {
  const files = [];
  const walk = (d, depth) => {
    if (depth > 6 || files.length > 2000) return;
    let items = [];
    try { items = fs.readdirSync(d, { withFileTypes: true }); } catch { return; }
    for (const it of items.sort((a, b) => a.name.localeCompare(b.name, 'vi', { numeric: true }))) {
      const full = path.join(d, it.name);
      if (it.isDirectory()) { if (!SKIP_DIRS.has(it.name) && !it.name.startsWith('.')) walk(full, depth + 1); }
      else if (/\.typ$/i.test(it.name)) files.push(full);
    }
  };
  walk(dir, 0);
  const info = files.map((file) => {
    let src = '';
    try { src = fs.readFileSync(file, 'utf8'); } catch { /* bỏ qua */ }
    const code = stripComments(src);
    const includes = [...code.matchAll(/#include\s+"([^"]+)"/g)].map((m) => resolveTyp(file, m[1])).filter(Boolean);
    // Tên tài liệu: title của #set document, nếu không thì title dài nhất trong các lời gọi (bỏ qua tên bìa chung), rồi tiêu đề mục đầu tiên.
    const titles = [...code.matchAll(/\btitle:\s*"([^"]{2,120})"/g)].map((m) => m[1]);
    const title = /#set\s+document\([^)]*title:\s*"([^"]{2,160})"/.exec(code)?.[1] || titles.sort((a, b) => b.length - a.length)[0]
      || /^=\s+(.+)$/m.exec(code)?.[1]?.replace(/[*_#]|<[^>]+>/g, '').trim() || /subtitle:\s*\[([^\]]{2,120})\]/.exec(code)?.[1] || '';
    // Tài liệu chính: có lệnh dựng khuôn trang (#show: …, #set page) để biên dịch độc lập,
    // trừ tệp trong thư mục công cụ, hình (scripts, kiểm thử, images…).
    const tool = /(^|[\\/])(scripts?|tests?|kiem-thu|kiem-tra|gemini-gem|images?|hinh|assets)([\\/])/i.test(path.relative(dir, file));
    const standalone = !tool && (/#show\s*:\s*[\p{L}_]/u.test(code) || /#set\s+page\(/.test(code));
    const stat = fs.statSync(file);
    return { file, rel: path.relative(dir, file).split(path.sep).join('/'), title, standalone, includes, size: stat.size, mtime: stat.mtimeMs };
  });
  const parents = new Map();
  for (const f of info) for (const c of f.includes) parents.set(c, [...(parents.get(c) || []), path.relative(dir, f.file).split(path.sep).join('/')]);
  return {
    dir, name: path.basename(dir),
    // Tài liệu chính là tệp biên dịch độc lập; tệp con là tệp được gộp (#include) mà không tự dựng khuôn trang.
    files: info.map((f) => ({ ...f, includedBy: parents.get(f.file) || [], main: f.standalone, includes: f.includes.map((c) => path.relative(dir, c).split(path.sep).join('/')) })),
  };
}
function addRecentProject(dir) {
  settings.projects = [dir, ...(settings.projects || []).filter((d) => d !== dir)].slice(0, 10);
  saveSettings();
}
handle('project:scan', (e, dir) => { if (!dir || !fs.existsSync(dir)) return null; addRecentProject(dir); return scanProject(dir); });
handle('typst:resolve', (e, from, rel) => resolveTyp(from, rel));

// ---------- Kho học liệu: mỗi câu hỏi, ví dụ, khối là một tệp JSON ----------
// Kho riêng nằm trong dữ liệu app; kho chung (của tổ, đi theo repo) nằm ở vietphys-studio/library/bank khi đã chọn thư mục thư viện.
function bankDirs() {
  return { user: path.join(dataDir, 'bank'), repo: settings.libraryDir ? path.join(settings.libraryDir, 'vietphys-studio', 'library', 'bank') : null };
}
const safeId = (id) => String(id || '').replace(/[^\w-]/g, '');
function bankFind(id) {
  const d = bankDirs();
  for (const dir of [d.user, d.repo]) { const f = dir && path.join(dir, safeId(id) + '.json'); if (f && fs.existsSync(f)) return f; }
  return null;
}
handle('bank:list', () => {
  const d = bankDirs(), out = [];
  for (const [origin, dir] of [['user', d.user], ['repo', d.repo]]) {
    if (!dir || !fs.existsSync(dir)) continue;
    for (const f of fs.readdirSync(dir)) if (f.endsWith('.json')) { const it = readJson(path.join(dir, f), null); if (it && it.id) out.push({ ...it, origin }); }
  }
  return out;
});
// Lưu câu: có id thì ghi đè đúng tệp cũ và tăng số phiên bản; chưa có thì tạo mới.
handle('bank:save', (e, item, shared) => {
  const now = Date.now();
  const old = item.id ? bankFind(item.id) : null;
  const prev = old ? readJson(old, {}) : null;
  const id = safeId(item.id) || 'hl-' + now.toString(36) + '-' + Math.random().toString(36).slice(2, 6);
  const d = bankDirs();
  const file = old || path.join(shared && d.repo ? d.repo : d.user, id + '.json');
  fs.mkdirSync(path.dirname(file), { recursive: true });
  const { origin, ...rest } = item;
  const next = { ...rest, id, rev: (prev?.rev || 0) + (prev && item.bumpRev !== false ? 1 : prev ? 0 : 1), created: prev?.created || now, updated: now, uses: prev?.uses || item.uses || [] };
  delete next.bumpRev;
  fs.writeFileSync(file, JSON.stringify(next));
  return { ...next, origin: d.repo && file.startsWith(d.repo) ? 'repo' : 'user' };
});
handle('bank:remove', (e, id) => { const f = bankFind(id); if (f) fs.rmSync(f); });
// Ghi lại tài liệu đã dùng câu (lịch sử sử dụng).
handle('bank:used', (e, ids, doc) => {
  for (const id of ids || []) {
    const f = bankFind(id);
    if (!f) continue;
    const it = readJson(f, null);
    if (!it) continue;
    it.uses = [{ doc: doc || 'Tài liệu chưa lưu', time: Date.now() }, ...(it.uses || []).filter((u) => u.doc !== doc)].slice(0, 30);
    fs.writeFileSync(f, JSON.stringify(it));
  }
});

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
    for (const n of names) {
      const file = n.startsWith('tree/') ? path.join(path.dirname(out), path.normalize(n.slice(5)).replace(/^([\\/])+/, '')) : path.join(path.dirname(out), 'assets', path.basename(n));
      if (!file.startsWith(path.dirname(out))) continue;
      await fsp.mkdir(path.dirname(file), { recursive: true });
      await fsp.writeFile(file, Buffer.from(assets[n], 'base64'));
    }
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
