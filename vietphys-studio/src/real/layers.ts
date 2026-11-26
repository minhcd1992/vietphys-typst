// Vẽ trang PDF do Typst dựng thành các lớp nằm dưới vùng soạn thảo, cắt theo lát của từng khối.
import type { EditorView } from '@tiptap/pm/view';
import type { Node } from '@tiptap/pm/model';
import { pdfjs } from '../pdf.ts';
import { activeRange, isLive, realKey, setReal, type Slice } from './plugin.ts';

const PT = 4 / 3; // px CSS cho mỗi pt
const GAP = 18;

export interface Marks { blocks: [number, number, number][]; chapters: [number, number][]; lessons: [number, number][] }
interface Doc { task: any; pdf: any; w: number; h: number; n: number; bitmaps: Map<number, HTMLCanvasElement>; pending: Map<number, Promise<void>> }
interface Run { y0: number; y1: number; top: number }

export class Layers {
  private doc: Doc | null = null;
  private view: EditorView | null = null;
  private runs: Run[] = [];
  private tops = new WeakMap<Node, number>();
  private frame = 0;
  zoom = 1;
  shift = 5; // px: phần dấu chữ nhô lên trên mép dòng
  onPage: (page: number, total: number) => void = () => {};

  constructor(private host: HTMLElement, private scroller: HTMLElement, private paper: HTMLElement) {
    scroller.addEventListener('scroll', this.onScroll, { passive: true });
  }
  destroy() { this.scroller.removeEventListener('scroll', this.onScroll); this.doc?.task.destroy(); }
  private onScroll = () => { cancelAnimationFrame(this.frame); this.frame = requestAnimationFrame(() => this.paint()); };
  reset() { this.doc?.task.destroy(); this.doc = null; this.runs = []; this.host.replaceChildren(); }

  private snap = (v: number) => { const k = this.zoom * devicePixelRatio; return Math.round(v * k) / k; };
  private pageTop = (p: number) => this.snap(p * (this.doc!.h * PT + GAP));
  private local = (el: Element) => (el.getBoundingClientRect().top - this.paper.getBoundingClientRect().top) / this.zoom;

  // Nạp PDF mới và vẽ sẵn các trang đang nhìn thấy, để lúc thay không nháy.
  async prepare(data: Uint8Array, guess: number[]): Promise<Doc> {
    const task = pdfjs.getDocument({ data: data.slice(), isEvalSupported: false } as any);
    const pdf = await task.promise;
    const vp = (await pdf.getPage(1)).getViewport({ scale: 1 });
    const d: Doc = { task, pdf, w: vp.width, h: vp.height, n: pdf.numPages, bitmaps: new Map(), pending: new Map() };
    await Promise.all([...new Set(guess.map((p) => Math.max(0, Math.min(d.n - 1, p))))].map((p) => this.render(d, p)));
    return d;
  }
  visiblePages(): number[] {
    if (!this.doc) return [0, 1];
    const out: number[] = [];
    this.host.querySelectorAll<HTMLElement>('.rp-page').forEach((el) => { const r = el.getBoundingClientRect(), s = this.scroller.getBoundingClientRect(); if (r.bottom > s.top - 100 && r.top < s.bottom + 100) out.push(Number(el.dataset.page)); });
    const u = [...new Set(out)];
    return u.length ? [...u, Math.max(...u) + 1] : [0, 1];
  }
  private render(d: Doc, p: number): Promise<void> {
    const have = d.pending.get(p);
    if (have) return have;
    const job = (async () => {
      const page = await d.pdf.getPage(p + 1);
      const k = PT * this.zoom * devicePixelRatio;
      const vp = page.getViewport({ scale: k });
      const c = document.createElement('canvas');
      c.width = Math.round(vp.width); c.height = Math.round(vp.height);
      await page.render({ canvas: c, canvasContext: c.getContext('2d')!, viewport: vp } as any).promise;
      d.bitmaps.set(p, c);
      if (d.bitmaps.size > 14) { const far = [...d.bitmaps.keys()].sort((a, b) => Math.abs(b - p) - Math.abs(a - p))[0]; d.bitmaps.delete(far); d.pending.delete(far); }
    })().catch(() => { d.pending.delete(p); });
    d.pending.set(p, job);
    return job;
  }

