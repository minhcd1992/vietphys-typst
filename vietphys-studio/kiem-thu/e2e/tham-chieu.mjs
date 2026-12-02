// Thẻ Tham chiếu: chú thích bảng, tham chiếu chéo, thêm nguồn, nạp .bib, trích dẫn, kiểu APA; xuất PDF và đọc chữ.
import fs from 'node:fs';
import { launch, quit, errors, mockFile, S } from './lib.mjs';
const { app, page, shot } = await launch({ viewMode: 'split' }, 'ud-tc');
const ed = (fn, arg) => page.evaluate(([f, a]) => { const e = document.querySelector('.ProseMirror').editor; return new Function('e', 'a', f)(e, a); }, [fn, arg]);
const wait = async () => { await page.waitForTimeout(800); await page.waitForFunction(() => !/đang dựng/i.test(document.body.innerText), null, { timeout: 90000 }).catch(() => {}); await page.waitForTimeout(800); };
try {
  await page.setViewportSize({ width: 1700, height: 950 }).catch(() => {});
  await page.click('.tpl:has-text("Tài liệu trống")');
  await page.waitForTimeout(1000);
  await ed(`e.commands.setContent(a)`, { type: 'doc', content: [
    { type: 'heading', attrs: { level: 1 }, content: [{ type: 'text', text: 'Cơ sở lí thuyết' }] },
    { type: 'paragraph', content: [{ type: 'text', text: 'Con lắc đơn dao động điều hòa với chu kì:' }] },
    { type: 'mathBlock', attrs: { latex: 'T = 2\\pi\\sqrt{\\frac{l}{g}}' } },
    { type: 'figure', attrs: { kind: 'typst', code: '#rect(width: 3cm, height: 1.5cm, fill: rgb("#CFE8FF"))', caption: 'Mô hình con lắc', numbered: true, width: 40 } },
    { type: 'heading', attrs: { level: 1 }, content: [{ type: 'text', text: 'Kết quả' }] },
    { type: 'table', content: [
      { type: 'tableRow', content: ['Lần đo', 'T (s)'].map((t) => ({ type: 'tableHeader', content: [{ type: 'paragraph', content: [{ type: 'text', text: t }] }] })) },
      { type: 'tableRow', content: ['1', '1,52'].map((t) => ({ type: 'tableCell', content: [{ type: 'paragraph', content: [{ type: 'text', text: t }] }] })) },
    ] },
    { type: 'paragraph', content: [{ type: 'text', text: 'Nhận xét: ' }] },
  ] });
  await page.waitForTimeout(500);
  // Chú thích bảng bằng hộp thoại
  await page.locator('.ProseMirror table td').first().click();
  await page.click('.ribbon .tabs button:has-text("Tham chiếu")');
  await shot('tc-ribbon');
  await page.click('.ribbon button:has-text("Thêm chú thích")');
  await page.fill('.modal input', 'Số liệu đo chu kì');
  await page.click('.modal button.primary');
  // Công thức: chọn khối rồi Thêm chú thích (đánh số)
  await ed(`let p = null; e.state.doc.forEach((n, o) => { if (n.type.name === 'mathBlock' && p == null) p = o; }); e.commands.setNodeSelection(p);`);
  await page.click('.ribbon button:has-text("Thêm chú thích")');
  await page.click('.modal button.primary');
  // Tham chiếu chéo tới bảng, hình, công thức, mục (dạng trang)
  const endOfLast = `let p = 0; e.state.doc.forEach((n, o) => { if (n.type.name === 'paragraph') p = o + n.nodeSize - 1; }); e.commands.setTextSelection(p); e.commands.focus();`;
  for (const [kind, form] of [['table', 'normal'], ['figure', 'normal'], ['equation', 'normal'], ['heading', 'normal'], ['heading', 'page']]) {
    await ed(endOfLast);
    await page.click('.ribbon button:has-text("Tham chiếu chéo")');
    await page.selectOption('.modal select >> nth=0', kind);
    await page.selectOption('.modal select >> nth=1', form);
    if (kind === 'heading' && form === 'page') await page.click('.xref-list button >> nth=1');
    if (kind === 'figure' && form === 'normal') await shot('tc-xref');
    await page.click('.modal button.primary');
  }
  // Thêm nguồn gõ tay → tự chọn → chèn trích dẫn
  await ed(endOfLast);
  await page.click('.ribbon button:has-text("Thêm nguồn")');
  await page.fill('.modal .field:has-text("Tác giả") input', 'Nguyễn Văn An; Trần Bình');
  await page.fill('.modal .field:has-text("Tên tài liệu") input', 'Vật lí đại cương');
  await page.fill('.modal .field:has-text("Năm") input', '2020');
  await page.fill('.modal .field:has-text("Nhà xuất bản") input', 'NXB Giáo dục');
  await page.click('.modal button.primary');
  await page.fill('.modal .field:has-text("Kèm vị trí") input', 'tr. 12');
  await shot('tc-cite');
  await page.click('.modal button.primary:has-text("Chèn")');
  // Nạp thêm tệp .bib
  const bib = S + 'nguon.bib';
  fs.writeFileSync(bib, '@article{halliday2011,\n  author = {Halliday, David and Resnick, Robert},\n  title = {Fundamentals of Physics},\n  journal = {Wiley},\n  year = {2011}\n}\n');
  await mockFile(app, bib);
  await page.click('.ribbon button:has-text("Nạp tệp .bib")');
  await page.waitForTimeout(400);
  await ed(endOfLast);
  await page.click('.ribbon button:has-text("Chèn trích dẫn")');
  console.log('nguồn trong hộp:', await page.$$eval('.cite-list label small', (l) => l.map((x) => x.textContent).join(', ')));
  await page.click('.cite-list label >> nth=0');
  await page.click('.modal button.primary:has-text("Chèn")');
  console.log('khối:', await ed(`const r = []; e.state.doc.forEach((n) => { const x = (n.content.toJSON() || []).filter((c) => c.type === 'xref' || c.type === 'cite').map((c) => c.type + ':' + (c.attrs.target || c.attrs.keys) + (c.attrs.form === 'page' ? '(trang)' : '')); r.push(n.type.name + (x.length ? ' [' + x.join(', ') + ']' : '')); }); return r.join(' / ');`));
  console.log('nhãn:', await ed(`const r = []; e.state.doc.descendants((n) => { if (n.attrs && n.attrs.label) r.push(n.type.name + '=' + n.attrs.label); }); return r.join(', ');`));
  // Kiểu APA
  await page.selectOption('.ribbon label:has-text("Kiểu") select', 'apa');
  await wait();
  console.log('lỗi dựng:', await page.$$eval('.problems button', (l) => l.map((x) => x.textContent).join(' / ') || 'không'));
  await shot('tc-xong');
  // Xuất PDF rồi đọc chữ
  const out = S + 'thamchieu.pdf';
  fs.rmSync(out, { force: true });
  await mockFile(app, out);
  await page.keyboard.press('Control+p');
  for (let i = 0; i < 60 && !fs.existsSync(out); i++) await page.waitForTimeout(500);
  console.log('pdf:', fs.existsSync(out));
  // Xuất Word
  const outw = S + 'thamchieu.docx';
  fs.rmSync(outw, { force: true });
  await mockFile(app, outw);
  await page.click('.ribbon .tabs button:has-text("Xuất bản")');
  await page.click('.ribbon button:has-text("Word")').catch((e) => console.log('không thấy nút Word', e.message));
  for (let i = 0; i < 30 && !fs.existsSync(outw); i++) await page.waitForTimeout(500);
  console.log('docx:', fs.existsSync(outw), '| lỗi console', errors.length);
} finally { await quit(app); }
