// Nhập lần lượt các tệp .typ của du-an/, so số câu app báo, số câu trong DOM và số lời gọi vp-question trong mã nguồn.
import { launch, quit, mockFile, S, errors, ROOT, STUDIO } from './lib.mjs';
import fs from 'node:fs';
import path from 'node:path';
const DUAN = ROOT + '/du-an';
const strip = (s) => s.replace(/\/\*[\s\S]*?\*\//g, '').replace(/(^|[^:"\\])\/\/.*$/gm, '$1');
function expected(file, seen = new Set()) {
  if (seen.has(file)) return 0; seen.add(file);
  let src; try { src = strip(fs.readFileSync(file, 'utf8')); } catch { return 0; }
  let n = (src.match(/#vp-question\s*\(/g) || []).length;
  for (const m of src.matchAll(/#include\s+"([^"]+)"/g)) n += expected(path.resolve(path.dirname(file), m[1]).replace(/\\/g, '/'), seen);
  return n;
}
const all = fs.readdirSync(DUAN, { recursive: true }).map((f) => (DUAN + '/' + f).replace(/\\/g, '/'))
  .filter((f) => f.endsWith('.typ') && !/node_modules|\/web-|socrates/.test(f));
const only = process.argv[2];
const files = all.filter((f) => (only ? f.includes(only) : true) && expected(f) > 0).slice(Number(process.env.FROM || 0), Number(process.env.TO || 9999));
console.log('Số tệp có câu hỏi:', files.length);
const { app, page } = await launch({ viewMode: 'split' });
const rows = [];
try {
  await page.click('.tpl:has-text("Tài liệu trống")');
  await page.waitForTimeout(800);
  for (const f of files) {
    const exp = expected(f);
    await mockFile(app, f);
    const e0 = errors.length;
    const t0 = Date.now();
    await page.click('.ribbon .tabs button.file');
    await page.click('.backstage nav button:has-text("Nhập tệp .typ")');
    let said = '';
    try {
      await page.waitForFunction(() => { const t = document.querySelector('.toast')?.textContent || document.querySelector('.modal')?.textContent || ''; return /Đã nhập \d+ câu/.test(t); }, null, { timeout: 240000 });
      said = await page.evaluate(() => (document.querySelector('.toast')?.textContent || document.querySelector('.modal')?.textContent || ''));
    } catch { said = 'HẾT GIỜ'; }
    const notes = await page.evaluate(() => [...document.querySelectorAll('.modal li')].map((l) => l.textContent).slice(0, 6));
    await page.click('.modal button.primary').catch(() => {});
    await page.keyboard.press('Escape').catch(() => {});
    const dom = await page.$$eval('.ProseMirror .vp-question', (l) => l.length);
    const told = Number((/Đã nhập (\d+) câu/.exec(said) || [])[1] ?? -1);
    const r = { file: f.slice(DUAN.length + 1), exp, told, dom, s: ((Date.now() - t0) / 1000).toFixed(1), err: errors.length - e0, notes };
    rows.push(r);
    console.log((exp === told && told === dom ? 'OK ' : 'LỆCH') + ' ' + r.file + ` nguồn=${exp} báo=${told} dom=${dom} ${r.s}s lỗi=${r.err}` + (notes.length ? ' | ' + notes.join(' ; ').slice(0, 300) : ''));
  }
} finally {
  fs.writeFileSync(S + 'nhap.json', JSON.stringify(rows, null, 1));
  await quit(app);
}
