// Bảng vẽ trong app: chèn mẫu vật lí, khung biến đổi + xoay, menu chuột phải, ghép hình, lưu "Mẫu của tôi",
// đưa hình vào tài liệu và dựng được bằng Typst.
import { launch, quit, errors } from './lib.mjs';
const { app, page, shot } = await launch({ viewMode: 'split' }, 'ud-vehinh');
const wait = async () => { await page.waitForTimeout(900); await page.waitForFunction(() => !/đang dựng/i.test(document.body.innerText), null, { timeout: 90000 }).catch(() => {}); await page.waitForTimeout(600); };
try {
  await page.setViewportSize({ width: 1600, height: 950 }).catch(() => {});
  await page.click('.tpl:has-text("Tài liệu trống")');
  await page.waitForTimeout(1200);
  await page.click('.ribbon button:has-text("Vẽ hình")');
  const f = page.frameLocator('iframe[title="Bảng vẽ"]');
  await f.locator('button:has-text("Thư viện vật lý")').click();
  await f.locator('input[aria-label="Tìm mẫu vật lý"]').fill('lo xo nam ngang');
  await f.locator('button[title="Con lắc lò xo nằm ngang"]').click();
  const canvas = f.locator('section[aria-label="Interactive Canvas"] svg').first();
  const box = await canvas.boundingBox();
  await page.mouse.click(box.x + box.width * 0.45, box.y + box.height * 0.5);
  await page.waitForTimeout(400);
  await page.keyboard.press('Escape');
  await page.mouse.click(box.x + box.width * 0.45, box.y + box.height * 0.5);
  await page.waitForTimeout(300);
  console.log('khung biến đổi:', await f.locator('[data-transform-box] rect').count(), 'ô; thanh sắp xếp:', await f.locator('[data-arrange]').count());
  // xoay 90° bằng thanh sắp xếp, rồi lật ngang
  await f.locator('[data-arrange] button[title^="Xoay 90°"]').click();
  await f.locator('[data-arrange] button[title="Lật ngang"]').click();
  await page.waitForTimeout(300);
  // menu chuột phải
  await page.mouse.click(box.x + box.width * 0.45, box.y + box.height * 0.5, { button: 'right' });
  await page.waitForTimeout(300);
  await shot('ve-hinh-menu');
  console.log('menu chuột phải có "Lưu vào Mẫu của tôi":', await f.locator('button:has-text("Lưu vào Mẫu của tôi")').count());
  await f.locator('button:has-text("Lưu vào Mẫu của tôi")').click();
  await f.locator('[role=dialog] input').fill('Con lắc thử');
  await f.locator('[role=dialog] button[type=submit]').click();
  await page.waitForTimeout(300);
  await f.locator('button:has-text("Thư viện vật lý")').click();
  await f.locator('input[aria-label="Tìm mẫu vật lý"]').fill('');
  await f.locator('select[aria-label="Chủ đề vật lý"]').selectOption('Mẫu của tôi');
  console.log('Mẫu của tôi:', await f.locator('[aria-label="Mẫu của tôi"] button[title^="Chèn"]').count(), 'mẫu');
  await f.locator('button[aria-label="Đóng thư viện"]').click();
  await shot('ve-hinh-bang-ve');
  // đưa vào tài liệu
  await page.waitForTimeout(1200);
  await page.locator('iframe[title="Bảng vẽ"]').contentFrame().locator('button.done').click();
  await wait();
  console.log('hình trong tài liệu:', await page.locator('.ProseMirror .vp-figure').count(), '| lỗi dựng:', await page.$$eval('.problems button', (l) => l.map((x) => x.textContent).join(' / ') || 'không'), '| lỗi console:', errors.length);
  await shot('ve-hinh-tai-lieu');
} finally { await quit(app); }
