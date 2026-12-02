// Bảng Lệnh Typst: chọn lệnh, sửa tham số, xem trước, chèn; danh mục hình/bảng; xuất Word với tham chiếu.
import { launch, quit, errors } from './lib.mjs';
const { app, page, shot } = await launch({ viewMode: 'split' }, 'ud-lenh');
const ed = (fn, arg) => page.evaluate(([f, a]) => new Function('e', 'a', f)(document.querySelector('.ProseMirror').editor, a), [fn, arg]);
const wait = async () => { await page.waitForTimeout(800); await page.waitForFunction(() => !/đang dựng/i.test(document.body.innerText), null, { timeout: 90000 }).catch(() => {}); await page.waitForTimeout(800); };
const pv = () => page.waitForFunction(() => document.querySelector('.tc-pv img, .tc-pv .fig-error'), null, { timeout: 30000 }).then(() => page.waitForTimeout(500));
try {
  await page.setViewportSize({ width: 1700, height: 950 }).catch(() => {});
  await page.click('.tpl:has-text("Tài liệu trống")');
  await page.waitForTimeout(1000);
  await page.keyboard.type('Phiếu học tập');
  await page.keyboard.press('Enter');
  await page.click('.ribbon .tabs button:has-text("Chèn")');
  await page.click('.ribbon button:has-text("Lệnh Typst")');
  await page.fill('.tc-search input', 'cham');
  await page.click('.tc-list button:has-text("Dòng chấm")');
  await page.fill('.tc-form .field:has-text("Thêm dòng") input', '2');
  await pv();
  await shot('lenh-1');
  await page.click('.modal button.primary');
  await page.waitForTimeout(400);
  // Bảng sọc màu, đổi màu tiêu đề; sửa tay mã rồi tạo lại
  await page.click('.ribbon button:has-text("Lệnh Typst")');
  await page.click('.tc-cats button:has-text("Bảng Typst")');
  await page.click('.tc-list button:has-text("Bảng sọc")');
  await pv();
  await page.click('.modal button.primary');
  await page.waitForTimeout(400);
  // Lỗi mã: nút Chèn phải bị khóa
  await page.click('.ribbon button:has-text("Lệnh Typst")');
  await page.click('.tc-list button:has-text("Xoay")');
  await page.fill('.tc-code textarea', '#rotate(30deg)[chưa đóng ngoặc');
  await page.waitForFunction(() => document.querySelector('.tc-pv .fig-error'), null, { timeout: 30000 }).catch(() => {});
  console.log('mã lỗi → Chèn khóa:', await page.$eval('.modal button.primary', (b) => b.disabled), '| báo:', (await page.$eval('.tc-pv', (d) => d.textContent)).slice(0, 80));
  await page.click('.tc-code button:has-text("Tạo lại")');
  await pv();
  console.log('tạo lại → Chèn mở:', !(await page.$eval('.modal button.primary', (b) => b.disabled)));
  await shot('lenh-2');
  await page.keyboard.press('Escape');
  // Slash
  await page.click('.ProseMirror > p:last-child');
  await page.keyboard.press('Enter');
  await page.keyboard.type('/lenh');
  await page.waitForTimeout(300);
  console.log('slash:', await page.$$eval('.slash button', (l) => l.map((b) => b.textContent).join(', ')));
  await page.keyboard.press('Escape');
  await wait();
  console.log('khối:', await ed(`const r = []; e.state.doc.forEach((n) => r.push(n.type.name + (n.attrs.kind ? ':' + n.attrs.kind : ''))); return r.join(' / ');`));
  console.log('lỗi dựng:', await page.$$eval('.problems button', (l) => l.map((x) => x.textContent).join(' / ') || 'không'), '| console', errors.length);
  await shot('lenh-3');
} finally { await quit(app); }
