import { create } from 'zustand';
import type {
  CanvasConfig,
  Shape,
  Style,
  ToolId,
  ToolOptions,
  Vec,
} from '../types';
import { uid } from '../lib/math';
import { duplicateDrawing } from '../lib/duplicateDrawing';
import type { Viewport } from '../lib/viewport';
import { combineShapes, type BoolOp } from '../lib/boolean';
import { selectionBox, transformShape, scaleAbout, rotateAbout, type Affine } from '../lib/transform';
import { moveShape, type Ctx } from '../lib/geometry';

// Gom nhiều thay đổi (mỗi bước kéo chuột) thành một bước hoàn tác: beginBatch() lúc nhấn, endBatch() lúc nhả.
let batching = false, batchDirty = false;
const ctxOf = (shapes: Shape[], length: number): Ctx => ({ byId: new Map(shapes.map((s) => [s.id, s])), unitsPerPt: 1 / (28.3465 * (length || 1)) });
export type AlignMode = 'left' | 'hcenter' | 'right' | 'top' | 'vcenter' | 'bottom' | 'hspace' | 'vspace';

export const DEFAULT_STYLE: Style = {
  stroke: '#000000',
  thickness: 0.8,
  dash: 'solid',
  fill: null,
  fillOpacity: 0.2,
  markStart: null,
  markEnd: null,
  markMid: null,
};

export const DEFAULT_TOOL_OPTIONS: ToolOptions = {
  pointMarker: 'dot',
  textFrame: 'none',
  textDefault: '$A$',
  circleMode: 'circle',
  arcMode: 'OPEN',
  rectRadius: 0,
  ngonSides: 5,
  angleType: 'angle',
  angleLabel: '$alpha$',
  solidType: 'pyramid3',
  plotExpr: '1.6 * cos(pi/2 * x)',
  plotA: 0,
  plotB: 6,
  plotSamples: 100,
  waveA: 1.2,
  waveLambda: 3,
  wavePhase: 0,
  projShowX: true,
  projShowY: true,
  projFootDots: true,
  areaPattern: 'fill',
  springAmp: 0.3,
  springSeg: 8,
  zigzagAmp: 0.25,
  zigzagSeg: 6,
  wallSide: 1,
  braceLabel: '$L$',
  stencilType: 'capacitor',
  nodeFrame: 'rect',
  connectorLabel: '$f$',
};

export const DEFAULT_CANVAS_CONFIG: CanvasConfig = {
  length: 1.0,
  gridStep: 0.5,
  snap: true,
  showGrid: true,
  snapKeyPoints: true,
  snapAxis: true,
};

interface AppState {
  shapes: Shape[];
  selectedIds: string[];
  activeTool: ToolId;
  toolOptions: ToolOptions;
  canvasConfig: CanvasConfig;
  viewport: Viewport;
  
  // History
  history: Shape[][];
  historyIndex: number;

  // Actions
  setActiveTool: (tool: ToolId) => void;
  setToolOptions: (opts: Partial<ToolOptions>) => void;
  setCanvasConfig: (cfg: Partial<CanvasConfig>) => void;
  setViewport: (vp: Partial<Viewport>) => void;
  setSelectedIds: (ids: string[]) => void;
  selectAll: () => void;

  addShape: (shape: Shape) => void;
  /** Add several shapes as one undo step and select them (assemblies, pasted groups). */
  insertShapes: (shapes: Shape[]) => void;
  /** Change the drawing order of the selection; later shapes cover earlier ones. */
  reorderSelected: (mode: 'front' | 'back' | 'forward' | 'backward') => void;
  updateShape: (id: string, patch: Partial<Shape>) => void;
  /** Thay nhiều hình một lần (kéo, biến đổi nhiều hình); cùng một bước hoàn tác. */
  updateShapes: (changed: Shape[]) => void;
  /** true trong lúc đang kéo (di chuyển, biến đổi, tay nắm): các bảng bên ngoài giữ nguyên để khung vẽ không xê dịch. */
  busy: boolean;
  beginBatch: () => void;
  endBatch: () => void;
  groupSelected: () => void;
  ungroupSelected: () => void;
  /** Ghép các hình kín đang chọn (thứ tự vẽ: hình dưới cùng là hình bị trừ). */
  combineSelected: (op: BoolOp) => boolean;
  /** Biến đổi afin các hình đang chọn quanh khung bao chung (lật, xoay, phóng). */
  transformSelected: (kind: 'flipH' | 'flipV' | 'rotate' | 'scale', value?: number) => void;
  alignSelected: (mode: AlignMode) => void;
  duplicateSelected: (offset: Vec) => void;
  updateSelectedStyle: (patch: Partial<Style>) => void;
  deleteSelected: () => void;
  clearAll: () => void;
  
