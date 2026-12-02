// Kéo đường kẻ dọc giữa hai cột như Word: cột bên trái rộng ra bao nhiêu thì cột bên phải hẹp lại bấy nhiêu,
// bề rộng cả bảng giữ nguyên (prosemirror-tables chỉ đổi một cột nên bảng phình ra, tràn lề).
// Kéo mép phải ngoài cùng thì bảng rộng/hẹp lại như Word.
import { Extension } from '@tiptap/core';
import type { Node as PMNode } from '@tiptap/pm/model';
import { Plugin, type Transaction } from '@tiptap/pm/state';
import type { EditorView } from '@tiptap/pm/view';
import { TableMap } from '@tiptap/pm/tables';

const MIN = 4; // px, cột hẹp nhất còn giữ

function widths(table: PMNode): (number | null)[] {
  const map = TableMap.get(table);
  const out: (number | null)[] = [];
  for (let c = 0; c < map.width; c++) {
    out[c] = null;
    for (let r = 0; r < map.height; r++) {
      const pos = map.map[r * map.width + c];
      const cell = table.nodeAt(pos);
      const rect = map.findCell(pos);
      const w = cell?.attrs.colwidth?.[c - rect.left];
      if (w) { out[c] = w; break; }
    }
  }
  return out;
}

// Đặt lại bề rộng các cột (chỉ số → px) cho mọi ô phủ cột đó.
function setWidths(tr: Transaction, tablePos: number, table: PMNode, next: Map<number, number>) {
  const map = TableMap.get(table);
  const done = new Set<number>();
  for (let r = 0; r < map.height; r++) {
    for (let c = 0; c < map.width; c++) {
      const pos = map.map[r * map.width + c];
      if (done.has(pos)) continue;
      done.add(pos);
      const cell = table.nodeAt(pos)!;
      const rect = map.findCell(pos);
      const span = rect.right - rect.left;
      if (![...next.keys()].some((k) => k >= rect.left && k < rect.right)) continue;
      const cw = (cell.attrs.colwidth || Array(span).fill(0)).slice();
      for (const [k, v] of next) if (k >= rect.left && k < rect.right) cw[k - rect.left] = v;
      tr.setNodeMarkup(tablePos + 1 + pos, undefined, { ...cell.attrs, colwidth: cw });
    }
  }
}

// Kéo đường kẻ dọc như Word: mọi ô có cạnh nằm trên đường kẻ đó (lệch dưới TOL) dời theo, các ô khác giữ nguyên bề rộng;
// sau đó tính lại lưới cột từ cạnh của mọi ô (số cột gộp, bề rộng từng cột). Ô bên cạnh không co quá MIN.
const TOL = 1; // px: chỉ các cạnh thẳng hàng thật sự (như Word) mới dời cùng nhau