  // Thay bản dựng: gán lát cho đúng các nút của tài liệu lúc biên dịch, giữ nguyên chỗ đang nhìn.
  commit(view: EditorView, d: Doc, nodes: Node[], marks: Marks, tail: boolean) {
    const old = this.doc;
    this.doc = d;
    const { slices, prefix, suffix, breaks } = this.slice(nodes, marks, tail);
    const anchor = old ? this.anchor(view) : null;
    setReal(view, { slices, prefix, suffix, breaks, version: (realKey.getState(view.state)?.version || 0) + 1 });
    this.sync(view);
    this.restore(view, anchor);
    if (old) setTimeout(() => old.task.destroy(), 1500);
    const z = this.paper;
    z.style.setProperty('--rp-h', d.h * PT + 'px');
  }

  // tail: sau nội dung còn phần tự sinh (đáp án, lời giải).
  private slice(nodes: Node[], marks: Marks, tail: boolean): { slices: Map<Node, Slice>; prefix: number; suffix: number; breaks: Map<Node, number> } {
    const total = this.pageTop(this.doc!.n - 1) + this.snap(this.doc!.h * PT);
    const at = (page: number, y: number) => this.snap(Math.min(total, this.pageTop(page - 1) + Math.max(0, y * PT - this.shift)));
    const start = new Map<number, number>(), pageOf = new Map<number, number>();
    let end = total;
    for (const [i, pg, y] of marks.blocks) { if (i === -1) end = tail ? at(pg, y) : this.snap(Math.min(total, this.pageTop(pg - 1) + y * PT + 9)); else { start.set(i, at(pg, y)); pageOf.set(i, pg); } }
    // Chương và bài tự sang trang: lát bắt đầu ở trang mới, không phải ở cuối trang trước.
    const fix = (type: string, list: [number, number][], full: boolean) => {
      const idx = nodes.map((n, i) => (n.type.name === type ? i : -1)).filter((i) => i >= 0);
      if (idx.length !== list.length) return;
      idx.forEach((i, k) => { const [pg, y] = list[k]; if (pg !== pageOf.get(i)) { start.set(i, full ? this.snap(this.pageTop(pg - 1)) : at(pg, y)); pageOf.set(i, pg); } });
    };
    fix('vpChapter', marks.chapters, true);
    fix('vpLesson', marks.lessons, false);
    const ys: number[] = new Array(nodes.length + 1);
    ys[nodes.length] = end;
    for (let i = nodes.length - 1; i >= 0; i--) ys[i] = Math.min(start.get(i) ?? ys[i + 1], ys[i + 1]);
    // Đoạn trống ở cuối không có trong bản dựng: mượn chỗ trống phía dưới để bấm được.
    let from = nodes.length;
    while (from > 0 && !start.has(from - 1)) from--;
    let y = end;
    const room = Math.max(0, this.pageBottom(end) - end);
    const each = from < nodes.length ? this.snap(Math.min(26, room / (nodes.length - from))) : 0;
    for (let i = from; i < nodes.length; i++) { ys[i] = y; y += each; }
    ys[nodes.length] = y;
    const slices = new Map<Node, Slice>(), breaks = new Map<Node, number>();
    let last = 1;
    nodes.forEach((n, i) => {
      slices.set(n, { y0: ys[i], y1: ys[i + 1] });
      const pg = pageOf.get(i);
      if (pg && pg > last) { breaks.set(n, pg); last = pg; }
    });
    return { slices, prefix: ys[0], suffix: Math.max(0, total - ys[nodes.length]), breaks };
  }
  private pageBottom(y: number): number {
    const d = this.doc!;
    for (let p = 0; p < d.n; p++) if (y < this.pageTop(p) + d.h * PT) return this.pageTop(p) + d.h * PT - 56;
    return y;
  }

