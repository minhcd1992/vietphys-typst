// Xuất Word: văn bản, bảng và công thức đều sửa được trong Word. Hình CeTZ được dựng thành ảnh.
import {
  AlignmentType, BorderStyle, Document, ExternalHyperlink, FootnoteReferenceRun, TableOfContents, Footer, Header, HeadingLevel, HeightRule, ImageRun, LeaderType, LevelFormat, LineRuleType,
  Packer, PageBreak, PageNumber, Paragraph, ShadingType, Tab, Table, TableCell, TableLayoutType, TableRow, TabStopType,
  TextRun, VerticalAlign, WidthType,
} from 'docx';
import JSZip from 'jszip';
import G from '../gen.ts';
import { typstToLatex } from '../math/convert.ts';
import { latexToOmml } from '../math/omml.ts';
import { CALLOUTS, hexColor, Writer } from './typst.ts';
import { parseBib } from '../editor/refs.ts';
import { inlineTypstText } from '../editor/rawtypst.ts';
import { faChar } from '../editor/faicon.ts';
import type { Figure, GenState, PMNode } from '../types.ts';

type Block = Paragraph | Table;
interface RunStyle { bold?: boolean; italics?: boolean; color?: string; size?: number }

const PAPER: Record<string, [number, number]> = { a4: [210, 297], a5: [148, 210], a3: [297, 420], 'us-letter': [215.9, 279.4], 'iso-b5': [176, 250] };
const cm2tw = (v: number) => Math.round(v * 567);
function toCm(s: string, fallback: number): number {
  const m = /^([\d.]+)\s*(cm|mm|pt|in)?$/.exec(String(s).trim());
  if (!m) return fallback;
  const v = Number(m[1]);
  return m[2] === 'mm' ? v / 10 : m[2] === 'pt' ? v / 28.35 : m[2] === 'in' ? v * 2.54 : v;
}
const hex = (c: string) => hexColor(c).slice(1);
function mix(h: string, target: number, t: number): string {
  const n = h.replace('#', '');
  return [0, 2, 4].map((i) => Math.round(parseInt(n.slice(i, i + 2), 16) * (1 - t) + target * t).toString(16).padStart(2, '0')).join('').toUpperCase();
}
const none = { style: BorderStyle.NONE, size: 0, color: 'FFFFFF' };
const noBorders = { top: none, bottom: none, left: none, right: none, insideHorizontal: none, insideVertical: none };
const plainLatex = (s: string) => s.replace(/\\(frac|sqrt|text|mathrm|left|right|vec)\b/g, '').replace(/\\[a-zA-Z]+/g, 'x').replace(/[{}\\^_]/g, '');

async function imageSize(url: string): Promise<{ w: number; h: number; img: HTMLImageElement }> {
  const img = new Image();
  img.src = url;
  await img.decode();
  return { w: img.naturalWidth || 400, h: img.naturalHeight || 300, img };
}
const bytes = (b64: string) => Uint8Array.from(atob(b64), (c) => c.charCodeAt(0));
export const mimeOf = (name: string) => (/\.svg$/i.test(name) ? 'image/svg+xml' : /\.jpe?g$/i.test(name) ? 'image/jpeg' : /\.gif$/i.test(name) ? 'image/gif' : /\.webp$/i.test(name) ? 'image/webp' : 'image/png');

