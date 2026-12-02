// Gọi Typst đi kèm app: biên dịch tài liệu, dựng hình lẻ, truy vấn vị trí khối.
'use strict';
const { execFile } = require('node:child_process');
const crypto = require('node:crypto');
const fs = require('node:fs');
const fsp = require('node:fs/promises');
const path = require('node:path');

// Tệp trong kho tên "tree/<đường dẫn>": ghi đúng đường dẫn tương đối như cạnh tệp .typ gốc (mã giữ nguyên chữ).
function assetTarget(dir, name) {
  if (name.startsWith('tree/')) {
    const rel = path.normalize(name.slice(5)).replace(/^([\\/])+/, '');
    if (rel && !rel.startsWith('..') && !path.isAbsolute(rel)) return path.join(dir, rel);
  }
  return path.join(dir, 'assets', path.basename(name));
}

const LIB = { name: 'vietphys', version: '0.1.0' };
const RUNTIME = ['typst.toml', 'vietphys.typ', 'components', 'layout', 'themes'];

function createTypst({ resourceDir, dataDir }) {
  const bin = path.join(resourceDir, 'typst', process.platform === 'win32' ? 'typst.exe' : 'typst');
  const bundledPackages = path.join(resourceDir, 'packages');
  const customPackages = path.join(dataDir, 'packages');
  const fonts = path.join(resourceDir, 'fonts');
  const snippetDir = path.join(dataDir, 'snippets');
  let packages = bundledPackages;
  let stamp = ''; // đổi mỗi khi thư viện đổi, để hình cũ trong cache không bị dùng lại
  fs.mkdirSync(snippetDir, { recursive: true });

  // Dùng thư viện vietphys trong thư mục người dùng chọn (ví dụ repo đang phát triển).
  async function useLibrary(dir) {
    if (!dir) { packages = bundledPackages; stamp = ''; return { ok: true, source: 'bundled' }; }
    if (!fs.existsSync(path.join(dir, 'vietphys.typ'))) return { ok: false, error: 'Không thấy vietphys.typ trong ' + dir };
    const target = path.join(customPackages, 'local', LIB.name, LIB.version);
    await fsp.rm(target, { recursive: true, force: true });
    await fsp.mkdir(target, { recursive: true });
    for (const item of RUNTIME) {
      const from = path.join(dir, item);
      if (fs.existsSync(from)) await fsp.cp(from, path.join(target, item), { recursive: true });
    }
    await fsp.cp(path.join(bundledPackages, 'preview'), path.join(customPackages, 'preview'), { recursive: true });
    packages = customPackages;
    const newest = (d) => fs.readdirSync(d, { withFileTypes: true }).reduce((m, x) => Math.max(m, x.isDirectory() ? newest(path.join(d, x.name)) : fs.statSync(path.join(d, x.name)).mtimeMs), 0);
    stamp = String(Math.max(...['components', 'layout', 'themes'].map((x) => newest(path.join(dir, x)))));
    return { ok: true, source: dir };
  }

  function run(args, opts = {}) {
    return new Promise((resolve) => {
      const child = execFile(bin, args, { maxBuffer: 64 * 1024 * 1024, windowsHide: true, encoding: 'utf8', timeout: opts.timeout || 120000 },
        (error, stdout, stderr) => resolve({ ok: !error, stdout, stderr: stderr || (error ? error.message : ''), killed: !!(error && error.killed) }));
      if (opts.onChild) opts.onChild(child);
    });
  }

  const common = (root) => ['--root', root, '--package-path', packages, '--font-path', fonts];
  const inputArgs = (inputs) => Object.entries(inputs || {}).flatMap(([k, v]) => ['--input', k + '=' + v]);

  // Tách thông báo lỗi của Typst; giữ mọi dòng thuộc main.typ để dò ra khối gây lỗi.
  function parseDiagnostics(stderr) {
    const out = [];
    let current = null;
    for (const line of String(stderr).split(/\r?\n/)) {
      const head = line.match(/^(error|warning): (.*)$/);
      if (head) { current = { level: head[1], message: head[2], lines: [], hints: [] }; out.push(current); continue; }
      if (!current) continue;
      const at = line.match(/[┌╭]─+\s*(.*?):(\d+):(\d+)/);
      if (at) { if (/main\.typ$/.test(at[1])) current.lines.push(Number(at[2])); continue; }
      const hint = line.match(/= hint: (.*)$/);
      if (hint) current.hints.push(hint[1]);
    }
    return out;
  }

  async function writeProject(dir, source, assets) {
    await fsp.mkdir(path.join(dir, 'assets'), { recursive: true });
    for (const [name, b64] of Object.entries(assets || {})) {
      const file = assetTarget(dir, name);
      if (!fs.existsSync(file)) { await fsp.mkdir(path.dirname(file), { recursive: true }); await fsp.writeFile(file, Buffer.from(b64, 'base64')); }
    }
    const main = path.join(dir, 'main.typ');
    await fsp.writeFile(main, source, 'utf8');
    return main;
  }

  async function compile({ dir, source, assets, inputs, out, format = 'pdf', extra = [] }) {
    const main = source == null ? path.join(dir, 'main.typ') : await writeProject(dir, source, assets);
    const target = out || path.join(dir, 'out.' + format);
    const started = Date.now();
    const r = await run(['compile', main, target, '--format', format, ...common(dir), ...inputArgs(inputs), ...extra]);
    const diagnostics = parseDiagnostics(r.stderr);
    if (!r.ok && !diagnostics.some((d) => d.level === 'error')) diagnostics.push({ level: 'error', message: r.stderr.slice(0, 400), lines: [], hints: [] });
    return { ok: r.ok, out: target, diagnostics, ms: Date.now() - started };
  }

  async function positions({ dir, inputs }) {
    const r = await run(['eval', '{ let f(m) = (m.location().page(), m.location().position().y.pt()); (blocks: query(<vps>).map(m => (m.value,) + f(m)), chapters: query(<vp-chapter-mark>).map(f), lessons: query(<vp-lesson-title>).map(f)) }',
      '--in', path.join(dir, 'main.typ'), ...common(dir), ...inputArgs(inputs)]);
    if (!r.ok) return null;
    try { return JSON.parse(r.stdout); } catch { return null; }
  }

  // Dựng một đoạn Typst thành SVG hoặc PNG (hình CeTZ, mã Typst chèn). Có cache theo nội dung.
  async function snippet({ code, format = 'svg', ppi = 300, assets }) {
    const key = crypto.createHash('sha1').update(JSON.stringify([code, format, ppi, packages, stamp])).digest('hex');
    const cached = path.join(snippetDir, key + '.' + format);
    if (!fs.existsSync(cached)) {
      const dir = path.join(snippetDir, key);
      const source = '#import "@local/vietphys:0.1.0": *\n'
        + '#set page(width: auto, height: auto, margin: 3pt, fill: none)\n'
        + '#set text(font: "Times New Roman", size: 12pt, lang: "vi")\n#show math.frac: math.display\n' + code;
      const r = await compile({ dir, source, assets, out: cached, format, extra: [...(format === 'png' ? ['--ppi', String(ppi)] : []), '--pages', '1'] });
      await fsp.rm(dir, { recursive: true, force: true });
      if (!r.ok) return { ok: false, error: r.diagnostics.filter((d) => d.level === 'error').map((d) => d.message).join('\n') };
    }
    const buf = await fsp.readFile(cached);
    return { ok: true, data: format === 'svg' ? buf.toString('utf8') : buf.toString('base64') };
  }

  // Dựng các đoạn mã trong ngữ cảnh của một tệp .typ có sẵn (dùng import và hàm của tệp đó) thành SVG.
  // Mã đưa qua stdin, không ghi gì vào thư mục của người dùng.
  async function fragments({ file, preamble, codes }) {
    let root = path.dirname(file);
    for (let d = root; path.dirname(d) !== d; d = path.dirname(d)) if (fs.existsSync(path.join(d, 'typst.toml')) || fs.existsSync(path.join(d, '.git'))) { root = d; break; }
    const base = '/' + path.relative(root, path.dirname(file)).split(path.sep).join('/');
    const fix = (s) => s.replace(/((?:#import|#include|import|image\()\s*)"(?![@/])([^"]+)"/g, (_, a, rel) => a + '"' + path.posix.normalize(path.posix.join(base, rel)) + '"');
    const out = path.join(snippetDir, 'frag-' + process.pid + '-' + Date.now());
    const head = [fix(preamble), '#set page(width: auto, height: auto, margin: 2pt, fill: none, header: none, footer: none)', '#set text(font: "Times New Roman", size: 12pt, lang: "vi")'].join('\n');
    const results = codes.map(() => null);
    let serial = 0;
    // Dựng cả mẻ một lần. Khi có lỗi, dòng lỗi cho biết đoạn nào hỏng: bỏ đoạn đó rồi dựng lại phần còn lại.
    const solve = async (idx) => {
      while (idx.length) {
        const dir = path.join(out, String(serial++));
        await fsp.mkdir(dir, { recursive: true });
        let source = head, line = head.split('\n').length;
        const spans = idx.map((k) => {
          const block = '\n#page[' + fix(codes[k]) + '\n]';
          const from = line + 1;
          source += block; line += block.split('\n').length - 1;
          return { k, from, to: line };
        });
        const r = await new Promise((resolve) => {
          const child = execFile(bin, ['compile', '-', path.join(dir, '{p}.svg'), ...common(root)], { windowsHide: true, timeout: 20000, maxBuffer: 1 << 24 }, (err, so, se) => resolve({ ok: !err, se }));
          child.stdin.on('error', () => {});
          child.stdin.end(source);
        });
        if (r.ok) {
          const files = await fsp.readdir(dir);
          if (files.length === idx.length || idx.length === 1) {
            for (const [n, k] of idx.entries()) results[k] = await fsp.readFile(path.join(dir, (n + 1) + '.svg'), 'utf8').catch(() => null);
            return;
          }
        }
        const lines = [...String(r.se).matchAll(/<stdin>:(\d+):/g)].map((m) => Number(m[1]));
        const bad = new Set(r.ok ? [] : spans.filter((x) => lines.some((l) => l >= x.from && l <= x.to)).map((x) => x.k));
        if (bad.size) { idx = idx.filter((k) => !bad.has(k)); continue; }
        if (idx.length === 1) return;
        const mid = idx.length >> 1;
        await Promise.all([solve(idx.slice(0, mid)), solve(idx.slice(mid))]);
        return;
      }
    };
    // Gom theo hàm được gọi: một hàm không dựng được thì chỉ làm chậm nhóm của nó.
    const groups = new Map();
    codes.forEach((c, k) => {
      const name = (/^(?:#block[(]width: 17cm[)][[])?#?([^([\s]+)/.exec(c) || [])[1] || '';
      groups.set(name, [...(groups.get(name) || []), k]);
    });
    try { await Promise.all([...groups.values()].map(solve)); } finally { await fsp.rm(out, { recursive: true, force: true }); }
    return results;
  }

  async function fontList() {
    const r = await run(['fonts', '--font-path', fonts]);
    return r.ok ? r.stdout.split(/\r?\n/).map((s) => s.trim()).filter(Boolean) : [];
  }
  async function version() {
    const r = await run(['--version']);
    return r.ok ? r.stdout.trim() : null;
  }

  return { compile, positions, writeProject, snippet, fragments, useLibrary, fontList, version };
}

module.exports = { createTypst };
