// Lệnh bảng như Word: viền ô (có kiểu nét, độ dày, màu), nhân đôi hàng/cột, chọn hàng/cột/bảng, căn ô,
// phân bố đều cột/hàng, đặt chiều cao hàng, bề rộng cột.
// Viền lưu ở từng ô: borders = chuỗi các cạnh có kẻ (t r b l); pens = nét riêng của từng cạnh { t: "0.5|#000000|solid" }.
// Một cạnh chung được kẻ khi một trong hai ô có cạnh đó, nên bỏ hay đổi nét một cạnh thì làm cả cạnh đối diện của ô bên cạnh.
import type { Editor } from '@tiptap/core';
import type { Node as PMNode } from '@tiptap/pm/model';
import { CellSelection, TableMap } from '@tiptap/pm/tables';

export type BorderMode = 'all' | 'none' | 'outer' | 'inner' | 'top' | 'bottom' | 'left' | 'right';
type Rect = { left: number; top: number; right: number; bottom: number };
const SIDES = ['t', 'r', 'b', 'l'] as const;
const OPP: Record<string, string> = { t: 'b', b: 't', l: 'r', r: 'l' };

// ---------- Nét viền đang chọn (như "Pen" của Word) ----------
export interface Pen { w: number; c: string; s: 'solid' | 'dashed' | 'dotted' | 'dash-dotted' }
export const DEFAULT_PEN: Pen = { w: 0.5, c: '#000000', s: 'solid' };
export const penKey = (p: Pen) => `${p.w}|${p.c.toUpperCase()}|${p.s}`;
export const parsePen = (k?: string | null): Pen => {
  const [w, c, s] = String(k || '').split('|');
  return { w: Number(w) || DEFAULT_PEN.w, c: c || DEFAULT_PEN.c, s: (['solid', 'dashed', 'dotted', 'dash-dotted'].includes(s) ? s : 'solid') as Pen['s'] };
};
const isDefault = (p: Pen) => penKey(p) === penKey(DEFAULT_PEN);
let pen: Pen = { ...DEFAULT_PEN };
const listeners = new Set<() => void>();
export const getPen = () => pen;
export const setPen = (p: Partial<Pen>) => { pen = { ...pen, ...p }; listeners.forEach((f) => f()); };
export const onPen = (f: () => void) => { listeners.add(f); return () => { listeners.delete(f); }; };

// ---------- Tìm bảng và vùng ô đang chọn ----------
interface Ctx { table: PMNode; tablePos: number; tableStart: number; map: TableMap; rect: Rect }
export function tableCtx(editor: Editor): Ctx | null {
  const { state } = editor;
  const sel = state.selection;
  const $from = sel.$from;
  let d = $from.depth;
  while (d > 0 && $from.node(d).type.name !== 'table') d--;
  if (d <= 0) return null;
  const table = $from.node(d), tablePos = $from.before(d), tableStart = $from.start(d);
  const map = TableMap.get(table);
  let rect: Rect;
  if (sel instanceof CellSelection) rect = map.rectBetween(sel.$anchorCell.pos - tableStart, sel.$headCell.pos - tableStart);
  else {
    let cd = $from.depth;
    while (cd > d && !/^table(Cell|Header)$/.test($from.node(cd).type.name)) cd--;
    if (cd <= d) return null;
    rect = map.findCell($from.before(cd) - tableStart);
  }
  return { table, tablePos, tableStart, map, rect };
}

// Viền đang thấy của ô theo kiểu bảng cũ (để đổi sang kiểu theo từng ô mà bảng không đổi dáng).
function lookBorders(look: string, r: Rect, map: TableMap): string {
  if (look === 'none') return '';
  if (look === 'lines') return (r.top === 0 ? 't' : '') + 'b';
  if (look === 'outer') return (r.top === 0 ? 't' : '') + (r.right === map.width ? 'r' : '') + (r.bottom === map.height ? 'b' : '') + (r.left === 0 ? 'l' : '');
  return 'trbl';
}

