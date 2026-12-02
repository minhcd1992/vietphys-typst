// Thước kẻ kiểu Word: thước ngang (lề trái, phải; thụt dòng đầu, thụt treo, thụt trái, thụt phải của đoạn)
// và thước dọc (lề trên, dưới của trang đang xem, chỉ ở kiểu "Trang thật"). Đơn vị cm.
import { useEffect, useLayoutEffect, useRef, useState } from 'react';
import type { Editor } from '@tiptap/react';
import type { GenState } from '../types.ts';
import type { Patch } from './Options.tsx';

const PAPER_CM: Record<string, [number, number]> = { a4: [21, 29.7], a5: [14.8, 21], a3: [29.7, 42], 'iso-b5': [17.6, 25], 'us-letter': [21.59, 27.94] };
const SIZE = 24; // bề dày thước, px

// Đổi một độ dài Typst ("2cm", "19mm", "0.75in", "56pt", "1.5em") ra cm.
export function toCm(v: string | undefined, fallback: number, emPt = 12): number {
  const m = /^\s*(-?[\d.]+)\s*(cm|mm|in|pt|em)?\s*$/.exec(String(v ?? ''));
  if (!m) return fallback;
  const n = parseFloat(m[1]);
  switch (m[2]) {
    case 'mm': return n / 10;
    case 'in': return n * 2.54;
    case 'pt': return (n / 72) * 2.54;
    case 'em': return ((n * emPt) / 72) * 2.54;
    default: return n;
  }
}
const cmText = (v: number) => (Math.round(v * 100) / 100).toString() + 'cm';
const show = (v: number) => (Math.round(v * 100) / 100).toLocaleString('vi-VN', { minimumFractionDigits: 2, maximumFractionDigits: 2 }) + ' cm';

// Lề trái, phải: bằng nhau thì chỉ giữ marginX như các tài liệu cũ.
export function setSideMargins(s: GenState, left: number, right: number) {
  const l = cmText(left), r = cmText(right);
  if (l === r) { s.page.marginX = l; delete s.page.marginLeft; delete s.page.marginRight; } else { s.page.marginLeft = l; s.page.marginRight = r; }
}

interface ParaInfo { pos: number[]; left: number; right: number; first: number | null }
// Các đoạn văn trong vùng chọn (đoạn chứa con trỏ khi không bôi đen).
function selectedParagraphs(editor: Editor): ParaInfo | null {
  const { state } = editor;
  const { from, to, $from } = state.selection;
  const pos: number[] = [];
  let firstNode: any = null;
  if (from === to) {
    for (let d = $from.depth; d > 0; d--) if ($from.node(d).type.name === 'paragraph') { pos.push($from.before(d)); firstNode = $from.node(d); break; }
  } else {
    state.doc.nodesBetween(from, to, (node, p) => {
      if (node.type.name === 'paragraph') { pos.push(p); firstNode = firstNode || node; return false; }
      return true;
    });
  }
  if (!firstNode) return null;
  const a = firstNode.attrs;
  return { pos, left: Number(a.indentLeft) || 0, right: Number(a.indentRight) || 0, first: a.indentFirst == null ? null : Number(a.indentFirst) };
}

type Drag =
  | { kind: 'ml' | 'mr' | 'mt' | 'mb'; value: number }
  | { kind: 'first' | 'hang' | 'left' | 'right'; value: number; para: ParaInfo };

