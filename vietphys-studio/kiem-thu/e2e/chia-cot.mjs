// Thuộc tính Chia cột (số cột, tỉ lệ, khoảng cách, bỏ chia), bật/tắt Bảng đáp án ở ribbon, bản dựng không lỗi.
import { launch, quit, errors } from './lib.mjs';
const { app, page, shot } = await launch({ viewMode: 'split' }, 'ud-cot');
const ed = (f) => page.evaluate((f) => new Function('e', f)(document.querySelector('.ProseMirror').editor), f);
const blocks = () => ed(`const r = []; e.state.doc.forEach((n) => r.push(n.type.name + (n.type.name === 'columns' ? '[' + n.childCount + ' ' + (n.attrs.spec || '') + ' ' + (n.attrs.gap || '') + ']' : ''))); return r.join(' ');`);
const wait = async () => { await page.waitForTimeout(900); await page.waitForFunction(() => !/đang dựng/i.test(document.body.innerText), null, { timeout: 90000 }).catch(() => {}); await page.waitForTimeout(700); };
try {
  await page.setViewportSize({ width: 1600, height: 950 }).catch(() => {});
  await page.click('.tpl:has-text("Đề kiểm tra")');
  await wait();
  console.log('đầu:', await blocks());
  await page.locator('.ProseMirror .vp-column p').first().click();
  await page.waitForTimeout(300);
  await page.fill('.pp-row:has-text("Tỉ lệ") input', '1 : 2'); await page.keyboard.press('Enter');
  await page.fill('.pp-row:has-text("Khoảng cách") input', '24'); await page.keyboard.press('Enter');
  await page.waitForTimeout(300);
  console.log('tỉ lệ 1:2, 24pt:', await blocks());
  console.log('lưới khung soạn:', await page.$eval('.vp-columns', (d) => getComputedStyle(d).gridTemplateColumns + ' gap ' + getComputedStyle(d).columnGap));
  await page.click('.pp-row:has-text("Số cột") button:has-text("3")');
  await page.waitForTimeout(300);
  console.log('3 cột:', await blocks());
  await page.locator('.ProseMirror .vp-column p').first().click();
  await page.click('.pp-row:has-text("Số cột") button:has-text("2")');
  await page.waitForTimeout(300);
  console.log('về 2 cột:', await blocks(), '| chữ cột 2:', await page.$eval('.vp-columns > .vp-column:nth-child(2)', (d) => d.textContent.slice(0, 60)));
  await wait();
  console.log('lỗi dựng sau chỉnh cột:', await page.$$eval('.problems button', (l) => l.map((x) => x.textContent).join(' / ') || 'không'));
  // Bảng đáp án: tắt rồi bật lại ở ribbon
  await page.click('.ribbon .tabs button:has-text("Câu hỏi")');
  await page.click('.ribbon label:has-text("Đáp án ở cuối tài liệu") input');
  await page.waitForTimeout(300);
  console.log('tắt đáp án:', (await blocks()).split(' ').slice(-3).join(' '));
  await page.click('.ribbon label:has-text("Lời giải ở cuối") input');
  await page.click('.ribbon label:has-text("Đáp án ở cuối tài liệu") input');
  await page.waitForTimeout(300);
  console.log('bật lời giải + đáp án:', (await blocks()).split(' ').slice(-3).join(' '));
  // Bỏ chia cột
  await page.locator('.ProseMirror .vp-column p').first().click();
  await page.click('.pp-btn:has-text("Bỏ chia cột")');
  await page.waitForTimeout(300);
  console.log('bỏ chia cột:', (await blocks()).split(' ').slice(0, 6).join(' '));
  await wait();
  console.log('lỗi dựng:', await page.$$eval('.problems button', (l) => l.map((x) => x.textContent).join(' / ') || 'không'), '| console', errors.length);
  await shot('cot');
} finally { await quit(app); }