// ---------- Viền ô ----------
export function setBorders(editor: Editor, mode: BorderMode): boolean {
  const ctx = tableCtx(editor);
  if (!ctx) return false;
  const { table, tablePos, tableStart, map, rect } = ctx;
  const look = table.attrs.look || 'grid';
  const cur = getPen();
  const cells = [...new Set(map.map)].map((pos) => {
    const r = map.findCell(pos), node = table.nodeAt(pos)!;
    const b = look === 'cells' && node.attrs.borders != null ? String(node.attrs.borders) : lookBorders(look, r, map);
    const p: Record<string, string> = { ...(node.attrs.pens || {}) };
    return { pos, r, node, s: new Set<string>(SIDES.filter((x) => b.includes(x))), p };
  });
  type C = (typeof cells)[number];
  const byPos = new Map(cells.map((c) => [c.pos, c]));
  const inside = (r: Rect) => r.left >= rect.left && r.right <= rect.right && r.top >= rect.top && r.bottom <= rect.bottom;
  const sel = cells.filter((c) => inside(c.r));
  const neighbors = (c: C, side: string) => {
    const out = new Set<number>();
    if (side === 't' && c.r.top > 0) for (let x = c.r.left; x < c.r.right; x++) out.add(map.map[(c.r.top - 1) * map.width + x]);
    if (side === 'b' && c.r.bottom < map.height) for (let x = c.r.left; x < c.r.right; x++) out.add(map.map[c.r.bottom * map.width + x]);
    if (side === 'l' && c.r.left > 0) for (let y = c.r.top; y < c.r.bottom; y++) out.add(map.map[y * map.width + c.r.left - 1]);
    if (side === 'r' && c.r.right < map.width) for (let y = c.r.top; y < c.r.bottom; y++) out.add(map.map[y * map.width + c.r.right]);
    return [...out].map((p) => byPos.get(p)!).filter(Boolean);
  };
  const setPenOf = (c: C, side: string) => { if (isDefault(cur)) delete c.p[side]; else c.p[side] = penKey(cur); };
  const add = (c: C, side: string) => {
    c.s.add(side); setPenOf(c, side);
    // Cạnh chung: ô bên cạnh đang kẻ cạnh đối diện thì đổi nét theo, tránh hai nét chồng lên nhau.
    for (const n of neighbors(c, side)) if (n.s.has(OPP[side])) setPenOf(n, OPP[side]);
  };
  const remove = (c: C, side: string) => { c.s.delete(side); delete c.p[side]; for (const n of neighbors(c, side)) { n.s.delete(OPP[side]); delete n.p[OPP[side]]; } };
  const onEdge = (c: C, side: string) => (side === 't' ? c.r.top === rect.top : side === 'b' ? c.r.bottom === rect.bottom : side === 'l' ? c.r.left === rect.left : c.r.right === rect.right);
  if (mode === 'all') sel.forEach((c) => SIDES.forEach((x) => add(c, x)));
  else if (mode === 'none') sel.forEach((c) => SIDES.forEach((x) => remove(c, x)));
  else if (mode === 'outer') sel.forEach((c) => SIDES.forEach((x) => { if (onEdge(c, x)) add(c, x); }));
  else if (mode === 'inner') sel.forEach((c) => SIDES.forEach((x) => { if (!onEdge(c, x)) add(c, x); }));
  else {
    const side = { top: 't', bottom: 'b', left: 'l', right: 'r' }[mode];
    // Bật/tắt cạnh ở mép vùng chọn: đã có đủ với đúng nét đang chọn thì bỏ; chưa có hoặc khác nét thì kẻ bằng nét đang chọn.
    const edge = sel.filter((c) => onEdge(c, side));
    const same = (c: C) => (c.s.has(side) && (c.p[side] || penKey(DEFAULT_PEN)) === penKey(cur)) || neighbors(c, side).some((n) => n.s.has(OPP[side]) && (n.p[OPP[side]] || penKey(DEFAULT_PEN)) === penKey(cur));
    const all = edge.length > 0 && edge.every(same);
    edge.forEach((c) => (all ? remove(c, side) : add(c, side)));
  }
  const tr = editor.state.tr;
  if (look !== 'cells') tr.setNodeMarkup(tablePos, undefined, { ...table.attrs, look: 'cells', pad: table.attrs.pad || [0.25, 0.08] });
  for (const c of cells) {
    const b = SIDES.filter((x) => c.s.has(x)).join('');
    for (const k of Object.keys(c.p)) if (!c.s.has(k)) delete c.p[k];
    const pens = Object.keys(c.p).length ? c.p : null;
    if (look === 'cells' && b === String(c.node.attrs.borders ?? '') && JSON.stringify(pens) === JSON.stringify(c.node.attrs.pens || null)) continue;
    tr.setNodeMarkup(tableStart + c.pos, undefined, { ...c.node.attrs, borders: b, pens });
  }
  editor.view.dispatch(tr);
  return true;
}

