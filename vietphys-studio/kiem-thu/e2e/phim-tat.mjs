// Thử phím tắt kiểu Word bằng bàn phím thật, đọc kết quả từ DOM của trình soạn.
import { launch, quit, errors } from './lib.mjs';
const { app, page, shot } = await launch({ viewMode: process.argv[2] || 'split' }, 'ud-phim');
const ok = (name, v) => console.log((v ? 'ĐẠT ' : 'HỎNG') + '  ' + name);
const P = () => page.$eval('.ProseMirror > p:last-of-type, .ProseMirror > ul:last-of-type', (e) => e.outerHTML.slice(0, 400)).catch(() => '');
const last = (sel) => page.evaluate((s) => { const l = document.querySelectorAll(s); return l.length ? l[l.length - 1].outerHTML.slice(0, 300) : ''; }, sel);
const selWord = async () => { await page.keyboard.press('Control+Shift+ArrowLeft'); };
try {
  let saved = 0;
  await app.evaluate(({ dialog }) => { globalThis.__saves = 0; dialog.showSaveDialog = async () => { globalThis.__saves++; return { canceled: true }; }; });
  await page.click('.tpl:has-text("Tài liệu trống")');
  await page.waitForTimeout(1200);
  await page.keyboard.type('Căn giữa');
  await page.keyboard.press('Control+e'); ok('Ctrl+E căn giữa', /text-align: ?center/.test(await P()));
  await page.keyboard.press('Control+r'); ok('Ctrl+R căn phải', /text-align: ?right/.test(await P()));
  await page.keyboard.press('Control+j'); ok('Ctrl+J căn đều', /text-align: ?justify/.test(await P()));
  await page.keyboard.press('Control+l'); ok('Ctrl+L căn trái', /text-align: ?left/.test(await P()));
  await page.keyboard.press('Enter'); await page.keyboard.type('chu to');
  await selWord(); await selWord();
  await page.keyboard.press('Control+]'); await page.keyboard.press('Control+]');
  const big = await P(); ok('Ctrl+] tăng cỡ 2 lần → 15pt (gốc 13)', /font-size: ?15pt/.test(big)); if (!/14pt/.test(big)) console.log('   ', big);
  await page.keyboard.press('Control+Shift+Period'); ok('Ctrl+Shift+> lên bậc 16pt', /font-size: ?16pt/.test(await P()));
  await page.keyboard.press('Control+['); ok('Ctrl+[ giảm 1pt → 15pt', /font-size: ?15pt/.test(await P()));
  await page.keyboard.press('Shift+F3'); ok('Shift+F3 → CHỮ HOA', (await P()).includes('CHU TO'));
  await page.keyboard.press('Shift+F3'); ok('Shift+F3 → Hoa Đầu Từ', (await P()).includes('Chu To'));
  await page.keyboard.press('Shift+F3'); ok('Shift+F3 → chữ thường', (await P()).includes('chu to'));
  await page.keyboard.press('End'); await page.keyboard.press('Enter'); await page.keyboard.type('H2O');
  await page.keyboard.press('ArrowLeft'); await page.keyboard.press('Shift+ArrowLeft');
  await page.keyboard.press('Control+Equal'); ok('Ctrl+= chỉ số dưới', /<sub>2<\/sub>/.test(await P()));
  await page.keyboard.press('Control+Equal');
  await page.keyboard.press('Control+Shift+Equal'); ok('Ctrl+Shift+= chỉ số trên', /<sup>2<\/sup>/.test(await P()));
  await page.keyboard.press('Control+Shift+Equal');
  await page.keyboard.press('Control+Shift+x'); ok('Ctrl+Shift+X gạch ngang', /<s>|<del>|line-through/.test(await P()));
  await page.keyboard.press('Control+Space'); ok('Ctrl+Space xóa định dạng chữ', !/<s>|<del>/.test(await P()));
  await page.keyboard.press('End');
  await page.keyboard.press('Control+5'); ok('Ctrl+5 giãn dòng 1,5', /leading|line-height/.test(await P()));
  await page.keyboard.press('Control+e'); await page.keyboard.press('Control+q'); ok('Ctrl+Q xóa định dạng đoạn', !/text-align: ?center/.test(await P()));
  // Ctrl+Shift+S: mở Lưu thành, không gạch ngang
  await page.keyboard.press('Control+Shift+ArrowLeft');
  await page.keyboard.press('Control+Shift+s'); await page.waitForTimeout(500);
  saved = await app.evaluate(() => globalThis.__saves);
  ok('Ctrl+Shift+S mở Lưu thành', saved === 1); ok('Ctrl+Shift+S không gạch ngang chữ', !/<s>|<del>/.test(await P()));
  await page.keyboard.press('F12'); await page.waitForTimeout(500);
  ok('F12 mở Lưu thành', (await app.evaluate(() => globalThis.__saves)) === 2);
  // Chổi định dạng
  await page.keyboard.press('End'); await page.keyboard.press('Enter'); await page.keyboard.type('mau dam ');
  await selWord(); await page.keyboard.press('Control+b'); await page.keyboard.press('Control+i');
  await page.keyboard.press('Control+Shift+c');
  await page.keyboard.press('End'); await page.keyboard.type('thuong'); await selWord();
  await page.keyboard.press('Control+Shift+v');
  const fp = await P(); ok('Ctrl+Shift+C/V chép định dạng đậm nghiêng', /<strong><em>[^<]*thuong<\/em><\/strong>|<em><strong>[^<]*thuong<\/strong><\/em>/.test(fp)); if (!/thuong<\/(em|strong)>/.test(fp)) console.log('   ', fp);
  // Danh sách
  await page.keyboard.press('End'); await page.keyboard.press('Enter'); await page.keyboard.type('y mot');
  await page.keyboard.press('Control+Shift+l'); ok('Ctrl+Shift+L danh sách chấm', !!(await last('.ProseMirror ul')));
  await page.keyboard.press('Control+Shift+l');
  // Công thức Alt+=
  await page.keyboard.press('End'); await page.keyboard.press('Enter');
  await page.keyboard.press('Alt+Equal'); await page.waitForTimeout(600);
  ok('Alt+= mở công thức', !!(await page.$('.math-editor, .modal, math-field, .mq-editor, [class*=math]')));
  await page.keyboard.press('Escape'); await page.waitForTimeout(300); await page.keyboard.press('Escape');
  // Chú thích chân trang
  await page.click('.ProseMirror p >> nth=0'); await page.keyboard.press('End');
  await page.keyboard.press('Control+Alt+f'); await page.waitForTimeout(500);
  ok('Ctrl+Alt+F chú thích chân trang', !!(await page.$('.ProseMirror .vp-fn, .ProseMirror sup[data-footnote], .ProseMirror [data-type=footnote]')) || /chú thích/i.test(await page.$eval('.toast', (t) => t.textContent).catch(() => '')));
  // F1 bảng phím tắt
  await page.keyboard.press('Escape');
  console.log('  [trước F1] lỗi', errors.length); await page.keyboard.press('F1'); await page.waitForTimeout(500);
  ok('F1 mở bảng phím tắt', !!(await page.$('.keys-dialog')));
  await shot('k1-bang-phim-tat');
  await page.keyboard.press('Escape'); await page.waitForTimeout(800); console.log('  [sau Esc] lỗi', errors.length);
  // Ctrl+Alt+G vẽ hình
  await page.click('.ProseMirror p >> nth=-1'); await page.waitForTimeout(800); console.log('  [sau bấm] lỗi', errors.length); await page.keyboard.press('End');
  await page.keyboard.press('Control+Alt+g'); await page.waitForTimeout(1200);
  ok('Ctrl+Alt+G mở bảng vẽ', !!(await page.$('.draw-screen')));
  console.log('Lỗi console:', errors.length);
  await shot('k2-tai-lieu');
} finally { await quit(app); }