export function Ruler({ editor, state, patch, mode, zoom, canvas, paper, pageNow, onOptions }: {
  editor: Editor; state: GenState; patch: Patch; mode: 'real' | 'split'; zoom: number;
  canvas: React.RefObject<HTMLDivElement | null>; paper: React.RefObject<HTMLDivElement | null>; pageNow: number; onOptions: () => void;
}) {
  const host = useRef<HTMLDivElement>(null);
  // x, w: mép trái và bề rộng trang (theo thước ngang); hb: đáy thước ngang; y, h: đỉnh và chiều cao trang đang xem. Tọa độ tính trong vùng soạn.
  const [geo, setGeo] = useState<{ x: number; w: number; hb: number; y: number | null; h: number } | null>(null);
  const [, setTick] = useState(0);
  const [drag, setDrag] = useState<Drag | null>(null);

  const [pw, ph] = PAPER_CM[state.page.paper] || PAPER_CM.a4;
  const emPt = parseFloat(state.page.fontSize) || 12;
  const L = toCm(state.page.marginLeft || state.page.marginX, 2), R = toCm(state.page.marginRight || state.page.marginX, 2);
  const T = toCm(state.page.marginTop, 2.5), B = toCm(state.page.marginBottom, 2.5);
  const themeIndent = state.heading.kind === 'wbdefault' ? 0 : toCm(state.heading.vals[state.heading.kind]?.['paragraph-indent'] || '1.5em', 0, emPt);

  // Vị trí trang trên màn hình: theo khung giấy (ngang) và trang đang xem (dọc, chỉ trang thật).
  const measure = () => {
    const h = host.current, p = paper.current, c = canvas.current;
    if (!h || !p || !c) return;
    const bar = h.getBoundingClientRect(), area = h.parentElement!.getBoundingClientRect(), r = p.getBoundingClientRect();
    let y: number | null = null, hh = 0;
    if (mode === 'real') {
      const pg = p.querySelector<HTMLElement>(`.rp-page[data-page="${Math.max(0, pageNow - 1)}"]`);
      if (pg) { const b = pg.getBoundingClientRect(); y = b.top - area.top; hh = b.height; }
    }
    const next = { x: r.left - bar.left, w: r.width, hb: bar.bottom - area.top, y, h: hh };
    // Chỉ cập nhật khi số đo đổi, tránh vòng lặp vẽ lại.
    setGeo((g) => (g && Math.abs(g.x - next.x) < 0.5 && Math.abs(g.w - next.w) < 0.5 && Math.abs(g.hb - next.hb) < 0.5 && g.y === next.y && Math.abs(g.h - next.h) < 0.5 ? g : next));
  };
  useLayoutEffect(measure);
  useEffect(() => {
    const c = canvas.current;
    if (!c) return;
    let f = 0;
    const later = () => { cancelAnimationFrame(f); f = requestAnimationFrame(measure); };
    c.addEventListener('scroll', later, { passive: true });
    const ro = new ResizeObserver(later);
    ro.observe(c);
    if (paper.current) ro.observe(paper.current);
    const mo = new MutationObserver(later);
    if (paper.current) mo.observe(paper.current, { childList: true, subtree: true });
    window.addEventListener('resize', later);
    return () => { cancelAnimationFrame(f); c.removeEventListener('scroll', later); ro.disconnect(); mo.disconnect(); window.removeEventListener('resize', later); };
  }, [mode, pageNow, zoom]);
  // Con trỏ đổi đoạn: vẽ lại các nút thụt lề.
  useEffect(() => {
    const f = () => setTick((t) => t + 1);
    editor.on('selectionUpdate', f); editor.on('transaction', f);
    return () => { editor.off('selectionUpdate', f); editor.off('transaction', f); };
  }, [editor]);

  if (!geo) return <div className="ruler-h" ref={host} />;
  const k = geo.w / pw; // px mỗi cm
  const para = selectedParagraphs(editor);

  // Kéo một nút: tính giá trị (cm) theo vị trí chuột, bắt bước 0,25 cm (giữ Alt để chỉnh mịn).
  const start = (e: React.MouseEvent, kind: Drag['kind']) => {
    e.preventDefault(); e.stopPropagation();
    const p = para;
    const area = host.current!.getBoundingClientRect();
    const compute = (m: MouseEvent): number => {
      const step = m.altKey ? 0.01 : 0.25;
      const snap = (v: number) => Math.round(v / step) * step;
      if (kind === 'mt' || kind === 'mb') {
        const y = (m.clientY - host.current!.parentElement!.getBoundingClientRect().top - (geo.y ?? 0)) / (geo.h / ph);
        return kind === 'mt' ? Math.max(0, Math.min(ph - B - 3, snap(y))) : Math.max(0, Math.min(ph - T - 3, snap(ph - y)));
      }
      const x = (m.clientX - area.left - geo.x) / k; // cm tính từ mép trái giấy
      switch (kind) {
        case 'ml': return Math.max(0, Math.min(pw - R - 3, snap(x)));
        case 'mr': return Math.max(0, Math.min(pw - L - 3, snap(pw - x)));
        case 'first': case 'hang': case 'left': return snap(Math.max(-L, Math.min(pw - L - R - 1, x - L)));
        case 'right': return snap(Math.max(-R, Math.min(pw - L - R - 1, pw - R - x)));
      }
    };
    const make = (v: number): Drag => (kind === 'ml' || kind === 'mr' || kind === 'mt' || kind === 'mb' ? { kind, value: v } : { kind, value: v, para: p! });
    const move = (m: MouseEvent) => setDrag(make(compute(m)));
    const up = (m: MouseEvent) => {
      removeEventListener('mousemove', move); removeEventListener('mouseup', up);
      document.body.classList.remove('dragging');
      setDrag(null);
      commit(make(compute(m)));
    };
    document.body.classList.add('dragging');
    setDrag(make(compute(e.nativeEvent)));
    addEventListener('mousemove', move); addEventListener('mouseup', up);
  };
  const commit = (d: Drag) => {
    if (d.kind === 'ml') return patch((s) => setSideMargins(s, d.value, R));
    if (d.kind === 'mr') return patch((s) => setSideMargins(s, L, d.value));
    if (d.kind === 'mt') return patch((s) => { s.page.marginTop = cmText(d.value); });
    if (d.kind === 'mb') return patch((s) => { s.page.marginBottom = cmText(d.value); });
    if (!('para' in d)) return;
    const p = d.para;
    const firstAbs = p.left + (p.first ?? themeIndent);
    let attrs: Record<string, number | null>;
    if (d.kind === 'first') attrs = { indentFirst: round(d.value - p.left) };
    else if (d.kind === 'hang') attrs = { indentLeft: round(d.value), indentFirst: round(firstAbs - d.value) };
    else if (d.kind === 'left') attrs = { indentLeft: round(d.value) };
    else attrs = { indentRight: round(d.value) };
    for (const key of Object.keys(attrs)) if (attrs[key] === 0 && key !== 'indentFirst') attrs[key] = null;
    editor.chain().command(({ tr }) => {
      for (const pos of p.pos) { const n = tr.doc.nodeAt(pos); if (n) tr.setNodeMarkup(pos, undefined, { ...n.attrs, ...attrs }); }
      return true;
    }).run();
  };

  // Giá trị đang hiển thị (đang kéo thì theo chuột).
  const val = (kind: Drag['kind'], cur: number) => (drag && drag.kind === kind ? drag.value : cur);
  const ml = val('ml', L), mr = val('mr', R);
  let pl = 0, pr = 0, pf = themeIndent;
  if (para) {
    pl = para.left; pr = para.right; pf = para.first ?? themeIndent;
    if (drag && 'para' in drag) {
      if (drag.kind === 'first') pf = drag.value - pl;
      if (drag.kind === 'hang') { pf = pl + pf - drag.value; pl = drag.value; }
      if (drag.kind === 'left') pl = drag.value;
      if (drag.kind === 'right') pr = drag.value;
    }
  }
  const X = (cm: number) => geo.x + cm * k;

  // Vạch chia: mỗi 0,25 cm; số ghi theo cm tính từ lề trái (như Word).
  const ticks: React.ReactNode[] = [];
  for (let i = 0; i <= Math.round(pw * 4); i++) {
    const cm = i / 4, rel = cm - ml, x = cm * k;
    const whole = Math.abs(rel - Math.round(rel)) < 0.01;
    if (whole && Math.round(rel) !== 0) ticks.push(<text key={i} x={x} y={15.5} textAnchor="middle">{Math.abs(Math.round(rel))}</text>);
    else if (!whole) ticks.push(<line key={i} x1={x} x2={x} y1={Math.abs((rel * 2) - Math.round(rel * 2)) < 0.01 ? 9 : 11} y2={Math.abs((rel * 2) - Math.round(rel * 2)) < 0.01 ? 15 : 13} />);
  }
  const guideX = drag ? (drag.kind === 'ml' ? X(drag.value) : drag.kind === 'mr' ? X(pw - drag.value) : drag.kind === 'first' ? X(ml + drag.value) : drag.kind === 'hang' || drag.kind === 'left' ? X(ml + drag.value) : drag.kind === 'right' ? X(pw - mr - drag.value) : null) : null;
  const label = drag ? ({ ml: 'Lề trái', mr: 'Lề phải', mt: 'Lề trên', mb: 'Lề dưới', first: 'Thụt dòng đầu', hang: 'Thụt treo', left: 'Thụt trái', right: 'Thụt phải' } as const)[drag.kind] + ': ' + show(drag.kind === 'first' ? drag.value - pl : drag.value) : '';

  // Thước dọc
  const vertical = mode === 'real' && geo.y != null && geo.h > 0;
  const kv = vertical ? geo.h / ph : 0;
  const mt = val('mt', T), mb = val('mb', B);
  const vticks: React.ReactNode[] = [];
  if (vertical) for (let i = 0; i <= Math.round(ph * 4); i++) {
    const cm = i / 4, rel = cm - mt, y = cm * kv;
    const whole = Math.abs(rel - Math.round(rel)) < 0.01;
    if (whole && Math.round(rel) !== 0) vticks.push(<text key={i} x={12} y={y + 3.5} textAnchor="middle">{Math.abs(Math.round(rel))}</text>);
    else if (!whole) { const half = Math.abs(rel * 2 - Math.round(rel * 2)) < 0.01; vticks.push(<line key={i} y1={y} y2={y} x1={half ? 9 : 11} x2={half ? 15 : 13} />); }
  }
  const guideY = drag && geo.y != null ? (drag.kind === 'mt' ? geo.y + drag.value * kv : drag.kind === 'mb' ? geo.y + (ph - drag.value) * kv : null) : null;

  return <>
    <div className="ruler-h" ref={host} onDoubleClick={onOptions} title="Kéo để chỉnh lề và thụt lề. Giữ Alt để chỉnh mịn. Bấm đúp: Tùy chọn trang.">
      <svg className="ruler-strip" style={{ left: geo.x, width: geo.w }} width={geo.w} height={SIZE}>
        <rect x={0} y={4} width={geo.w} height={16} className="r-margin" />
        <rect x={ml * k} y={4} width={Math.max(0, (pw - ml - mr) * k)} height={16} className="r-body" />
        <g className="r-ticks">{ticks}</g>
      </svg>
      <div className="r-edge" style={{ left: X(ml) - 3 }} title={'Lề trái: ' + show(ml)} onMouseDown={(e) => start(e, 'ml')} />
      <div className="r-edge" style={{ left: X(pw - mr) - 3 }} title={'Lề phải: ' + show(mr)} onMouseDown={(e) => start(e, 'mr')} />
      {para && <>
        <svg className="r-mark" style={{ left: X(ml + pl + pf) - 5, top: 0 }} width={10} height={8} onMouseDown={(e) => start(e, 'first')}><title>Thụt dòng đầu</title><path d="M0.5 0.5 H9.5 L5 7.5 Z" /></svg>
        <svg className="r-mark" style={{ left: X(ml + pl) - 5, top: 13 }} width={10} height={8} onMouseDown={(e) => start(e, 'hang')}><title>Thụt treo</title><path d="M0.5 7.5 H9.5 L5 0.5 Z" /></svg>
        <svg className="r-mark" style={{ left: X(ml + pl) - 5, top: 20 }} width={10} height={4} onMouseDown={(e) => start(e, 'left')}><title>Thụt trái</title><rect x={0.5} y={0.5} width={9} height={3} /></svg>
        <svg className="r-mark" style={{ left: X(pw - mr - pr) - 5, top: 13 }} width={10} height={8} onMouseDown={(e) => start(e, 'right')}><title>Thụt phải</title><path d="M0.5 7.5 H9.5 L5 0.5 Z" /></svg>
      </>}
    </div>
    {vertical && <div className="ruler-v" style={{ top: geo.hb }} onDoubleClick={onOptions}>
      <svg style={{ top: geo.y! - geo.hb, position: 'absolute', left: 0 }} width={SIZE} height={geo.h}>
        <rect x={4} y={0} width={16} height={geo.h} className="r-margin" />
        <rect x={4} y={mt * kv} width={16} height={Math.max(0, (ph - mt - mb) * kv)} className="r-body" />
        <g className="r-ticks">{vticks}</g>
      </svg>
      <div className="r-edge v" style={{ top: geo.y! - geo.hb + mt * kv - 3 }} title={'Lề trên: ' + show(mt)} onMouseDown={(e) => start(e, 'mt')} />
      <div className="r-edge v" style={{ top: geo.y! - geo.hb + (ph - mb) * kv - 3 }} title={'Lề dưới: ' + show(mb)} onMouseDown={(e) => start(e, 'mb')} />
    </div>}
    {guideX != null && <div className="ruler-guide" style={{ left: guideX, top: geo.hb }} />}
    {guideY != null && <div className="ruler-guide h" style={{ top: guideY }} />}
    {drag && <div className="ruler-tip" style={guideY != null ? { top: guideY + 4, left: SIZE + 6 } : { left: (guideX ?? 0) + 8, top: geo.hb + 4 }}>{label}</div>}
  </>;
}

const round = (v: number) => Math.round(v * 100) / 100;