function startDrag(view: EditorView, event: MouseEvent): boolean {
  if (event.button !== 0) return false;
  const td = (event.target as HTMLElement)?.closest?.('td, th') as HTMLElement | null;
  const tableEl = td?.closest('table') as HTMLTableElement | null;
  if (!td || !tableEl || !view.dom.contains(td)) return false;
  const r = td.getBoundingClientRect();
  const nearRight = Math.abs(event.clientX - r.right) <= 5, nearLeft = Math.abs(event.clientX - r.left) <= 5;
  if (!nearRight && !nearLeft) {
    if (Math.abs(event.clientY - r.bottom) <= 4) return startRowDrag(view, event, td, tableEl, false);
    if (Math.abs(event.clientY - r.top) <= 4) return startRowDrag(view, event, td, tableEl, true);
    return false;
  }
  let inside: number;
  try { inside = view.posAtDOM(td, 0); } catch { return false; }
  const $p = view.state.doc.resolve(inside);
  let d = $p.depth;
  while (d > 0 && !/^table(Cell|Header)$/.test($p.node(d).type.name)) d--;
  if (d < 3) return false;
  const table = $p.node(d - 2), tablePos = $p.before(d - 2), tableStart = $p.start(d - 2);
  const map = TableMap.get(table);
  const clicked = map.findCell($p.before(d) - tableStart);
  if (nearLeft && clicked.left === 0) return false; // mép trái bảng: không kéo
  const w0 = widths(table);
  const cols = [...tableEl.querySelectorAll('colgroup > col')] as HTMLElement[];
  const k = tableEl.offsetWidth ? tableEl.getBoundingClientRect().width / tableEl.offsetWidth : 1; // thu phóng của trang
  // Cột chưa đặt bề rộng (bảng tự giãn): đo từ ô một cột phủ cột đó; không có thì chia đều phần còn lại.
  const measured = (i: number): number | null => {
    for (let r = 0; r < map.height; r++) {
      const pos = map.map[r * map.width + i];
      const cr = map.findCell(pos);
      if (cr.right - cr.left !== 1) continue;
      const el = view.nodeDOM(tableStart + pos) as HTMLElement | null;
      if (el) return el.getBoundingClientRect().width / k;
    }
    return null;
  };
  const start = w0.map((w, i) => w || measured(i) || tableEl.getBoundingClientRect().width / k / map.width);
  const at = (line: number) => start.slice(0, line).reduce((a, b) => a + b, 0);
  // Các ô và cạnh trái/phải của chúng (px).
  const cells = [...new Set(map.map)].map((pos) => { const cr = map.findCell(pos); return { pos, rect: cr, node: table.nodeAt(pos)!, x0: at(cr.left), x1: at(cr.right) }; });
  const X = nearRight ? at(clicked.right) : at(clicked.left);
  const R = cells.filter((c) => Math.abs(c.x1 - X) <= TOL), L = cells.filter((c) => Math.abs(c.x0 - X) <= TOL);
  if (!R.length) return false;
  // Như Word: ô được kéo hẹp tới lề ô cộng ~0,15 cm; từ dài hơn ô thì tự bẻ dòng (khung soạn và bản dựng đều thế).
  const minW = (c: { pos: number }) => {
    const el = view.nodeDOM(tableStart + c.pos) as HTMLElement | null;
    const pad = el ? parseFloat(getComputedStyle(el).paddingLeft) + parseFloat(getComputedStyle(el).paddingRight) : 0;
    return Math.max(MIN, pad + 6);
  };
  // Gom ô hai bên đường kẻ thành từng nhóm hàng (ô gộp dọc nối các hàng lại); mỗi nhóm có giới hạn kéo riêng.
  // Nhóm nào hết chỗ thì giữ nguyên đường kẻ của nhóm đó, các nhóm khác vẫn dời.
  const all = [...R.map((c) => ({ c, right: true })), ...L.map((c) => ({ c, right: false }))];
  const groups: { items: typeof all; lo: number; hi: number }[] = [];
  for (const it of all) {
    const span = (x: typeof it) => [x.c.rect.top, x.c.rect.bottom];
    const hit = groups.filter((g) => g.items.some((o) => span(o)[0] < span(it)[1] && span(it)[0] < span(o)[1]));
    const g = { items: [it, ...hit.flatMap((h) => h.items)], lo: 0, hi: 0 };
    for (const h of hit) groups.splice(groups.indexOf(h), 1);
    groups.push(g);
  }
  for (const g of groups) {
    const rs = g.items.filter((x) => x.right).map((x) => x.c), ls = g.items.filter((x) => !x.right).map((x) => x.c);
    g.lo = rs.length ? Math.min(0, Math.max(...rs.map((c) => minW(c) - (c.x1 - c.x0)))) : -Infinity;
    g.hi = ls.length ? Math.max(0, Math.min(...ls.map((c) => c.x1 - c.x0 - minW(c)))) : Infinity;
    if (!rs.length) g.lo = g.hi = 0; // chỉ có ô bên phải (mép trái bảng ở hàng này): không dời
  }
  const dmin = Math.min(...groups.map((g) => g.lo)), dmax = Math.max(...groups.map((g) => g.hi));
  event.preventDefault();
  // Bảng mới khi đường kẻ dời dd px: tính lại lưới từ cạnh của mọi ô (không sửa dữ liệu gốc).
  const build = (dd: number): PMNode | null => {
    const edge = cells.map((c) => ({ c, x0: c.x0, x1: c.x1 }));
    const byCell = new Map(edge.map((e) => [e.c, e]));
    let moved = 0;
    for (const g of groups) {
      if (dd < g.lo - 0.01 || dd > g.hi + 0.01) continue; // nhóm hết chỗ: giữ nguyên
      for (const x of g.items) { const e = byCell.get(x.c)!; if (x.right) e.x1 += dd; else e.x0 += dd; }
      moved++;
    }
    if (!moved) return null;
    // Lưới mới: mọi cạnh của mọi ô, gộp cạnh lệch rất ít.
    const P: number[] = [];
    for (const v of edge.flatMap((e) => [e.x0, e.x1]).sort((a, b) => a - b)) if (!P.length || v - P[P.length - 1] > 0.3) P.push(v);
    const idx = (v: number) => { let best = 0; for (let i = 1; i < P.length; i++) if (Math.abs(P[i] - v) < Math.abs(P[best] - v)) best = i; return best; };
    const cw = P.slice(1).map((v, i) => Math.round((v - P[i]) * 10) / 10);
    const rows: PMNode[] = [];
    for (let ri = 0; ri < map.height; ri++) {
      const rowCells = edge.filter((e) => e.c.rect.top === ri).sort((a, b) => a.x0 - b.x0).map((e) => {
        const a = idx(e.x0), b = Math.max(a + 1, idx(e.x1));
        return e.c.node.type.create({ ...e.c.node.attrs, colspan: b - a, colwidth: cw.slice(a, b) }, e.c.node.content, e.c.node.marks);
      });
      const row = table.child(ri);
      rows.push(row.type.create(row.attrs, rowCells, row.marks));
    }
    return table.type.create(table.attrs, rows, table.marks);
  };
  // Kéo tới đâu bảng đổi tới đó (chữ trong ô xuống dòng ngay); các bước tạm không vào lịch sử hoàn tác.
  const put = (node: PMNode, history: boolean) => {
    const cur = view.state.doc.nodeAt(tablePos);
    if (!cur) return;
    const tr = view.state.tr.replaceWith(tablePos, tablePos + cur.nodeSize, node).setMeta('tableBorderDrag', true);
    if (!history) tr.setMeta('addToHistory', false);
    view.dispatch(tr);
  };
  document.body.classList.add('dragging');
  const x0 = event.clientX;
  let dd = 0, shown = 0, raf = 0;
  const move = (e: MouseEvent) => {
    dd = Math.min(dmax, Math.max(dmin, (e.clientX - x0) / k));
    cancelAnimationFrame(raf);
    raf = requestAnimationFrame(() => {
      if (Math.abs(dd - shown) < 0.5) return;
      shown = dd;
      put(build(dd) || table, false);
    });
  };
  const up = () => {
    removeEventListener('mousemove', move); removeEventListener('mouseup', up);
    cancelAnimationFrame(raf);
    document.body.classList.remove('dragging');
    // Trả bảng gốc (không vào lịch sử) rồi đặt bảng mới một lần: Ctrl+Z hoàn tác trọn lần kéo.
    put(table, false);
    const next = Math.abs(dd) >= 0.5 ? build(dd) : null;
    if (next) put(next, true);
  };
  addEventListener('mousemove', move); addEventListener('mouseup', up);
  return true;
}