// ---------- Chọn hàng, cột, cả bảng ----------
export function selectCells(editor: Editor, what: 'row' | 'column' | 'table'): boolean {
  const ctx = tableCtx(editor);
  if (!ctx) return false;
  const { map, rect, tableStart } = ctx;
  const doc = editor.state.doc;
  const at = (r: number, c: number) => doc.resolve(tableStart + map.map[r * map.width + c]);
  const [r0, c0, r1, c1] = what === 'row' ? [rect.top, 0, rect.bottom - 1, map.width - 1] : what === 'column' ? [0, rect.left, map.height - 1, rect.right - 1] : [0, 0, map.height - 1, map.width - 1];
  editor.view.dispatch(editor.state.tr.setSelection(new CellSelection(at(r0, c0), at(r1, c1))));
  editor.view.focus();
  return true;
}

// ---------- Nhân đôi hàng, cột ----------
// Hàng có ô gộp dọc (hoặc ô hàng trên gộp xuống) thì chèn hàng trống thay vì nhân đôi, kẻo hỏng cấu trúc bảng.
export function duplicateRow(editor: Editor): 'ok' | 'empty' | false {
  const ctx = tableCtx(editor);
  if (!ctx) return false;
  const { table, tablePos, map, rect } = ctx;
  const r = rect.bottom - 1;
  const spans = [...new Set(map.map.slice(r * map.width, (r + 1) * map.width))].some((p) => { const cr = map.findCell(p); return cr.top !== r || cr.bottom !== r + 1; });
  if (spans) { editor.chain().focus().addRowAfter().run(); return 'empty'; }
  let pos = tablePos + 1;
  for (let i = 0; i <= r; i++) pos += table.child(i).nodeSize;
  const row = table.child(r);
  editor.view.dispatch(editor.state.tr.insert(pos, row.type.create(row.attrs, row.content, row.marks)));
  return 'ok';
}
export function duplicateColumn(editor: Editor): 'ok' | 'empty' | false {
  const ctx = tableCtx(editor);
  if (!ctx) return false;
  const { table, tableStart, map, rect } = ctx;
  const c = rect.right - 1;
  const cellsInCol = [...new Set(Array.from({ length: map.height }, (_, r) => map.map[r * map.width + c]))];
  if (cellsInCol.some((p) => { const cr = map.findCell(p); return cr.left !== c || cr.right !== c + 1; })) { editor.chain().focus().addColumnAfter().run(); return 'empty'; }
  const tr = editor.state.tr;
  // Chèn từ dưới lên để vị trí các ô phía trên không bị dời.
  for (const p of [...cellsInCol].sort((a, b) => b - a)) {
    const cell = table.nodeAt(p)!;
    tr.insert(tableStart + p + cell.nodeSize, cell.type.create(cell.attrs, cell.content, cell.marks));
  }
  editor.view.dispatch(tr);
  return 'ok';
}

