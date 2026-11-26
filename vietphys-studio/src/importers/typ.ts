// Đọc tệp .typ viết theo vietphys thành tài liệu soạn thảo được.
// Phần mã lạ được giữ dưới dạng khối Typst; hình gọi hàm riêng của tệp khác được thay bằng ô ghi tên hình.
import { typstToLatex } from '../math/convert.ts';
import type { PMNode } from '../types.ts';

type Loader = (path: string) => Promise<string | null>; // đường dẫn tương đối -> tên ảnh trong kho

// ---------- Quét cú pháp ----------
function skipString(s: string, i: number): number { for (i++; i < s.length; i++) { if (s[i] === '\\') i++; else if (s[i] === '"') return i + 1; } return i; }
function skipMath(s: string, i: number): number {
  for (i++; i < s.length; i++) { if (s[i] === '\\') i++; else if (s[i] === '"') i = skipString(s, i) - 1; else if (s[i] === '$') return i + 1; }
  return i;
}
function skipRaw(s: string, i: number): number {
  const m = /^`+/.exec(s.slice(i))![0];
  if (m.length === 2) return i + 2;
  const e = s.indexOf(m, i + m.length);
  return e < 0 ? s.length : e + m.length;
}
function skipComment(s: string, i: number): number {
  if (s.startsWith('//', i) && s[i - 1] !== ':') { const e = s.indexOf('\n', i); return e < 0 ? s.length : e; }
  if (s.startsWith('/*', i)) { const e = s.indexOf('*/', i); return e < 0 ? s.length : e + 2; }
  return i;
}
function skipContent(s: string, i: number): number {
  for (i++; i < s.length;) {
    const c = s[i], k = skipComment(s, i);
    if (k > i) { i = k; continue; }
    if (c === '\\') i += 2;
    else if (c === ']') return i + 1;
    else if (c === '[') i = skipContent(s, i);
    else if (c === '$') i = skipMath(s, i);
    else if (c === '`') i = skipRaw(s, i);
    else if (c === '#') i = skipExpr(s, i);
    else i++;
  }
  return i;
}
function skipCode(s: string, i: number): number {
  for (i++; i < s.length;) {
    const c = s[i], k = skipComment(s, i);
    if (k > i) { i = k; continue; }
    if (c === ')' || c === '}') return i + 1;
    if (c === '(' || c === '{') i = skipCode(s, i);
    else if (c === '[') i = skipContent(s, i);
    else if (c === '"') i = skipString(s, i);
    else if (c === '$') i = skipMath(s, i);
    else if (c === '`') i = skipRaw(s, i);
    else i++;
  }
  return i;
}
// Biểu thức sau dấu # trong văn bản: #ten.con(...)[...], #{...}, #"...", từ khóa let/set/show/import đến hết dòng.
function skipExpr(s: string, i: number): number {
  let j = i + 1;
  const kw = /^(let|set|show|import|include|if|for|while|context)\b/.exec(s.slice(j, j + 12));
  if (kw) {
    if (kw[1] === 'context') return skipExpr(s, j + 7);
    if (/if|for|while/.test(kw[1])) {
      while (j < s.length && s[j] !== '{' && s[j] !== '[') j = s[j] === '(' ? skipCode(s, j) : s[j] === '"' ? skipString(s, j) : j + 1;
      j = s[j] === '{' ? skipCode(s, j) : skipContent(s, j);
      const el = /^\s*else\b(\s*if\b)?/.exec(s.slice(j, j + 20));
      return el ? skipExpr(s, j + el[0].indexOf('else') + 3 - (el[1] ? 0 : 0)) : j;
    }
    while (j < s.length && s[j] !== '\n' && s[j] !== ';' && s[j] !== ']') {
      if (s[j] === '(' || s[j] === '{') j = skipCode(s, j);
      else if (s[j] === '[') j = skipContent(s, j);
      else if (s[j] === '"') j = skipString(s, j);
      else if (s[j] === '$') j = skipMath(s, j);
      else j++;
    }
    return j;
  }
  if (s[j] === '{' || s[j] === '(') return skipCode(s, j);
  if (s[j] === '[') return skipContent(s, j);
  if (s[j] === '"') return skipString(s, j);
  const name = /^[\p{L}_][\p{L}\p{M}\d_-]*(\.[\p{L}_][\p{L}\d_-]*)*/u.exec(s.slice(j));
  if (!name) return i + 1;
  j += name[0].length;
  while (s[j] === '(' || s[j] === '[') {
    j = s[j] === '(' ? skipCode(s, j) : skipContent(s, j);
    const more = /^\.[\p{L}_][\p{L}\d_-]*(?=[(])/u.exec(s.slice(j));
    if (more) j += more[0].length;
  }
  return j;
}

function splitArgs(s: string): { pos: string[]; named: Record<string, string> } {
  const parts: string[] = [];
  let from = 0;
  for (let i = 0; i < s.length;) {
    const c = s[i], k = skipComment(s, i);
    if (k > i) { s = s.slice(0, i) + s.slice(k); continue; }
    if (c === '(' || c === '{') i = skipCode(s, i);
    else if (c === '[') i = skipContent(s, i);
    else if (c === '"') i = skipString(s, i);
    else if (c === '$') i = skipMath(s, i);
    else if (c === ',') { parts.push(s.slice(from, i)); from = ++i; }
    else i++;
  }
  parts.push(s.slice(from));
  const pos: string[] = [], named: Record<string, string> = {};
  for (const raw of parts) {
    const t = raw.trim();
    if (!t) continue;
    const m = /^([\p{L}_][\p{L}\d_-]*)\s*:\s*([\s\S]*)$/u.exec(t);
    if (m) named[m[1]] = m[2].trim(); else pos.push(t);
  }
  return { pos, named };
}
function parseCall(code: string): { name: string; pos: string[]; named: Record<string, string>; blocks: string[] } | null {
  const m = /^#?([\p{L}_][\p{L}\d_.-]*)/u.exec(code);
  if (!m) return null;
  let i = m[0].length;
  let pos: string[] = [], named: Record<string, string> = {};
  const blocks: string[] = [];
  if (code[i] === '(') { const e = skipCode(code, i); ({ pos, named } = splitArgs(code.slice(i + 1, e - 1))); i = e; }
  while (code[i] === '[') { const e = skipContent(code, i); blocks.push(code.slice(i + 1, e - 1)); i = e; }
  return { name: m[1], pos, named, blocks };
}
const str = (v?: string): string => {
  if (!v || v === 'none' || v === 'auto') return '';
  const t = v.trim();
  if (t[0] === '"') return t.slice(1, -1).replace(/\\(.)/g, '$1');
  if (t[0] === '[') return plain(t.slice(1, -1));
  return t;
};
const plain = (markup: string): string => markup.replace(/\\(.)/g, '$1').replace(/#(?:text|strong|emph)\([^)]*\)\[|#(?:strong|emph|upper)\[|\]$/g, '').replace(/[*_]/g, '').replace(/\s+/g, ' ').trim();
// Chú thích hình: giữ $công thức$, bỏ dấu đậm/nghiêng ở phần chữ.
const captionText = (markup: string): string => {
  const t = markup.trim().replace(/^\[|\]$/g, '').replace(/^#text\([^)]*\)\[([\s\S]*)\]$/, '$1');
  return t.split(/(\$[^$]*\$)/).map((x) => (x[0] === '$' ? x : (/^\s/.test(x) ? ' ' : '') + plain(x + ']').replace(/\]$/, '') + (/\s$/.test(x) ? ' ' : ''))).join('').replace(/\s+/g, ' ').trim();
};
const arr = (v?: string): string[] => (v && v.trim()[0] === '(' ? splitArgs(v.trim().slice(1, -1)).pos : []);
const unwrap = (v: string): string => (v[0] === '[' ? v.slice(1, -1) : v[0] === '"' ? str(v).replace(/([*_#$])/g, '\\$1') : '#' + v);

const STD = new Set(['align', 'block', 'box', 'grid', 'table', 'text', 'stack', 'rect', 'circle', 'line', 'v', 'h', 'pad', 'place', 'figure', 'strong', 'emph', 'underline', 'list', 'enum', 'par', 'columns', 'colbreak', 'rotate', 'scale', 'hide', 'lorem', 'sym', 'math', 'vp-canvas', 'vp-figure', 'vp-qty', 'vp-unit', 'vp-note', 'vp-knowledge-box', 'vp-formula', 'vp-chapter-outline', 'vp-book-outline', 'cetz', 'luma', 'rgb', 'calc', 'datetime', 'counter', 'upper', 'lower', 'smallcaps', 'linebreak', 'parbreak', 'link', 'footnote', 'polygon', 'ellipse', 'path', 'curve', 'square', 'super', 'sub', 'highlight', 'strike', 'move', 'outline', 'range', 'context', 'measure', 'layout', 'repeat', 'state', 'raw', 'numbering', 'vp-badge']);

type Render = (preamble: string, codes: string[]) => Promise<(string | null)[]>; // mã -> tên ảnh trong kho

// Đầu trang vp-header(...) và màu tiêu đề của tệp gốc, để bản nhập giữ được diện mạo chính.
function pageInfo(source: string, colorOf: (v?: string) => string | null): { header?: Record<string, string>; color?: string } {
  const out: { header?: Record<string, string>; color?: string } = {};
  const at = source.indexOf('header: vp-header(');
  if (at >= 0) {
    const call = parseCall(source.slice(at + 8, skipCode(source, at + 17)));
    if (call) {
      const h: Record<string, string> = {};
      for (const side of ['left', 'center', 'right']) {
        const v = call.named[side + '-text'];
        if (v == null) continue;
        if (/^"/.test(v.trim())) { h[side + '-text'] = 'text'; h[side + '-text__text'] = str(v); } else h[side + '-text'] = side === 'right' ? 'page-total' : 'none';
      }
      const c = colorOf(call.named.color); if (c) h.color = c;
      if (call.named['line-width']) h['line-width'] = call.named['line-width'].trim();
      out.header = h;
    }
  }
  const h1 = /#show heading\.where\(level: 1\)[\s\S]{0,200}?fill:\s*([\p{L}\d_-]+|rgb\("#?[0-9a-fA-F]{6}"\))/u.exec(source);
  const c = colorOf(h1?.[1]); if (c) out.color = c;
  return out;
}

export async function importTyp(source: string, loadImage: Loader, render: Render): Promise<{ doc: PMNode; notes: string[]; questions: number; page: { header?: Record<string, string>; color?: string } }> {
  const notes = new Set<string>();
  let questions = 0;
  const cetzImport = /#import "@preview\/cetz:[\d.]+"[^\n]*/.exec(source)?.[0];
  // Khai báo của tệp gốc, dùng khi dựng những hình gọi hàm riêng.
  let preamble = '';
  for (let i = 0; i < source.length;) {
    const k = skipComment(source, i);
    if (k > i) { i = k; continue; }
    if (source[i] === '#') { const e = skipExpr(source, i); if (/^#(import|let)\b/.test(source.slice(i, e))) preamble += source.slice(i, e) + '\n'; i = e; }
    else if (source[i] === '`') i = skipRaw(source, i);
    else i += source[i] === '\\' ? 2 : 1;
  }
  // Quy ước riêng của tệp ôn tập (bt-dien-tu/on-tap-tu-truong.typ): màu đặt tên, khung nhấn, nhãn, ví dụ, phần đề, bảng màu.
  const colors: Record<string, string> = {};
  for (const m of preamble.matchAll(/#let ([\p{L}_][\p{L}\d_-]*) = rgb\("#?([0-9a-fA-F]{6})"\)/gu)) colors[m[1]] = '#' + m[2].toUpperCase();
  const colorOf = (v?: string): string | null => { if (!v) return null; const t = v.trim(); const lit = /rgb\("#?([0-9a-fA-F]{6})"\)/.exec(t); return lit ? '#' + lit[1].toUpperCase() : colors[t] || null; };
  const defines = (fn: string) => new RegExp('#let ' + fn + '\\(').test(preamble);
  const khungDefault = colorOf(/#let khung\([^)]*\bc:\s*([\p{L}\d_-]+)/u.exec(preamble)?.[1]);
  const callouts: Record<string, { title: string; color: string | null }> = {};
  for (const m of preamble.matchAll(/#let ([\p{L}_][\p{L}\d_-]*)\(body\) = khung\(\[([^\]]*)\](?:,\s*c:\s*([^,)]+))?,\s*body\)/gu)) callouts[m[1]] = { title: m[2], color: colorOf(m[3]) || khungDefault };
  const badges: Record<string, { text: string; color: string }> = {};
  for (const m of preamble.matchAll(/#let ([\p{L}_][\p{L}\d_-]*) = vp-badge\(([^)]*)\)\[([^\]]*)\]/gu)) badges[m[1]] = { text: m[3], color: colorOf(/fill:\s*([^,]+)/.exec(m[2])?.[1]) || '#C2410C' };
  const kindOf = (title: string) => (/Yêu cầu/i.test(title) ? 'require' : /Ghi nhớ/i.test(title) ? 'remember' : /Lỗi thường gặp|Bẫy/i.test(title) ? 'mistake' : 'callout');
  const pending: { code: string; target: any }[] = [];
  const safe = (code: string): boolean => {
    const head = /^#([\p{L}_][\p{L}\d_-]*)/u.exec(code.trim());
    if (head && !STD.has(head[1]) && head[1] !== 'import') return false;
    const names = [...code.matchAll(/(?:^|[#(,\s:{])([\p{L}_][\p{L}\d_-]*)(?=[([.])/gu)].map((m) => m[1]);
    const local = new Set([...code.matchAll(/let\s+([\p{L}_][\p{L}\d_-]*)/gu)].map((m) => m[1]));
    if (/^#?(vp-canvas|cetz\.canvas)/.test(code) || /\n#cetz\.canvas/.test(code)) return true;
    return names.every((n) => STD.has(n) || local.has(n));
  };
  const rawFigure = (code: string, wide = false): any => {
    let c = code.trim();
    if (/cetz\.canvas/.test(c)) c = (cetzImport || '#import "@preview/cetz:0.5.2"') + '\n' + c;
    if (!safe(c)) {
      const target: any = { kind: 'typst', code: c, natural: true };
      pending.push({ code: wide ? `#block(width: 17cm)[${c}]` : c, target });
      return target;
    }
    return { kind: 'typst', code: c };
  };
  // Hình viết thành hàm không đối số trong tệp gốc: #let hinh-x() = vp-canvas(...) -> lấy thẳng thân hàm.
  const figDefs: Record<string, string> = {};
  for (const m of source.matchAll(/^#let ([\p{L}_][\p{L}\d_-]*)\(\) = (?=vp-canvas\(|cetz\.canvas\()/gmu)) {
    const at = m.index! + m[0].length - 1;
    figDefs[m[1]] = source.slice(at + 1, skipExpr(source, at));
  }
  async function figureOf(expr: string): Promise<any> {
    const own = /^#?([\p{L}_][\p{L}\d_-]*)\(\)$/u.exec(expr.trim());
    if (own && figDefs[own[1]]) expr = figDefs[own[1]];
    const call = parseCall(expr);
    if (call && (call.name === 'image' || call.name === 'vp-image') && call.pos[0]) {
      const name = await loadImage(/"([^"]+)"/.exec(call.pos[0])?.[1] || '');
      const w = call.named.width || '', n = parseFloat(w) || 60;
      if (name) return { kind: 'image', asset: name, width: Math.max(10, Math.min(100, Math.round(/mm/.test(w) ? n / 1.7 : /cm/.test(w) ? n / 0.17 : /pt/.test(w) ? n / 4.8 : n))) };
      notes.add('Không đọc được ảnh ' + call.pos[0]);
    }
    if (call && call.name === 'vp-canvas' && call.pos.length === 1 && call.pos[0][0] === '{' && Object.keys(call.named).every((k) => k === 'length')) {
      return { kind: 'cetz', code: call.pos[0].slice(1, -1).replace(/^\s*import vp-draw(?:\.draw)?: \*;?\s*$/gm, '').trim(), scale: parseFloat(call.named.length || '1') || 1 };
    }
    return rawFigure('#' + expr.replace(/^#/, ''));
  }

  // ---------- Trong dòng ----------
  function inline(s: string, marks: any[] = []): PMNode[] {
    const out: PMNode[] = [];
    let buf = '';
    const flush = () => { if (buf) out.push({ type: 'text', text: buf, ...(marks.length ? { marks } : {}) }); buf = ''; };
    const math = (typst: string) => { flush(); out.push({ type: 'mathInline', attrs: { typst: typst.trim(), latex: typstToLatex(typst) } }); };
    for (let i = 0; i < s.length;) {
      const c = s[i];
      const k = skipComment(s, i);
      if (k > i) { i = k; continue; }
      if (c === '\\') {
        if (/\s/.test(s[i + 1] || ' ')) { flush(); out.push({ type: 'hardBreak' }); i += 1; while (/\s/.test(s[i] || '')) i++; } else { buf += s[i + 1]; i += 2; }
      } else if (c === '$') { const e = skipMath(s, i); math(s.slice(i + 1, e - 1)); i = e; }
      else if (c === '*' || c === '_') {
        const wordBefore = /[\p{L}\d]/u.test(s[i - 1] || ''), wordAfter = /[\p{L}\d]/u.test(s[i + 1] || '');
        let e = i + 1;
        while (e < s.length && s[e] !== c) e = s[e] === '$' ? skipMath(s, e) : s[e] === '#' ? skipExpr(s, e) : s[e] === '\\' ? e + 2 : e + 1;
        if ((wordBefore && wordAfter) || e >= s.length) { buf += c; i++; }
        else { flush(); out.push(...inline(s.slice(i + 1, e), [...marks, { type: c === '*' ? 'bold' : 'italic' }])); i = e + 1; }
      } else if (c === '#') {
        const e = skipExpr(s, i), code = s.slice(i, e);
        i = s[e] === ';' ? e + 1 : e;
        const call = parseCall(code);
        const body = call ? call.blocks[0] ?? (call.pos[0]?.[0] === '[' ? call.pos[0].slice(1, -1) : undefined) : undefined;
        const mark = call && ({ strong: 'bold', emph: 'italic', underline: 'underline', strike: 'strike', super: 'superscript', sub: 'subscript' } as any)[call.name];
        if (mark && body != null) { flush(); out.push(...inline(body, [...marks, { type: mark }])); }
        else if (call && (badges[call.name] || (call.name === 'vp-badge' && body != null))) {
          const b = badges[call.name] || { text: plain(body!), color: colorOf(call.named.fill) || '#C2410C' };
          flush(); out.push({ type: 'text', text: b.text, marks: [...marks, { type: 'badge', attrs: { color: b.color } }] });
        }
        else if (call?.name === 'text' && body != null) {
          const col = /rgb\("(#?[0-9a-fA-F]{6})"\)/.exec(call.named.fill || '')?.[1];
          const extra = [...(call.named.weight === '"bold"' ? [{ type: 'bold' }] : []), ...(call.named.style === '"italic"' ? [{ type: 'italic' }] : []), ...(col ? [{ type: 'textStyle', attrs: { color: col[0] === '#' ? col : '#' + col } }] : [])];
          flush(); out.push(...inline(body, [...marks, ...extra]));
        } else if (call?.name === 'h') buf += ' ';
        else if (call?.name === 'linebreak') { flush(); out.push({ type: 'hardBreak' }); }
        else if (call && /^(v|set|show|let|parbreak|pagebreak|colbreak|metadata)$/.test(call.name)) { /* bỏ qua khoảng cách, thiết lập */ }
        else if (/^#"/.test(code)) buf += str(code.slice(1));
        else if (call && safe(code)) math(code);
        else { notes.add('Bỏ qua mã ' + code.slice(0, 50)); buf += call && body != null ? plain(body) : ''; }
      } else if (c === '`') { const e = skipRaw(s, i); buf += s.slice(i, e).replace(/^`+|`+$/g, ''); i = e; }
      else if (c === '~') { buf += ' '; i++; }
      else if (c === '\n') { buf += /\s$/.test(buf) ? '' : ' '; i++; while (/[ \t]/.test(s[i] || '')) i++; }
      else if (c === '"') { const p = s[i - 1] || ' '; buf += /[\s(\[{]/.test(p) ? '“' : '”'; i++; }
      else if (s.startsWith('---', i)) { buf += '—'; i += 3; }
      else if (s.startsWith('--', i)) { buf += '–'; i += 2; }
      else if (s.startsWith('...', i)) { buf += '…'; i += 3; }
      else { buf += c; i++; }
    }
    flush();
    return out;
  }
  const trimInline = (ns: PMNode[]): PMNode[] => {
    const out = ns.map((n) => ({ ...n }));
    if (out[0]?.type === 'text') out[0].text = out[0].text!.replace(/^\s+/, '');
    const l = out[out.length - 1];
    if (l?.type === 'text') l.text = l.text!.replace(/\s+$/, '');
    return out.filter((n) => n.type !== 'text' || n.text);
  };
  const para = (s: string): PMNode => { const c = trimInline(inline(s)); return { type: 'paragraph', ...(c.length ? { content: c } : {}) }; };

  // ---------- Khối ----------
  // top: cho phép khối vietphys (chương, câu hỏi…); ngược lại chỉ đoạn văn, danh sách, hình, công thức.
  async function blocks(s: string, top: boolean): Promise<PMNode[]> {
    const out: PMNode[] = [];
    let buf = '';
    const flushPara = () => {
      const text = buf; buf = '';
      for (const chunk of text.split(/\n[ \t]*\n/)) {
        let lines: string[] = [];
        let list: { type: string; items: string[]; start: number } | null = null;
        const endPara = () => { const t = lines.join('\n'); lines = []; if (t.trim()) { const n = para(t); if (n.content) out.push(n); } };
        const endList = () => { if (list) out.push({ type: list.type, ...(list.start > 1 ? { attrs: { start: list.start } } : {}), content: list.items.map((x) => ({ type: 'listItem', content: [para(x)] })) }); list = null; };
        for (const ln of chunk.split('\n')) {
          const head = /^\s*(={1,5})\s+(.+)$/.exec(ln);
          const item = /^\s*([-+]|\d+\.)\s+(.+)$/.exec(ln);
          if (head) { endPara(); endList(); const t = head[2].replace(/<[^>]+>$/, ''); out.push(top ? { type: 'heading', attrs: { level: Math.min(4, head[1].length) }, content: trimInline(inline(t)) } : { type: 'paragraph', content: trimInline(inline(t, [{ type: 'bold' }])) }); }
          else if (item && (item[1] !== '+' || !/=\s*$/.test(lines[lines.length - 1] || ''))) { endPara(); const t = item[1] === '-' ? 'bulletList' : 'orderedList'; if (list && list.type !== t) endList(); list = list || { type: t, items: [], start: parseInt(item[1]) || 1 }; list.items.push(item[2]); }
          else if (list && /^\s+\S/.test(ln)) list.items[list.items.length - 1] += '\n' + ln.trim();
          else { if (ln.trim()) endList(); lines.push(ln); }
        }
        endPara(); endList();
      }
    };
    for (let i = 0; i < s.length;) {
      const c = s[i];
      const k = skipComment(s, i);
      if (k > i) { i = k; continue; }
      if (c === '\\') { buf += s.slice(i, i + 2); i += 2; continue; }
      if (c === '`') { const e = skipRaw(s, i); buf += s.slice(i, e); i = e; continue; }
      if (c === '$') {
        const e = skipMath(s, i), m = s.slice(i + 1, e - 1);
        if (/^\s/.test(m) && /\s$/.test(m)) { flushPara(); out.push({ type: 'mathBlock', attrs: { typst: m.trim(), latex: typstToLatex(m) } }); } else buf += s.slice(i, e);
        i = e; continue;
      }
      if (c === '#') {
        const e = skipExpr(s, i), code = s.slice(i, e);
        const lineStart = /(^|\n)[ \t]*$/.test(buf) || buf === '';
        const lineEnd = /^[ \t;]*(\n|$)/.test(s.slice(e, e + 40));
        const call = parseCall(code);
        const name = call?.name || '';
        if (/^#(import|include|set|show|let)\b/.test(code)) {
          if (/^#include/.test(code)) notes.add('Tệp con chưa được nhập: ' + (/"([^"]+)"/.exec(code)?.[1] || ''));
          i = e; continue;
        }
        if (top && call && /^vp-/.test(name)) {
          flushPara();
          const n = await vpBlock(call, code);
          if (n) out.push(...n);
          i = e; continue;
        }
        // Khung nhấn: khung([Tiêu đề], c: màu)[…] và các hàm rút gọn yeu-cau[…], ghi-nho[…], bay[…].
        if (call && lineStart && (callouts[name] || (name === 'khung' && defines('khung')))) {
          flushPara();
          const def = callouts[name];
          const title = def ? def.title : plain((call.pos[0] || '[]').slice(1, -1));
          const body = def ? call.blocks[0] ?? (call.pos[0] || '[]').slice(1, -1) : call.blocks[0] ?? (call.pos[1] || '[]').slice(1, -1);
          const kids = (await blocks(body, false)).filter((n) => n.type !== 'heading');
          out.push({ type: 'vpBox', attrs: { kind: kindOf(title), title, color: def ? def.color : colorOf(call.named.c) || khungDefault }, content: kids.length ? kids : [{ type: 'paragraph' }] });
          i = e; continue;
        }
        if (top && call && name === 'vi-du' && defines('vi-du')) {
          flushPara();
          const parts = [...call.pos.map((x) => (x[0] === '[' ? x.slice(1, -1) : x)), ...call.blocks];
          const head = inline(parts[0] || '');
          const num = head.filter((n) => n.type === 'text' && !n.marks).map((n) => n.text).join('').trim();
          const tags = head.filter((n) => n.marks?.some((m: any) => m.type === 'badge'));
          const stem = (await blocks(parts[1] || '', false)).filter((n) => n.type !== 'heading');
          if (tags.length) { if (stem[0]?.type === 'paragraph') stem[0] = { ...stem[0], content: [...(stem[0].content || []), { type: 'text', text: ' ' }, ...tags] }; else stem.unshift({ type: 'paragraph', content: tags }); }
          const sol = (await blocks(parts[2] || '', false)).filter((n) => n.type !== 'heading');
          out.push({ type: 'vpExample', attrs: { num, label: 'Ví dụ', show: 'always' }, content: [{ type: 'exStem', content: stem.length ? stem : [{ type: 'paragraph' }] }, { type: 'exSolution', content: sol.length ? sol : [{ type: 'paragraph' }] }] });
          i = e; continue;
        }
        if (call && lineStart && name === 'phan-de' && defines('phan-de')) {
          flushPara();
          const c = colorOf(/fill:\s*([\p{L}\d_-]+)/u.exec(/#let phan-de[^\n]*/.exec(preamble)?.[0] || '')?.[1]);
          out.push({ type: 'vpSection', attrs: { variant: 'part', color: c && c !== '#C2410C' ? c : null }, content: trimInline(inline(call.blocks[0] ?? (call.pos[0] || '[]').slice(1, -1))) });
          i = e; continue;
        }
        if (call && lineStart && name === 'bang' && defines('bang')) {
          flushPara();
          const cot = splitArgs((call.named.cot || '(1fr, 1fr)').replace(/^\(|\)$/g, '')).pos;
          const n = Math.max(1, cot.length);
          const cell = async (x: string, type: string) => {
            const kids = (x[0] === '[' ? await blocks(x.slice(1, -1), false) : [{ type: 'paragraph', content: trimInline(inline('#' + x)) }]).filter((k: PMNode) => !['heading', 'columns'].includes(k.type));
            return { type, attrs: { colspan: 1, rowspan: 1, colwidth: null }, content: kids.length ? kids : [{ type: 'paragraph' }] };
          };
          const dau = arr(call.named.dau);
          const rowsOut: PMNode[] = [];
          if (dau.length) rowsOut.push({ type: 'tableRow', content: await Promise.all(dau.map((x) => cell(x, 'tableHeader'))) });
          for (let k = 0; k < call.pos.length; k += n) rowsOut.push({ type: 'tableRow', content: await Promise.all(Array.from({ length: n }, (_, j) => cell(call.pos[k + j] || '[]', 'tableCell'))) });
          const fr = cot.map((w) => (w.trim() === 'auto' ? 45 : /fr$/.test(w) ? Math.round(parseFloat(w) * 100) : null));
          if (fr.every((x) => x != null)) rowsOut.forEach((r) => r.content!.forEach((c, j) => { c.attrs!.colwidth = [fr[j]]; }));
          out.push({ type: 'table', attrs: { center: /center/.test(call.named.can || ''), look: 'theme' }, content: rowsOut });
          i = e; continue;
        }
        if (call && lineStart && name === 'hinh' && defines('hinh') && call.pos.length >= 1) {
          flushPara();
          const f = await figureOf(call.pos[0]);
          out.push({ type: 'figure', attrs: { ...f, caption: captionText(call.pos[1] || '[]') } });
          i = e; continue;
        }
        // Lưới nhiều ô chữ (bảng không kẻ) trong khung: chuyển thành bảng không viền.
        if (call && lineStart && name === 'grid' && call.pos.length > 4 && call.pos.every((x) => x[0] === '[')) {
          const cols = splitArgs((call.named.columns || '(1fr)').replace(/^\(|\)$/g, '')).pos;
          const n = cols.length || 1;
          if (n > 1 && call.pos.length % n === 0) {
            flushPara();
            const rowsOut: PMNode[] = [];
            // Cột auto ước bằng 0,45 phần của cột 1fr (thường là cột nhãn ngắn).
            const w = cols.map((c) => (c.trim() === 'auto' ? 45 : /fr$/.test(c.trim()) ? Math.round(parseFloat(c) * 100) : null));
            const cw = (j: number) => (w.every((x) => x != null) ? [w[j]!] : null);
            for (let k = 0; k < call.pos.length; k += n) rowsOut.push({ type: 'tableRow', content: await Promise.all(call.pos.slice(k, k + n).map(async (x, j) => ({ type: 'tableCell', attrs: { colspan: 1, rowspan: 1, colwidth: cw(j) }, content: [{ type: 'paragraph', content: trimInline(inline(x.slice(1, -1))) }] }))) });
            out.push({ type: 'table', attrs: { center: false, look: 'none' }, content: rowsOut });
            i = e; continue;
          }
        }
        if (top && call && !STD.has(name) && call.named.title && call.named.num != null && lineStart) {
          flushPara();
          const chapter = /chuong|chapter/.test(name);
          out.push({ type: chapter ? 'vpChapter' : 'vpLesson', attrs: { num: str(call.named.num), title: str(call.named.title), style: 'workbook', ...(chapter ? {} : { subtitle: str(call.named.subtitle), tabText: 'BÀI' }) } });
          i = e; continue;
        }
        if (top && call && /instructions|huong-dan/.test(name) && !/^vp-/.test(name) && lineStart) {
          flushPara();
          out.push({ type: 'vpInstructions', attrs: { reset: true }, content: trimInline(inline(call.blocks[0] ?? (call.pos[0]?.[0] === '[' ? call.pos[0].slice(1, -1) : 'Trả lời các câu hỏi sau.'))) });
          i = e; continue;
        }
        if (call && name === 'grid' && lineStart && call.pos.length >= 2 && call.pos.length <= 4 && splitArgs((call.named.columns || '').replace(/^\(|\)$/g, '')).pos.length === call.pos.length) {
          flushPara();
          const cols: PMNode[] = [];
          for (const x of call.pos) {
            const body: PMNode[] = x[0] === '[' ? (await blocks(x.slice(1, -1), false)).filter((n) => n.type !== 'columns') : [{ type: 'figure', attrs: await figureOf(x) }];
            cols.push({ type: 'column', content: body.length ? body : [{ type: 'paragraph' }] });
          }
          out.push({ type: 'columns', attrs: { spec: call.named.columns }, content: cols });
          i = e; continue;
        }
        if (call && name === 'pagebreak') { flushPara(); if (top) out.push({ type: 'pageBreak' }); i = e; continue; }
        if (call && (name === 'image' || name === 'figure' || name === 'align' || name === 'grid' || name === 'table' || name === 'block' || name === 'vp-figure' || name === 'vp-canvas' || /canvas/.test(name)) && lineStart) {
          flushPara();
          if (name === 'align') {
            const body = call.blocks[0] ?? call.pos[1];
            const inner = body && (call.blocks[0] != null || body[0] === '[') ? await blocks(call.blocks[0] ?? body.slice(1, -1), false) : null;
            if (inner && inner.every((n) => n.type === 'paragraph' || n.type === 'mathBlock')) {
              const a = /right/.test(call.pos[0]) ? 'right' : /center/.test(call.pos[0]) ? 'center' : 'left';
              out.push(...inner.map((n) => (n.type === 'paragraph' ? { ...n, attrs: { textAlign: a } } : n)));
              i = e; continue;
            }
            if (body && call.blocks[0] == null && body[0] !== '[') { out.push({ type: 'figure', attrs: await figureOf(body) }); i = e; continue; }
          }
          if (name === 'figure' || name === 'vp-figure') {
            const f = await figureOf(call.pos[0] || '');
            out.push({ type: 'figure', attrs: { ...f, caption: f.kind === 'typst' ? '' : call.named.caption?.[0] === '[' ? captionText(call.named.caption) : str(call.named.caption) } });
          } else out.push({ type: 'figure', attrs: await figureOf(code.slice(1)) });
          i = e; continue;
        }
        if (/^#if\b[^{]*\{\s*(pagebreak|colbreak|v|h)\([^)]*\)\s*\}$/.test(code)) { i = e; continue; }
        if (call && lineStart && lineEnd && !/^(text|strong|emph|underline|h|v|linebreak|vp-qty|vp-unit|sym\..*|super|sub)$/.test(name)) {
          flushPara();
          if (!/^(v|parbreak|colbreak|metadata|counter|state|vp-q-counter\.update)/.test(name)) out.push({ type: 'figure', attrs: rawFigure(code, true) });
          i = e; continue;
        }
        buf += code; i = e; continue;
      }
      buf += c; i++;
    }
    flushPara();
    return out;
  }
  const flow = async (v?: string): Promise<PMNode[]> => {
    if (!v || v === 'none') return [{ type: 'paragraph' }];
    const b = await blocks(unwrap(v.trim()), false);
    return b.length ? b : [{ type: 'paragraph' }];
  };
  const itemFlow = async (v: string): Promise<PMNode[]> => {
    const b = (await flow(v)).filter((n) => ['paragraph', 'figure', 'mathBlock'].includes(n.type));
    return b.length ? b : [{ type: 'paragraph' }];
  };

  async function vpBlock(call: NonNullable<ReturnType<typeof parseCall>>, code: string): Promise<PMNode[] | null> {
    const { name, pos, named, blocks: body } = call;
    const num = str(named.num);
    switch (name) {
      case 'vp-question': {
        questions++;
        const qtype = str(named.type) || 'mcq';
        if (!['mcq', 'tf', 'short', 'essay'].includes(qtype)) return [{ type: 'figure', attrs: rawFigure(code) }];
        const stem = await flow(pos[0] ?? (body[0] != null ? '[' + body[0] + ']' : undefined));
        if (named.stem2) stem.push(...await flow(named.stem2));
        const list = [...arr(named.items), ...arr(named.listEs)];
        if (list.length) stem.push({ type: 'orderedList', attrs: { style: 'a)' }, content: await Promise.all(list.map(async (x) => ({ type: 'listItem', content: await itemFlow(x) }))) });
        const kids: PMNode[] = [{ type: 'qStem', content: stem }];
        const ans = str(named.ans);
        if (qtype === 'mcq') {
          const opts = arr(named.options);
          if (opts.length) for (let i = 0; i < opts.length; i++) kids.push({ type: 'qOption', attrs: { correct: ans.toUpperCase() === String.fromCharCode(65 + i) }, content: await itemFlow(opts[i]) });
        }
        if (qtype === 'tf') {
          const st = arr(named.statements), vals = arr(named['ans-tf']);
          for (let i = 0; i < st.length; i++) kids.push({ type: 'qStatement', attrs: { value: /Đ|đ|true|D/.test(vals[i] || '') ? 'Đ' : /S|s|false/.test(vals[i] || '') ? 'S' : '' }, content: await itemFlow(st[i]) });
        }
        kids.push({ type: 'qSolution', content: await flow(named.sol) });
        const attrs: any = { qtype, ans: qtype === 'short' || qtype === 'essay' ? ans : '', level: str(named.level) || null, source: str(named.source) || null, points: str(named.points) || null };
        if (/^\d+$/.test(named.lines || '')) attrs.lines = Number(named.lines);
        if (/^\d+$/.test(named['short-boxes'] || '')) attrs.boxes = Number(named['short-boxes']);
        if (named.prefix) attrs.prefix = str(named.prefix) || null;
        if (named.image && named.image !== 'none') {
          attrs.fig = await figureOf(named.image);
          attrs.imageSide = str(named['image-side']) || 'right';
          attrs.imageRatio = parseFloat(named['image-ratio'] || '') || 0.65;
          attrs.imageScope = str(named['image-scope']) || 'stem';
        }
        return [{ type: 'vpQuestion', attrs, content: kids }];
      }
      case 'vp-chapter': case 'vp-workbook-chapter': return [{ type: 'vpChapter', attrs: { num, title: str(named.title), style: name === 'vp-chapter' ? str(named.style) || 'chap_modern' : 'workbook' } }];
      case 'vp-lesson': case 'vp-workbook-lesson': case 'vp-lesson-star':
        return [{ type: 'vpLesson', attrs: { num, title: str(named.title), subtitle: str(named.subtitle), style: name === 'vp-lesson' ? str(named.style) || 'less_modern' : name === 'vp-lesson-star' ? 'less_star' : 'workbook', tabText: str(named['tab-text']) || (name === 'vp-workbook-lesson' ? 'BÀI' : 'BÀI HỌC') } }];
      case 'vp-section': return [{ type: 'vpSection', content: trimInline(inline(body[0] ?? unwrap(pos[0] || '[]'))) }];
      case 'vp-instructions': return [{ type: 'vpInstructions', attrs: { reset: named.reset === 'true' }, content: trimInline(inline(body[0] ?? unwrap(pos[0] || '[]'))) }];
      case 'vp-knowledge-box': return [{ type: 'vpBox', attrs: { kind: str(named.type) || 'definition', title: str(named.title) }, content: await flow(named.content) }];
      case 'vp-note': return [{ type: 'vpBox', attrs: { kind: 'sticky', title: str(named.title) || 'Ghi nhớ' }, content: await flow('[' + (body[0] ?? '') + ']') }];
      case 'vp-print-keys': return [{ type: 'vpKeys', attrs: { scope: str(named.scope) || 'all' } }];
      case 'vp-print-solutions': return [{ type: 'vpSolutions', attrs: { scope: str(named.scope) || 'all' } }];
      case 'vp-exercise-layout': case 'vp-question-style': return blocks(body[0] || '', true);
      case 'vp-q-counter.update': return [{ type: 'vpInstructions', attrs: { reset: true }, content: [] }];
      case 'vp-canvas': case 'vp-figure': return [{ type: 'figure', attrs: await figureOf(code.slice(1)) }];
      case 'vp-image': return [{ type: 'figure', attrs: { ...(await figureOf(`image(${pos[0]}, width: ${named.width || '80%'})`)), caption: str(named.caption) } }];
      default:
        if (/^vp-(set|show|lesson-counter|chapter-counter)/.test(name)) return null;
        return [{ type: 'figure', attrs: rawFigure(code) }];
    }
  }

  const content = await blocks(source.replace(/\r/g, ''), true);
  // Hình gọi hàm riêng: dựng bằng chính tệp gốc; phần không dựng được thì ghi tên.
  if (pending.length) {
    const done = await render(preamble, pending.map((x) => x.code));
    pending.forEach((x, i) => {
      if (done[i]) { Object.assign(x.target, { kind: 'image', asset: done[i], code: null }); return; }
      if (done[i] === '') { Object.assign(x.target, { kind: 'typst', code: '' }); return; }
      const name = x.code.replace(/^#/, '').slice(0, 50).replace(/\s+/g, ' ');
      notes.add('Không dựng được: ' + name);
      Object.assign(x.target, { code: `#align(center, box(stroke: 0.6pt + luma(160), inset: 10pt, radius: 3pt, text(fill: luma(110), size: 9pt)[Hình: #raw(${JSON.stringify(name)})]))` });
    });
  }
  const keep = (n: PMNode): boolean => !(n.type === 'figure' && n.attrs?.kind === 'typst' && !n.attrs.code);
  const prune = (n: PMNode): PMNode => {
    if (!n.content) return n;
    const kids = n.content.filter(keep).map(prune);
    return { ...n, content: !kids.length && n.content.length ? [{ type: 'paragraph' }] : kids };
  };
  const final = content.filter(keep).map(prune);
  return { page: pageInfo(source, colorOf), doc: { type: 'doc', content: final.length ? final : [{ type: 'paragraph' }] }, notes: [...notes], questions };
}
