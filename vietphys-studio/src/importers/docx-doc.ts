// Mở tệp Word (.docx) giữ nguyên trình bày: kiểu chữ (styles.xml, kế thừa basedOn), đoạn (căn, thụt, cách đoạn,
// giãn dòng, điểm dừng tab), số tự động (numbering.xml), bảng (độ rộng cột, gộp ô ngang/dọc, viền từng ô, chiều cao hàng,
// màu nền), ô đánh dấu (trường FORMCHECKBOX, ô kiểm nội dung), ảnh, công thức, chú thích chân trang, khổ giấy, lề, số trang.
// Bộ tách câu hỏi đề thi nằm riêng ở docx.ts; tệp này dùng cho văn bản thường (biểu mẫu, đề cương, công văn…).
import JSZip from 'jszip';
import { ommlToLatex } from '../math/omml-read.ts';
import { parseMathInput } from '../math/convert.ts';
import type { PMNode } from '../types.ts';

type Mark = { type: string; attrs?: Record<string, any> };
interface RPr { b?: boolean; i?: boolean; u?: boolean; strike?: boolean; caps?: boolean; vanish?: boolean; sz?: number; font?: string; color?: string; hl?: string; vert?: 'sub' | 'super'; spacing?: number; scale?: number; position?: number }
interface Tab { pos: number; align: string; leader: string | null; clear?: boolean }
interface PPr {
  jc?: string; indL?: number; indR?: number; first?: number; before?: number; after?: number;
  line?: number; lineRule?: string; numId?: string; ilvl?: number; tabs?: Tab[]; pageBreakBefore?: boolean; contextual?: boolean;
}
interface Style { type: string; basedOn?: string; rPr: RPr; pPr: PPr; borders?: Borders; cellMar?: Mar }
type Side = 'top' | 'bottom' | 'left' | 'right' | 'insideH' | 'insideV';
type Borders = Partial<Record<Side, boolean>>;
interface Mar { top?: number; bottom?: number; left?: number; right?: number }
interface Lvl { fmt: string; text: string; start: number; suff: string; pPr: PPr; rPr: RPr }
interface PageInfo { paper?: string; marginLeft?: string; marginRight?: string; marginTop?: string; marginBottom?: string; font?: string; fontSize?: string; leading?: string; pageNumbers?: boolean; textWidth: number }
export interface DocxDocResult { nodes: PMNode[]; page: PageInfo; notes: string[] }

const kids = (el: Element | null | undefined) => (el ? [...el.children] : []);
const ch = (el: Element | null | undefined, name: string) => kids(el).find((c) => c.localName === name) || null;
const att = (el: Element | null | undefined, name: string): string | null => {
  if (!el) return null;
  for (const a of [...el.attributes]) if (a.localName === name) return a.value;
  return null;
};
const val = (el: Element | null | undefined) => att(el, 'val');
const on = (el: Element | null) => !!el && !/^(false|0|off|none)$/i.test(val(el) || 'true');
const num = (s: string | null) => (s == null || s === '' ? null : Number(s));
const tw2cm = (t: number) => Math.round((t / 567) * 100) / 100;
const r2 = (x: number) => Math.round(x * 100) / 100;
const deep = (el: Element, name: string): Element | null => { for (const c of kids(el)) { if (c.localName === name) return c; const r = deep(c, name); if (r) return r; } return null; };

const HL: Record<string, string> = { yellow: '#FFFF00', green: '#00FF00', cyan: '#00FFFF', magenta: '#FF00FF', blue: '#0000FF', red: '#FF0000', darkBlue: '#000080', darkCyan: '#008080', darkGreen: '#008000', darkMagenta: '#800080', darkRed: '#800000', darkYellow: '#808000', darkGray: '#808080', lightGray: '#C0C0C0', black: '#000000' };
// Kí tự riêng của phông Symbol/Wingdings (vùng U+F0xx) → kí tự Unicode tương đương.
const SYM: Record<number, string> = { 0xb7: '•', 0xa7: '▪', 0xd8: '➢', 0x76: '❖', 0xfc: '✓', 0x6f: '□', 0x71: '❑', 0xa8: '☐', 0xfe: '☑', 0x78: '☒', 0x6e: '■', 0x6c: '●', 0xe0: '→', 0xe8: '➔', 0xf0: '⇨', 0x2d: '−', 0x3d: '=', 0xae: '→', 0xde: '⇒' };
const symChar = (code: number) => SYM[code & 0xff] || (code >= 0xf000 ? '•' : String.fromCharCode(code));

function readRPr(el: Element | null, theme: Record<string, string>): RPr {
  const r: RPr = {};
  for (const c of kids(el)) {
    switch (c.localName) {
      case 'b': r.b = on(c); break;
      case 'i': r.i = on(c); break;
      case 'u': r.u = !!val(c) && val(c) !== 'none'; break;
      case 'strike': case 'dstrike': r.strike = on(c); break;
      case 'caps': r.caps = on(c); break;
      case 'vanish': r.vanish = on(c); break;
      case 'sz': { const v = num(val(c)); if (v) r.sz = v / 2; break; }
      case 'rFonts': {
        const t = att(c, 'asciiTheme') || att(c, 'hAnsiTheme');
        const f = att(c, 'ascii') || att(c, 'hAnsi') || (t ? theme[/major/i.test(t) ? 'major' : 'minor'] : null) || att(c, 'cs');
        if (f) r.font = f;
        break;
      }
      case 'color': { const v = val(c); if (v && v !== 'auto') r.color = '#' + v.toUpperCase(); break; }
      case 'highlight': { const v = val(c); if (v && v !== 'none' && HL[v]) r.hl = HL[v]; break; }
      case 'shd': { const f = att(c, 'fill'); if (f && f !== 'auto' && !/^f{6}$/i.test(f)) r.hl = '#' + f.toUpperCase(); break; }
      case 'vertAlign': { const v = val(c); if (v === 'subscript') r.vert = 'sub'; else if (v === 'superscript') r.vert = 'super'; break; }
      // Giãn/co khoảng cách kí tự (twip) và co giãn bề ngang chữ (%).
      case 'spacing': { const v = num(val(c)); if (v != null) r.spacing = v / 20; break; }
      case 'w': { const v = num(val(c)); if (v != null) r.scale = v; break; }
      // Nâng/hạ chữ (nửa pt, dương là nâng): MathType dùng để đặt công thức đúng đường chân chữ.
      case 'position': { const v = num(val(c)); if (v != null) r.position = v / 2; break; }
    }
  }
  return r;
}

