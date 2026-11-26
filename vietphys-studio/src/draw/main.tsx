// Bảng vẽ: trình biên tập DrawCetz + bút vẽ tay, nói chuyện với app chính qua postMessage.
import { useEffect, useMemo, useRef, useState } from 'react';
import { createRoot } from 'react-dom/client';
import { Check, Code2, Eraser, Eye, PenLine, Shapes, Star, X } from 'lucide-react';
import '@drawcetz/index.css';
import './draw.css';
import { TopBar } from '@drawcetz/components/TopBar';
import { PropertyBar } from '@drawcetz/components/PropertyBar';
import { InteractiveCanvas } from '@drawcetz/components/InteractiveCanvas';
import { ToolInspector } from '@drawcetz/components/ToolInspector';
import { CodePanel } from '@drawcetz/components/CodePanel';
import { DEFAULT_STYLE, useStore } from '@drawcetz/store/useStore';
import { transpileToCeTZ } from '@drawcetz/lib/transpiler';
import { hitShape, shapeBBox } from '@drawcetz/lib/geometry';
import { makeView } from '@drawcetz/lib/viewport';
import { uid } from '@drawcetz/lib/math';
import { strokeToShape, type Vec } from './pen.ts';

const send = (m: any) => parent.postMessage(m, '*');
const codeOf = (shapes: any[], config: any): string => transpileToCeTZ(shapes.filter((s) => s.kind !== 'image'), config);
const ctxOf = (shapes: any[], length: number) => ({ byId: new Map(shapes.map((s) => [s.id, s])), unitsPerPt: 1 / (28.3465 * length) });

// Đưa toàn bộ hình vào giữa khung nhìn.
function fit() {
  const { shapes, canvasConfig, setViewport } = useStore.getState();
  const box = document.querySelector('.dr-canvas')?.getBoundingClientRect();
  if (!box) return;
  const ctx = ctxOf(shapes, canvasConfig.length);
  let b: [number, number, number, number] | null = null;
  for (const s of shapes) {
    let r: any = null;
    try { r = shapeBBox(s, ctx); } catch { /* hình không có khung bao */ }
    if (!r) continue;
    const [x0, y0, x1, y1] = Array.isArray(r) ? (r.flat() as any) : [r.x0 ?? r.minX, r.y0 ?? r.minY, r.x1 ?? r.maxX, r.y1 ?? r.maxY];
    if (![x0, y0, x1, y1].every(Number.isFinite)) continue;
    b = b ? [Math.min(b[0], x0), Math.min(b[1], y0), Math.max(b[2], x1), Math.max(b[3], y1)] : [x0, y0, x1, y1];
  }
  if (!b) { setViewport({ ox: box.width * 0.4, oy: box.height * 0.6, zoom: 1.4 }); return; }
  const unit = 40 * canvasConfig.length;
  const zoom = Math.max(0.4, Math.min(2.4, 0.75 * Math.min(box.width / (unit * Math.max(0.5, b[2] - b[0])), box.height / (unit * Math.max(0.5, b[3] - b[1])))));
  setViewport({ zoom, ox: box.width / 2 - ((b[0] + b[2]) / 2) * unit * zoom, oy: box.height / 2 + ((b[1] + b[3]) / 2) * unit * zoom });
}

const PENS = ['#000000', '#a60000', '#0000b3', '#009900', '#e67300', '#843384'];

