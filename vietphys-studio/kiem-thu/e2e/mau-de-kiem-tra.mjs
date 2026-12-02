// Mẫu Đề kiểm tra: chụp khung soạn (song song, trang thật), bấm vào ô cột đầu đề, xem bảng Thuộc tính.
import { launch, quit, errors } from './lib.mjs';
const mode = process.argv[2] || 'split';
const { app, page, shot } = await launch({ viewMode: mode }, 'ud-maude-' + mode);
const wait = async () => { await page.waitForTimeout(1000); await page.waitForFunction(() => !/đang dựng/i.test(document.body.innerText), null, { timeout: 120000 }).catch(() => {}); await page.waitForTimeout(1500); };
try {
  await page.setViewportSize({ width: 1600, height: 950 }).catch(() => {});
  await page.click('.tpl:has-text("Đề kiểm tra")');
  await wait();
  await shot('maude-' + mode + '-1');
  // bấm vào chữ SỞ GD&ĐT
  const el = page.locator('.ProseMirror .vp-column p').first();
  if (await el.count()) await el.click(); else { const b = await page.locator('.paper').boundingBox(); await page.mouse.click(b.x + 200, b.y + 120); }
  await page.waitForTimeout(800);
  console.log('thuộc tính:', await page.$$eval('.props h5, .pp h5, aside h5', (l) => l.map((x) => x.textContent).join(' | ')));
  await shot('maude-' + mode + '-2');
  await page.evaluate(() => { const k = document.querySelector('.vp-auto.keys'); if (k) k.scrollIntoView({ block: 'center' }); else { const c = document.querySelector('.canvas'); c.scrollTop = c.scrollHeight; } });
  await page.waitForTimeout(1500);
  await shot('maude-' + mode + '-3');
  console.log('lỗi', errors.length);
} finally { await quit(app); }
