// Mở tệp Word bằng app, xuất PDF, ghép từng trang cạnh bản PDF gốc của Word (nếu có).
import { launch, quit, mockFile, errors, S, ROOT, STUDIO } from './lib.mjs';
import { execFileSync } from 'node:child_process';
import fs from 'node:fs';
const [f, tag, goc] = process.argv.slice(2);
const { app, page } = await launch({ viewMode: 'split' }, 'ud-docx2');
try {
  await app.evaluate(({ dialog }) => { dialog.showMessageBox = async () => ({ response: 1 }); });
  await mockFile(app, f);
  await page.click('.backstage nav button:has-text("Mở…")');
  await page.waitForSelector('.modal', { timeout: 60000 }).catch(() => {});
  console.log('HỘP BÁO:', (await page.$eval('.modal', (m) => m.innerText).catch(() => '')).replace(/\s+/g, ' ').slice(0, 300));
  await page.keyboard.press('Escape');
  await page.waitForTimeout(1500);
  const out = S + tag + '.pdf';
  fs.rmSync(out, { force: true });
  await mockFile(app, out);
  await page.click('.ribbon .tabs button:has-text("Xuất bản")');
  await page.click('.ribbon button:has-text("PDF học sinh")');
  await page.waitForFunction(() => /Đã xuất|lỗi|Lỗi|Chưa/.test(document.querySelector('.toast')?.textContent || document.querySelector('.modal')?.textContent || ''), null, { timeout: 120000 });
  console.log('XUẤT:', await page.evaluate(() => (document.querySelector('.toast')?.textContent || document.querySelector('.modal')?.innerText || '').slice(0, 600)));
  fs.rmSync(S + tag + '.typ', { force: true });
  await mockFile(app, S + tag + '.typ');
  await page.click('.ribbon button:has-text("Lưu .typ")');
  await page.waitForTimeout(2000);
  console.log('Lỗi console:', errors.length, errors.slice(0, 2).join(' | ').slice(0, 300));
  if (fs.existsSync(out)) console.log(execFileSync('python', ['-I', '-W', 'ignore', STUDIO + '/kiem-thu/e2e/ghep-trang.py', out, goc || '', S + tag], { encoding: 'utf8' }));
} finally { await quit(app); }