  // Vị trí khối đang soạn (hoặc khối đầu khung nhìn) để giữ nguyên khi chiều cao phía trên thay đổi.
  private anchor(view: EditorView): { index: number; top: number } | null {
    const s = realKey.getState(view.state)!;
    const r = s.editing ? activeRange(view.state) : null;
    const scr = this.scroller.getBoundingClientRect();
    if (r) {
      const el = this.domAt(view, r[0]);
      if (el) { const b = el.getBoundingClientRect(); if (b.bottom > scr.top && b.top < scr.bottom) return { index: r[0], top: b.top }; }
    }
    for (let i = 0; i < view.state.doc.childCount; i++) {
      const el = this.domAt(view, i);
      if (!el) continue;
      const b = el.getBoundingClientRect();
      if (b.height > 0 && b.bottom > scr.top) return { index: i, top: b.top };
    }
    return null;
  }
  private restore(view: EditorView, a: { index: number; top: number } | null) {
    if (!a || a.index >= view.state.doc.childCount) return;
    const el = this.domAt(view, a.index);
    if (!el) return;
    const d = el.getBoundingClientRect().top - a.top;
    if (Math.abs(d) > 0.5) { this.scroller.scrollTop += d; this.paint(); }
  }
  domAt(view: EditorView, index: number): HTMLElement | null {
    let pos = -1;
    if (index >= view.state.doc.childCount) return null;
    view.state.doc.forEach((_, p, i) => { if (i === index) pos = p; });
    const el = pos < 0 ? null : view.nodeDOM(pos);
    return el instanceof HTMLElement ? el : null;
  }

  // Gọi sau mỗi lần vùng soạn đổi: tính lại các dải ảnh liên tục giữa những khối đang mở.
  private lastRange = '';
  sync(view: EditorView) {
    this.view = view;
    const s = realKey.getState(view.state);
    if (!s || !this.doc || !s.enabled) { this.runs = []; this.paint(); return; }
    // Đổi khối đang soạn: khối mới phải đứng yên dưới con trỏ dù khối cũ phía trên co lại.
    const r = s.editing ? activeRange(view.state) : null;
    const key = r ? r.join('-') : '';
    const node = r ? view.state.doc.child(r[0]) : null;
    const oldTop = node && key !== this.lastRange ? this.tops.get(node) : undefined;
    this.lastRange = key;

    const runs: Run[] = [];
    const total = this.pageTop(this.doc.n - 1) + this.snap(this.doc.h * PT);
    const root = this.local(view.dom);
    if (s.prefix > 0) runs.push({ y0: 0, y1: s.prefix, top: root });
    let i = 0, cur: Run | null = runs[0] || null, expect = root + s.prefix, lastY = s.prefix;
    view.state.doc.forEach((n, pos) => {
      const index = i++;
      const sl = s.slices.get(n);
      if (!sl || isLive(s, view.state, n, index)) {
        cur = null;
        const el = view.nodeDOM(pos);
        if (el instanceof HTMLElement) this.tops.set(n, this.local(el));
        if (sl) lastY = sl.y1;
        return;
      }
      if (cur && Math.abs(cur.y1 - sl.y0) < 0.01) { this.tops.set(n, cur.top + (cur.y1 - cur.y0)); cur.y1 = sl.y1; }
      else {
        const el = view.nodeDOM(pos);
        const top = el instanceof HTMLElement ? this.local(el) : expect;
        cur = { y0: sl.y0, y1: sl.y1, top };
        this.tops.set(n, top);
        runs.push(cur);
      }
      lastY = sl.y1;
    });
    if (s.suffix > 0) {
      const y0 = total - s.suffix;
      if (cur && Math.abs((cur as Run).y1 - y0) < 0.01) (cur as Run).y1 = total;
      else { const b = view.dom.getBoundingClientRect(); runs.push({ y0, y1: total, top: (b.bottom - this.paper.getBoundingClientRect().top) / this.zoom - s.suffix }); }
    }
    void lastY;
    this.runs = runs.filter((x) => x.y1 - x.y0 > 0.01);
    if (oldTop != null && node && r) {
      const el = this.domAt(view, r[0]);
      const now = el ? this.local(el) : oldTop;
      if (Math.abs(now - oldTop) > 1) this.scroller.scrollTop += (now - oldTop) * this.zoom;
    }
    this.paint();
  }