// Kéo đường kẻ ngang (đáy ô) để đặt chiều cao tối thiểu của hàng, như Word (Row height: At least).
function startRowDrag(view: EditorView, event: MouseEvent, td: HTMLElement, tableEl: HTMLTableElement, top: boolean): boolean {
  const tr = td.closest('tr') as HTMLTableRowElement | null;
  if (!tr) return false;
  // Ô gộp dọc: đáy ô là đáy của hàng cuối mà ô phủ; bấm ở mép trên ô thì kéo đáy hàng phía trên.
  const rows = [...tableEl.rows];
  const span = Math.max(1, (td as HTMLTableCellElement).rowSpan || 1);
  const ri = rows.indexOf(tr);
  if (top && ri === 0) return false;
  const rowEl = top ? rows[ri - 1] : rows[Math.min(rows.length - 1, ri + span - 1)];
  let rowPos: number;
  try { rowPos = view.posAtDOM(rowEl, 0) - 1; } catch { return false; }
  const rowNode = view.state.doc.nodeAt(rowPos);
  if (!rowNode || rowNode.type.name !== 'tableRow') return false;
  const k = tableEl.offsetWidth ? tableEl.getBoundingClientRect().width / tableEl.offsetWidth : 1;
  const rr = rowEl.getBoundingClientRect();
  const h0 = rr.height / k;
  event.preventDefault();
  const tb = tableEl.getBoundingClientRect();
  const guide = document.createElement('div');
  Object.assign(guide.style, { position: 'fixed', left: tb.left + 'px', width: tb.width + 'px', top: rr.bottom + 'px', height: '0', borderTop: '1px dashed #1d3b7a', zIndex: '200', pointerEvents: 'none' });
  document.body.appendChild(guide);
  document.body.classList.add('dragging-row');
  const y0 = event.clientY;
  let h = h0;
  // Hàng cao lên ngay khi kéo (chỉ trên màn hình), ghi vào tài liệu khi thả chuột.
  const move = (e: MouseEvent) => { h = Math.max(12, h0 + (e.clientY - y0) / k); guide.style.top = rr.top + h * k + 'px'; rowEl.style.height = h + 'px'; };
  const up = () => {
    removeEventListener('mousemove', move); removeEventListener('mouseup', up);
    document.body.classList.remove('dragging-row');
    guide.remove();
    if (Math.abs(h - h0) < 1) return;
    const cm = Math.round((h / 37.795) * 100) / 100;
    view.dispatch(view.state.tr.setNodeMarkup(rowPos, undefined, { ...rowNode.attrs, minHeight: cm }).setMeta('tableBorderDrag', true));
  };
  addEventListener('mousemove', move); addEventListener('mouseup', up);
  return true;
}

