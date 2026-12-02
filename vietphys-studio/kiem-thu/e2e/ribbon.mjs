// Ribbon tự co theo bề rộng + chèn biểu tượng Font Awesome.
import fs from 'node:fs';
import { launch, quit, errors, mockFile, S } from './lib.mjs';
const { app, page, shot } = await launch({ viewMode: 'split' }, 'ud-ribbon');
const info = () => page.evaluate(() => { const b = document.querySelector('.rbody'); return `rộng ${b.clientWidth} | nội dung ${b.scrollWidth} | nhỏ ${document.querySelectorAll('.rg.compact').length} thu gọn ${document.querySelectorAll('.rg.folded').length}/${document.querySelectorAll('.rg').length}: ${[...document.querySelectorAll('.rg.folded .rg-name')].map((x) => x.textContent).join(', ')}`; });
try {
  await page.click('.tpl:has-text("Tài liệu trống")');
  await page.waitForTimeout(1200);
  for (const tab of ['Trang chủ', 'Chèn', 'Tham chiếu', 'Câu hỏi', 'Dạy học', 'Thiết kế', 'Bố cục', 'Xuất bản', 'Xem']) {
    await page.click(`.ribbon .tabs button:has-text("${tab}")`);
    for (const w of [1700, 1366, 1100]) {
      await page.setViewportSize({ width: w, height: 860 });
      await page.waitForTimeout(250);
      console.log(tab, w, await info());
    }
    await page.setViewportSize({ width: 1366, height: 860 });
  }
  await page.click('.ribbon .tabs button:has-text("Chèn")');
  await page.setViewportSize({ width: 1100, height: 860 }); await page.waitForTimeout(300);
  await shot('ribbon-1100');
  const fold = page.locator('.rg.folded .rb.fold').first();
  if (await fold.count()) { await fold.click(); await page.waitForTimeout(300); await shot('ribbon-pop'); console.log('nút trong nhóm xổ ra:', await page.$$eval('.rg-pop .rb', (l) => l.map((b) => b.textContent).join(' | '))); await page.keyboard.press('Escape'); }
  // Biểu tượng
  await page.setViewportSize({ width: 1600, height: 900 }); await page.waitForTimeout(300);
  await page.click('.ProseMirror');
  await page.keyboard.type('Từ trường ');
  await page.click('.ribbon .tabs button:has-text("Chèn")');
  await page.click('.ribbon button:has-text("Biểu tượng")');
  await page.waitForSelector('.ip-dialog');
  await page.fill('.ip-top input', 'nam châm');
  await page.waitForTimeout(200);
  console.log('tìm "nam châm":', await page.$$eval('.ip-grid button', (l) => l.map((b) => b.title).slice(0, 5).join(' / ')));
  await page.click('.ip-grid button >> nth=0');
  await page.click('.ip-swatches button >> nth=8');
  await page.selectOption('.ip-side select >> nth=-1', '16');
  await shot('icon-picker');
  await page.click('.modal button.primary');
  await page.waitForTimeout(300);
  await page.keyboard.type(' và ');
  await page.click('.ribbon button:has-text("Biểu tượng")');
  await page.click('.ip-chips button:has-text("Thương hiệu")');
  await page.fill('.ip-top input', 'youtube');
  await page.waitForTimeout(200);
  await page.dblclick('.ip-grid button >> nth=0');
  await page.waitForTimeout(300);
  console.log('đoạn:', await page.evaluate(() => JSON.stringify(document.querySelector('.ProseMirror').editor.getJSON().content[0].content.map((c) => c.type === 'text' ? c.text : c.type + ':' + c.attrs.name + ':' + c.attrs.style + ':' + c.attrs.color + ':' + c.attrs.size))));
  console.log('font biểu tượng đã nạp:', await page.evaluate(() => document.fonts.check("900 16px 'VP FA Solid'")));
  await page.waitForTimeout(2500);
  console.log('lỗi dựng:', await page.$$eval('.problems button', (l) => l.map((x) => x.textContent).join(' / ') || 'không'));
  await shot('icon-doc');
  const out = S + 'icon.pdf'; fs.rmSync(out, { force: true }); await mockFile(app, out);
  await page.keyboard.press('Control+p');
  for (let i = 0; i < 60 && !fs.existsSync(out); i++) await page.waitForTimeout(500);
  const outw = S + 'icon.docx'; fs.rmSync(outw, { force: true }); await mockFile(app, outw);
  await page.click('.ribbon .tabs button:has-text("Xuất bản")'); await page.click('.ribbon button:has-text("Word")').catch(() => {});
  for (let i = 0; i < 30 && !fs.existsSync(outw); i++) await page.waitForTimeout(500);
  console.log('pdf', fs.existsSync(out), '| docx', fs.existsSync(outw), '| console', errors.length);
} finally { await quit(app); }