  undo: () => void;
  redo: () => void;
  canUndo: () => boolean;
  canRedo: () => boolean;

  loadSample: (sample: 'harmonic' | 'resonance') => void;
  importAST: (shapes: Shape[]) => void;
}

const MAX_HISTORY = 40;

export const useStore = create<AppState>((set, get) => ({
  shapes: [],
  selectedIds: [],
  activeTool: 'select',
  toolOptions: DEFAULT_TOOL_OPTIONS,
  canvasConfig: DEFAULT_CANVAS_CONFIG,
  viewport: { ox: 380, oy: 320, zoom: 1 },

  history: [[]],
  historyIndex: 0,

  setActiveTool: (activeTool) => set({ activeTool, selectedIds: [] }),
  setToolOptions: (opts) =>
    set((state) => ({ toolOptions: { ...state.toolOptions, ...opts } })),
  setCanvasConfig: (cfg) =>
    set((state) => ({ canvasConfig: { ...state.canvasConfig, ...cfg } })),
  setViewport: (vp) =>
    set((state) => ({ viewport: { ...state.viewport, ...vp } })),
  setSelectedIds: (selectedIds) => set({ selectedIds }),
  selectAll: () => set((state) => ({ selectedIds: state.shapes.map((s) => s.id) })),

  addShape: (shape) => {
    const { shapes, history, historyIndex } = get();
    const next = [...shapes, shape];
    const newHist = history.slice(0, historyIndex + 1);
    newHist.push(next);
    if (newHist.length > MAX_HISTORY) newHist.shift();
    set({
      shapes: next,
      selectedIds: [shape.id],
      history: newHist,
      historyIndex: newHist.length - 1,
    });
  },

  insertShapes: (added) => {
    if(!added.length)return;
    const {shapes,history,historyIndex}=get();
    const next=[...shapes,...added],newHist=history.slice(0,historyIndex+1);
    newHist.push(next);if(newHist.length>MAX_HISTORY)newHist.shift();
    set({shapes:next,selectedIds:added.map(s=>s.id),history:newHist,historyIndex:newHist.length-1});
  },

  reorderSelected: (mode) => {
    const {shapes,selectedIds,history,historyIndex}=get();
    const picked=new Set(selectedIds),next=shapes.slice();
    if(mode==='front'||mode==='back'){
      const sel=shapes.filter(s=>picked.has(s.id)),rest=shapes.filter(s=>!picked.has(s.id));
      next.splice(0,next.length,...(mode==='front'?[...rest,...sel]:[...sel,...rest]));
    } else if(mode==='forward'){
      for(let i=next.length-2;i>=0;i--)if(picked.has(next[i].id)&&!picked.has(next[i+1].id))[next[i],next[i+1]]=[next[i+1],next[i]];
    } else {
      for(let i=1;i<next.length;i++)if(picked.has(next[i].id)&&!picked.has(next[i-1].id))[next[i],next[i-1]]=[next[i-1],next[i]];
    }
    if(next.every((s,i)=>s===shapes[i]))return;
    const newHist=history.slice(0,historyIndex+1);
    newHist.push(next);if(newHist.length>MAX_HISTORY)newHist.shift();
    set({shapes:next,history:newHist,historyIndex:newHist.length-1});
  },

  updateShape: (id, patch) => {
    const { shapes, history, historyIndex } = get();
    const next = shapes.map((s) => (s.id === id ? ({ ...s, ...patch } as Shape) : s));
    if (batching) { batchDirty = true; set({ shapes: next }); return; }
    const newHist = history.slice(0, historyIndex + 1);
    newHist.push(next);
    if (newHist.length > MAX_HISTORY) newHist.shift();
    set({
      shapes: next,
      history: newHist,
      historyIndex: newHist.length - 1,
    });
  },

  updateShapes: (changed) => {
    if (!changed.length) return;
    const map = new Map(changed.map((s) => [s.id, s]));
    const { shapes, history, historyIndex } = get();
    const next = shapes.map((s) => map.get(s.id) ?? s);
    if (batching) { batchDirty = true; set({ shapes: next }); return; }
    const newHist = history.slice(0, historyIndex + 1);
    newHist.push(next); if (newHist.length > MAX_HISTORY) newHist.shift();
    set({ shapes: next, history: newHist, historyIndex: newHist.length - 1 });
  },
  busy: false,
  beginBatch: () => { batching = true; batchDirty = false; set({ busy: true }); },
  endBatch: () => {
    if (!batching) return;
    batching = false;
    set({ busy: false });
    if (!batchDirty) return;
    const { shapes, history, historyIndex } = get();
    const newHist = history.slice(0, historyIndex + 1);
    newHist.push(shapes); if (newHist.length > MAX_HISTORY) newHist.shift();
    set({ history: newHist, historyIndex: newHist.length - 1 });
  },
  groupSelected: () => {
    const { selectedIds, shapes } = get();
    if (selectedIds.length < 2) return;
    const g = uid('nhom'), ids = new Set(selectedIds);
    get().updateShapes(shapes.filter((s) => ids.has(s.id)).map((s) => ({ ...s, group: g })));
  },
  ungroupSelected: () => {
    const { selectedIds, shapes } = get();
    const ids = new Set(selectedIds);
    get().updateShapes(shapes.filter((s) => ids.has(s.id) && s.group).map((s) => { const c = { ...s }; delete c.group; return c; }));
  },
  combineSelected: (op) => {
    const { shapes, selectedIds, canvasConfig, history, historyIndex } = get();
    const ids = new Set(selectedIds), picked = shapes.filter((s) => ids.has(s.id));
    const ctx = ctxOf(shapes, canvasConfig.length);
    let result = null;
    try { result = combineShapes(picked, op, ctx); } catch { result = null; }
    if (!result) return false;
    // Hình ghép nằm đúng lớp của hình dưới cùng; các hình gốc bị thay.
    const at = shapes.findIndex((s) => ids.has(s.id));
    const next = shapes.filter((s) => !ids.has(s.id));
    next.splice(Math.min(at, next.length), 0, result);
    const newHist = history.slice(0, historyIndex + 1);
    newHist.push(next); if (newHist.length > MAX_HISTORY) newHist.shift();
    set({ shapes: next, selectedIds: [result.id], history: newHist, historyIndex: newHist.length - 1 });
    return true;
  },
  transformSelected: (kind, value = 0) => {
    const { shapes, selectedIds, canvasConfig } = get();
    const ids = new Set(selectedIds), picked = shapes.filter((s) => ids.has(s.id));
    const b = selectionBox(picked, ctxOf(shapes, canvasConfig.length));
    if (!b) return;
    const c: Vec = [(b.x0 + b.x1) / 2, (b.y0 + b.y1) / 2];
    const m: Affine = kind === 'flipH' ? scaleAbout(c, -1, 1) : kind === 'flipV' ? scaleAbout(c, 1, -1) : kind === 'rotate' ? rotateAbout(c, value) : scaleAbout(c, value || 1, value || 1);
    get().updateShapes(picked.map((s) => transformShape(s, m)));
  },
  alignSelected: (mode) => {
    const { shapes, selectedIds, canvasConfig } = get();
    const ids = new Set(selectedIds), ctx = ctxOf(shapes, canvasConfig.length);
    // Căn theo từng nhóm: các hình cùng nhóm di chuyển như một khối.
    const units = new Map<string, Shape[]>();
    for (const s of shapes.filter((s) => ids.has(s.id))) { const k = s.group ?? s.id; units.set(k, [...(units.get(k) ?? []), s]); }
    const items = [...units.values()].map((list) => ({ list, b: selectionBox(list, ctx) })).filter((x) => x.b) as { list: Shape[]; b: NonNullable<ReturnType<typeof selectionBox>> }[];
    if (items.length < 2) return;
    const all = selectionBox(items.flatMap((x) => x.list), ctx)!;
    const out: Shape[] = [];
    const shift = (x: (typeof items)[number], d: Vec) => { if (Math.abs(d[0]) > 1e-9 || Math.abs(d[1]) > 1e-9) out.push(...x.list.map((s) => moveShape(s, d))); };
    if (mode === 'hspace' || mode === 'vspace') {
      const h = mode === 'hspace', sorted = [...items].sort((a, b) => (h ? a.b.x0 - b.b.x0 : a.b.y0 - b.b.y0));
      const total = sorted.reduce((t, x) => t + (h ? x.b.x1 - x.b.x0 : x.b.y1 - x.b.y0), 0);
      const gap = ((h ? all.x1 - all.x0 : all.y1 - all.y0) - total) / (sorted.length - 1);
      let at = h ? all.x0 : all.y0;
      for (const x of sorted) { shift(x, h ? [at - x.b.x0, 0] : [0, at - x.b.y0]); at += (h ? x.b.x1 - x.b.x0 : x.b.y1 - x.b.y0) + gap; }
    } else for (const x of items) {
      const d: Vec = mode === 'left' ? [all.x0 - x.b.x0, 0] : mode === 'right' ? [all.x1 - x.b.x1, 0] : mode === 'hcenter' ? [(all.x0 + all.x1) / 2 - (x.b.x0 + x.b.x1) / 2, 0]
        : mode === 'top' ? [0, all.y1 - x.b.y1] : mode === 'bottom' ? [0, all.y0 - x.b.y0] : [0, (all.y0 + all.y1) / 2 - (x.b.y0 + x.b.y1) / 2];
      shift(x, d);
    }
    get().updateShapes(out);
  },

  duplicateSelected: (offset) => {
    if(!offset.every(Number.isFinite))return;
    const {shapes,selectedIds,history,historyIndex}=get();
    const copies=duplicateDrawing(shapes,selectedIds,offset);if(!copies.length)return;
    const next=[...shapes,...copies],newHist=history.slice(0,historyIndex+1);
    newHist.push(next);if(newHist.length>MAX_HISTORY)newHist.shift();
    set({shapes:next,selectedIds:copies.map(s=>s.id),history:newHist,historyIndex:newHist.length-1});
  },

  updateSelectedStyle: (patch) => {
    const { shapes, selectedIds, history, historyIndex } = get();
    if (selectedIds.length === 0) return;
    const next = shapes.map((s) =>
      selectedIds.includes(s.id)
        ? ({ ...s, style: { ...s.style, ...patch } } as Shape)
        : s
    );
    const newHist = history.slice(0, historyIndex + 1);
    newHist.push(next);
    if (newHist.length > MAX_HISTORY) newHist.shift();
    set({
      shapes: next,
      history: newHist,
      historyIndex: newHist.length - 1,
    });
  },

  deleteSelected: () => {
    const { shapes, selectedIds, history, historyIndex } = get();
    if (selectedIds.length === 0) return;
    const removed=new Set(selectedIds);
    for(const s of shapes)if(removed.has(s.id)&&s.kind==='node')removed.add(s.name);
    const next = shapes.filter((s) => !removed.has(s.id)&&!(s.kind==='connector'&&(removed.has(s.from)||removed.has(s.to)))&&!(s.kind==='boundary-region'&&s.boundaryIds.some(id=>removed.has(id))));
    const newHist = history.slice(0, historyIndex + 1);
    newHist.push(next);
    if (newHist.length > MAX_HISTORY) newHist.shift();
    set({
      shapes: next,
      selectedIds: [],
      history: newHist,
      historyIndex: newHist.length - 1,
    });
  },

  clearAll: () => {
    const { history, historyIndex } = get();
    const newHist = history.slice(0, historyIndex + 1);
    newHist.push([]);
    set({
      shapes: [],
      selectedIds: [],
      history: newHist,
      historyIndex: newHist.length - 1,
    });
  },

  undo: () => {
    const { history, historyIndex } = get();
    if (historyIndex > 0) {
      const nextIdx = historyIndex - 1;
      set({
        shapes: history[nextIdx],
        selectedIds: get().selectedIds.filter(id => history[nextIdx].some(s => s.id === id)),
        historyIndex: nextIdx,
      });
    }
  },

  redo: () => {
    const { history, historyIndex } = get();
    if (historyIndex < history.length - 1) {
      const nextIdx = historyIndex + 1;
      set({
        shapes: history[nextIdx],
        selectedIds: get().selectedIds.filter(id => history[nextIdx].some(s => s.id === id)),
        historyIndex: nextIdx,
      });
    }
  },

  canUndo: () => get().historyIndex > 0,
  canRedo: () => get().historyIndex < get().history.length - 1,

  loadSample: (sample) => {
    if (sample === 'harmonic') {
      // 1. Dao động điều hòa: x(t) = 2 cos(pi * t)
      const sAxes: Shape = {
        id: uid('ax'),
        kind: 'axes',
        xmin: -0.5,
        xmax: 5.5,
        ymin: -2.8,
        ymax: 2.8,
        xlabel: '$t " (s)"$',
        ylabel: '$x " (cm)"$',
        origin: true,
        ticks: true,
        tickLabels: false,
        tickStep: 1,
        grid: true,
        style: { ...DEFAULT_STYLE, thickness: 0.8 },
      };

      const plotId = uid('plt');
      const sPlot: Shape = {
        id: plotId,
        kind: 'plot',
        expr: '2 * cos(pi * x)',
        a: 0,
        b: 5,
        samples: 120,
        style: { ...DEFAULT_STYLE, stroke: '#0284c7', thickness: 1.4 },
      };

      const sProj1: Shape = {
        id: uid('proj'),
        kind: 'projection',
        p: [0, 2],
        showX: true,
        showY: true,
        dot: true,
        footDots: true,
        labelX: '',
        labelY: '$A = 2$',
        style: { ...DEFAULT_STYLE, thickness: 0.4, dash: 'dashed' },
      };

      const sProj2: Shape = {
        id: uid('proj'),
        kind: 'projection',
        p: [1, -2],
        showX: true,
        showY: true,
        dot: true,
        footDots: true,
        labelX: '$T/2$',
        labelY: '$-A$',
        style: { ...DEFAULT_STYLE, thickness: 0.4, dash: 'dashed' },
      };

      const sProj3: Shape = {
        id: uid('proj'),
        kind: 'projection',
        p: [2, 2],
        showX: true,
        showY: true,
        dot: true,
        footDots: true,
        labelX: '$T$',
        labelY: '',
        style: { ...DEFAULT_STYLE, thickness: 0.4, dash: 'dashed' },
      };

      const sBrace: Shape = {
        id: uid('brc'),
        kind: 'brace',
        p1: [0, 2.3],
        p2: [2, 2.3],
        amplitude: 0.35,
        label: '$T = 2"s"$',
        flip: false,
        style: { ...DEFAULT_STYLE, thickness: 0.8 },
      };

      const sSpring: Shape = {
        id: uid('sp'),
        kind: 'spring',
        p1: [3, 2],
        p2: [5, 2],
        amplitude: 0.25,
        segments: 8,
        style: { ...DEFAULT_STYLE, thickness: 0.8 },
      };

      const sMass: Shape = {
        id: uid('st'),
        kind: 'stencil',
        type: 'mass',
        p: [5.35, 2],
        rot: 0,
        scale: 0.8,
        label: '$m$',
        style: { ...DEFAULT_STYLE },
      };

      const nextShapes = [sAxes, sPlot, sProj1, sProj2, sProj3, sBrace, sSpring, sMass];
      set({
        shapes: nextShapes,
        selectedIds: [],
        history: [nextShapes],
        historyIndex: 0,
        viewport: { ox: 180, oy: 360, zoom: 1.1 },
      });
    } else if (sample === 'resonance') {
      // 2. Cộng hưởng cơ học: Đồ thị biên độ theo tần số
      const sAxes: Shape = {
        id: uid('ax'),
        kind: 'axes',
        xmin: -0.4,
        xmax: 5.6,
        ymin: -0.4,
        ymax: 4.6,
        xlabel: '$omega " (rad/s)"$',
        ylabel: '$A " (cm)"$',
        origin: true,
        ticks: true,
        tickLabels: false,
        tickStep: 1,
        grid: true,
        style: { ...DEFAULT_STYLE, thickness: 0.8 },
      };

      const plotId = uid('plt');
      const sPlot: Shape = {
        id: plotId,
        kind: 'plot',
        expr: '0.4 + 3.5 / (1 + 4 * (x - 2.8)^2)',
        a: 0.2,
        b: 5.2,
        samples: 150,
        style: { ...DEFAULT_STYLE, stroke: '#e11d48', thickness: 1.5 },
      };

      const sArea: Shape = {
        id: uid('ar'),
        kind: 'area',
        plotId: plotId,
        lowerId: null,
        a: 2.2,
        b: 3.4,
        pattern: 'fill',
        style: { ...DEFAULT_STYLE, fill: '#fda4af', fillOpacity: 0.35 },
      };

      const sProjPeak: Shape = {
        id: uid('proj'),
        kind: 'projection',
        p: [2.8, 3.9],
        showX: true,
        showY: true,
        dot: true,
        footDots: true,
        labelX: '$omega_0$',
        labelY: '$A_"max"$',
        style: { ...DEFAULT_STYLE, thickness: 0.5, dash: 'dashed' },
      };

      const sText: Shape = {
        id: uid('txt'),
        kind: 'text',
        p: [3.4, 4.1],
        text: '$omega = omega_0: "Cộng hưởng"$',
        anchor: 'west',
        padding: 4,
        frame: 'rect',
        style: { ...DEFAULT_STYLE, stroke: '#e11d48', fill: '#ffffff', fillOpacity: 0.9 },
      };

      const nextShapes = [sAxes, sArea, sPlot, sProjPeak, sText];
      set({
        shapes: nextShapes,
        selectedIds: [],
        history: [nextShapes],
        historyIndex: 0,
        viewport: { ox: 180, oy: 420, zoom: 1.15 },
      });
    }
  },

  importAST: (shapes) => {
    set({
      shapes,
      selectedIds: [],
      history: [shapes],
      historyIndex: 0,
    });
  },
}));