export const TableBorderDrag = Extension.create({
  name: 'tableBorderDrag',
  priority: 1000, // chạy trước bộ kéo cột của prosemirror-tables
  addProseMirrorPlugins: () => [new Plugin({
    props: { handleDOMEvents: {
      mousedown: (view, event) => startDrag(view, event as MouseEvent),
      // Rê tới đáy ô (không phải góc có đường kẻ dọc): con trỏ ↕ để kéo chiều cao hàng.
      mousemove: (view, event) => {
        const e = event as MouseEvent;
        const td = (e.target as HTMLElement)?.closest?.('td, th') as HTMLElement | null;
        let on = false;
        if (td && view.dom.contains(td) && !document.body.classList.contains('dragging')) {
          const r = td.getBoundingClientRect();
          const first = (td.closest('tr') as HTMLTableRowElement | null)?.rowIndex === 0;
          on = (Math.abs(e.clientY - r.bottom) <= 4 || (!first && Math.abs(e.clientY - r.top) <= 4)) && Math.abs(e.clientX - r.right) > 5 && Math.abs(e.clientX - r.left) > 5;
        }
        view.dom.classList.toggle('row-resize-cursor', on);
        return false;
      },
    } },
    appendTransaction(trs, oldState, newState) {
      if (!trs.some((t) => t.docChanged) || trs.some((t) => t.getMeta('tableBorderDrag'))) return null;
      const before: PMNode[] = [], after: { node: PMNode; pos: number }[] = [];
      oldState.doc.descendants((n) => { if (n.type.name === 'table') before.push(n); return n.type.name !== 'table'; });
      newState.doc.descendants((n, pos) => { if (n.type.name === 'table') after.push({ node: n, pos }); return n.type.name !== 'table'; });
      if (before.length !== after.length) return null;
      let tr: Transaction | null = null;
      after.forEach(({ node, pos }, i) => {
        const old = before[i];
        if (old === node || old.childCount !== node.childCount) return;
        const a = TableMap.get(old), b = TableMap.get(node);
        if (a.width !== b.width || a.height !== b.height || a.map.join() !== b.map.join()) return;
        const wa = widths(old), wb = widths(node);
        const changed = wb.map((w, c) => (w || 0) - (wa[c] || 0)).map((d, c) => [c, d] as const).filter(([, d]) => Math.abs(d) > 0.01);
        // Chỉ một cột đổi bề rộng (một lần kéo đường kẻ) và nội dung không đổi.
        if (changed.length !== 1) return;
        const [c, d] = changed[0];
        if (c >= b.width - 1 || !wb.every((w) => w)) return;
        const next = new Map<number, number>();
        let rest = d;
        // Phần nở ra lấy dần từ các cột bên phải (cột kề trước); phần co lại trả hết cho cột kề bên phải.
        for (let k = c + 1; k < b.width && Math.abs(rest) > 0.01; k++) {
          const w = wb[k]!;
          const nw = rest > 0 ? Math.max(MIN, w - rest) : w - rest;
          rest -= w - nw;
          next.set(k, Math.round(nw * 10) / 10);
        }
        if (!next.size) return;
        tr = tr || newState.tr;
        setWidths(tr, pos, tr.doc.nodeAt(pos)!, next);
      });
      if (tr) (tr as Transaction).setMeta('tableBorderDrag', true).setMeta('addToHistory', true);
      return tr;
    },
  })],
});