// ---------- Căn ô (9 vị trí), chiều cao hàng, bề rộng cột, phân bố đều ----------
export function alignCells(editor: Editor, h: 'left' | 'center' | 'right', v: 'top' | 'horizon' | 'bottom') {
  editor.chain().focus().setCellAttribute('halign', h).setCellAttribute('valign', v).run();
}
const colWidthsOf = (table: PMNode, map: TableMap): (number | null)[] => {
  const out: (number | null)[] = [];
  for (let c = 0; c < map.width; c++) {
    out[c] = null;
    for (let r = 0; r < map.height && out[c] == null; r++) {
      const p = map.map[r * map.width + c];
      const cr = map.findCell(p);
      const w = table.nodeAt(p)?.attrs.colwidth?.[c - cr.left];
      if (w) out[c] = w;
    }
  }
  return out;
};
// Đặt bề rộng (px) cho một số cột; mọi ô phủ cột đó cập nhật colwidth.
function setColWidths(editor: Editor, ctx: Ctx, next: Map<number, number | null>) {
  const { table, tableStart, map } = ctx;
  const tr = editor.state.tr;
  for (const p of new Set(map.map)) {
    const cr = map.findCell(p);
    if (![...next.keys()].some((k) => k >= cr.left && k < cr.right)) continue;
    const cell = table.nodeAt(p)!;
    const span = cr.right - cr.left;
    const cw = (cell.attrs.colwidth || Array(span).fill(null)).slice();
    for (const [k, v] of next) if (k >= cr.left && k < cr.right) cw[k - cr.left] = v;
    tr.setNodeMarkup(tableStart + p, undefined, { ...cell.attrs, colwidth: cw.every((x: number | null) => x == null) ? null : cw.map((x: number | null) => x ?? 0) });
  }
  editor.view.dispatch(tr);
}
const CM = 37.795;
export function setColumnWidth(editor: Editor, cm: number): boolean {
  const ctx = tableCtx(editor);
  if (!ctx || !(cm > 0)) return false;
  const next = new Map<number, number | null>();
  for (let c = ctx.rect.left; c < ctx.rect.right; c++) next.set(c, Math.round(cm * CM * 10) / 10);
  setColWidths(editor, ctx, next);
  return true;
}
// Phân bố đều các cột đang chọn (chọn một ô thì cả bảng): tổng bề rộng giữ nguyên.
export function distributeColumns(editor: Editor): boolean {
  const ctx = tableCtx(editor);
  if (!ctx) return false;
  const { table, map } = ctx;
  const one = ctx.rect.right - ctx.rect.left === 1;
  const [a, b] = one ? [0, map.width] : [ctx.rect.left, ctx.rect.right];
  const ws = colWidthsOf(table, map);
  const next = new Map<number, number | null>();
  if (ws.slice(a, b).every((w) => w)) {
    const each = Math.round((ws.slice(a, b).reduce((x, y) => x! + y!, 0)! / (b - a)) * 10) / 10;
    for (let c = a; c < b; c++) next.set(c, each);
  } else for (let c = a; c < b; c++) next.set(c, null); // bảng tự giãn: bỏ bề rộng riêng, các cột chia đều
  setColWidths(editor, ctx, next);
  return true;
}
// Chiều cao tối thiểu (cm) cho các hàng đang chọn; null bỏ đặt riêng.
export function setRowHeight(editor: Editor, cm: number | null): boolean {
  const ctx = tableCtx(editor);
  if (!ctx) return false;
  const { table, tablePos, rect } = ctx;
  const tr = editor.state.tr;
  let pos = tablePos + 1;
  for (let i = 0; i < table.childCount; i++) {
    const row = table.child(i);
    if (i >= rect.top && i < rect.bottom) tr.setNodeMarkup(pos, undefined, { ...row.attrs, minHeight: cm && cm > 0 ? Math.round(cm * 100) / 100 : null });
    pos += row.nodeSize;
  }
  editor.view.dispatch(tr);
  return true;
}
// Phân bố đều các hàng đang chọn (chọn một ô thì cả bảng): mọi hàng cao bằng hàng cao nhất như Word.
export function distributeRows(editor: Editor): boolean {
  const ctx = tableCtx(editor);
  if (!ctx) return false;
  const { table, tablePos, rect } = ctx;
  const one = rect.bottom - rect.top === 1;
  const [a, b] = one ? [0, table.childCount] : [rect.top, rect.bottom];
  let pos = tablePos + 1;
  const hs: { pos: number; h: number }[] = [];
  for (let i = 0; i < table.childCount; i++) {
    const row = table.child(i);
    if (i >= a && i < b) {
      const el = editor.view.nodeDOM(pos) as HTMLElement | null;
      const k = el && el.offsetHeight ? el.getBoundingClientRect().height / el.offsetHeight : 1;
      hs.push({ pos, h: el ? el.getBoundingClientRect().height / k : 0 });
    }
    pos += row.nodeSize;
  }
  const h = Math.max(...hs.map((x) => x.h));
  if (!(h > 0)) return false;
  const tr = editor.state.tr;
  for (const x of hs) { const row = tr.doc.nodeAt(x.pos)!; tr.setNodeMarkup(x.pos, undefined, { ...row.attrs, minHeight: Math.round((h / CM) * 100) / 100 }); }
  editor.view.dispatch(tr);
  return true;
}
// Giá trị đang có của ô/hàng/cột đầu vùng chọn (cho ô nhập trong khung Thuộc tính).
export function currentSizes(editor: Editor): { rowCm: number | null; colCm: number | null } | null {
  const ctx = tableCtx(editor);
  if (!ctx) return null;
  const row = ctx.table.child(ctx.rect.top);
  const w = colWidthsOf(ctx.table, ctx.map)[ctx.rect.left];
  return { rowCm: row.attrs.minHeight ?? null, colCm: w ? Math.round((w / CM) * 100) / 100 : null };
}

export const isTable = (n?: PMNode | null) => n?.type.name === 'table';
