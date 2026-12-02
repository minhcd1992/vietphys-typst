// Thanh công cụ khối: rê chuột không hiện; bấm vào khối thì hiện; bật "Hiện khi rê chuột" thì rê là hiện.
import { launch, quit, errors } from './lib.mjs';
const mode = process.argv[2] || 'split';
const { app, page, shot } = await launch({ viewMode: mode }, 'ud-rechuot-' + mode);
const bar = (i) => page.$$eval('.ProseMirror .vp-question > .q-bar', (l, i) => getComputedStyle(l[i]).opacity, i);
const boxTools = () => page.$$eval('.ProseMirror .block-tools', (l) => l.map((x) => getComputedStyle(x).opacity).join(''));
try {
  await page.setViewportSize({ width: 1600, height: 950 }).catch(() => {});
  await page.click('.tpl:has-text("Đề cương ôn tập")');
  await page.waitForTimeout(2500);
  const q = page.locator('.ProseMirror .vp-question').nth(0);
  const b = await q.boundingBox();
  await page.mouse.move(b.x + 60, b.y + 50);
  await page.waitForTimeout(300);
  console.log('rê chuột lên câu 1 → thanh câu 1:', await bar(0), '| công cụ hộp/hình:', await boxTools());
  await shot('rechuot-1');
  await page.locator('.ProseMirror .vp-question .q-stem p').first().click();
  await page.waitForTimeout(300);
  console.log('bấm vào câu 1 → thanh câu 1:', await bar(0), '| câu 2:', await bar(1));
  await shot('rechuot-2');
  await page.locator('.ProseMirror > p, .ProseMirror > h2, .ProseMirror > h1').first().click();
  await page.waitForTimeout(300);
  console.log('bấm ra ngoài → thanh câu 1:', await bar(0));
  await page.click('.ribbon .tabs button:has-text("Xem")');
  await page.click('.ribbon label:has-text("Hiện khi rê chuột") input');
  await page.waitForTimeout(300);
  const b2 = await page.locator('.ProseMirror .vp-question').nth(1).boundingBox();
  await page.mouse.move(b2.x + 60, b2.y + 50);
  await page.waitForTimeout(300);
  console.log('bật tùy chọn, rê lên câu 2 → thanh câu 2:', await bar(1));
  console.log('lỗi console', errors.length);
} finally { await quit(app); }
