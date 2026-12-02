// Nhập tệp Typst độc lập (không dùng vietphys) rồi xuất PDF, so với PDF dựng thẳng từ tệp gốc.
import fs from 'node:fs';
import { launch, quit, errors, mockFile, S, ROOT, STUDIO } from './lib.mjs';
const { app, page, shot } = await launch({ viewMode: process.argv[2] || 'real' }, 'ud-heday');
const SRC = process.env.FILE || ROOT + '/Chuyên đề Cơ học Hệ dây.typ';
const wait = async () => { await page.waitForTimeout(1000); await page.waitForFunction(() => !/đang dựng/i.test(document.body.innerText), null, { timeout: 120000 }).catch(() => {}); await page.waitForTimeout(1500); };
try {
  await app.evaluate(({ dialog }) => { dialog.showMessageBox = async () => ({ response: 1 }); });
  await mockFile(app, SRC);
  await page.click('.backstage nav button:has-text("Nhập tệp .typ")');
  await page.waitForTimeout(4000);
  const note = await page.$eval('.modal', (m) => m.innerText).catch(() => '');
  console.log('HỘP BÁO:', note.replace(/\s+/g, ' ').slice(0, 400));
  if (note) await page.keyboard.press('Escape');
  await wait();
  console.log('khối:', await page.evaluate(() => { const e = document.querySelector('.ProseMirror').editor; const c = {}; e.state.doc.forEach((n) => { const k = n.type.name + (n.attrs.kind ? ':' + n.attrs.kind : ''); c[k] = (c[k] || 0) + 1; }); let it = 0; e.state.doc.descendants((n) => { if (n.type.name === 'inlineTypst') it++; }); return JSON.stringify(c) + ' | mã trong dòng ' + it; }));
  console.log('lỗi dựng:', await page.$$eval('.problems button', (l) => l.map((x) => x.textContent).join(' / ') || 'không'));
  await shot('heday-app'); console.log('ô lỗi trong khung soạn:', await page.$$eval('.fig-error', (l) => l.length + ' ' + [...new Set(l.map((x) => x.textContent.slice(0, 120)))].slice(0, 4).join(' // ')));
  const out = S + (process.env.OUT || 'heday') + '.pdf';
  fs.rmSync(out, { force: true });
  await mockFile(app, out);
  await page.keyboard.press('Control+p');
  for (let i = 0; i < 120 && !fs.existsSync(out); i++) await page.waitForTimeout(500);
  await page.waitForTimeout(1000);
  console.log('pdf:', fs.existsSync(out), '| lỗi console', errors.length);
} finally { await quit(app); }
