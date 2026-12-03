// Hồi quy: hàng Word cao tối thiểu qua trang, cantSplit và nhãn *đậm* trên canvas.
// node kiem-thu/e2e/bang-word-chu-dam.mjs [truoc|sau] [split|real]
import assert from 'node:assert/strict';
import fs from 'node:fs';
import { execFileSync } from 'node:child_process';
import { Document, Packer, Paragraph, Table, TableRow, TableCell, HeightRule, TextRun } from 'docx';
import JSZip from 'jszip';
import { launch, quit, mockFile, S, errors } from './lib.mjs';
import { labelSegments } from '../../drawcetz/src/lib/mathText.ts';
const tag = process.argv[2] || 'sau', mode = process.argv[3] || 'split';
const failures = [];
const check = (name, ok) => { console.log(ok ? 'ĐẠT' : 'HỎNG', name); if (!ok) failures.push(name); };
if (tag !== 'truoc') {
  assert.equal(labelSegments(String.raw`\*literal\* a*b *unclosed`).map(s => s.text).join(''), '*literal* a*b *unclosed');
  const mixed = labelSegments('A *đậm $alpha_0$* B');
  assert.ok(mixed.filter(s => s.math).every(s => s.bold));
  assert.equal(mixed.at(-1).bold, undefined);
  assert.equal(labelSegments('$a*b$')[0].text, 'a*b');
}
const p = (text) => new Paragraph({ spacing: { before: 0, after: 0 }, children: [new TextRun({ text, size: 24 })] });
const row = (id, count, cantSplit) => new TableRow({ cantSplit, height: { value: 567, rule: HeightRule.ATLEAST }, children: [new TableCell({ children: Array.from({ length: count }, (_, i) => p(`${id}_${String(i).padStart(2, '0')}`)) }), new TableCell({ children: [p('Ô bên cạnh')] })] });
const input = S + 'bang-word-chu-dam.docx';
fs.writeFileSync(input, await Packer.toBuffer(new Document({ sections: [{ properties: { page: { margin: { top: 567, bottom: 567, left: 567, right: 567 } } }, children: [
  ...Array.from({ length: 34 }, (_, i) => p('Dòng trước bảng ' + i)),
  new Table({ columnWidths: [4000, 4000], rows: [row('SPLIT', 70, false), row('KEEP', 12, true), row('AFTER', 3, false)] }),
  new Paragraph({ pageBreakBefore: true, text: 'Kiểm tra hàng không ngắt ở cuối trang' }),
  ...Array.from({ length: 35 }, (_, i) => p('Dòng trước hàng giữ liền ' + i)),
  new Table({ columnWidths: [8000], rows: [new TableRow({ cantSplit: true, children: [new TableCell({ children: Array.from({ length: 25 }, (_, i) => p(`BOUNDARY_${String(i).padStart(2, '0')}`)) })] })] }),
] }] })));
const { app, page, shot } = await launch({ viewMode: mode }, 'ud-bang-dam-' + mode);
const waitFile = async (f) => { for (let i = 0; i < 240 && !fs.existsSync(f); i++) await page.waitForTimeout(250); assert.ok(fs.existsSync(f), f); };
const exportFile = async (label, ext) => {
  const f = `${S}bang-word-${tag}-${mode}.${ext}`;
  fs.rmSync(f, { force: true }); await mockFile(app, f);
  await page.click('.ribbon .tabs button:has-text("Xuất bản")');
  await page.getByRole('button', { name: label, exact: true }).click();
  await waitFile(f); return f;
};
try {
  await mockFile(app, input); await page.click('.backstage nav button:has-text("Mở…")');
  await page.waitForSelector('.ProseMirror table', { timeout: 60000 });
  if (await page.locator('.modal').count()) await page.keyboard.press('Escape');
  const rows = await page.evaluate(() => document.querySelector('.ProseMirror').editor.getJSON().content.find(n => n.type === 'table').content.map(r => r.attrs));
  check('nhập cantSplit riêng từng hàng', rows[0].cantSplit === false && rows[1].cantSplit === true && rows[2].cantSplit === false);
  const pdf = await exportFile('PDF học sinh', 'pdf');
  const word = await exportFile('Word học sinh', 'docx');
  const xml = await (await JSZip.loadAsync(fs.readFileSync(word))).file('word/document.xml').async('string');
  const props = [...xml.matchAll(/<w:trPr>(.*?)<\/w:trPr>/g)].map(m => m[1]);
  const noSplit = (pr) => { const m = /<w:cantSplit\b([^>]*)\/>/.exec(pr); return !!m && !/w:val="(?:0|false|off)"/.test(m[1]); };
  check('xuất lại cantSplit', !noSplit(props[0]) && noSplit(props[1]) && !noSplit(props[2]) && noSplit(props[3]));
  const result = JSON.parse(execFileSync('python', ['-W', 'ignore', '-c', `
import pymupdf as f,sys,json,re
d=f.open(sys.argv[1]); words=[]
for pi,p in enumerate(d):
 for w in p.get_text('words'):
  if re.fullmatch(r'(SPLIT|KEEP|AFTER|BOUNDARY)_\\d+',w[4]): words.append((w[4],pi,w[1],w[3]))
order={'SPLIT':0,'KEEP':1,'AFTER':2,'BOUNDARY':3}
words.sort(key=lambda w:(order[w[0].split('_')[0]],int(w[0].split('_')[1])))
bad=[(a[0],b[0]) for a,b in zip(words,words[1:]) if a[1]>b[1] or (a[1]==b[1] and a[3]>b[2]+0.5)]
print(json.dumps({'count':len(words),'overlap':bad,'keepPages':len(set(w[1] for w in words if w[0].startswith('KEEP'))),'boundaryPages':len(set(w[1] for w in words if w[0].startswith('BOUNDARY'))),'splitPages':len(set(w[1] for w in words if w[0].startswith('SPLIT')))}))
`, pdf], { encoding: 'utf8' }));
  console.log('PDF:', result);
  check('đủ 110 dòng, không đè hàng sau', result.count === 110 && !result.overlap.length);
  check('hàng dài vẫn được qua trang', result.splitPages > 1);
  check('hàng không ngắt nằm trên một trang', result.keepPages === 1);
  check('hàng không ngắt cuối trang chuyển nguyên hàng', result.boundaryPages === 1);
  await shot('bang-word-' + tag + '-' + mode);
  await page.click('.ribbon .tabs button:has-text("Trang chủ")');
  await page.getByRole('button', { name: 'Vẽ hình', exact: true }).click();
  const frame = page.frameLocator('iframe[title="Bảng vẽ"]');
  await frame.locator('button.done').waitFor();
  await page.evaluate(() => document.querySelector('iframe[title="Bảng vẽ"]').contentWindow.postMessage({ type: 'load', shapes: [{ id: 'bold-label', kind: 'text', p: [0, 0], text: 'Thường *Chữ đậm* và $alpha_0$', anchor: 'center', padding: 0, frame: 'none', style: { stroke: '#000000', thickness: 0.8, dash: 'solid', fill: null, fillOpacity: 0.2, markStart: null, markEnd: null, markMid: null } }], config: { length: 1, gridStep: 0.5 } }, '*'));
  await page.waitForTimeout(1800);
  const label = frame.locator('section[aria-label="Interactive Canvas"] text').filter({ hasText: 'Chữ đậm' });
  check('canvas ẩn dấu * và vẽ chữ đậm', await label.count() === 1 && !(await label.textContent()).includes('*') && await label.locator('tspan[font-weight="700"]').count() === 1);
  await shot('chu-dam-' + tag + '-' + mode);
  check('không lỗi console', errors.length === 0);
} finally { await quit(app); }
if (tag !== 'truoc') assert.deepEqual(failures, []);