export async function exportDocx(state: GenState, doc: PMNode, assets: Record<string, string>, teacher: boolean): Promise<string> {
  const theme = state.theme.mode === 'color' ? state.theme.color : (G.THEME_PRESETS[state.theme.preset] || G.THEME_PRESETS.ocean)[0];
  const C = { main: hex(theme), dark: mix(theme, 0, 0.25), bg: mix(theme, 255, 0.94), soft: mix(theme, 255, 0.85) };
  const page = state.page;
  const font = /^\s*\(/.test(page.font) ? (/"([^"]+)"/.exec(page.font)?.[1] || 'Times New Roman') : page.font;
  const size = Math.round(parseFloat(page.fontSize) * 2) || 24;
  const lead = /em$/.test(page.leading) ? parseFloat(page.leading) : 0.65;
  const line = Math.round(240 * Math.min(2, Math.max(1, (0.7 + lead) / 1.15)));
  const [pw, ph] = PAPER[page.paper] || PAPER.a4;
  const ml = toCm(page.marginLeft || page.marginX, 2), mr = toCm(page.marginRight || page.marginX, 2), mt = toCm(page.marginTop, 2.5), mb = toCm(page.marginBottom, 2.5);
  const fullWidth = cm2tw(pw / 10 - ml - mr);
  const omml: string[] = [];
  const footnotes: string[] = []; // nội dung chú thích chân trang, theo thứ tự xuất hiện
  // Nguồn tài liệu tham khảo (theo thứ tự trong tệp .bib) để trích dẫn thành [1], [2]…; bảng có chú thích đánh số Bảng 1, 2…
  let tableNo = 0;
  const bibKeys: string[] = [];
  const findBib = (x: PMNode) => { if (x.type === 'bibliography' && x.attrs?.asset && assets[x.attrs.asset] && !bibKeys.length) { try { bibKeys.push(...parseBib(decodeURIComponent(escape(atob(assets[x.attrs.asset])))).map((e) => e.key)); } catch { /* tệp hỏng */ } } (x.content || []).forEach(findBib); };
  findBib(doc);
  const ctx = document.createElement('canvas').getContext('2d')!;
  ctx.font = `${size / 2}pt "${font}"`;
  const spacing = (before = 0, after = 100) => ({ before, after, line, lineRule: LineRuleType.AUTO });

  // ---------- Chữ và công thức ----------
  const mathRun = (latex: string, display = false, rs: RunStyle = {}) => {
    omml.push(latexToOmml(latex, display));
    return new TextRun({ text: `${omml.length - 1}`, ...rs });
  };
  const latexOf = (a: any): string => a.latex || (a.typst ? typstToLatex(a.typst) : '');

  function runs(nodes: PMNode[] = [], base: RunStyle = {}): any[] {
    return nodes.flatMap((n): any[] => {
      if (n.type === 'mathInline') return [mathRun(latexOf(n.attrs))];
      if (n.type === 'hardBreak') return [new TextRun({ text: '', break: 1 })];
      if (n.type === 'tab') return [new TextRun({ children: [new Tab()], ...base })];
      // Word không có tham chiếu tự đánh số theo nhãn Typst: ghi chữ đã chụp lúc chèn; trích dẫn ghi [khoá].
      if (n.type === 'faIcon') { const a: any = n.attrs || {}; return [new TextRun({ ...base, text: faChar(a.cp || 'f005'), font: a.style === 'b' ? 'Font Awesome 7 Brands Regular' : a.style === 'r' ? 'Font Awesome 7 Free Regular' : 'Font Awesome 7 Free Solid', ...(a.color ? { color: String(a.color).replace('#', '') } : {}), ...(a.size ? { size: Math.round(a.size * 2) } : {}) })]; }
      if (n.type === 'inlineTypst') return [new TextRun({ text: inlineTypstText(n.attrs?.code || ''), ...base })];
      if (n.type === 'xref') return [new TextRun({ text: String(n.attrs?.text || n.attrs?.target || ''), ...base })];
      if (n.type === 'cite') return [new TextRun({ text: '[' + (n.attrs?.keys || []).map((k: string) => (bibKeys.includes(k) ? String(bibKeys.indexOf(k) + 1) : k)).join(', ') + (n.attrs?.supplement ? ', ' + n.attrs.supplement : '') + ']', ...base })];
      if (n.type === 'inlineImage') {
        const a: any = n.attrs || {};
        if (!a.asset || !assets[a.asset] || !/\.(png|jpe?g|gif)$/i.test(a.asset)) return [];
        return [new ImageRun({ type: /\.jpe?g$/i.test(a.asset) ? 'jpg' : /\.gif$/i.test(a.asset) ? 'gif' : 'png', data: bytes(assets[a.asset]), transformation: { width: Math.round((Number(a.width) || 20) * 4 / 3), height: Math.round((Number(a.height) || 12) * 4 / 3) } })];
      }
      if (n.type === 'checkbox') return [new TextRun({ text: n.attrs?.checked ? '☑' : '☐', ...base })];
      if (n.type === 'footnote') { const id = footnotes.length + 1; footnotes.push(String(n.attrs?.text || '')); return [new FootnoteReferenceRun(id)]; }
      if (n.type !== 'text') return [];
      const o: any = { text: n.text, ...base };
      let href: string | null = null;
      for (const m of n.marks || []) {
        const a: any = m.attrs || {};
        if (m.type === 'bold') o.bold = true;
        else if (m.type === 'italic') o.italics = true;
        else if (m.type === 'underline') o.underline = {};
        else if (m.type === 'strike') o.strike = true;
        else if (m.type === 'superscript') o.superScript = true;
        else if (m.type === 'subscript') o.subScript = true;
        else if (m.type === 'badge') { o.shading = { type: ShadingType.CLEAR, fill: hex(a.color || '#c2410c'), color: 'auto' }; o.color = 'FFFFFF'; o.bold = true; o.size = Math.round(size * 0.75); }
        else if (m.type === 'highlight') o.shading = { type: ShadingType.CLEAR, fill: hex(a.color || '#FFF3A3'), color: 'auto' };
        else if (m.type === 'link') href = a.href;
        else if (m.type === 'textStyle') {
          if (a.color) o.color = hex(a.color);
          if (a.fontSize) o.size = Math.round(parseFloat(a.fontSize) * (/px$/.test(a.fontSize) ? 1.5 : 2));
          if (a.fontFamily) o.font = a.fontFamily.split(',')[0].replace(/["']/g, '');
          if (a.tracking && /^-?[\d.]+pt$/.test(a.tracking)) o.characterSpacing = Math.round(parseFloat(a.tracking) * 20);
        }
      }
      const r = new TextRun(o);
      return href ? [new ExternalHyperlink({ link: href, children: [r] })] : [r];
    });
  }
  const textWidth = (nodes: PMNode[] = []): number => nodes.reduce((w, n) => {
    if (n.type === 'text') return w + ctx.measureText(n.text || '').width;
    if (n.type === 'mathInline') return w + ctx.measureText(plainLatex(latexOf(n.attrs))).width * 1.1;
    if (n.type === 'figure') return w + 400;
    return w + textWidth(n.content || []);
  }, 0);

  // ---------- Hình ----------
  async function picture(f: Figure, width: number, fit = false): Promise<any> {
    try {
      if (f.kind === 'image') {
        if (!f.asset || !assets[f.asset]) return null;
        const mime = mimeOf(f.asset);
        const { w, h, img } = await imageSize(`data:${mime};base64,${assets[f.asset]}`);
        const px = f.natural ? Math.min(w, width / 15) : (width / 15) * (fit ? 1 : (f.width || 60) / 100);
        let data = assets[f.asset];
        if (!/png|jpe?g|gif/.test(mime)) {
          const cv = document.createElement('canvas');
          cv.width = Math.max(w, 1200); cv.height = Math.round((cv.width * h) / w);
          cv.getContext('2d')!.drawImage(img, 0, 0, cv.width, cv.height);
          data = cv.toDataURL('image/png').split(',')[1];
        }
        const type: any = /jpe?g/.test(mime) ? 'jpg' : /gif/.test(mime) ? 'gif' : 'png';
        return new ImageRun({ type, data: bytes(data), transformation: { width: Math.round(px), height: Math.round((px * h) / w) } });
      }
      const w = new Writer({});
      const code = f.kind === 'typst' ? f.code || '' : '#' + w.figureExpr(f);
      const r = await window.vps.typst.snippet({ code: f.kind !== 'typst' ? code : `#block(width: ${Math.round(width / 20)}pt)[\n${code}\n]`, format: 'png', ppi: 288, assets });
      if (!r.ok || !r.data) return new TextRun({ text: '[Hình lỗi: ' + (r.error || '') + ']', color: 'B91C1C' });
      const { w: iw, h: ih } = await imageSize('data:image/png;base64,' + r.data);
      const px = Math.min(iw / 3, width / 15);
      return new ImageRun({ type: 'png', data: bytes(r.data), transformation: { width: Math.round(px), height: Math.round((px * ih) / iw) } });
    } catch { return null; }
  }

  // ---------- Đánh số ----------
  let exampleNo = 0;
  let qNum = 0, chapter = 0, lesson = 0, figureNo = 0;
  const heads = [0, 0, 0, 0];
  let listId = 0;
  const numberingConfig: any[] = [];
  const answers: { num: number; type: string; ans: string; tf: string[]; prefix: string }[] = [];
  const pendingSolutions: { label: string; blocks: Block[] }[] = [];
  const roman = (n: number) => { const t: [number, string][] = [[10, 'X'], [9, 'IX'], [5, 'V'], [4, 'IV'], [1, 'I']]; let s = ''; for (const [v, r] of t) while (n >= v) { s += r; n -= v; } return s; };
  const fmt = (n: number, kind: string) => (kind === 'I' ? roman(n) : kind === 'i' ? roman(n).toLowerCase() : kind === 'a' ? String.fromCharCode(96 + n) : kind === 'A' ? String.fromCharCode(64 + n) : String(n));
  const hk = state.heading.kind;
  const numbering = hk === 'wbdefault' ? 'I.' : state.heading.vals[hk]?.numbering ?? '1.1.1.1';
  const headingNumber = (level: number): string => {
    if (numbering === '=none') return '';
    const parts = numbering.split('.').filter(Boolean);
    if (numbering === 'I.') return fmt(heads[level - 1], 'I') + '. ';
    return heads.slice(0, level).map((h, i) => fmt(h, parts[i] || '1')).join('.') + (level === 1 ? '. ' : ' ');
  };

  // ---------- Khối ----------
  const para = (children: any[], o: any = {}) => new Paragraph({ spacing: spacing(), children, ...o });
  const cell = (children: Block[], o: any = {}) => new TableCell({ children: children.length ? children : [para([])], ...o });
  const grid = (widths: number[], cells: TableCell[], o: any = {}) => new Table({
    layout: TableLayoutType.FIXED, width: { size: widths.reduce((a, b) => a + b, 0), type: WidthType.DXA }, columnWidths: widths, borders: noBorders,
    rows: [new TableRow({ children: cells })], ...o,
  });
  const gap = () => new Paragraph({ spacing: { before: 0, after: 0, line: 120, lineRule: LineRuleType.EXACT }, children: [] });

  function boxed(children: Block[], width: number, o: { fill?: string; left?: string; border?: string }): Block[] {
    const b = o.border ? { style: BorderStyle.SINGLE, size: 6, color: o.border } : none;
    return [new Table({
      layout: TableLayoutType.FIXED, width: { size: width, type: WidthType.DXA }, columnWidths: [width],
      rows: [new TableRow({ children: [new TableCell({
        children: children.length ? children : [para([])], width: { size: width, type: WidthType.DXA },
        margins: { top: 100, bottom: 60, left: 180, right: 160 },
        shading: o.fill ? { type: ShadingType.CLEAR, fill: o.fill, color: 'auto' } : undefined,
        borders: { top: b, bottom: b, right: b, left: o.left ? { style: BorderStyle.SINGLE, size: 24, color: o.left } : b },
      })] })],
    }), gap()];
  }

  async function listBlocks(n: PMNode, width: number, level: number, base: RunStyle): Promise<Block[]> {
    const ordered = n.type === 'orderedList';
    const style: string = ordered ? n.attrs?.style || '1.' : '•';
    const ref = 'list' + ++listId;
    const k = style.replace(/[.)]/g, '');
    numberingConfig.push({ reference: ref, levels: Array.from({ length: 4 }, (_, lv) => ({
      level: lv, start: ordered ? n.attrs?.start || 1 : 1,
      format: !ordered ? LevelFormat.BULLET : k === 'a' ? LevelFormat.LOWER_LETTER : k === 'A' ? LevelFormat.UPPER_LETTER : k === 'i' ? LevelFormat.LOWER_ROMAN : k === 'I' ? LevelFormat.UPPER_ROMAN : LevelFormat.DECIMAL,
      text: ordered ? style.replace(/[1aAiI]/, `%${lv + 1}`) : lv % 2 ? '–' : '•', alignment: AlignmentType.LEFT,
      style: { paragraph: { indent: { left: 420 + 360 * lv, hanging: 300 } } },
    })) });
    const out: Block[] = [];
    for (const li of n.content || []) {
      let first = true;
      for (const c of li.content || []) {
        if (c.type === 'paragraph' && first) out.push(para(runs(c.content, base), { numbering: { reference: ref, level }, spacing: spacing(0, 60) }));
        else if (/List$/.test(c.type)) out.push(...await listBlocks(c, width, Math.min(level + 1, 3), base));
        else out.push(...await blocks([c], width - 420, base));
        first = false;
      }
    }
    return out;
  }

  async function tableBlock(n: PMNode, width: number): Promise<Block[]> {
    if (n.attrs?.look === 'cells') return wordTable(n, width);
    const rows = n.content || [];
    const colw: (number | null)[] = [];
    for (const c of rows[0]?.content || []) for (let i = 0; i < (c.attrs?.colspan || 1); i++) colw.push(c.attrs?.colwidth?.[i] || null);
    const known = colw.filter((x): x is number => !!x);
    const avg = known.length ? known.reduce((a, b) => a + b, 0) / known.length : 100;
    const total = colw.reduce<number>((a, b) => a + (b || avg), 0) || 1;
    const widths = colw.map((x) => Math.round(((x || avg) / total) * width));
    const bd = n.attrs?.look === 'none' ? none : { style: BorderStyle.SINGLE, size: 4, color: '969696' };
    const theme = n.attrs?.look === 'theme';
    const trs: TableRow[] = [];
    for (const [ri, r] of rows.entries()) {
      const cells: TableCell[] = [];
      for (const c of r.content || []) {
        const header = c.type === 'tableHeader';
        const kids = await blocks(c.content || [], width / Math.max(1, widths.length), header ? (theme ? { bold: true, color: 'FFFFFF' } : { bold: true }) : {}, n.attrs?.center || header ? AlignmentType.CENTER : undefined);
        const own = c.attrs?.fill ? hex(c.attrs.fill) : null;
        const fill = own || (header ? (theme ? C.main : 'F0F0F0') : theme && ri % 2 === 0 ? mix('#' + C.main, 255, 0.95) : null);
        cells.push(cell(kids, { columnSpan: c.attrs?.colspan || 1, rowSpan: c.attrs?.rowspan || 1, verticalAlign: c.attrs?.valign === 'top' ? VerticalAlign.TOP : c.attrs?.valign === 'bottom' ? VerticalAlign.BOTTOM : VerticalAlign.CENTER,
          margins: { top: 60, bottom: 20, left: 100, right: 100 }, shading: fill ? { type: ShadingType.CLEAR, fill, color: 'auto' } : undefined }));
      }
      const minH = Number(r.attrs?.minHeight) || 0;
      trs.push(new TableRow({ children: cells, cantSplit: n.attrs?.keepRows || (r.attrs?.cantSplit ?? true), tableHeader: ri === 0 && (r.content || []).every((c) => c.type === 'tableHeader'), ...(minH ? { height: { value: cm2tw(minH), rule: HeightRule.ATLEAST } } : {}) }));
    }
    return [new Table({ layout: TableLayoutType.FIXED, width: { size: width, type: WidthType.DXA }, columnWidths: widths, rows: trs,
      borders: { top: bd, bottom: bd, left: bd, right: bd, insideHorizontal: bd, insideVertical: bd } }), gap()];
  }

  // Nét viền riêng "độ dày pt|màu|kiểu" → viền Word (độ dày tính bằng 1/8 pt).
  const penBorder = (k: string) => {
    const [w, c, st] = String(k).split('|');
    return { style: st === 'dashed' ? BorderStyle.DASHED : st === 'dotted' ? BorderStyle.DOTTED : st === 'dash-dotted' ? BorderStyle.DOT_DASH : BorderStyle.SINGLE, size: Math.max(2, Math.round((Number(w) || 0.5) * 8)), color: hex(c || '#000000') };
  };
  // Bảng mở từ Word: giữ độ rộng cột (twip), viền từng ô (t r b l), chiều cao hàng tối thiểu, lề ô mặc định của Word.
  async function wordTable(n: PMNode, width: number): Promise<Block[]> {
    const rows = n.content || [];
    const cols: number[] = [];
    const taken: boolean[][] = rows.map(() => []);
    rows.forEach((r, ri) => {
      let c = 0;
      for (const cell of r.content || []) {
        while (taken[ri][c]) c++;
        const w: number[] = cell.attrs?.colwidth || [];
        for (let i = 0; i < (cell.attrs?.colspan || 1); i++) if (cols[c + i] == null && w[i]) cols[c + i] = w[i] * 15;
        for (let dr = 0; dr < (cell.attrs?.rowspan || 1); dr++) for (let dc = 0; dc < (cell.attrs?.colspan || 1); dc++) if (taken[ri + dr]) taken[ri + dr][c + dc] = true;
        c += cell.attrs?.colspan || 1;
      }
    });
    const nCols = Math.max(cols.length, ...taken.map((t) => t.length));
    const avg = cols.filter(Boolean).reduce((a, b) => a + b, 0) / Math.max(1, cols.filter(Boolean).length) || width / Math.max(1, nCols);
    const widths = Array.from({ length: nCols }, (_, i) => Math.round(cols[i] || avg));
    const line = { style: BorderStyle.SINGLE, size: 4, color: '000000' };
    const trs: TableRow[] = [];
    for (const r of rows) {
      const cells: TableCell[] = [];
      for (const c of r.content || []) {
        const ca: any = c.attrs || {};
        const b = String(ca.borders ?? 'trbl');
        const w = (ca.colwidth || []).reduce((x: number, y: number) => x + y * 15, 0) || avg;
        const kids = await blocks(c.content || [], w);
        cells.push(cell(kids, {
          columnSpan: ca.colspan || 1, rowSpan: ca.rowspan || 1,
          verticalAlign: ca.valign === 'horizon' ? VerticalAlign.CENTER : ca.valign === 'bottom' ? VerticalAlign.BOTTOM : VerticalAlign.TOP,
          margins: { top: 0, bottom: 0, left: 108, right: 108 },
          shading: ca.fill ? { type: ShadingType.CLEAR, fill: hex(ca.fill), color: 'auto' } : undefined,
          borders: Object.fromEntries((['t', 'r', 'b', 'l'] as const).map((k) => [{ t: 'top', r: 'right', b: 'bottom', l: 'left' }[k], !b.includes(k) ? none : ca.pens?.[k] ? penBorder(ca.pens[k]) : line])),
        }));
      }
      const h = Number(r.attrs?.minHeight) || 0;
      trs.push(new TableRow({ children: cells, cantSplit: n.attrs?.keepRows || r.attrs?.cantSplit || false, ...(h ? { height: { value: cm2tw(h), rule: HeightRule.ATLEAST } } : {}) }));
    }
    const ind = Number(n.attrs?.indent) || 0;
    return [new Table({ layout: TableLayoutType.FIXED, width: { size: widths.reduce((a, b) => a + b, 0), type: WidthType.DXA }, columnWidths: widths, rows: trs,
      ...(ind ? { indent: { size: cm2tw(ind), type: WidthType.DXA } } : {}),
      borders: { top: none, bottom: none, left: none, right: none, insideHorizontal: none, insideVertical: none } })];
  }

  async function question(n: PMNode, width: number): Promise<Block[]> {
    const a: any = n.attrs || {};
    qNum++;
    const kids = n.content || [];
    const part = (t: string) => kids.filter((k) => k.type === t);
    const prefix = a.prefix || state.qs.prefix;
    const numStyle = state.qs['num-style'];
    const label = [prefix, fmt(qNum, numStyle || '1')].filter(Boolean).join(' ');
    const lblStyle = { bold: true, color: state.qs['lbl-bg'] ? C.dark : state.qs['lbl-color'] ? hex(state.qs['lbl-color']) : C.dark };
    const tags: any[] = [];
    if (state.ex.showLevels && a.level) tags.push(new TextRun({ text: `  [${a.level}]`, bold: true, color: C.main }));
    if (state.ex.showSources && a.source) tags.push(new TextRun({ text: `  [${a.source}]`, italics: true, color: '8C8C8C' }));
    const points = a.qtype === 'essay' && a.points ? ` (${a.points})` : '';
    const lead = new TextRun({ text: label + (tags.length ? ':' : points + '. '), ...lblStyle });
    const stemNodes = part('qStem')[0]?.content || [];

    const stemBlocks = async (w: number): Promise<Block[]> => {
      if (tags.length) return [para([lead, ...tags], { keepNext: true, spacing: spacing(80, 60) }), ...await blocks(stemNodes, w)];
      const [first, ...rest] = stemNodes;
      if (first?.type === 'paragraph') return [para([lead, ...runs(first.content)], { alignment: AlignmentType.JUSTIFIED, keepNext: a.qtype !== 'essay', spacing: spacing(80, 80) }), ...await blocks(rest, w)];
      return [para([lead]), ...await blocks(stemNodes, w)];
    };

    const body = async (w: number): Promise<Block[]> => {
      const out: Block[] = [];
      if (a.qtype === 'mcq') {
        const opts = part('qOption');
        const simple = opts.every((o) => (o.content || []).length <= 1 && (o.content || []).every((c) => c.type === 'paragraph'));
        const widest = Math.max(0, ...opts.map((o) => textWidth(o.content)));
        const availPx = w / 15;
        const cols = !simple ? 2 : widest + 34 < availPx / 4 ? 4 : widest + 34 < availPx / 2 ? 2 : 1;
        const letterRun = (o: PMNode, i: number) => {
          const ok = teacher && o.attrs?.correct;
          return [new TextRun({ text: String.fromCharCode(65 + i) + '.', bold: true, underline: ok ? {} : undefined, color: ok ? 'D4380D' : '333333' }), new TextRun(' ')];
        };
        const content = (o: PMNode) => runs((o.content || [])[0]?.content, teacher && o.attrs?.correct ? { bold: true } : {});
        if (simple) {
          const stops = Array.from({ length: cols - 1 }, (_, i) => ({ type: TabStopType.LEFT, position: Math.round((w / cols) * (i + 1)) + 200 }));
          for (let i = 0; i < opts.length; i += cols) {
            const ch: any[] = [];
            opts.slice(i, i + cols).forEach((o, j) => { if (j) ch.push(new TextRun({ children: ['\t'] as any })); ch.push(...letterRun(o, i + j), ...content(o)); });
            out.push(para(ch, { tabStops: stops, indent: { left: 200 }, spacing: spacing(0, 60), keepNext: i + cols < opts.length }));
          }
        } else {
          for (let i = 0; i < opts.length; i += 2) {
            const cells: TableCell[] = [];
            for (let j = i; j < i + 2; j++) {
              const o = opts[j];
              const inner = o ? [para(letterRun(o, j), { spacing: spacing(0, 20) }), ...await blocks(o.content || [], w / 2 - 200)] : [];
              cells.push(cell(inner, { width: { size: Math.round(w / 2), type: WidthType.DXA } }));
            }
            out.push(grid([Math.round(w / 2), Math.round(w / 2)], cells));
          }
          out.push(gap());
        }
        const i = opts.findIndex((o) => o.attrs?.correct);
        answers.push({ num: qNum, type: 'mcq', ans: i >= 0 ? String.fromCharCode(65 + i) : '', tf: [], prefix });
      } else if (a.qtype === 'tf') {
        const st = part('qStatement');
        const bd = { style: BorderStyle.SINGLE, size: 4, color: 'D9D9D9' };
        const c = (t: string, o: any = {}) => new TableCell({ verticalAlign: VerticalAlign.CENTER, margins: { top: 50, bottom: 10, left: 90, right: 90 }, ...o,
          children: [para([new TextRun({ text: t, bold: true, color: o.color || 'FFFFFF' })], { alignment: AlignmentType.CENTER, spacing: spacing(0, 40) })] });
        const widths = [w - 1400, 700, 700];
        const head = new TableRow({ tableHeader: true, cantSplit: true, children: [state.labels.statement, state.labels['tf-true'], state.labels['tf-false']].map((t: string) => c(t, { shading: { type: ShadingType.CLEAR, fill: C.main, color: 'auto' } })) });
        const trs: TableRow[] = [head];
        for (let i = 0; i < st.length; i++) {
          const [first, ...rest] = st[i].content || [];
          const val = teacher ? st[i].attrs?.value : '';
          trs.push(new TableRow({ cantSplit: true, children: [
            new TableCell({ margins: { top: 50, bottom: 10, left: 90, right: 90 }, children: [
              para([new TextRun({ text: String.fromCharCode(97 + i) + ') ', bold: true }), ...runs(first?.content)], { spacing: spacing(0, 40) }), ...await blocks(rest, widths[0])] }),
            c(val === 'Đ' ? '✓' : '☐', { color: val === 'Đ' ? '389E0D' : '999999' }), c(val === 'S' ? '✗' : '☐', { color: val === 'S' ? 'CF1322' : '999999' }),
          ] }));
        }
        out.push(new Table({ layout: TableLayoutType.FIXED, width: { size: w, type: WidthType.DXA }, columnWidths: widths, rows: trs,
          borders: { top: bd, bottom: bd, left: bd, right: bd, insideHorizontal: bd, insideVertical: bd } }), gap());
        answers.push({ num: qNum, type: 'tf', ans: '', tf: st.map((s) => s.attrs?.value || ''), prefix });
      } else if (a.qtype === 'short') {
        const count = a.boxes || 4;
        const chars = teacher ? [...String(a.ans || '')] : [];
        out.push(new Table({ alignment: AlignmentType.RIGHT, layout: TableLayoutType.FIXED, width: { size: count * 480, type: WidthType.DXA }, columnWidths: Array(count).fill(480),
          rows: [new TableRow({ height: { value: 460, rule: HeightRule.EXACT }, children: Array.from({ length: count }, (_, i) => new TableCell({ verticalAlign: VerticalAlign.CENTER,
            children: [new Paragraph({ alignment: AlignmentType.CENTER, children: [new TextRun({ text: chars[i] || '', bold: true, color: 'D4380D' })] })] })) })] }), gap());
        answers.push({ num: qNum, type: 'short', ans: String(a.ans || ''), tf: [], prefix });
      } else {
        if (teacher && a.ans) out.push(para([new TextRun({ text: state.labels.answer + ' ' + a.ans, bold: true, color: 'D4380D' })]));
        if (a.ans) answers.push({ num: qNum, type: 'essay', ans: a.ans, tf: [], prefix });
      }
      return out;
    };

    const out: Block[] = [];
    const ratio = a.imageRatio || 0.65;
    if (a.fig && a.imageSide !== 'bottom') {
      const img = Math.round((fullWidth * ratio) / (1 + ratio) * 0.96), txt = width - img;
      const pic = await picture(a.fig, img - 160, true);
      const picCell = cell([para(pic ? [pic] : [], { alignment: AlignmentType.CENTER })], { width: { size: img, type: WidthType.DXA }, margins: { left: 80, right: 0 } });
      const full = a.imageScope === 'full';
      const inner = [...await stemBlocks(txt), ...(full ? await body(txt) : [])];
      const textCell = cell(inner, { width: { size: txt, type: WidthType.DXA }, margins: { left: 0, right: 80 } });
      out.push(a.imageSide === 'left' ? grid([img, txt], [picCell, textCell]) : grid([txt, img], [textCell, picCell]), gap());
      if (!full) out.push(...await body(width));
    } else {
      out.push(...await stemBlocks(width));
      if (a.fig) { const pic = await picture(a.fig, width); if (pic) out.push(para([pic], { alignment: AlignmentType.CENTER, keepNext: true })); }
      out.push(...await body(width));
    }

    const sol = part('qSolution')[0];
    const hasSol = !!sol && (sol.content || []).some((c) => c.type !== 'paragraph' || (c.content || []).length);
    const showInline = teacher && hasSol;
    if (hasSol && showInline) {
      out.push(...boxed([para([new TextRun({ text: state.labels.solution, bold: true, color: C.dark })], { keepNext: true, spacing: spacing(0, 60) }), ...await blocks(sol.content || [], width - 340)], width, { fill: C.bg, left: C.main }));
    } else {
      if (hasSol) pendingSolutions.push({ label: `${prefix} ${fmt(qNum, numStyle || '1')}:`, blocks: await blocks(sol.content || [], width - 340) });
      const lines = a.lines != null && a.lines !== '' ? Number(a.lines) : state.qs.lines !== '' ? Number(state.qs.lines) : a.qtype === 'essay' ? 5 : 0;
      for (let i = 0; i < lines; i++) out.push(new Paragraph({ spacing: { before: 60, after: 0, line: 360, lineRule: LineRuleType.AUTO }, tabStops: [{ type: TabStopType.RIGHT, position: width, leader: LeaderType.DOT }], children: [new TextRun({ children: ['\t'] as any, color: '8C8C8C' })] }));
    }
    return out;
  }

  function keysBlocks(): Block[] {
    if (!answers.length) return [];
    const out: Block[] = [para([new TextRun({ text: state.labels['keys-title'], bold: true, size: size + 6, color: 'CF1322' })], { heading: HeadingLevel.HEADING_1, spacing: spacing(240, 120) })];
    const bd = { style: BorderStyle.SINGLE, size: 4, color: 'D9D9D9' };
    const borders = { top: bd, bottom: bd, left: bd, right: bd, insideHorizontal: bd, insideVertical: bd };
    const simple = (items: typeof answers, cols: number, title: string) => {
      if (!items.length) return;
      out.push(para([new TextRun({ text: title, bold: true, color: C.dark })], { keepNext: true, spacing: spacing(160, 80) }));
      const trs: TableRow[] = [];
      for (let i = 0; i < items.length; i += cols) trs.push(new TableRow({ children: Array.from({ length: cols }, (_, j) => {
        const it = items[i + j];
        return cell([para(it ? [new TextRun({ text: it.num + '. ', bold: true }), new TextRun({ text: it.ans, bold: true, color: 'CF1322' })] : [], { alignment: AlignmentType.CENTER, spacing: spacing(20, 20) })]);
      }) }));
      out.push(new Table({ layout: TableLayoutType.FIXED, width: { size: fullWidth, type: WidthType.DXA }, columnWidths: Array(cols).fill(Math.floor(fullWidth / cols)), rows: trs, borders }), gap());
    };
    simple(answers.filter((x) => x.type === 'mcq' && x.ans), Number(state.end.mcqColumns) || 5, state.labels['keys-mcq']);
    const tfs = answers.filter((x) => x.type === 'tf' && x.tf.some(Boolean));
    if (tfs.length) {
      const m = Math.max(4, ...tfs.map((t) => t.tf.length));
      const mk = (t: string, color = '000000') => cell([para([new TextRun({ text: t, bold: true, color })], { alignment: AlignmentType.CENTER, spacing: spacing(20, 20) })]);
      out.push(para([new TextRun({ text: state.labels['keys-tf'], bold: true, color: C.dark })], { keepNext: true, spacing: spacing(160, 80) }));
      out.push(new Table({ layout: TableLayoutType.FIXED, width: { size: fullWidth, type: WidthType.DXA }, columnWidths: Array(m + 1).fill(Math.floor(fullWidth / (m + 1))), borders, rows: [
        new TableRow({ children: [mk(state.labels['keys-question']), ...Array.from({ length: m }, (_, i) => mk(String.fromCharCode(97 + i) + ')'))] }),
        ...tfs.map((t) => new TableRow({ children: [mk(String(t.num)), ...Array.from({ length: m }, (_, i) => mk(t.tf[i] || '', t.tf[i] === 'Đ' ? '389E0D' : 'CF1322'))] })),
      ] }), gap());
    }
    simple(answers.filter((x) => (x.type === 'short' || x.type === 'essay') && x.ans), Number(state.end.shortColumns) || 4, state.labels['keys-short']);
    return out;
  }
  function solutionBlocks(): Block[] {
    if (!pendingSolutions.length) return [];
    const list = pendingSolutions.splice(0);
    return [para([new TextRun({ text: state.labels['solutions-title'], bold: true, size: size + 6, color: C.main })], { heading: HeadingLevel.HEADING_1, spacing: spacing(240, 120) }),
      ...list.flatMap((s) => boxed([para([new TextRun({ text: s.label, bold: true })], { keepNext: true, spacing: spacing(0, 60) }), ...s.blocks], fullWidth, { fill: C.bg, border: C.main }))];
  }

  async function blocks(nodes: PMNode[], width: number, base: RunStyle = {}, align?: any): Promise<Block[]> {
    const out: Block[] = [];
    for (const n of nodes) {
      const a: any = n.attrs || {};
      switch (n.type) {
        case 'paragraph': {
          const al = a.textAlign === 'center' ? AlignmentType.CENTER : a.textAlign === 'right' ? AlignmentType.RIGHT : align || (a.textAlign === 'left' ? AlignmentType.LEFT : AlignmentType.JUSTIFIED);
          // Thụt lề đoạn đặt bằng thước: trái, phải, dòng đầu (âm là thụt treo), đơn vị cm.
          const ind: any = {};
          if (a.indentLeft) ind.left = cm2tw(a.indentLeft);
          if (a.indentRight) ind.right = cm2tw(a.indentRight);
          if (a.indentFirst > 0) ind.firstLine = cm2tw(a.indentFirst);
          else if (a.indentFirst < 0) ind.hanging = cm2tw(-a.indentFirst);
          // Khoảng cách trước/sau đoạn (pt → 1/20 pt), giãn dòng.
          const sp: any = { ...spacing() };
          if (a.spaceBefore != null) sp.before = Math.round(a.spaceBefore * 20);
          if (a.spaceAfter != null) sp.after = Math.round(a.spaceAfter * 20);
          if (a.leading != null) sp.line = Math.round(240 * Math.max(1, (0.7 + Number(a.leading)) / 1.15));
          // Điểm dừng tab (đoạn mở từ Word): vị trí tính từ lề trái như Word.
          const stops = (a.tabs?.stops || []).map((t: any) => ({ type: t.align === 'right' ? TabStopType.RIGHT : t.align === 'center' ? TabStopType.CENTER : TabStopType.LEFT, position: cm2tw(t.pos), ...(t.leader ? { leader: t.leader === 'dot' ? LeaderType.DOT : t.leader === 'hyphen' ? LeaderType.HYPHEN : LeaderType.UNDERSCORE } : {}) }));
          out.push(para(runs(n.content, base), { alignment: al, spacing: sp, ...(Object.keys(ind).length ? { indent: ind } : {}), ...(stops.length ? { tabStops: stops } : {}) }));
          break;
        }
        case 'heading': {
          const lv = Math.min(a.level || 1, 4);
          heads[lv - 1]++;
          for (let i = lv; i < 4; i++) heads[i] = 0;
          out.push(new Paragraph({ heading: [HeadingLevel.HEADING_1, HeadingLevel.HEADING_2, HeadingLevel.HEADING_3, HeadingLevel.HEADING_4][lv - 1], keepNext: true,
            alignment: a.textAlign === 'center' ? AlignmentType.CENTER : undefined, spacing: spacing(lv === 1 ? 240 : 160, 100),
            children: [new TextRun({ text: headingNumber(lv), bold: true, color: C.main, size: size + (lv === 1 ? 6 : lv === 2 ? 3 : 0) }), ...runs(n.content, { bold: true, color: C.dark, size: size + (lv === 1 ? 6 : lv === 2 ? 3 : 0) })] }));
          break;
        }
        case 'bulletList': case 'orderedList': out.push(...await listBlocks(n, width, 0, base)); break;
        case 'mathBlock': out.push(para([mathRun(latexOf(a), true)], { alignment: AlignmentType.CENTER })); break;
        case 'figure': {
          // Đường kẻ đặt tự do (#place, từ Word) không chiếm chỗ: không đổi thành ảnh trống trong Word.
          if (a.kind === 'typst' && /^#place\(/.test(String(a.code || ''))) break;
          const pic = await picture(a, width);
          if (pic) out.push(para([pic], { alignment: a.align === 'left' ? AlignmentType.LEFT : a.align === 'right' ? AlignmentType.RIGHT : AlignmentType.CENTER, keepNext: !!a.caption }));
          if (a.caption) {
            if (a.numbered) figureNo++;
            out.push(para([...(a.numbered ? [new TextRun({ text: `Hình ${figureNo}: `, bold: true })] : []), new TextRun({ text: a.caption, italics: true })], { alignment: AlignmentType.CENTER }));
          }
          break;
        }
        case 'table':
          if (a.caption) out.push(para([new TextRun({ text: `Bảng ${++tableNo}: `, bold: true }), new TextRun({ text: String(a.caption) })], { alignment: AlignmentType.CENTER, keepNext: true }));
          out.push(...await tableBlock(n, width));
          break;
        case 'bibliography': {
          // Danh mục đọc thẳng từ tệp .bib (Word không tự định dạng theo kiểu trích dẫn của Typst).
          out.push(para([new TextRun({ text: a.title || 'Tài liệu tham khảo', bold: true, size: size + 4, color: C.dark })], { keepNext: true, spacing: spacing(200, 100) }));
          const bib = a.asset && assets[a.asset] ? decodeURIComponent(escape(atob(assets[a.asset]))) : '';
          parseBib(bib).forEach((e, i) => out.push(para([new TextRun({ text: `[${i + 1}] ` }), new TextRun({ text: [e.author, e.title, e.year].filter(Boolean).join(', ') + '.' })], { indent: { left: 400, hanging: 400 } })));
          break;
        }
        // Danh mục hình/bảng: Word cần trường SEQ trong chú thích nên ghi sẵn danh sách theo thứ tự trong bài.
        case 'toc': if (a.target === 'image' || a.target === 'table') {
          const caps: string[] = [];
          const walk = (x: PMNode) => { if (a.target === 'image' ? x.type === 'figure' && x.attrs?.caption && (x.attrs.numbered || x.attrs.label) : x.type === 'table' && x.attrs?.caption) caps.push(x.attrs!.caption); (x.content || []).forEach(walk); };
          walk(doc);
          out.push(para([new TextRun({ text: a.title || '', bold: true, size: size + 4, color: C.dark })], { keepNext: true, spacing: spacing(200, 100) }));
          caps.forEach((cap, i) => out.push(para([new TextRun({ text: `${a.target === 'image' ? 'Hình' : 'Bảng'} ${i + 1}: ${cap}` })])));
          break;
        } else out.push(new TableOfContents(a.title || 'Mục lục', { hyperlink: true, headingStyleRange: '1-' + (a.depth || 3) }) as any); break;
        case 'vpColumns': case 'vpLandscape': out.push(...await blocks(n.content || [], width)); break;
        case 'horizontalRule': out.push(para([], { border: { bottom: { style: BorderStyle.SINGLE, size: 6, color: '969696', space: 1 } } })); break;
        case 'pageBreak': out.push(new Paragraph({ children: [new PageBreak()] })); break;
        case 'columns': {
          const cols = n.content || [];
          const parts = String(a.spec || '').replace(/[()]/g, '').split(',').map((x) => x.trim()).filter(Boolean);
          const fr = cols.map((_, i) => (/fr$/.test(parts[i] || '1fr') ? parseFloat(parts[i] || '1') || 1 : /%$/.test(parts[i]) ? parseFloat(parts[i]) / 50 : 0.6));
          const sum = fr.reduce((x, y) => x + y, 0);
          const ws = fr.map((x) => Math.floor((width * x) / sum));
          const cells: TableCell[] = [];
          for (const [i, c] of cols.entries()) cells.push(cell(await blocks(c.content || [], ws[i] - 160), { width: { size: ws[i], type: WidthType.DXA }, margins: { left: 60, right: 100 } }));
          out.push(grid(ws, cells), gap());
          break;
        }
        case 'vpChapter': {
          chapter = /^\d+$/.test(a.num) ? Number(a.num) : chapter + 1;
          lesson = 0; heads.fill(0);
          out.push(para([new TextRun({ text: 'CHƯƠNG ' + (a.num || chapter), bold: true, color: 'C09153', size: size + 2, characterSpacing: 40 })], { alignment: AlignmentType.CENTER, pageBreakBefore: out.length > 0, spacing: spacing(200, 40), keepNext: true }));
          out.push(para([new TextRun({ text: a.title, bold: true, color: C.dark, size: size + 16 })], { heading: HeadingLevel.HEADING_1, alignment: AlignmentType.CENTER, spacing: spacing(0, 240), border: { bottom: { style: BorderStyle.SINGLE, size: 12, color: C.main, space: 6 } } }));
          break;
        }
        case 'vpLesson': {
          lesson = /^\d+$/.test(a.num) ? Number(a.num) : lesson + 1;
          heads.fill(0);
          const tab = (a.style === 'workbook' && a.tabText === 'BÀI HỌC' ? 'BÀI' : a.tabText) || 'BÀI';
          out.push(para([new TextRun({ text: `${tab} ${a.num || lesson}`, bold: true, color: C.main, size: size + 2 })], { alignment: AlignmentType.CENTER, spacing: spacing(160, 20), keepNext: true }));
          out.push(para([new TextRun({ text: a.title, bold: true, color: C.dark, size: size + 10 })], { heading: HeadingLevel.HEADING_1, alignment: AlignmentType.CENTER, spacing: spacing(0, a.subtitle ? 20 : 200) }));
          if (a.subtitle) out.push(para([new TextRun({ text: a.subtitle, italics: true, color: '595959' })], { alignment: AlignmentType.CENTER, spacing: spacing(0, 200) }));
          break;
        }
        case 'vpSection': out.push(a.variant === 'part' ? para(runs(n.content, { bold: true, color: hex(a.color || '#c2410c'), size: size - 2 }), { keepNext: true, spacing: spacing(160, 80) }) : para(runs(n.content, { bold: true, color: a.color ? hex(a.color) : '174B78', size: 32 }), { keepNext: true, spacing: spacing(200, 120) })); break;
        case 'vpInstructions': if (a.reset) qNum = 0; out.push(para(runs(n.content, base), { keepNext: true })); break;
        case 'vpExample': {
          const part = (t: string) => (n.content || []).find((k) => k.type === t)?.content || [];
          exampleNo++;
          const [first, ...rest] = part('exStem');
          const lead = new TextRun({ text: `${a.label || 'Ví dụ'} ${a.num || exampleNo}. `, bold: true, color: C.main });
          out.push(...(first?.type === 'paragraph' ? [para([lead, ...runs(first.content)], { keepNext: true, spacing: spacing(160, 80) })] : [para([lead], { keepNext: true }), ...(first ? await blocks([first], width) : [])]), ...await blocks(rest, width));
          if (a.show !== 'teacher' || teacher) out.push(...boxed([para([new TextRun({ text: 'Lời giải.', bold: true, color: C.main })], { keepNext: true, spacing: spacing(0, 60) }), ...await blocks(part('exSolution'), width - 340)], width, { fill: C.bg, left: mix(theme, 255, 0.35) }));
          break;
        }
        case 'vpBox': {
          // Khối chỉ dành cho một bản (ghi chú giáo viên…) không đưa vào bản kia.
          if ((a.show === 'teacher' && !teacher) || (a.show === 'student' && teacher)) break;
          if (CALLOUTS[a.kind]) {
            const col = (a.color || CALLOUTS[a.kind].color) === 'theme' ? C.main : hex(a.color || CALLOUTS[a.kind].color);
            const [first, ...rest] = n.content || [];
            const lead = a.title ? [new TextRun({ text: a.title + ' ', bold: true, color: col })] : [];
            const inner = first?.type === 'paragraph' ? [para([...lead, ...runs(first.content)]), ...await blocks(rest, width - 340)] : [...(lead.length ? [para(lead)] : []), ...await blocks(n.content || [], width - 340)];
            out.push(...boxed(inner, width, { fill: mix('#' + col, 255, 0.93), left: col }));
            break;
          }
          const warn = a.kind === 'warning', sticky = a.kind === 'sticky';
          const col = warn ? 'FF3B1D' : sticky ? '5F9E31' : C.main;
          const inner: Block[] = [];
          if (a.title) inner.push(para([new TextRun({ text: (warn ? '!  ' : '') + a.title, bold: true, color: col })], { keepNext: true, spacing: spacing(0, 60), alignment: sticky ? AlignmentType.CENTER : undefined }));
          inner.push(...await blocks(n.content || [], width - 340, a.kind === 'theorem' ? { italics: true } : {}));
          const look = sticky ? { fill: 'FEE57E' } : warn ? { border: col } : a.kind === 'note' ? { left: col } : a.kind === 'theorem' ? { fill: mix(theme, 255, 0.9) } : { fill: mix(theme, 255, 0.9), left: col, border: col };
          out.push(...boxed(inner, width, look));
          break;
        }
        case 'vpQuestion': out.push(...await question(n, width)); break;
        case 'vpGroup': {
          // Nhóm câu: câu dẫn (theo số câu thật), đoạn dẫn chung rồi đến các câu.
          const qs = (n.content || []).filter((c) => c.type === 'vpQuestion');
          const lead = (n.content || []).find((c) => c.type === 'groupLead');
          if (a.autoLabel !== false && qs.length) out.push(para([new TextRun({ text: `Sử dụng các thông tin sau cho câu ${qNum + 1}${qs.length === 2 ? ' và câu ' + (qNum + 2) : qs.length > 2 ? ' đến câu ' + (qNum + qs.length) : ''}.`, bold: true })], { keepNext: true }));
          out.push(...(await blocks(lead?.content || [], width)).map((b) => b), ...await blocks(qs, width));
          break;
        }
        case 'vpKeys': out.push(...keysBlocks()); break;
        case 'vpSolutions': out.push(...solutionBlocks()); break;
        default: if (n.content) out.push(...await blocks(n.content, width, base));
      }
    }
    return out;
  }

  // ---------- Đầu trang, chân trang ----------
  const hv = state.header.vals[state.header.kind] || {}, fv = state.footer.vals[state.footer.kind] || {};
  const pageRun = (total: boolean) => new TextRun({ children: total ? [PageNumber.CURRENT, ' / ', PageNumber.TOTAL_PAGES] : [PageNumber.CURRENT], bold: true, color: C.dark });
  const zoneRun = (vals: any, k: string): any[] => ({ text: [new TextRun({ text: vals[k + '__text'] || '', color: C.dark })], page: [pageRun(false)], 'page-total': [pageRun(true)] } as any)[vals[k]] || [];
  const tab = () => new TextRun({ children: ['\t'] as any });
  const zones = (l: any[], c: any[], r: any[], border: any) => new Paragraph({ border, spacing: { after: 0 },
    tabStops: [{ type: TabStopType.CENTER, position: Math.round(fullWidth / 2) }, { type: TabStopType.RIGHT, position: fullWidth }], children: [...l, tab(), ...c, tab(), ...r] });
  const under = { bottom: { style: BorderStyle.SINGLE, size: 6, color: C.main, space: 4 } }, over = { top: { style: BorderStyle.SINGLE, size: 6, color: C.main, space: 4 } };
  let header: Paragraph | null = null, footer: Paragraph | null = null;
  if (state.header.kind === 'simple') header = zones(zoneRun(hv, 'left-text'), zoneRun(hv, 'center-text'), zoneRun(hv, 'right-text'), under);
  else if (state.header.kind !== 'none') {
    const title = state.header.kind === 'wbdefault' ? state.wbTitle : hv.title || 'VIETPHYS';
    const sub = state.header.kind === 'wbdefault' ? state.wbSubtitle : hv.subtitle;
    const right = hv.info === 'exam' ? `${hv.examCode} • ${hv.examTime}` : hv.info === 'text' ? hv.infoText : hv.info === 'date' ? hv.date : hv.info === 'author' ? hv.authorName : hv.info === 'school' ? `${hv.school} • ${hv.className}` : hv.info === 'pill' ? hv.pillText : state.header.kind === 'logo' ? hv.date || hv['right-content'] : '';
    header = zones([new TextRun({ text: title, bold: true, color: C.dark })], [], [new TextRun({ text: right || sub || '', color: C.main })], under);
  }
  if (state.footer.kind === 'simple') footer = zones(zoneRun(fv, 'left-text'), zoneRun(fv, 'center-text'), zoneRun(fv, 'right-text'), over);
  else if (state.footer.kind !== 'none') {
    const t = state.footer.kind === 'wbdefault' ? 'Học Kage' : fv.title || 'Học Kage', s = state.footer.kind === 'wbdefault' ? 'Level up your knowledge' : fv.slogan || '';
    footer = zones([new TextRun({ text: t, bold: true, color: C.dark })], [new TextRun({ text: s, italics: true, color: '8C8C8C' })], [pageRun(fv['page-format'] === '1 / total')], over);
  }

  const children = await blocks(doc.content || [], fullWidth);
  if (state.end.solutions) children.push(...solutionBlocks());
  if (state.end.keys) children.push(...keysBlocks());

  const file = new Document({
    features: { updateFields: true },
    footnotes: Object.fromEntries(footnotes.map((t, i) => [i + 1, { children: [new Paragraph({ children: [new TextRun({ text: t, size: size - 4 })] })] }])),
    title: state.docTitle || state.wbTitle || 'Tài liệu', creator: state.docAuthor || 'Vietphys Studio',
    styles: { default: {
      document: { run: { font, size, color: '333333' } },
      heading1: { run: { font, bold: true, color: C.dark } }, heading2: { run: { font, bold: true, color: C.dark } },
      heading3: { run: { font, bold: true, color: C.dark } }, heading4: { run: { font, bold: true, color: C.dark } },
    } },
    numbering: { config: numberingConfig },
    sections: [{
      properties: { page: { size: { width: cm2tw(pw / 10), height: cm2tw(ph / 10) }, margin: { top: cm2tw(mt), bottom: cm2tw(mb), left: cm2tw(ml), right: cm2tw(mr), header: cm2tw(mt * 0.45), footer: cm2tw(mb * 0.4) } } },
      headers: header ? { default: new Header({ children: [header] }) } : undefined,
      footers: footer ? { default: new Footer({ children: [footer] }) } : undefined,
      children,
    }],
  });

  // Thay chỗ giữ bằng công thức OMML thật.
  const zip = await JSZip.loadAsync(await Packer.toArrayBuffer(file));
  let xml = await zip.file('word/document.xml')!.async('string');
  xml = xml.replace(/<w:r>(?:(?!<\/w:r>)[\s\S])*?(\d+)(?:(?!<\/w:r>)[\s\S])*?<\/w:r>/g, (_, i) => omml[Number(i)]);
  xml = xml.replace(/(<\/w:pPr>)(<m:oMath>(?:(?!<\/m:oMath>)[\s\S])*<\/m:oMath>)(<\/w:p>)/g, '$1<m:oMathPara>$2</m:oMathPara>$3');
  if (!/xmlns:m=/.test(xml.slice(0, 3000))) xml = xml.replace('<w:document ', '<w:document xmlns:m="http://schemas.openxmlformats.org/officeDocument/2006/math" ');
  zip.file('word/document.xml', xml);
  return zip.generateAsync({ type: 'base64', compression: 'DEFLATE' });
}
