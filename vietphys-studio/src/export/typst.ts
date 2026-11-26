// Sinh mã Typst theo cấu trúc vietphys từ tài liệu trong trình soạn thảo.
import G from '../gen.ts';
import { mathTypst, sanitizeTypst } from '../math/convert.ts';
import type { PMNode, GenState, Figure } from '../types.ts';

const q = (s: string) => '"' + String(s).replace(/\\/g, '\\\\').replace(/"/g, '\\"').replace(/\n/g, ' ') + '"';

// Kết thúc lời gọi hàm trong văn bản; đổi thành ";" khi kí tự sau có thể bị hiểu là đối số.
const END = '';
const settle = (s: string) => s.replace(/(?=[([.;])/g, ';').replace(//g, '');

// Chú thích là chữ thường, riêng phần $…$ được giữ làm công thức.
export const captionMarkup = (t: string) => t.split(/(\$[^$]+\$)/).map((x) => (x.length > 2 && x[0] === '$' && x.endsWith('$') ? '$' + sanitizeTypst(x.slice(1, -1)) + '$' : escapeText(x))).join('');

export function escapeText(text: string): string {
  return text
    .replace(/[\\#$*_`<>@~[\]]/g, '\\$&')
    .replace(/\/(?=[/*])/g, '\\/')
    .replace(/\.{3,}/g, (m) => m.replace(/\./g, '\\.'))
    .replace(/-{2,}/g, (m) => m.replace(/-/g, '\\-'))
    .replace(/ /g, '~')
    .replace(/ {2,}/g, (m) => ' ' + '~'.repeat(m.length - 1));
}
// Kí tự đầu dòng có nghĩa đặc biệt trong Typst: = - + / 1.
const guardLineStart = (s: string) => s.replace(/^(\s*)([=+\-/])/, '$1\\$2').replace(/^(\s*\d+)\./, '$1\\.');

// Màu dán từ Word/web có thể là tên (red), rgb() hay rgba(): đưa hết về #RRGGBB.
let colorCtx: CanvasRenderingContext2D | null = null;
export function hexColor(c: string): string {
  if (/^#[0-9a-f]{6}$/i.test(c)) return c.toUpperCase();
  const m = /^rgba?\((\d+)[,\s]+(\d+)[,\s]+(\d+)/.exec(c);
  if (m) return '#' + [m[1], m[2], m[3]].map((x) => Number(x).toString(16).padStart(2, '0')).join('').toUpperCase();
  colorCtx = colorCtx || document.createElement('canvas').getContext('2d');
  colorCtx!.fillStyle = '#333333';
  colorCtx!.fillStyle = c;
  return String(colorCtx!.fillStyle).slice(0, 7).toUpperCase();
}
const color = (c: string) => `rgb(${q(hexColor(c))})`;
const pt = (size: string) => {
  const m = /^([\d.]+)(pt|px)?$/.exec(size);
  return m ? (m[2] === 'px' ? Number(m[1]) * 0.75 : Number(m[1])) + 'pt' : '12pt';
};

// Mã CeTZ của bảng vẽ là một tệp Typst riêng; đổi thành biểu thức { … } để hàm và cỡ chữ của hình không lọt ra tài liệu.
export function drawExpr(code: string, scale = 1): string {
  const body = code.split('\n').filter((l) => !/^#set page\(/.test(l)).map((l) => l.replace(/^#/, '')).join('\n').replace(/\n{2,}/g, '\n').trim();
  return scale && scale !== 1 ? `scale(${Math.round(scale * 100)}%, reflow: true, {\n${body}\n})` : `{\n${body}\n}`;
}
// Hình trong cột hẹp được thu vừa cột.
const fitted = (expr: string) => `layout(size => {\n  let fig = ${expr}\n  let w = measure(fig).width\n  if w > size.width { scale(size.width / w * 100%, reflow: true, fig) } else { fig }\n})`;

// Khung nhấn và ví dụ có lời giải: mẫu của tài liệu ôn tập (thanh màu bên trái, tiêu đề in đậm cùng dòng).
export const CALLOUTS: Record<string, { label: string; title: string; color: string }> = {
  require: { label: 'Yêu cầu cần đạt', title: 'Yêu cầu cần đạt.', color: '#1F7A4D' },
  remember: { label: 'Ghi nhớ (khung)', title: 'Ghi nhớ.', color: 'theme' },
  mistake: { label: 'Lỗi thường gặp', title: 'Lỗi thường gặp.', color: '#CF373D' },
  callout: { label: 'Khung nhấn', title: 'Chú ý.', color: '#C2410C' },
};
const calloutColor = (a: any) => { const c = a.color || CALLOUTS[a.kind]?.color || 'theme'; return c === 'theme' ? 'auto' : color(c); };
const HELP_KHUNG = `#let vps-khung(tieu-de, mau, body) = context {
  let c = if mau == auto { vp-theme-color.get() } else { mau }
  block(width: 100%, breakable: true, fill: c.lighten(93%), stroke: (left: 3pt + c), inset: (x: 10pt, y: 7pt), above: 9pt, below: 9pt)[#if tieu-de != none [#text(fill: c, weight: "bold", tieu-de) #h(3pt)]#body]
}
`;
const HELP_VI_DU = `#let vps-vi-du-dem = counter("vps-vi-du")
#let vps-vi-du(so, de, loi-giai, nhan: "Ví dụ", hien: true) = {
  vps-vi-du-dem.step()
  context {
    let c = vp-theme-color.get()
    let ten = if so == none { vps-vi-du-dem.display() } else { so }
    block(width: 100%, breakable: true, above: 11pt, below: 5pt)[#text(fill: c, weight: "bold")[#nhan #ten.] #de]
    if hien { block(width: 100%, breakable: true, fill: c.lighten(94%), stroke: (left: 2.5pt + c.lighten(35%)), inset: (x: 10pt, y: 7pt), below: 10pt)[#text(fill: c, weight: "bold")[Lời giải.] #loi-giai] }
  }
}
`;

export interface TypstOptions { assetPath?: (id: string) => string; markers?: boolean; skip?: Map<number, string> }

class Writer {
  constructor(private opts: TypstOptions) {}

  inline(nodes: PMNode[] = []): string {
    let out = '';
    for (const n of nodes) {
      if (n.type === 'text') out += this.marked(escapeText(n.text || ''), n.marks || []);
      else if (n.type === 'mathInline') { const m = mathTypst(n.attrs as any); if (m) out += '$' + m + '$'; }
      else if (n.type === 'hardBreak') out += ' \\ ';
    }
    return out;
  }

  private marked(text: string, marks: NonNullable<PMNode['marks']>): string {
    // Khoảng trắng ở rìa đặt ngoài dấu nhấn để Typst ngắt dòng bình thường.
    const lead = /^\s*/.exec(text)![0];
    const trail = text.length > lead.length ? /\s*$/.exec(text)![0] : '';
    let body = text.slice(lead.length, text.length - trail.length);
    if (!body) return text;
    if (marks.length) body = guardLineStart(body);
    for (const m of marks) {
      const a: any = m.attrs || {};
      switch (m.type) {
        case 'bold': body = `#strong[${body}]${END}`; break;
        case 'italic': body = `#emph[${body}]${END}`; break;
        case 'underline': body = `#underline[${body}]${END}`; break;
        case 'strike': body = `#strike[${body}]${END}`; break;
        case 'superscript': body = `#super[${body}]${END}`; break;
        case 'subscript': body = `#sub[${body}]${END}`; break;
        case 'badge': body = `#vp-badge(fill: ${color(a.color || '#c2410c')})[${body}]${END}`; break;
        case 'highlight': body = `#highlight(fill: ${color(a.color || '#FFF3A3')})[${body}]${END}`; break;
        case 'link': body = `#link(${q(a.href || '')})[${body}]${END}`; break;
        case 'textStyle': {
          const args = [a.color && 'fill: ' + color(a.color), a.fontSize && 'size: ' + pt(a.fontSize), a.fontFamily && 'font: ' + q(a.fontFamily)].filter(Boolean);
          if (args.length) body = `#text(${args.join(', ')})[${body}]${END}`;
          break;
        }
      }
    }
    return lead + body + trail;
  }

  asset(id: string): string { return q(this.opts.assetPath ? this.opts.assetPath(id) : 'assets/' + id); }

  // Biểu thức (chế độ code) cho một hình.
  figureExpr(f: Figure, full = false): string {
    if (f.kind === 'image') return f.asset ? (f.natural ? `image(${this.asset(f.asset)})` : `image(${this.asset(f.asset)}, width: ${full ? 100 : f.width || 60}%)`) : 'box()';
    if (f.kind === 'draw') { const e = drawExpr(f.code || '', f.scale); return full ? fitted(e) : e; }
    if (f.kind === 'cetz') return (full ? fitted : (x: string) => x)(`vp-canvas(length: ${f.scale || 1}cm, {\n  import vp-draw.draw: *\n  import vp-draw: *\n${f.code || ''}\n})`);
    return `[\n${f.code || ''}\n]`;
  }

  figure(a: any): string {
    if (a.kind === 'typst') return a.caption && a.code ? `#align(${a.align || 'center'}, vp-figure([${a.code}], caption: [${captionMarkup(a.caption)}]))` : a.code || '';
    const expr = this.figureExpr(a);
    if (a.kind === 'image' && !a.asset) return '';
    const caption = a.caption ? `, caption: [${captionMarkup(a.caption)}]` : '';
    if (!caption) return `#align(${a.align || 'center'}, ${expr})`;
    return `#align(${a.align || 'center'}, vp-figure(${expr}${caption}${a.numbered ? ', numbering: "1"' : ''}))`;
  }

  list(n: PMNode): string {
    const ordered = n.type === 'orderedList';
    const items = (n.content || []).map((li) => `[${this.blocks(li.content || [])}]`);
    const args: string[] = [];
    if (ordered) {
      if (n.attrs?.style && n.attrs.style !== '1.') args.push('numbering: ' + q(n.attrs.style));
      if ((n.attrs?.start ?? 1) > 1) args.push('start: ' + n.attrs!.start);
    }
    return `#${ordered ? 'enum' : 'list'}(\n  ${[...args, ...items].join(',\n  ')},\n)`;
  }

  table(n: PMNode): string {
    const rows = n.content || [];
    if (!rows.length) return '';
    const first = rows[0].content || [];
    const cols: (number | null)[] = [];
    for (const c of first) {
      const w: number[] | null = c.attrs?.colwidth || null;
      for (let i = 0; i < (c.attrs?.colspan || 1); i++) cols.push(w && w[i] ? w[i] : null);
    }
    const known = cols.filter((x): x is number => !!x);
    const avg = known.length ? known.reduce((a, b) => a + b, 0) / known.length : 100;
    const widths = cols.map((c) => `${Math.round(((c || avg) / avg) * 100) / 100}fr`);
    const theme = n.attrs?.look === 'theme';
    const hasHead = (rows[0].content || []).every((c) => c.type === 'tableHeader');
    const cells: string[] = [];
    rows.forEach((r, ri) => (r.content || []).forEach((c) => {
      const a: string[] = [];
      if ((c.attrs?.colspan ?? 1) > 1) a.push('colspan: ' + c.attrs!.colspan);
      if ((c.attrs?.rowspan ?? 1) > 1) a.push('rowspan: ' + c.attrs!.rowspan);
      const header = c.type === 'tableHeader';
      if (header && !theme) a.push('fill: luma(240)');
      const body = this.blocks(c.content || []);
      const style = header ? (theme ? '#set text(weight: "bold", fill: white)\n' : '#set text(weight: "bold")\n') : '';
      const cell = a.length ? `table.cell(${a.join(', ')})[${style}${body}]` : `[${style}${body}]`;
      cells.push(theme && hasHead && ri === 0 ? '\u0000' + cell : cell);
    }));
    if (theme) {
      // Bảng màu: hàng tiêu đề nền màu chủ đạo, các hàng chẵn nền nhạt, tiêu đề lặp lại khi sang trang.
      const head = cells.filter((x) => x[0] === '\u0000').map((x) => x.slice(1)), rest = cells.filter((x) => x[0] !== '\u0000');
      return `#context {\n  let c = vp-theme-color.get()\n  set par(justify: false)\n  table(\n  columns: (${widths.join(', ')},),\n  align: horizon${n.attrs?.center ? ' + center' : ''},\n  inset: (x: 6pt, y: 5pt),\n  stroke: 0.4pt + luma(75%),\n  fill: (x, y) => if y == 0 and ${head.length > 0} { c } else if calc.even(y) { c.lighten(95%) },\n  ${head.length ? `table.header(${head.join(', ')}),\n  ` : ''}${rest.join(',\n  ')},\n)\n}`;
    }
    return `#table(\n  columns: (${widths.join(', ')},),\n  align: horizon${n.attrs?.center ? ' + center' : ''},\n  inset: ${n.attrs?.look === 'none' ? '(x: 0pt, y: 3pt)' : '7pt'},\n  stroke: ${n.attrs?.look === 'none' ? 'none' : '0.5pt + luma(150)'},\n  column-gutter: ${n.attrs?.look === 'none' ? '8pt' : '0pt'},\n  ${cells.join(',\n  ')},\n)`;
  }

  question(n: PMNode): string {
    const a: any = n.attrs || {};
    const kids = n.content || [];
    const part = (t: string) => kids.filter((k) => k.type === t);
    const body = (k?: PMNode) => (k ? this.blocks(k.content || []).trim() : '');
    // Phương án nằm trong một dòng của vp-question: hình phải là hộp trong dòng, không căn giữa theo khối.
    const item = (k: PMNode) => settle((k.content || []).filter((c) => !isEmpty(c)).map((c) => (c.type === 'figure' && c.attrs?.kind !== 'typst' ? `#box(baseline: 100% - 1em, ${this.figureExpr(c.attrs as any)})${END}` : this.block(c))).join(' ')).trim();
    const args: string[] = [`[${body(part('qStem')[0])}]`, `type: ${q(a.qtype)}`];
    const arr = (items: string[]) => `(\n    ${items.join(',\n    ')},\n  )`;
    if (a.qtype === 'mcq') {
      const opts = part('qOption');
      args.push('options: ' + arr(opts.map((o) => `[${item(o)}]`)));
      const i = opts.findIndex((o) => o.attrs?.correct);
      if (i >= 0) args.push(`ans: "${String.fromCharCode(65 + i)}"`);
    } else if (a.qtype === 'tf') {
      const st = part('qStatement');
      args.push('statements: ' + arr(st.map((s) => `[${item(s)}]`)));
      if (st.some((s) => s.attrs?.value)) args.push(`ans-tf: (${st.map((s) => q(s.attrs?.value || '')).join(', ')},)`);
    } else if (a.ans) {
      args.push(a.qtype === 'short' ? `ans: ${q(a.ans)}` : `ans: [${escapeText(a.ans)}]`);
    }
    if (a.qtype === 'short' && a.boxes && a.boxes !== 4) args.push('short-boxes: ' + a.boxes);
    if (a.level) args.push(`level: ${q(a.level)}`);
    if (a.source) args.push(`source: [${escapeText(a.source)}]`);
    if (a.points) args.push(`points: [${escapeText(a.points)}]`);
    if (a.prefix != null && a.prefix !== '') args.push(`prefix: ${q(a.prefix)}`);
    if (a.lines != null && a.lines !== '') args.push('lines: ' + Number(a.lines));
    if (a.keepTogether) args.push('breakable: false');
    if (a.fig) {
      args.push('image: ' + this.figureExpr(a.fig, true));
      if (a.imageSide && a.imageSide !== 'right') args.push(`image-side: ${q(a.imageSide)}`);
      if (a.imageSide === 'bottom') args[args.findIndex((x) => x.startsWith('image: '))] = 'image: ' + this.figureExpr(a.fig);
      else if (a.imageRatio) args.push('image-ratio: ' + a.imageRatio);
      if (a.imageScope === 'full') args.push('image-scope: "full"');
    }
    const sol = part('qSolution')[0];
    const solBody = body(sol);
    if (solBody) args.push(`sol: [\n${solBody}\n  ]`);
    return `#vp-question(\n  ${args.join(',\n  ')},\n)`;
  }

  block(n: PMNode): string {
    const a: any = n.attrs || {};
    switch (n.type) {
      case 'paragraph': {
        const body = guardLineStart(this.inline(n.content).replace(/^ +/, (m) => '~'.repeat(m.length)));
        if (!body.trim()) return '';
        return a.textAlign && a.textAlign !== 'left' && a.textAlign !== 'justify' ? `#align(${a.textAlign})[${body}]` : body;
      }
      case 'heading': {
        const body = this.inline(n.content);
        if (!body.trim()) return '';
        const h = '='.repeat(a.level || 1) + ' ' + body.replace(/ \\ /g, ' ');
        return a.textAlign === 'center' ? `#align(center)[\n${h}\n]` : h;
      }
      case 'bulletList': case 'orderedList': return this.list(n);
      case 'mathBlock': { const m = mathTypst(a); return m ? `$ ${m} $` : ''; }
      case 'figure': return this.figure(a);
      case 'table': return this.table(n);
      case 'horizontalRule': return '#line(length: 100%, stroke: 0.6pt + luma(150))';
      case 'pageBreak': return '#pagebreak(weak: true)';
      case 'columns': {
        const cols = n.content || [];
        return `#grid(\n  columns: ${a.spec || `(${cols.map(() => '1fr').join(', ')},)`},\n  column-gutter: 14pt,\n  ${cols.map((c) => `[${this.blocks(c.content || [])}]`).join(',\n  ')},\n)`;
      }
      case 'vpChapter': {
        const num = a.num === '' || a.num == null ? [] : [/^\d+$/.test(a.num) ? 'num: ' + a.num : 'num: ' + q(a.num)];
        const args = [...num, 'title: ' + q(a.title || '')];
        if (a.style === 'workbook') return `#vp-workbook-chapter(${args.join(', ')})`;
        if (a.style && a.style !== 'chap_modern') args.push('style: ' + q(a.style));
        return `#vp-chapter(${args.join(', ')})`;
      }
      case 'vpLesson': {
        const num = a.num === '' || a.num == null ? [] : [/^\d+$/.test(a.num) ? 'num: ' + a.num : 'num: ' + q(a.num)];
        const args = [...num, 'title: ' + q(a.title || '')];
        if (a.subtitle) args.push('subtitle: ' + q(a.subtitle));
        if (a.style === 'workbook') { if (a.tabText && a.tabText !== 'BÀI') args.push('tab-text: ' + q(a.tabText)); return `#vp-workbook-lesson(${args.join(', ')})`; }
        if (a.style && a.style !== 'less_modern') args.push('style: ' + q(a.style));
        if (a.tabText && a.tabText !== 'BÀI HỌC') args.push('tab-text: ' + q(a.tabText));
        return `#vp-lesson(${args.join(', ')})`;
      }
      case 'vpSection': return a.variant === 'part' ? `#vp-section([${this.inline(n.content)}], size: 10.5pt, color: ${color(a.color || '#c2410c')}, before: 10pt, after: 6pt)` : `#vp-section([${this.inline(n.content)}]${a.color ? ', color: ' + color(a.color) : ''})`;
      case 'vpInstructions': return `#vp-instructions(${a.reset ? 'reset: true' : ''})[${this.inline(n.content)}]`;
      case 'vpBox': {
        const body = this.blocks(n.content || []);
        if (a.kind === 'sticky') return `#vp-note(title: ${q(a.title || 'Ghi nhớ')})[\n${body}\n]`;
        if (CALLOUTS[a.kind]) return `#vps-khung(${a.title ? `[${escapeText(a.title)}]` : 'none'}, ${calloutColor(a)})[\n${body}\n]`;
        return `#vp-knowledge-box(\n  type: ${q(a.kind)},\n  title: ${q(a.title || '')},\n  content: [\n${body}\n  ],\n)`;
      }
      case 'vpQuestion': return this.question(n);
      case 'vpExample': {
        const part = (t: string) => this.blocks((n.content || []).find((k) => k.type === t)?.content || []).trim();
        const args = [a.num ? `[${escapeText(a.num)}]` : 'none', `[${part('exStem')}]`, `[\n${part('exSolution')}\n]`];
        if (a.label && a.label !== 'Ví dụ') args.push('nhan: ' + q(a.label));
        if (a.show === 'teacher') args.push('hien: la-gv');
        return `#vps-vi-du(\n  ${args.join(',\n  ')},\n)`;
      }
      case 'vpKeys': return `#vp-print-keys(${a.scope && a.scope !== 'all' ? 'scope: ' + q(a.scope) : ''})`;
      case 'vpSolutions': return `#vp-print-solutions(${a.scope && a.scope !== 'all' ? 'scope: ' + q(a.scope) : ''})`;
      default: return n.content ? this.blocks(n.content) : '';
    }
  }

  // Mỗi dòng trống người dùng gõ là một dòng thật; chỉ bỏ các dòng trống ở cuối.
  blocks(nodes: PMNode[]): string {
    let last = nodes.length;
    while (last > 0 && isEmpty(nodes[last - 1])) last--;
    const out = nodes.slice(0, last).map((n) => (isEmpty(n) ? '~' : this.block(n))).filter(Boolean);
    return settle(out.join('\n\n'));
  }
}
const isEmpty = (n?: PMNode) => !!n && n.type === 'paragraph' && !(n.content || []).length;

export interface BodyResult { body: string; ranges: { index: number; from: number; to: number }[] }

// Sinh phần thân; ghi lại dòng của từng khối gốc để dò lỗi biên dịch về đúng khối.
export function documentBody(doc: PMNode, opts: TypstOptions = {}): BodyResult {
  const w = new Writer(opts);
  const lines: string[] = [];
  const ranges: BodyResult['ranges'] = [];
  const nodes = doc.content || [];
  let last = nodes.length;
  while (last > 0 && isEmpty(nodes[last - 1])) last--;
  nodes.slice(0, last).forEach((n, index) => {
    const skipped = opts.skip?.get(index);
    const s = skipped != null
      ? `#block(width: 100%, inset: 8pt, radius: 4pt, stroke: 1pt + rgb("#DC2626"), fill: rgb("#FEF2F2"))[#text(fill: rgb("#B91C1C"), size: 10pt)[Khối bị lỗi: ${escapeText(skipped)}]]`
      : isEmpty(n) ? '~' : settle(w.block(n));
    if (!s) return;
    if (opts.markers) lines.push(`#metadata(${index}) <vps>`, '');
    const from = lines.length + 1;
    lines.push(...s.split('\n'));
    ranges.push({ index, from, to: lines.length });
    lines.push('');
  });
  if (opts.markers) lines.push('#metadata(-1) <vps>', '');
  return { body: lines.join('\n'), ranges };
}

export interface SourceResult { source: string; blockAtLine: (line: number) => number | null }

export function documentSource(state: GenState, doc: PMNode, opts: TypstOptions = {}): SourceResult {
  // Bản học sinh/giáo viên luôn điều khiển bằng --input gv=true|false.
  const s = G.clone(state);
  s.teacher = true; s.teacherKey = 'gv'; s.importMode = 'local';
  s.start.chapter.style = 'none'; s.start.lesson.style = 'none';
  const { body, ranges } = documentBody(doc, opts);
  const helpers = (/#vps-khung\(/.test(body) ? HELP_KHUNG : '') + (/#vps-vi-du\(/.test(body) ? HELP_VI_DU : '');
  const source: string = G.generate(s, { body: helpers + '//@body\n' + body });
  const offset = source.split('\n').indexOf('//@body') + 1;
  return {
    source: source.replace('//@body\n', '//@body\n'),
    blockAtLine: (line) => {
      const l = line - offset;
      return ranges.find((r) => l >= r.from && l <= r.to)?.index ?? null;
    },
  };
}

export { Writer };
