// Tạo tài liệu từ từng mẫu dựng sẵn rồi xuất PDF (bản GV và HS) với hậu tố cho trước, để so trước/sau khi sửa.
import fs from 'node:fs';
import { launch, quit, errors, mockFile, S } from './lib.mjs';
const tag = process.argv[2] || 'truoc';
const TPLS = ['Đề kiểm tra', 'Đề cương ôn tập', 'Sách / chuyên đề', 'Sách bài tập', 'Bài học', 'Phiếu bài tập', 'Học thuật'];
for (const [i, t] of TPLS.entries()) {
  const { app, page } = await launch({ viewMode: process.argv[3] || 'split' }, 'ud-mx' + i);
  try {
    const btn = page.locator(`.tpl:has-text("${t}")`).first();
    if (!(await btn.count())) { console.log('không thấy mẫu', t); continue; }
    await btn.click();
    await page.waitForTimeout(2500);
    for (const gv of [false, true]) {
      if (gv) await page.click('button:has-text("Giáo viên")').catch(() => {});
      const out = `${S}mx-${i}-${gv ? 'gv' : 'hs'}-${tag}.pdf`;
      fs.rmSync(out, { force: true });
      await mockFile(app, out);
      await page.keyboard.press('Control+p');
      for (let k = 0; k < 120 && !fs.existsSync(out); k++) await page.waitForTimeout(500);
      await page.waitForTimeout(600);
      console.log(t, gv ? 'GV' : 'HS', fs.existsSync(out));
    }
  } finally { await quit(app); }
}
console.log('lỗi console', errors.length);