function readPPr(el: Element | null): PPr {
  const p: PPr = {};
  for (const c of kids(el)) {
    switch (c.localName) {
      case 'jc': p.jc = val(c) || undefined; break;
      case 'ind': {
        const L = num(att(c, 'left') ?? att(c, 'start')), R = num(att(c, 'right') ?? att(c, 'end')), F = num(att(c, 'firstLine')), H = num(att(c, 'hanging'));
        if (L != null) p.indL = tw2cm(L);
        if (R != null) p.indR = tw2cm(R);
        if (H != null) p.first = -tw2cm(H); else if (F != null) p.first = tw2cm(F);
        break;
      }
      case 'spacing': {
        const b = num(att(c, 'before')), a = num(att(c, 'after')), l = num(att(c, 'line'));
        if (b != null && att(c, 'beforeAutospacing') !== '1') p.before = b / 20;
        if (a != null && att(c, 'afterAutospacing') !== '1') p.after = a / 20;
        if (l != null) { p.line = l; p.lineRule = att(c, 'lineRule') || 'auto'; }
        break;
      }
      case 'numPr': {
        const id = val(ch(c, 'numId')), lv = num(val(ch(c, 'ilvl')));
        if (id != null) p.numId = id;
        if (lv != null) p.ilvl = lv;
        break;
      }
      case 'tabs': p.tabs = kids(c).filter((t) => t.localName === 'tab').map((t) => ({ pos: tw2cm(Number(att(t, 'pos') || 0)), align: val(t) || 'left', leader: att(t, 'leader'), clear: val(t) === 'clear' })); break;
      case 'pageBreakBefore': p.pageBreakBefore = on(c); break;
      case 'contextualSpacing': p.contextual = on(c); break;
    }
  }
  return p;
}

// Nét viền Word → "độ dày pt|màu|kiểu" (chỉ ghi khi khác nét mặc định 0,5 pt đen liền).
type Pens = Partial<Record<Side, string>>;
function readPens(el: Element | null): Pens {
  const out: Pens = {};
  for (const c of kids(el)) {
    const side = ({ top: 'top', bottom: 'bottom', left: 'left', start: 'left', right: 'right', end: 'right', insideH: 'insideH', insideV: 'insideV' } as Record<string, Side>)[c.localName];
    const v = val(c) || 'nil';
    if (!side || /^(nil|none)$/.test(v)) continue;
    const w = Math.round((Number(att(c, 'sz') || 4) / 8) * 100) / 100;
    const col = att(c, 'color');
    const color = !col || col === 'auto' ? '#000000' : '#' + col.toUpperCase();
    const style = /^dash(ed|SmallGap)$/.test(v) ? 'dashed' : v === 'dotted' ? 'dotted' : /^dot(Dot)?Dash$/.test(v) ? 'dash-dotted' : 'solid';
    const w2 = /^(double|thick)/.test(v) ? Math.max(w, 1) : w;
    const k = `${w2}|${color}|${style}`;
    if (k !== '0.5|#000000|solid') out[side] = k;
  }
  return out;
}
function readBorders(el: Element | null): Borders | undefined {
  if (!el) return undefined;
  const b: Borders = {};
  for (const c of kids(el)) {
    const side = ({ top: 'top', bottom: 'bottom', left: 'left', start: 'left', right: 'right', end: 'right', insideH: 'insideH', insideV: 'insideV' } as Record<string, Side>)[c.localName];
    if (side) b[side] = !/^(nil|none)$/.test(val(c) || 'nil');
  }
  return b;
}
function readMar(el: Element | null): Mar | undefined {
  if (!el) return undefined;
  const m: Mar = {};
  for (const c of kids(el)) {
    const k = ({ top: 'top', bottom: 'bottom', left: 'left', start: 'left', right: 'right', end: 'right' } as Record<string, keyof Mar>)[c.localName];
    if (k && att(c, 'type') !== 'pct') m[k] = tw2cm(Number(att(c, 'w') || 0));
  }
  return m;
}

const mergeTabs = (a?: Tab[], b?: Tab[]): Tab[] | undefined => {
  if (!b) return a;
  const out = (a || []).filter((t) => !b.some((x) => Math.abs(x.pos - t.pos) < 0.02));
  return [...out, ...b.filter((t) => !t.clear)].sort((x, y) => x.pos - y.pos);
};
const mergeP = (a: PPr, b: PPr): PPr => ({ ...a, ...b, tabs: mergeTabs(a.tabs, b.tabs) });

function fmtNum(n: number, f: string): string {
  const roman = (x: number) => { const t: [number, string][] = [[1000, 'M'], [900, 'CM'], [500, 'D'], [400, 'CD'], [100, 'C'], [90, 'XC'], [50, 'L'], [40, 'XL'], [10, 'X'], [9, 'IX'], [5, 'V'], [4, 'IV'], [1, 'I']]; let s = ''; for (const [v, r] of t) while (x >= v) { s += r; x -= v; } return s; };
  const letter = (x: number) => { let s = ''; x--; do { s = String.fromCharCode(65 + (x % 26)) + s; x = Math.floor(x / 26) - 1; } while (x >= 0); return s; };
  switch (f) {
    case 'upperLetter': return letter(n);
    case 'lowerLetter': return letter(n).toLowerCase();
    case 'upperRoman': return roman(n);
    case 'lowerRoman': return roman(n).toLowerCase();
    case 'decimalZero': return n < 10 ? '0' + n : String(n);
    case 'none': return '';
    default: return String(n);
  }
}

