// Nhập .typ độc lập có ảnh → lưu .vps → đóng app → mở lại .vps → xuất PDF.
import fs from 'node:fs';
import { launch, quit, errors, mockFile, S, ROOT, STUDIO } from './lib.mjs';
const SRC = ROOT + '/du-an/bai-bao-socrates-ai/slide-phuong-phap/slide.typ';
const VPS = S + 'slide-luu.vps', OUT = S + 'slide-luu.pdf';
const wait = async (page) => { await page.waitForTimeout(1000); await page.waitForFunction(() => !/đang dựng/i.test(document.body.innerText), null, { timeout: 120000 }).catch(() => {}); await page.waitForTimeout(1000); };
fs.rmSync(VPS, { force: true }); fs.rmSync(OUT, { force: true });
{
  const { app, page } = await launch({ viewMode: 'real' }, 'ud-luutyp1');
  try {
    await mockFile(app, SRC);
    await page.click('.backstage nav button:has-text("Nhập tệp .typ")');
    await wait(page);
    await mockFile(app, VPS);
    await page.keyboard.press('Control+Shift+s');
    for (let i = 0; i < 40 && !fs.existsSync(VPS); i++) await page.waitForTimeout(250);
    await page.waitForTimeout(800);
    const d = JSON.parse(fs.readFileSync(VPS, 'utf8'));
    console.log('đã lưu:', fs.statSync(VPS).size, 'byte | rawPreamble', (d.state.rawPreamble || '').length, 'kí tự | tệp tree', Object.keys(d.assets).filter((k) => k.startsWith('tree/')).length);
  } finally { await quit(app); }
}
{
  const { app, page } = await launch({ viewMode: 'real' }, 'ud-luutyp2');
  try {
    await mockFile(app, VPS);
    await page.click('.backstage nav button:has-text("Mở…")');
    await wait(page);
    console.log('lỗi dựng:', await page.$$eval('.problems button', (l) => l.map((x) => x.textContent).join(' / ') || 'không'));
    await mockFile(app, OUT);
    await page.keyboard.press('Control+p');
    for (let i = 0; i < 120 && !fs.existsSync(OUT); i++) await page.waitForTimeout(500);
    await page.waitForTimeout(800);
    console.log('pdf:', fs.existsSync(OUT), '| lỗi console', errors.length);
  } finally { await quit(app); }
}
