import { launch, quit } from './lib.mjs';
const { app, page } = await launch({ viewMode: 'split' }, 'ud-ct4');
const doc = () => page.evaluate(() => { const e = document.querySelector('.ProseMirror').editor; const r = []; e.state.doc.forEach((n) => r.push(n.type.name === 'paragraph' ? 'P[' + (n.content.toJSON() || []).map((c) => c.type === 'text' ? JSON.stringify(c.text) : c.type + ':' + c.attrs.latex).join(' ') + ']' : n.type.name + ':' + (n.attrs.latex ?? ''))); return r.join(' / '); });
try {
  await page.click('.tpl:has-text("Tài liệu trống")');
  await page.waitForTimeout(1500);
  for (const d of [80, 50, 35, 25]) {
    await page.keyboard.type(`v${d} $v=s/t$ ok $$F=ma`, { delay: d });
    await page.keyboard.press('Enter');
    await page.waitForTimeout(600);
  }
  console.log((await doc()).split(' / ').join('\n'));
} finally { await quit(app); }
