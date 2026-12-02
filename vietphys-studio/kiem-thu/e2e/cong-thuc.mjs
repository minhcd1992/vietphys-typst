// Chèn công thức nhanh: $ vào ngay, $ ra; $$ riêng dòng; bôi đen + Ctrl+M; Ctrl+Shift+M; gần đây, ★; gõ tắt.
import { launch, quit, errors } from './lib.mjs';
const { app, page, shot } = await launch({ viewMode: process.argv[2] || 'split' }, 'ud-ct');
const doc = () => page.evaluate(() => { const e = document.querySelector('.ProseMirror').editor; const r = []; e.state.doc.forEach((n) => r.push(n.type.name === 'paragraph' ? 'P[' + n.content.toJSON()?.map((c) => c.type === 'text' ? JSON.stringify(c.text) : c.type + ':' + c.attrs.latex).join(' ') + ']' : n.type.name + ':' + (n.attrs.latex ?? ''))); return r.join('\n'); });
const typeFast = (s) => page.keyboard.type(s, { delay: 25 });
try {
  await page.setViewportSize({ width: 1500, height: 900 }).catch(() => {});
  await page.click('.tpl:has-text("Tài liệu trống")');
  await page.waitForTimeout(1200);
  // 1. $ … $ trong dòng, gõ nhanh liền mạch
  await typeFast('Vận tốc $v=s/t$ với quãng đường $s$ đo bằng m');
  await page.waitForTimeout(300);
  console.log('1)', await doc());
  // 2. $$ → riêng dòng
  await page.keyboard.press('Enter');
  await typeFast('$$F=ma');
  await page.keyboard.press('Enter');
  await page.waitForTimeout(300);
  // 3. bôi đen chữ rồi Ctrl+M
  await page.keyboard.press('Enter');
  await typeFast('Gia tốc a = v/t');
  for (let i = 0; i < 8; i++) await page.keyboard.press('Shift+ArrowLeft');
  await page.keyboard.press('Control+m');
  await page.waitForTimeout(400);
  console.log('3) hộp mở:', await page.$$eval('.math-editor', (l) => l.length));
  await page.keyboard.press('Enter');
  // 4. Ctrl+Shift+M, gõ tắt -> và >=
  await page.keyboard.press('End');
  await page.keyboard.press('Enter');
  await page.keyboard.press('Control+Shift+m');
  await page.waitForTimeout(400);
  await typeFast('x->0, y>=1');
  await page.keyboard.press('Enter');
  await page.waitForTimeout(300);
  await page.keyboard.press('End'); await page.keyboard.press('Enter'); await page.keyboard.type('Siêu nhanh $E=mc^2$ xong $$p=mv', { delay: 10 }); await page.keyboard.press('Enter'); await page.waitForTimeout(500);
  // 5. tiền đô không thành công thức: "giá 5$"
  await page.keyboard.press('End');
  await typeFast('Giá 5$ một cuốn');
  await page.waitForTimeout(300);
  console.log('2-5)\n' + await doc());
  // 6. Gần đây + ★
  await page.keyboard.press('Enter');
  await typeFast('$');
  await page.waitForTimeout(400);
  console.log('6) thẻ:', await page.$$eval('.me-groups button', (l) => l.map((b) => b.textContent).slice(0, 3).join(' | ')), '| gần đây:', await page.$$eval('.me-items button', (l) => l.length));
  await page.click('.me-items button >> nth=0'); await shot('ct-sau-item'); console.log('hộp sau khi bấm mục:', await page.$$eval('.math-editor', (l) => l.length));
  await page.click('.me-star');
  await page.waitForTimeout(200);
  await shot('congthuc');
  await page.keyboard.press('Enter');
  await page.waitForTimeout(300);
  console.log('6b) cuối:', (await doc()).split('\n').slice(-1)[0], '| ★:', await page.evaluate(() => localStorage.getItem('math-fav')));
  await page.waitForTimeout(1500);
  console.log('lỗi dựng:', await page.$$eval('.problems button', (l) => l.map((x) => x.textContent).join(' / ') || 'không'), '| console', errors.length);
} finally { await quit(app); }