  private paint() {
    const d = this.doc;
    if (!d) { this.host.replaceChildren(); return; }
    const scr = this.scroller.getBoundingClientRect(), base = this.paper.getBoundingClientRect().top;
    const from = (scr.top - base) / this.zoom - 500, to = (scr.bottom - base) / this.zoom + 500;
    const H = this.snap(d.h * PT), W = this.snap(d.w * PT);
    const pool = new Map<string, HTMLElement>();
    this.host.querySelectorAll<HTMLElement>(':scope > .rp-run').forEach((el) => pool.set(el.dataset.k!, el));
    const keep: HTMLElement[] = [];
    let current = 0;
    const centre = (from + to) / 2;
    this.runs.forEach((run, k) => {
      let el = pool.get(String(k));
      if (!el) { el = document.createElement('div'); el.className = 'rp-run'; el.dataset.k = String(k); }
      el.style.cssText = `top:${run.top}px;height:${run.y1 - run.y0}px;width:${W}px`;
      const inner = new Map<string, HTMLElement>();
      el.querySelectorAll<HTMLElement>(':scope > .rp-page').forEach((x) => inner.set(x.dataset.page!, x));
      const pages: HTMLElement[] = [];
      for (let p = 0; p < d.n; p++) {
        const pt = this.pageTop(p);
        if (pt + H <= run.y0 || pt >= run.y1) continue;
        const top = pt - run.y0, abs = run.top + top;
        if (abs <= centre) current = Math.max(current, p);
        if (abs + H < from || abs > to) continue;
        let pg = inner.get(String(p));
        if (!pg) { pg = document.createElement('div'); pg.className = 'rp-page'; pg.dataset.page = String(p); }
        pg.style.cssText = `top:${top}px;height:${H}px;width:${W}px`;
        this.draw(d, p, pg);
        pages.push(pg);
      }
      el.replaceChildren(...pages);
      keep.push(el);
    });
    this.host.replaceChildren(...keep);
    this.onPage(current + 1, d.n);
  }
  private draw(d: Doc, p: number, pg: HTMLElement) {
    const bmp = d.bitmaps.get(p);
    if (!bmp) { this.render(d, p).then(() => { if (this.doc === d && pg.isConnected) this.draw(d, p, pg); }); return; }
    if ((pg as any)._bmp === bmp) return;
    (pg as any)._bmp = bmp;
    const c = document.createElement('canvas');
    c.width = bmp.width; c.height = bmp.height;
    c.style.width = bmp.width / (this.zoom * devicePixelRatio) + 'px';
    c.style.height = bmp.height / (this.zoom * devicePixelRatio) + 'px';
    c.getContext('2d')!.drawImage(bmp, 0, 0);
    pg.replaceChildren(c);
  }
  setZoom(z: number) {
    if (Math.abs(z - this.zoom) < 0.001) return;
    this.zoom = z;
    const d = this.doc;
    if (!d) return;
    d.bitmaps.clear(); d.pending.clear();
    this.host.replaceChildren();
    if (this.view) this.sync(this.view);
  }

  // Khối ở vị trí chuột (px màn hình): chỉ số khối gốc và tọa độ trong lát.
  hit(clientY: number): { index: number; live: boolean; top: number; height: number } | null {
    const view = this.view;
    if (!view) return null;
    const s = realKey.getState(view.state)!;
    let found: any = null;
    view.state.doc.forEach((n, pos, index) => {
      if (found) return;
      const el = view.nodeDOM(pos);
      if (!(el instanceof HTMLElement)) return;
      const r = el.getBoundingClientRect();
      if (clientY >= r.top && clientY < r.bottom) found = { index, live: isLive(s, view.state, n, index), top: r.top, height: r.height };
    });
    return found;
  }
}