function InkLayer({ mode, color, width, recognize }: { mode: 'pen' | 'erase'; color: string; width: number; recognize: boolean }) {
  const ref = useRef<SVGSVGElement>(null);
  const [live, setLive] = useState<Vec[]>([]);
  const pts = useRef<Vec[]>([]);
  const at = (e: { clientX: number; clientY: number }): Vec => { const r = ref.current!.getBoundingClientRect(); return [e.clientX - r.left, e.clientY - r.top]; };
  const view = () => { const s = useStore.getState(); return makeView(s.viewport, s.canvasConfig.length); };
  const erase = (p: Vec) => {
    const s = useStore.getState(), v = view(), m = v.toMath(p), ctx = ctxOf(s.shapes, s.canvasConfig.length);
    const hit = [...s.shapes].reverse().find((x: any) => { try { return hitShape(x, ctx, m, 8 / v.k); } catch { return false; } });
    if (hit) { s.setSelectedIds([(hit as any).id]); useStore.getState().deleteSelected(); }
  };
  return (
    <svg ref={ref} className={'dr-ink ' + mode}
      onPointerDown={(e) => {
        if (e.button !== 0) return;
        e.currentTarget.setPointerCapture(e.pointerId);
        if (mode === 'erase') { pts.current = [at(e)]; erase(at(e)); return; }
        pts.current = [at(e)]; setLive(pts.current);
      }}
      onPointerMove={(e) => {
        if (!pts.current.length) return;
        if (mode === 'erase') { erase(at(e)); return; }
        // Lấy đủ điểm giữa hai khung hình để nét nhanh không bị gãy.
        const list = (e.nativeEvent as any).getCoalescedEvents?.() || [];
        for (const c of list.length ? list : [e.nativeEvent]) { const p = at(c), l = pts.current[pts.current.length - 1]; if (Math.hypot(p[0] - l[0], p[1] - l[1]) > 1.5) pts.current = [...pts.current, p]; }
        setLive(pts.current);
      }}
      onPointerUp={() => {
        const raw = pts.current;
        pts.current = []; setLive([]);
        if (mode === 'erase') return;
        const s = useStore.getState(), v = view();
        const shape = strokeToShape(raw.map((p) => v.toMath(p)), recognize, s.canvasConfig.snap ? s.canvasConfig.gridStep : 0);
        if (!shape) return;
        const style = { ...DEFAULT_STYLE, stroke: color, thickness: width };
        s.addShape({ id: uid('ink'), style, ...shape, ...(shape.kind === 'catmull' ? { tension: 0.5 } : {}), ...(shape.kind === 'rect' ? { radius: 0 } : {}) });
        useStore.getState().setSelectedIds([]);
      }}
      onWheel={(e) => document.querySelector('.dr-canvas > div > svg')?.dispatchEvent(new WheelEvent('wheel', e.nativeEvent))}>
      {live.length > 1 && <polyline points={live.map((p) => p.join(',')).join(' ')} fill="none" stroke={color} strokeWidth={Math.max(1.5, width * 1.4)} strokeLinecap="round" strokeLinejoin="round" />}
    </svg>
  );
}

