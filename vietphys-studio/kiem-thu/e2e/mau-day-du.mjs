// Mở tệp mẫu ở Trang thật, chạy Kiểm tra, xuất PDF/Word/.typ và soát nội dung.
import { launch, quit, mockFile, S, errors, ROOT, STUDIO } from './lib.mjs';
import fs from 'node:fs';
import { execFileSync } from 'node:child_process';
import { createRequire } from 'node:module';
const JSZip = createRequire(import.meta.url)(STUDIO + '/node_modules/jszip');
const MAU = STUDIO + '/kiem-thu/mau-day-du.vps';
const { app, page, shot } = await launch({ viewMode: 'real' }, 'ud-mau');
const tab = (t) => page.click(`.ribbon .tabs button:has-text("${t}")`);
const btn = (t) => page.click(`.ribbon button:has-text("${t}")`);
const pdfText = (f) => execFileSync('python', ['-I', '-W', 'ignore', '-c', 'import sys,fitz;d=fitz.open(sys.argv[1]);print(len(d));print(" ".join(p.get_text() for p in d))', f], { encoding: 'utf8' });
const toast = async () => { await page.waitForSelector('.toast', { timeout: 120000 }); const t = await page.$eval('.toast', (e) => e.textContent); await page.waitForSelector('.toast', { state: 'detached', timeout: 15000 }).catch(() => {}); return t; };
try {
  await mockFile(app, MAU);
  await page.click('.backstage nav button:has-text("Mở")');
  await page.waitForSelector('.ProseMirror', { timeout: 30000 });
  // Đợi trang thật dựng xong (hết dòng "đang dựng")
  await page.waitForTimeout(3000);
  await page.waitForFunction(() => !/đang dựng/i.test(document.body.innerText), null, { timeout: 120000 }).catch(() => console.log('vẫn còn "đang dựng" sau 120s'));
  await page.waitForTimeout(1500);
  const info = await page.evaluate(() => ({ q: document.querySelectorAll('.ProseMirror .vp-question').length, pages: document.querySelectorAll('.rp-page').length, status: document.querySelector('.statusbar, .status')?.textContent?.slice(0, 200) }));
  console.log('Mở mẫu:', JSON.stringify(info));
  await shot('m1-trang-that');
  // Kiểm tra tài liệu
  await tab('Dạy học'); await page.click('.ribbon button[title^="Tìm câu thiếu"]');
  await page.waitForSelector('.modal', { timeout: 20000 });
  console.log('Kiểm tra:', (await page.$eval('.modal', (m) => m.innerText)).replace(/\s+/g, ' ').slice(0, 900));
  await shot('m2-kiem-tra');
  await page.keyboard.press('Escape'); await page.click('.modal button:has-text("Đóng")').catch(() => {});
  // Học sinh / Giáo viên PDF
  for (const [lbl, f] of [['PDF học sinh', 'mau-hs.pdf'], ['PDF giáo viên', 'mau-gv.pdf']]) {
    await mockFile(app, S + f); await tab('Xuất bản'); await btn(lbl);
    console.log(lbl + ':', await toast());
    const t = pdfText(S + f);
    console.log('  số trang', t.split('\n')[0], '| ký tự', t.length);
  }
  for (const [lbl, f] of [['Word học sinh', 'mau-hs.docx'], ['Word giáo viên', 'mau-gv.docx']]) {
    fs.rmSync(S + f, { force: true });
    await mockFile(app, S + f); await tab('Xuất bản'); await btn(lbl);
    console.log(lbl + ':', await toast());
    const z = await JSZip.loadAsync(fs.readFileSync(S + f));
    const dx = await z.file('word/document.xml').async('string');
    console.log('  document.xml', dx.length, 'byte | công thức OMML', (dx.match(/<m:oMath>/g) || []).length, '| ảnh', Object.keys(z.files).filter((k) => k.startsWith('word/media/')).length);
  }
  fs.rmSync(S + 'mau.typ', { force: true });
  await mockFile(app, S + 'mau.typ'); await tab('Xuất bản'); await btn('Lưu .typ');
  await page.waitForTimeout(2500);
  console.log('.typ:', fs.existsSync(S + 'mau.typ') ? fs.statSync(S + 'mau.typ').size + ' byte' : 'KHÔNG CÓ');
  console.log('Lỗi console tổng:', errors.length);
} finally { await quit(app); }