// Ước lượng nhanh xem tài liệu có phải đề thi (để app hỏi có tách câu hỏi không).
export function looksLikeExam(text: string): boolean {
  const lines = text.split('\n').map((l) => l.trim());
  const stems = lines.filter((l) => /^(câu|bài)\s*\d+\s*[.:)]/i.test(l)).length;
  const opts = lines.filter((l) => /^[*#]?\s*[A-D][.)]\s/.test(l)).length;
  return stems >= 3 && opts >= 6;
}

// Chữ thô của tệp Word, mỗi đoạn một dòng (để đoán loại tài liệu).
export async function docxText(b64: string): Promise<string> {
  const zip = await JSZip.loadAsync(b64, { base64: true });
  const f = zip.file('word/document.xml');
  if (!f) return '';
  const d = new DOMParser().parseFromString(await f.async('string'), 'application/xml');
  return [...d.getElementsByTagName('w:p')].map((p) => [...p.getElementsByTagName('w:t')].map((t) => t.textContent).join('')).join('\n');
}

export async function importDocxDocument(b64: string, addImage: (b64: string, ext: string) => Promise<string>, opts: { convertMeta?: (items: { b64: string; ext: string }[]) => Promise<(string | null)[]> } = {}): Promise<DocxDocResult> {
  const zip = await JSZip.loadAsync(b64, { base64: true });
  const xml = async (p: string) => { const f = zip.file(p); return f ? new DOMParser().parseFromString(await f.async('string'), 'application/xml') : null; };
  const doc = await xml('word/document.xml');
  if (!doc) throw new Error('Không thấy word/document.xml: tệp không phải .docx hợp lệ');
  const notes: string[] = [];
  const stats = { images: 0, tables: 0, math: 0, boxes: 0, skipped: 0, lines: 0, ole: 0, meta: 0 };
  // Ảnh WMF/EMF (công thức MathType…) đổi sang PNG một lần ở cuối; tạm dùng tên 'meta:<số>'.
  const metas: { b64: string; ext: string }[] = [];

  // Phông chủ đề (asciiTheme="minorHAnsi" …).
  const theme: Record<string, string> = {};
  const th = await xml('word/theme/theme1.xml');
  // Word dùng phông của script "Viet" (nếu theme có) cho chữ tiếng Việt, thay cho phông Latin của theme.
  if (th) for (const k of ['major', 'minor']) {
    const f = th.getElementsByTagName('a:' + k + 'Font')[0];
    const latin = f && kids(f).find((x) => x.localName === 'latin');
    const viet = f && kids(f).find((x) => x.localName === 'font' && att(x, 'script') === 'Viet');
    const t = att(viet, 'typeface') || att(latin, 'typeface');
    if (t) theme[k] = t;
  }

  // Kiểu (styles.xml): mặc định tài liệu và các kiểu có kế thừa.
  const st = await xml('word/styles.xml');
  let defR: RPr = {}, defP: PPr = {};
  const styles: Record<string, Style> = {};
  let defaultPara = 'Normal', defaultTable = '';
  if (st) {
    const dd = deep(st.documentElement, 'docDefaults');
    defR = readRPr(deep(ch(dd, 'rPrDefault') as Element, 'rPr') || null, theme);
    defP = readPPr(deep(ch(dd, 'pPrDefault') as Element, 'pPr') || null);
    for (const s of kids(st.documentElement).filter((x) => x.localName === 'style')) {
      const id = att(s, 'styleId') || '';
      const type = att(s, 'type') || '';
      const tblPr = ch(s, 'tblPr');
      styles[id] = { type, basedOn: val(ch(s, 'basedOn')) || undefined, rPr: readRPr(ch(s, 'rPr'), theme), pPr: readPPr(ch(s, 'pPr')), borders: readBorders(ch(tblPr, 'tblBorders')), cellMar: readMar(ch(tblPr, 'tblCellMar')) };
      if (att(s, 'default') === '1' && type === 'paragraph') defaultPara = id;
      if (att(s, 'default') === '1' && type === 'table') defaultTable = id;
    }
  }
  const chain = (id: string | null | undefined): Style[] => { const out: Style[] = []; const seen = new Set<string>(); while (id && styles[id] && !seen.has(id)) { seen.add(id); out.unshift(styles[id]); id = styles[id].basedOn; } return out; };
  const styleR = (id?: string | null) => chain(id).reduce<RPr>((a, s) => ({ ...a, ...s.rPr }), {});
  const styleP = (id?: string | null) => chain(id).reduce<PPr>((a, s) => mergeP(a, s.pPr), {});
  // Kiểu bảng: viền, lề ô, và định dạng chữ/đoạn áp cho mọi đoạn trong bảng.
  const tableStyle = (id?: string | null) => chain(id || defaultTable).reduce<{ borders?: Borders; cellMar?: Mar; rPr: RPr; pPr: PPr }>((a, s) => ({ borders: s.borders ? { ...a.borders, ...s.borders } : a.borders, cellMar: s.cellMar ? { ...a.cellMar, ...s.cellMar } : a.cellMar, rPr: { ...a.rPr, ...s.rPr }, pPr: mergeP(a.pPr, s.pPr) }), { rPr: {}, pPr: {} });

  // Kiểu đoạn mặc định quyết định phông, cỡ chữ, giãn dòng của cả tài liệu.
  const baseR: RPr = { ...defR, ...styleR(defaultPara) };
  const baseP: PPr = mergeP(defP, styleP(defaultPara));
  const baseFont = baseR.font || 'Times New Roman';
  const baseSize = baseR.sz || 11;
  // Giãn dòng Word (bội số của dòng đơn hoặc pt) → leading của Typst (em, khoảng giữa hai dòng).
  const leadingOf = (p: PPr, size: number): number => {
    if (p.line == null) return 1.107 - 0.662;
    if (p.lineRule === 'exact') return p.line / 20 / size - 0.662;
    if (p.lineRule === 'atLeast') return Math.max(p.line / 20 / size, 1.107) - 0.662;
    return (p.line / 240) * 1.107 - 0.662;
  };
  const baseLeading = r2(Math.max(0.1, leadingOf(baseP, baseSize)));

  // Số tự động.
  const nx = await xml('word/numbering.xml');
  const abstract: Record<string, Record<number, Lvl>> = {};
  const nums: Record<string, { abs: string; over: Record<number, number> }> = {};
  if (nx) {
    for (const a of kids(nx.documentElement).filter((x) => x.localName === 'abstractNum')) {
      const lv: Record<number, Lvl> = {};
      for (const l of kids(a).filter((x) => x.localName === 'lvl')) lv[Number(att(l, 'ilvl') || 0)] = { fmt: val(ch(l, 'numFmt')) || 'decimal', text: val(ch(l, 'lvlText')) ?? '', start: Number(val(ch(l, 'start')) || 1), suff: val(ch(l, 'suff')) || 'tab', pPr: readPPr(ch(l, 'pPr')), rPr: readRPr(ch(l, 'rPr'), theme) };
      abstract[att(a, 'abstractNumId') || ''] = lv;
    }
    for (const n of kids(nx.documentElement).filter((x) => x.localName === 'num')) {
      const over: Record<number, number> = {};
      for (const o of kids(n).filter((x) => x.localName === 'lvlOverride')) { const s = num(val(ch(o, 'startOverride'))); if (s != null) over[Number(att(o, 'ilvl') || 0)] = s; }
      nums[att(n, 'numId') || ''] = { abs: val(ch(n, 'abstractNumId')) || '', over };
    }
  }
  const counters = new Map<string, number[]>();
  const lvlOf = (id: string, l: number): Lvl | null => abstract[nums[id]?.abs]?.[l] || null;
  const nextNumber = (id: string, l: number): string | null => {
    const lv = lvlOf(id, l);
    if (!lv) return null;
    const key = nums[id].abs; // các num cùng abstractNum đếm tiếp nhau như Word
    const c = counters.get(key) || [];
    for (let i = 0; i < l; i++) if (c[i] == null) c[i] = (lvlOf(id, i)?.start ?? 1);
    c[l] = c[l] == null ? (nums[id].over[l] ?? lv.start) : c[l] + 1;
    c.length = l + 1;
    counters.set(key, c);
    if (lv.fmt === 'bullet') { const code = lv.text.codePointAt(0) || 0x2022; return code >= 0xf000 || lv.rPr.font && /symbol|wingdings/i.test(lv.rPr.font) ? symChar(code) : lv.text || '•'; }
    return lv.text.replace(/%(\d)/g, (_, d) => { const i = Number(d) - 1; return fmtNum(c[i] ?? 1, i === l ? lv.fmt : lvlOf(id, i)?.fmt || 'decimal'); });
  };

  // Chú thích chân trang.
  const footnotes: Record<string, string> = {};
  const fx = await xml('word/footnotes.xml');
  if (fx) for (const f of kids(fx.documentElement)) { const id = att(f, 'id'); if (id && Number(id) > 0) footnotes[id] = (f.textContent || '').replace(/\s+/g, ' ').trim(); }

  const rels: Record<string, { target: string; external: boolean }> = {};
  const rd = await xml('word/_rels/document.xml.rels');
  if (rd) for (const r of [...rd.getElementsByTagName('Relationship')]) rels[r.getAttribute('Id') || ''] = { target: r.getAttribute('Target') || '', external: r.getAttribute('TargetMode') === 'External' };
  const settings = await xml('word/settings.xml');
  const defaultTab = tw2cm(Number(val(settings && deep(settings.documentElement, 'defaultTabStop')) || 720));

  // Khổ giấy, lề → trang của tài liệu.
  const body = deep(doc.documentElement, 'body');
  const sect = ch(body, 'sectPr');
  const pgSz = ch(sect, 'pgSz'), pgMar = ch(sect, 'pgMar');
  const W = Number(att(pgSz, 'w') || 11906), H = Number(att(pgSz, 'h') || 16838);
  const mL = Number(att(pgMar, 'left') || 1440), mR = Number(att(pgMar, 'right') || 1440);
  const page: PageInfo = { textWidth: tw2cm(Math.min(W, H) - mL - mR) };
  page.paper = Math.abs(Math.min(W, H) - 12240) < 60 && Math.abs(Math.max(W, H) - 15840) < 60 ? 'us-letter' : Math.abs(Math.min(W, H) - 16838 / Math.SQRT2) < 200 ? 'a4' : Math.abs(Math.min(W, H) - 8391) < 100 ? 'a5' : 'a4';
  if (pgMar) Object.assign(page, { marginLeft: tw2cm(mL) + 'cm', marginRight: tw2cm(mR) + 'cm', marginTop: tw2cm(Math.abs(Number(att(pgMar, 'top') || 1440))) + 'cm', marginBottom: tw2cm(Math.abs(Number(att(pgMar, 'bottom') || 1440))) + 'cm' });
  Object.assign(page, { font: baseFont, fontSize: baseSize + 'pt', leading: baseLeading + 'em' });
  for (const ref of kids(sect).filter((x) => x.localName === 'footerReference')) {
    const t = rels[att(ref, 'id') || '']?.target;
    const f = t ? zip.file('word/' + t.replace(/^\.?\//, '')) : null;
    if (f && /PAGE/.test(await f.async('string'))) page.pageNumbers = true;
  }

  const image = async (rid: string | null): Promise<string | null> => {
    const t = rid ? rels[rid]?.target : null;
    if (!t) return null;
    const p = 'word/' + t.replace(/^\.?\//, '').replace(/^word\//, '');
    const ext = (p.split('.').pop() || '').toLowerCase();
    const f = zip.file(p);
    if (f && ['wmf', 'emf', 'wmz', 'emz'].includes(ext) && opts.convertMeta) { metas.push({ b64: await f.async('base64'), ext }); return 'meta:' + (metas.length - 1); }
    if (!f || !['png', 'jpg', 'jpeg', 'gif', 'bmp', 'webp', 'svg'].includes(ext)) { if (f) notes.push(`Ảnh dạng .${ext} chưa hiển thị được (cần đổi sang PNG)`); return null; }
    stats.images++;
    return addImage(await f.async('base64'), ext === 'jpeg' ? 'jpg' : ext);
  };

  // ---------- Đoạn văn ----------
  // width: bề rộng vùng chữ (cm) để đổi kích thước ảnh ra %; tblR, tblP: định dạng của kiểu bảng chứa đoạn.
  // cell: vị trí dọc ước lượng (cm) của đoạn đang đọc trong ô bảng, để đặt đường kẻ neo theo đoạn.
  interface Ctx { width: number; tblR?: RPr; tblP?: PPr; cell?: { y: number } }
  const marksOf = (r: RPr): Mark[] => {
    const m: Mark[] = [];
    if (r.b) m.push({ type: 'bold' });
    if (r.i) m.push({ type: 'italic' });
    if (r.u) m.push({ type: 'underline' });
    if (r.strike) m.push({ type: 'strike' });
    if (r.vert === 'sub') m.push({ type: 'subscript' });
    if (r.vert === 'super') m.push({ type: 'superscript' });
    if (r.hl) m.push({ type: 'highlight', attrs: { color: r.hl } });
    // Phông, cỡ ghi đủ ở đây; cuối cùng bỏ đi những giá trị trùng phông/cỡ dùng nhiều nhất (thành mặc định của trang).
    // Co giãn bề ngang chữ (w:w) quy ra khoảng cách kí tự tương đương (bề rộng chữ trung bình ~0,5em).
    const track = r2((r.spacing || 0) + (r.scale && r.scale !== 100 ? ((r.scale - 100) / 100) * 0.5 * (r.sz || baseSize) : 0));
    m.push({ type: 'textStyle', attrs: { color: r.color && !/^#000000$/i.test(r.color) ? r.color : null, fontSize: (r.sz || baseSize) + 'pt', fontFamily: r.font || baseFont, ...(track ? { tracking: track + 'pt' } : {}) } });
    return m;
  };
  const fontUse = new Map<string, number>(), sizeUse = new Map<number, number>();
  const sameMarks = (a?: Mark[], b?: Mark[]) => JSON.stringify(a || []) === JSON.stringify(b || []);

  async function paragraph(p: Element, ctx: Ctx, out: PMNode[]): Promise<void> {
    const pPrEl = ch(p, 'pPr');
    const direct = readPPr(pPrEl);
    const sid = val(ch(pPrEl, 'pStyle')) || defaultPara;
    // Thứ tự của Word: mặc định → kiểu bảng → kiểu đoạn (riêng kiểu Normal thì kiểu bảng thắng) → số → trực tiếp.
    const normal = sid === defaultPara;
    const tP = ctx.tblP || {}, tR = ctx.tblR || {};
    let pp = normal ? mergeP(mergeP(defP, styleP(sid)), tP) : mergeP(mergeP(defP, tP), styleP(sid));
    const numId = direct.numId ?? pp.numId, ilvl = direct.ilvl ?? pp.ilvl ?? 0;
    const lvl = numId && numId !== '0' ? lvlOf(numId, ilvl) : null;
    if (lvl) pp = mergeP(pp, lvl.pPr);
    pp = mergeP(pp, direct);
    const paraR: RPr = normal ? { ...defR, ...styleR(sid), ...tR } : { ...defR, ...tR, ...styleR(sid) };
    const inline: PMNode[] = [];
    const after: PMNode[] = []; // ảnh, hộp chữ đặt sau đoạn
    const before: PMNode[] = []; // đường kẻ neo theo đoạn (đặt trước đoạn, không chiếm chỗ)
    const top = ctx.cell?.y ?? 0;
    let hasTab = false;
    const push = (n: PMNode) => {
      const last = inline[inline.length - 1];
      if (n.type === 'text' && last?.type === 'text' && sameMarks(last.marks, n.marks)) last.text = (last.text || '') + (n.text || '');
      else inline.push(n);
    };
    const text = (t: string, r: RPr) => {
      if (!t || r.vanish) return;
      const n = t.replace(/\s/g, '').length;
      if (n) { const f = r.font || baseFont, z = r.sz || baseSize; fontUse.set(f, (fontUse.get(f) || 0) + n); sizeUse.set(z, (sizeUse.get(z) || 0) + n); }
      const m = marksOf(r); push({ type: 'text', text: r.caps ? t.toLocaleUpperCase('vi') : t, ...(m.length ? { marks: m } : {}) }); };
    // Số tự động đứng đầu đoạn, theo sau là tab (thụt treo) hoặc dấu cách.
    if (lvl && numId) {
      const label = nextNumber(numId, ilvl);
      if (label) {
        // Số thứ tự mang định dạng của dấu đoạn (pPr/rPr) rồi của cấp số, như Word.
        text(label, { ...paraR, ...readRPr(ch(pPrEl, 'rPr'), theme), ...lvl.rPr, u: false, vanish: false });
        if (lvl.suff === 'tab') { push({ type: 'tab' }); hasTab = true; } else if (lvl.suff === 'space') text(' ', paraR);
      }
    }
    let field: 'none' | 'code' | 'result' = 'none';
    let fieldCode = '';
    const runs = async (el: Element, inherited: Mark[] | null = null): Promise<void> => {
      for (const c of kids(el)) {
        const n = c.localName;
        if (n === 'pPr' || n === 'del' || n === 'moveFrom' || n === 'proofErr' || n === 'bookmarkStart' || n === 'bookmarkEnd' || n === 'commentRangeStart' || n === 'commentRangeEnd') continue;
        if (n === 'oMathPara') { for (const m of kids(c).filter((x) => x.localName === 'oMath')) { const t = ommlToLatex(m); if (t) { stats.math++; after.push({ type: 'mathBlock', attrs: { ...parseMathInput(t) } }); } } continue; }
        if (n === 'oMath') { const t = ommlToLatex(c); if (t) { stats.math++; push({ type: 'mathInline', attrs: { ...parseMathInput(t) } }); } continue; }
        if (n === 'hyperlink') {
          const href = rels[att(c, 'id') || '']?.target || (att(c, 'anchor') ? '' : '');
          await runs(c, href ? [{ type: 'link', attrs: { href } }] : null);
          continue;
        }
        if (n === 'AlternateContent') { const choice = ch(c, 'Choice'); if (choice) await runs(choice, inherited); continue; }
        if (n === 'sdt') {
          const box = deep(ch(c, 'sdtPr') as Element, 'checkbox');
          if (box) { push({ type: 'checkbox', attrs: { checked: on(ch(box, 'checked')) } }); stats.boxes++; continue; }
          await runs(ch(c, 'sdtContent') as Element, inherited); continue;
        }
        if (n === 'fldSimple') { await runs(c, inherited); continue; }
        if (n !== 'r') { if (c.children.length) await runs(c, inherited); continue; }
        // Một đoạn chạy (run)
        const rPrEl = ch(c, 'rPr');
        const r: RPr = { ...paraR, ...styleR(val(ch(rPrEl, 'rStyle'))), ...readRPr(rPrEl, theme) };
        for (const x of kids(c)) {
          const k = x.localName;
          if (k === 'fldChar') {
            const t = att(x, 'fldCharType');
            if (t === 'begin') {
              const cb = deep(x, 'checkBox');
              if (cb) { const d = ch(cb, 'checked') || ch(cb, 'default'); push({ type: 'checkbox', attrs: { checked: on(d) && val(d) !== '0' } }); stats.boxes++; }
              field = 'code'; fieldCode = cb ? 'FORMCHECKBOX' : '';
            } else if (t === 'separate') field = /FORMCHECKBOX/.test(fieldCode) ? 'code' : 'result';
            else if (t === 'end') { field = 'none'; fieldCode = ''; }
            continue;
          }
          if (k === 'instrText') { fieldCode += x.textContent || ''; continue; }
          if (field === 'code') continue;
          if (k === 't') {
            const before = inline.length;
            text(x.textContent || '', r);
            if (inherited && inline.length > before) { const last = inline[inline.length - 1]; last.marks = [...(last.marks || []), ...inherited]; }
          } else if (k === 'tab') { push({ type: 'tab' }); hasTab = true; }
          else if (k === 'br' || k === 'cr') {
            if (att(x, 'type') === 'page') after.push({ type: 'pageBreak' });
            else push({ type: 'hardBreak' });
          } else if (k === 'noBreakHyphen') text('‑', r);
          else if (k === 'softHyphen') continue;
          else if (k === 'sym') {
            const code = parseInt(att(x, 'char') || '20', 16);
            const s = symChar(code);
            if (s === '☐' || s === '□') { push({ type: 'checkbox', attrs: { checked: false } }); stats.boxes++; }
            else if (s === '☑' || s === '☒') { push({ type: 'checkbox', attrs: { checked: true } }); stats.boxes++; }
            else text(s, r);
          } else if (k === 'footnoteReference') { const id = att(x, 'id') || ''; push({ type: 'footnote', attrs: { text: footnotes[id] || '' } }); }
          else if (k === 'drawing' || k === 'pict' || k === 'object' || k === 'AlternateContent') await drawing(x, ctx, after, pp, before, top, push, -(r.position || 0));
        }
      }
    };
    await runs(p);

    // Đoạn rỗng vẫn giữ một dòng trống đúng cỡ chữ (Word dùng chúng để tạo khoảng trống).
    const visible = inline.filter((n) => n.type !== 'text' || /\S/.test(n.text || ''));
    if (!inline.length && !after.length) { const m = marksOf(paraR); inline.push({ type: 'text', text: ' ', ...(m.length ? { marks: m } : {}) }); }
    const size = paraR.sz || baseSize;
    const attrs: Record<string, any> = {
      textAlign: pp.jc === 'center' ? 'center' : pp.jc === 'right' || pp.jc === 'end' ? 'right' : pp.jc === 'both' || pp.jc === 'distribute' ? 'justify' : 'left',
      spaceBefore: r2(pp.before ?? 0), spaceAfter: r2(pp.after ?? 0),
    };
    if (pp.indL) attrs.indentLeft = pp.indL;
    if (pp.indR) attrs.indentRight = pp.indR;
    // Ghi cả 0: trang vietphys mặc định thụt dòng đầu 1,5em, còn Word không thụt.
    attrs.indentFirst = pp.first || 0;
    const lead = r2(Math.max(0.1, leadingOf(pp, size)));
    if (Math.abs(lead - baseLeading) > 0.02) attrs.leading = lead;
    if (hasTab) {
      const stops = (pp.tabs || []).filter((t) => t.align !== 'bar' && !t.clear).map((t) => ({ pos: t.pos, align: t.align === 'end' ? 'right' : t.align === 'start' || t.align === 'num' ? 'left' : t.align === 'decimal' ? 'right' : t.align, leader: t.leader && t.leader !== 'none' ? (t.leader === 'underscore' || t.leader === 'heavy' ? 'line' : t.leader === 'middleDot' ? 'dot' : t.leader) : null }));
      // Thụt treo tạo một điểm dừng ngầm ở lề thụt (số thứ tự + tab của danh sách).
      if (pp.first != null && pp.first < 0 && !stops.some((s) => Math.abs(s.pos - (pp.indL || 0)) < 0.02)) stops.push({ pos: pp.indL || 0, align: 'left', leader: null });
      // Điểm dừng đặt sát (hay quá) lề phải: kéo vào một chút để dòng chấm không bị đẩy xuống dòng.
      const right = ctx.width - (pp.indR || 0) - 0.05;
      for (const s of stops) if (s.pos > right) s.pos = r2(right);
      stops.sort((a, b) => a.pos - b.pos);
      attrs.tabs = { stops, start: r2((pp.indL || 0) + (pp.first || 0)), interval: defaultTab };
    }
    if (pp.pageBreakBefore) out.push({ type: 'pageBreak' });
    out.push(...before);
    // Ảnh lớn đứng một mình trong đoạn (không phải công thức) thành hình riêng: kéo cỡ, căn, chú thích được.
    const pics = inline.filter((n) => n.type === 'inlineImage');
    if (pics.length === 1 && (pics[0] as any)._pic && pics[0].attrs!.width >= 85 && inline.every((n) => n.type === 'inlineImage' || (n.type === 'text' && !/\S/.test(n.text || '')))) {
      const avail = ctx.width - (pp.indL || 0) - (pp.indR || 0);
      after.unshift({ type: 'figure', attrs: { kind: 'image', asset: pics[0].attrs!.asset, width: Math.max(5, Math.min(100, Math.round((pics[0].attrs!.width / 28.35 / avail) * 100))), align: 'center' } });
      inline.length = 0;
    }
    const onlyFigures = !inline.some((n) => n.type !== 'text' || /\S/.test(n.text || '')) && after.length && after.every((n) => n.type === 'figure' || n.type === 'mathBlock' || n.type === 'pageBreak');
    if (!onlyFigures) out.push({ type: 'paragraph', attrs, content: inline, _style: sid, _contextual: !!pp.contextual } as any);
    for (const n of after) { if (n.type === 'figure' && n.attrs!.kind === 'image') n.attrs!.align = attrs.textAlign === 'justify' ? 'left' : attrs.textAlign; out.push(n); }
    // Ước lượng chiều cao đoạn trong ô (số dòng theo độ dài chữ) cho các đường kẻ neo ở đoạn sau.
    if (ctx.cell) {
      const chars = inline.reduce((k, n) => k + (n.text || '').length, 0);
      const breaks = inline.filter((n) => n.type === 'hardBreak').length;
      const lines = Math.max(breaks + 1, Math.ceil((chars * 0.5 * size) / 28.35 / Math.max(1, ctx.width)));
      ctx.cell.y += (lines * size * 1.15 + (pp.before ?? 0) + (pp.after ?? 0)) / 28.35;
    }
  }

  // Ảnh (inline, neo), hộp chữ, ảnh VML cũ. Hình vẽ đơn thuần (đường kẻ, mũi tên) chưa chuyển được: bỏ qua.
  async function drawing(x: Element, ctx: Ctx, after: PMNode[], pp: PPr, before: PMNode[] = [], top = 0, push?: (n: PMNode) => void, baseline = 0): Promise<void> {
    // Đường kẻ ngang neo (gạch dưới quốc hiệu, tên cơ quan…): vẽ bằng line() đặt đúng chỗ, không chiếm dòng.
    const geo = att(deep(x, 'prstGeom'), 'prst');
    const anchor = deep(x, 'anchor'), ext0 = deep(x, 'extent');
    if (anchor && ext0 && (geo === 'line' || geo === 'straightConnector1') && Number(att(ext0, 'cy') || 0) < 20000) {
      const ph = deep(anchor, 'positionH'), pv = deep(anchor, 'positionV');
      const off = (el: Element | null) => Number(deep(el as Element, 'posOffset')?.textContent || 0) / 360000;
      const hFrom = att(ph, 'relativeFrom'), vFrom = att(pv, 'relativeFrom');
      const dx = r2(hFrom === 'page' ? off(ph) - tw2cm(mL) : off(ph));
      const dy = vFrom === 'paragraph' || vFrom === 'line' ? off(pv) : 0;
      const w = r2(Number(att(ext0, 'cx') || 0) / 360000);
      const t = r2(Number(att(deep(x, 'ln'), 'w') || 9525) / 12700);
      const ln = `line(length: ${w}cm, stroke: ${t}pt)`;
      // Trong ô: gốc đo của Word ở đỉnh dấu chữ, cao hơn lề trong của ô Typst 0,25em.
      const code = ctx.cell ? `#place(top + left, dx: ${dx}cm, dy: ${r2(top + dy)}cm - 0.25em, ${ln})` : `#place(left, dx: ${dx}cm, dy: ${r2(dy)}cm, ${ln})`;
      before.push({ type: 'figure', attrs: { kind: 'typst', code, align: 'left' } });
      stats.lines++;
      return;
    }
    const blip = deep(x, 'blip'), im = deep(x, 'imagedata');
    const rid = att(blip, 'embed') || att(im, 'id');
    if (rid) {
      const name = await image(rid);
      const ext = deep(x, 'extent');
      // Kích thước (pt): ảnh DrawingML theo wp:extent (EMU), ảnh VML/OLE (MathType) theo style="width:…pt;height:…pt".
      const shape = deep(x, 'shape');
      const css = att(shape, 'style') || '';
      const len = (k: string) => { const m = new RegExp(k + ':\\s*([\\d.]+)(pt|in|cm|mm|px)?').exec(css); if (!m) return 0; const v = Number(m[1]); return m[2] === 'in' ? v * 72 : m[2] === 'cm' ? v * 28.35 : m[2] === 'mm' ? v * 2.835 : m[2] === 'px' ? v * 0.75 : v; };
      const wPt = ext ? Number(att(ext, 'cx') || 0) / 12700 : len('width');
      const hPt = ext ? Number(att(ext, 'cy') || 0) / 12700 : len('height');
      const ole = x.localName === 'object' || !!deep(x, 'OLEObject');
      if (!name) { if (ole || wPt) { push?.({ type: 'text', text: ole ? 'CẦN NHẬP LẠI CÔNG THỨC' : 'CẦN CHÈN LẠI ẢNH', marks: [{ type: 'badge', attrs: { color: '#B91C1C' } }] }); stats.ole++; } return; }
      // Ảnh neo (trôi) đặt thành hình riêng sau đoạn; ảnh trong dòng giữ đúng chỗ giữa chữ (công thức MathType…).
      if (deep(x, 'anchor') || !push) {
        const cm = wPt / 28.35;
        const avail = ctx.width - (pp.indL || 0) - (pp.indR || 0);
        after.push({ type: 'figure', attrs: { kind: 'image', asset: name, width: cm > 0 ? Math.max(5, Math.min(100, Math.round((cm / avail) * 100))) : 60, align: 'center' } });
      } else push({ type: 'inlineImage', attrs: { asset: name, width: r2(wPt || 20), height: r2(hPt || 12), baseline: r2(baseline) }, ...({ _pic: !ole } as any) });
      return;
    }
    const tb = deep(x, 'txbxContent');
    if (tb) { for (const c of kids(tb)) if (c.localName === 'p') await paragraph(c, ctx, after); else if (c.localName === 'tbl') after.push(await table(c, ctx)); return; }
    if (deep(x, 'chart')) notes.push('Có biểu đồ Word chưa nhập được: chụp ảnh biểu đồ rồi chèn lại');
    else stats.skipped++;
  }

  // ---------- Bảng ----------
  async function table(tbl: Element, ctx: Ctx): Promise<PMNode> {
    stats.tables++;
    const tblPr = ch(tbl, 'tblPr');
    const ts = tableStyle(val(ch(tblPr, 'tblStyle')));
    const tb: Borders = { ...ts.borders, ...readBorders(ch(tblPr, 'tblBorders')) };
    const tbPens: Pens = readPens(ch(tblPr, 'tblBorders'));
    const mar: Mar = { left: 0.19, right: 0.19, top: 0, bottom: 0, ...ts.cellMar, ...readMar(ch(tblPr, 'tblCellMar')) };
    const grid = kids(ch(tbl, 'tblGrid')).filter((g) => g.localName === 'gridCol').map((g) => Number(att(g, 'w') || 0));
    interface Cell { r: number; c: number; span: number; rows: number; node: PMNode; own: Borders; ownPens: Pens; vmerge: string | null }
    const cells: Cell[] = [];
    const rowsMeta: { height: number | null; exact: boolean; cantSplit: boolean }[] = [];
    const occ: (Cell | null)[][] = [];
    const trs = kids(tbl).filter((x) => x.localName === 'tr');
    for (const [ri, tr] of trs.entries()) {
      const trPr = ch(tr, 'trPr');
      const hEl = ch(trPr, 'trHeight');
      rowsMeta.push({ height: hEl ? tw2cm(Number(val(hEl) || 0)) : null, exact: att(hEl, 'hRule') === 'exact', cantSplit: on(ch(trPr, 'cantSplit')) });
      occ[ri] = [];
      let col = Number(val(ch(trPr, 'gridBefore')) || 0);
      for (const tc of kids(tr).filter((x) => x.localName === 'tc' || x.localName === 'sdt')) {
        const cellEl = tc.localName === 'sdt' ? deep(tc, 'tc') : tc;
        if (!cellEl) continue;
        const tcPr = ch(cellEl, 'tcPr');
        const span = Number(val(ch(tcPr, 'gridSpan')) || 1);
        const vm = ch(tcPr, 'vMerge');
        const vmerge = vm ? val(vm) || 'continue' : null;
        if (vmerge === 'continue') {
          const above = occ[ri - 1]?.[col];
          if (above) { above.rows++; for (let k = 0; k < span; k++) occ[ri][col + k] = above; col += span; continue; }
        }
        const content: PMNode[] = [];
        const width = grid.slice(col, col + span).reduce((a, b) => a + b, 0);
        const inner: Ctx = { width: tw2cm(width) - (mar.left || 0) - (mar.right || 0), tblR: ts.rPr, tblP: ts.pPr, cell: { y: 0 } };
        for (const c of kids(cellEl)) {
          if (c.localName === 'p') await paragraph(c, inner, content);
          else if (c.localName === 'tbl') content.push(await table(c, { width: inner.width }));
          else if (c.localName === 'sdt') for (const p of kids(ch(c, 'sdtContent'))) if (p.localName === 'p') await paragraph(p, inner, content);
        }
        const shd = att(ch(tcPr, 'shd'), 'fill');
        const va = val(ch(tcPr, 'vAlign'));
        const cell: Cell = {
          r: ri, c: col, span, rows: 1, own: readBorders(ch(tcPr, 'tcBorders')) || {}, ownPens: readPens(ch(tcPr, 'tcBorders')), vmerge,
          node: {
            type: 'tableCell',
            attrs: { colspan: span, rowspan: 1, colwidth: grid.slice(col, col + span).map((w) => Math.max(0.5, Math.round((w / 15) * 10) / 10)), fill: shd && shd !== 'auto' && !/^f{6}$/i.test(shd) ? '#' + shd.toUpperCase() : null, valign: va === 'center' ? 'horizon' : va === 'bottom' ? 'bottom' : 'top', halign: null, borders: '' },
            content: content.length ? content : [{ type: 'paragraph', content: [{ type: 'text', text: ' ' }] }],
          },
        };
        cells.push(cell);
        for (let k = 0; k < span; k++) occ[ri][col + k] = cell;
        col += span;
      }
    }
    const nCols = Math.max(grid.length, ...occ.map((r) => r.length));
    const nRows = trs.length;
    // Viền: viền riêng của ô thắng viền của bảng; giữa hai ô cùng đặt riêng thì có kẻ nếu một bên kẻ.
    const sideOf = (cell: Cell, side: 'top' | 'bottom' | 'left' | 'right'): { set: boolean; drawn: boolean; pen?: string } => {
      if (cell.own[side] != null) return { set: true, drawn: !!cell.own[side], pen: cell.ownPens[side] };
      const outer = side === 'top' ? cell.r === 0 : side === 'bottom' ? cell.r + cell.rows >= nRows : side === 'left' ? cell.c === 0 : cell.c + cell.span >= nCols;
      const k: Side = outer ? side : side === 'top' || side === 'bottom' ? 'insideH' : 'insideV';
      return { set: false, drawn: !!tb[k], pen: tbPens[k] };
    };
    const opposite = { top: 'bottom', bottom: 'top', left: 'right', right: 'left' } as const;
    for (const cell of cells) {
      let s = '';
      const pens: Record<string, string> = {};
      for (const side of ['top', 'right', 'bottom', 'left'] as const) {
        const mine = sideOf(cell, side);
        const nr = side === 'top' ? cell.r - 1 : side === 'bottom' ? cell.r + cell.rows : cell.r;
        const nc = side === 'left' ? cell.c - 1 : side === 'right' ? cell.c + cell.span : cell.c;
        const other = occ[nr]?.[nc];
        let drawn = mine.drawn, pen = mine.pen;
        if (other && other !== cell) {
          const theirs = sideOf(other, opposite[side]);
          drawn = mine.set || theirs.set ? (mine.set && mine.drawn) || (theirs.set && theirs.drawn) : mine.drawn;
          if (!(mine.set && mine.drawn) && theirs.set && theirs.drawn) pen = theirs.pen;
        }
        if (drawn) { s += side[0]; if (pen) pens[side[0]] = pen; }
      }
      cell.node.attrs!.borders = s;
      if (Object.keys(pens).length) cell.node.attrs!.pens = pens;
      cell.node.attrs!.rowspan = cell.rows;
    }
    const rows: PMNode[] = [];
    for (let ri = 0; ri < nRows; ri++) {
      const rowCells = cells.filter((c) => c.r === ri).sort((a, b) => a.c - b.c);
      // Ô bỏ trống đầu hàng (gridBefore) giữ chỗ bằng ô không viền.
      const first = rowCells[0]?.c ?? 0;
      const lead: PMNode[] = first > 0 && !occ[ri].slice(0, first).some(Boolean) ? [{ type: 'tableCell', attrs: { colspan: first, rowspan: 1, colwidth: grid.slice(0, first).map((w) => Math.max(0.5, Math.round((w / 15) * 10) / 10)), borders: '', valign: 'top' }, content: [{ type: 'paragraph' }] }] : [];
      const meta = rowsMeta[ri];
      rows.push({ type: 'tableRow', attrs: { minHeight: meta.height && meta.height > 0.3 ? meta.height : null, cantSplit: meta.cantSplit }, content: [...lead, ...rowCells.map((c) => c.node)] });
    }
    // Vị trí bảng so với vùng chữ: căn giữa/phải theo bề rộng thật (bảng rộng hơn trang chữ thì thò đều ra hai lề như Word).
    const jc = val(ch(tblPr, 'jc'));
    const ind = num(att(ch(tblPr, 'tblInd'), 'w'));
    const tableW = tw2cm(grid.reduce((x, y) => x + y, 0));
    const left = jc === 'center' ? (ctx.width - tableW) / 2 : jc === 'right' || jc === 'end' ? ctx.width - tableW : ind ? tw2cm(ind) : 0;
    return {
      type: 'table',
      attrs: { look: 'cells', center: false, fixed: true, pad: [r2(((mar.left || 0) + (mar.right || 0)) / 2), r2(Math.max(mar.top || 0, mar.bottom || 0, 0.03))], indent: Math.abs(left) > 0.02 ? r2(left) : null, repeatHeader: false },
      content: rows.length ? rows : [{ type: 'tableRow', content: [{ type: 'tableCell', content: [{ type: 'paragraph' }] }] }],
    };
  }

  // ---------- Thân tài liệu ----------
  const out: PMNode[] = [];
  const ctx: Ctx = { width: page.textWidth };
  for (const el of kids(body)) {
    if (el.localName === 'p') {
      await paragraph(el, ctx, out);
      // Ngắt phần (section break) sang trang mới
      const sp = ch(ch(el, 'pPr'), 'sectPr');
      if (sp && val(ch(sp, 'type')) !== 'continuous') out.push({ type: 'pageBreak' });
    } else if (el.localName === 'tbl') out.push(await table(el, ctx));
    else if (el.localName === 'sdt') { for (const c of kids(ch(el, 'sdtContent'))) if (c.localName === 'p') await paragraph(c, ctx, out); else if (c.localName === 'tbl') out.push(await table(c, ctx)); }
  }
  // contextualSpacing: bỏ khoảng cách giữa hai đoạn cùng kiểu (danh sách liền nhau).
  for (let i = 1; i < out.length; i++) {
    const a: any = out[i - 1], b: any = out[i];
    if (a.type === 'paragraph' && b.type === 'paragraph' && a._style === b._style) {
      if (a._contextual) a.attrs.spaceAfter = 0;
      if (b._contextual) b.attrs.spaceBefore = 0;
    }
  }
  // Phông, cỡ chữ dùng nhiều nhất → mặc định của trang; chữ cùng phông/cỡ đó không cần ghi riêng.
  const top = <T,>(m: Map<T, number>, d: T): T => [...m.entries()].sort((x, y) => y[1] - x[1])[0]?.[0] ?? d;
  const domFont = top(fontUse, baseFont), domSize = top(sizeUse, baseSize);
  page.font = domFont; page.fontSize = domSize + 'pt';
  page.leading = r2(Math.max(0.1, leadingOf(baseP, domSize))) + 'em';
  const strip = (list?: PMNode[]) => list?.forEach((n) => {
    if (n.marks) {
      n.marks = n.marks.map((m) => {
        if (m.type !== 'textStyle') return m;
        const a = { ...m.attrs };
        if (a.fontFamily === domFont) a.fontFamily = null;
        if (a.fontSize === domSize + 'pt') a.fontSize = null;
        return a.color || a.fontFamily || a.fontSize || a.tracking ? { ...m, attrs: a } : null;
      }).filter(Boolean) as Mark[];
      if (!n.marks.length) delete n.marks;
    }
    strip(n.content);
  });
  strip(out);
  // Gộp lại các đoạn chữ liền nhau giờ đã cùng định dạng.
  const merge = (list?: PMNode[]) => {
    if (!list) return;
    for (let i = list.length - 1; i > 0; i--) { const a = list[i - 1], b = list[i]; if (a.type === 'text' && b.type === 'text' && sameMarks(a.marks, b.marks)) { a.text = (a.text || '') + (b.text || ''); list.splice(i, 1); } }
    list.forEach((n) => merge(n.content));
  };
  merge(out);
  const clean = (n: any): PMNode => { delete n._style; delete n._contextual; if (n.content) n.content.forEach(clean); return n; };
  out.forEach(clean);
  const cleanDeep = (list: PMNode[]) => list.forEach((n) => { clean(n); if (n.content) cleanDeep(n.content); });
  cleanDeep(out);

  if (stats.boxes) notes.push(`${stats.boxes} ô đánh dấu ☐`);
  if (stats.tables) notes.push(`${stats.tables} bảng (giữ độ rộng cột, ô gộp, viền, chiều cao hàng)`);
  if (stats.images) notes.push(`${stats.images} ảnh`);
  if (stats.lines) notes.push(`${stats.lines} đường kẻ ngang (gạch dưới tiêu đề) vẽ lại đúng chỗ`);
  if (stats.math) notes.push(`${stats.math} công thức Word đã chuyển thành công thức sửa được`);
  if (stats.skipped) notes.push(`${stats.skipped} hình vẽ của Word (đường kẻ, mũi tên, khối hình) chưa chuyển được: vẽ lại bằng nút Vẽ hình nếu cần`);
  // Đổi WMF/EMF → PNG; ảnh không đổi được thì để nhãn đỏ cần nhập lại.
  if (metas.length && opts.convertMeta) {
    const pngs = await opts.convertMeta(metas).catch(() => metas.map(() => null));
    const names = await Promise.all(pngs.map((png) => (png ? addImage(png, 'png') : Promise.resolve(null))));
    stats.meta = names.filter(Boolean).length;
    const fix = (list?: PMNode[]) => {
      if (!list) return;
      for (let i = 0; i < list.length; i++) {
        const n = list[i];
        const a = n.attrs?.asset;
        if (typeof a === 'string' && a.startsWith('meta:')) {
          const name = names[Number(a.slice(5))];
          if (name) n.attrs!.asset = name;
          else list[i] = n.type === 'figure' ? { type: 'paragraph', content: [{ type: 'text', text: 'CẦN CHÈN LẠI ẢNH', marks: [{ type: 'badge', attrs: { color: '#B91C1C' } }] }] } : { type: 'text', text: 'CẦN NHẬP LẠI CÔNG THỨC', marks: [{ type: 'badge', attrs: { color: '#B91C1C' } }] };
        }
        fix(n.content);
      }
    };
    fix(out);
    if (stats.meta) notes.push(`${stats.meta} công thức MathType / ảnh WMF đã chuyển thành ảnh (xem đúng như Word; muốn sửa thì gõ lại bằng Ctrl+M)`);
    if (stats.meta < metas.length) notes.push(`${metas.length - stats.meta} công thức MathType chưa đọc được: đã đánh dấu “CẦN NHẬP LẠI CÔNG THỨC”`);
  }
  if (stats.ole) notes.push(`${stats.ole} công thức hoặc ảnh chưa đọc được: đã đánh dấu đỏ để nhập lại`);
  const dropTmp = (list?: PMNode[]) => list?.forEach((n: any) => { delete n._pic; dropTmp(n.content); });
  dropTmp(out);
  if (!out.length) out.push({ type: 'paragraph' });
  return { nodes: out, page, notes };
}