function DrawApp() {
  const shapes = useStore((s: any) => s.shapes);
  const config = useStore((s: any) => s.canvasConfig);
  const activeTool = useStore((s: any) => s.activeTool);
  const [ink, setInk] = useState<'pen' | 'erase' | null>(null);
  const [color, setColor] = useState(PENS[0]);
  const [width, setWidth] = useState(1);
  const [recognize, setRecognize] = useState(true);
  const [panel, setPanel] = useState<'result' | 'code' | null>('result');
  const [result, setResult] = useState<{ svg?: string; error?: string }>({});
  const initial = useRef('[]');
  const seq = useRef(0);
  const code = useMemo(() => codeOf(shapes, config), [shapes, config]);

  useEffect(() => {
    const on = (e: MessageEvent) => {
      if (e.source !== parent) return;
      const m = e.data;
      if (m?.type === 'load') {
        useStore.getState().importAST(m.shapes || []);
        if (m.config) useStore.getState().setCanvasConfig(m.config);
        initial.current = JSON.stringify(m.shapes || []);
        setInk(null);
        setTimeout(fit, 60);
      }
      if (m?.type === 'preview' && m.id === seq.current) setResult(m.error ? { error: m.error } : { svg: m.svg });
    };
    addEventListener('message', on);
    send({ type: 'ready' });
    return () => removeEventListener('message', on);
  }, []);
  // Chọn công cụ của DrawCetz thì cất bút.
  useEffect(() => { if (activeTool !== 'select') setInk(null); }, [activeTool]);
  useEffect(() => {
    send({ type: 'dirty', dirty: JSON.stringify(shapes) !== initial.current });
    if (!shapes.length) { seq.current++; setResult({}); return; }
    const t = setTimeout(() => { send({ type: 'preview', id: ++seq.current, code }); }, 350);
    return () => clearTimeout(t);
  }, [code]);
  useEffect(() => {
    const k = (e: KeyboardEvent) => {
      const t = e.target as HTMLElement;
      if (/INPUT|TEXTAREA|SELECT/.test(t.tagName)) return;
      if (e.key === 'Escape') setInk(null);
      else if (!e.ctrlKey && !e.altKey && e.key.toLowerCase() === 'n') pen('pen');
      else if (!e.ctrlKey && !e.altKey && e.key.toLowerCase() === 'e') pen('erase');
    };
    addEventListener('keydown', k);
    return () => removeEventListener('keydown', k);
  });
  const pen = (m: 'pen' | 'erase') => { useStore.getState().setActiveTool('select'); setInk((v) => (v === m ? null : m)); };
  const payload = () => ({ shapes, config: { length: config.length, gridStep: config.gridStep }, code });

  return (
    <div className="dr-app" onClickCapture={(e) => { if ((e.target as HTMLElement).closest('nav')) setInk(null); }}>
      <div className="dr-bar">
        <button className="ghost" onClick={() => send({ type: 'cancel' })}><X size={16} />Hủy</button>
        <i />
        <button className={ink === 'pen' ? 'on' : ''} title="Bút vẽ tay (N)" onClick={() => pen('pen')}><PenLine size={16} />Bút</button>
        <button className={ink === 'erase' ? 'on' : ''} title="Tẩy: quét qua hình để xóa (E)" onClick={() => pen('erase')}><Eraser size={16} />Tẩy</button>
        {ink === 'pen' && <>
          <span className="dr-pens">{PENS.map((c) => <button key={c} className={c === color ? 'on' : ''} style={{ background: c }} onClick={() => setColor(c)} />)}<label style={{ background: color }}><input type="color" value={color} onChange={(e) => setColor(e.target.value)} /></label></span>
          <select value={width} onChange={(e) => setWidth(Number(e.target.value))} title="Độ dày nét">{[0.4, 0.6, 0.8, 1, 1.2, 1.6, 2.4].map((w) => <option key={w} value={w}>{w}pt</option>)}</select>
          <button className={recognize ? 'on' : ''} title="Nét gần thẳng, tròn, chữ nhật… được nắn thành hình chuẩn" onClick={() => setRecognize(!recognize)}><Shapes size={16} />Tự nắn hình</button>
        </>}
        <span className="grow" />
        <button className={panel === 'result' ? 'on' : ''} onClick={() => setPanel(panel === 'result' ? null : 'result')}><Eye size={16} />Kết quả</button>
        <button className={panel === 'code' ? 'on' : ''} onClick={() => setPanel(panel === 'code' ? null : 'code')}><Code2 size={16} />Mã CeTZ</button>
        <button disabled={!shapes.length} title="Lưu vào thư viện hình để dùng lại" onClick={() => send({ type: 'library', ...payload() })}><Star size={16} />Lưu thư viện</button>
        <button className="done" disabled={!shapes.length || !!result.error} onClick={() => send({ type: 'done', ...payload() })}><Check size={16} />Đưa vào tài liệu</button>
      </div>
      <TopBar />
      <PropertyBar />
      <main className="dr-main">
        <ToolInspector />
        <section className="dr-canvas" aria-label="Interactive Canvas">
          <InteractiveCanvas />
          {ink && <InkLayer mode={ink} color={color} width={width} recognize={recognize} />}
        </section>
        {panel === 'result' && <aside className="dr-panel"><h5>Kết quả dựng bằng Typst</h5>
          <div className="dr-result">{result.error ? <pre>{result.error}</pre> : result.svg ? <img src={'data:image/svg+xml;utf8,' + encodeURIComponent(result.svg)} alt="" /> : <span>Vẽ gì đó để xem kết quả</span>}</div></aside>}
        {panel === 'code' && <aside className="dr-panel code"><CodePanel /></aside>}
      </main>
    </div>
  );
}
createRoot(document.getElementById('root')!).render(<DrawApp />);
