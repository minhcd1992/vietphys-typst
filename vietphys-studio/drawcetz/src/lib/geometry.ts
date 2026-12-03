import type {
  Anchor,
  ConnectorShape,
  Dash,
  MarkSym,
  NodeShape,
  PlotShape,
  Shape,
  Style,
  TextFrame,
  Vec,
} from '../types';
import {
  add,
  anchorUnit,
  angleDeg,
  bboxOf,
  bboxUnion,
  dist,
  distToPolyline,
  dot,
  len,
  lerp,
  mid,
  mul,
  norm,
  perp,
  pointInPolygon,
  polar,
  rot,
  sub,
  type BBox,
} from './math';
import { compileExpr, findExtrema, findRoots, sampleFunction } from './expr';
import { solidGeom } from './solids';
import { isSpherical, sphericalFrame, sphericalBounds } from './spherical';
import { stencilDefinition, stencilPorts, stencilAnchors, stencilHandles, applyStencilHandle, type SPrim } from './stencils';
import { hasLensProfile, lensProfileKeys } from './lensProfile';
import { labelWidthEm } from './mathText';
import { projectionLabels } from './projectionLabels';
import { expandTool, isExpandedTool, pathDecorations, axesPoint, axesLocalPoint, circleFrame, weightedCenter, pointPositions, spatialProject } from './drawingTools';
import { regionGeometry, regionShapes } from './plotRegion';
import { boundaryRegionShapes, boundaryPath } from './boundaryRegion';
import { pathBodyStyle, springSpan, hatchRings } from './pathExtras';

export const FONT_PT = 8;

// ─────────────────────────── Render primitives ───────────────────────────
export interface PrimStyle {
  stroke: string | null;
  width: number; // pt
  dash: Dash;
  fill: string | null;
  fillOpacity: number;
  markStart: MarkSym | null;
  markEnd: MarkSym | null;
  markMid: MarkSym | null;
  markFill?: boolean;
  markLength?: number;
  markWidth?: number;
  markInset?: number;
  markPosition?: number;
  fontSize?: number;
  pattern?: 'hatch';
}

export type Prim =
  | { t: 'path'; pts: Vec[]; closed: boolean; st: PrimStyle; deco?: boolean; cubics?: [Vec, Vec, Vec, Vec][]; /** lỗ (vòng trong) của hình ghép, tô even-odd */ holes?: Vec[][] }
  | {
      t: 'text';
      p: Vec;
      text: string;
      anchor: Anchor;
      padding: number;
      frame: TextFrame;
      st: PrimStyle;
      bg?: string;
    }
  | { t: 'dot'; p: Vec; r: number; fill: string; stroke: string | null; strokeW: number }
  | { t: 'image'; p: Vec; w: number; h: number; src: string; opacity: number };

export interface Ctx {
  byId: Map<string, Shape>;
  unitsPerPt: number;
}

export const toPrimStyle = (s: Style): PrimStyle => ({
  stroke: s.stroke,
  width: s.thickness,
  dash: s.dash,
  fill: s.fill,
  fillOpacity: s.fillOpacity,
  markStart: s.markStart,
  markEnd: s.markEnd,
  markMid: s.markMid,
  markFill: s.markFill ?? true,
  markLength: s.markLength,
  markWidth: s.markWidth,
  markInset: s.markInset,
  markPosition: s.markPosition,
  fontSize: s.fontSize,
});
const plain = (st: PrimStyle): PrimStyle => ({ ...st, markStart: null, markEnd: null, markMid: null });
const thin = (st: PrimStyle, w = 0.5, dash: Dash = 'solid'): PrimStyle => ({
  ...plain(st),
  width: w,
  dash,
  fill: null,
});
const BLACK_LINE: PrimStyle = {
  stroke: '#000000',
  width: 0.8,
  dash: 'solid',
  fill: null,
  fillOpacity: 1,
  markStart: null,
  markEnd: null,
  markMid: null,
};

// ─────────────────────────── Sampling helpers ────────────────────────────
export function ellipsePts(c: Vec, rx: number, ry: number, a0 = 0, a1 = 360, n = 96): Vec[] {
  const out: Vec[] = [];
  const steps = Math.max(8, Math.ceil((n * Math.abs(a1 - a0)) / 360));
  for (let i = 0; i <= steps; i++) {
    const a = ((a0 + ((a1 - a0) * i) / steps) * Math.PI) / 180;
    out.push([c[0] + rx * Math.cos(a), c[1] + ry * Math.sin(a)]);
  }
  return out;
}

export function bezierPts(p: Vec[], n = 48): Vec[] {
  const [s, e, c1, c2] = p;
  const out: Vec[] = [];
  for (let i = 0; i <= n; i++) {
    const t = i / n;
    const u = 1 - t;
    if (!c1) out.push(lerp(s, e, t));
    else if (!c2)
      out.push([u * u * s[0] + 2 * u * t * c1[0] + t * t * e[0], u * u * s[1] + 2 * u * t * c1[1] + t * t * e[1]]);
    else
      out.push([
        u * u * u * s[0] + 3 * u * u * t * c1[0] + 3 * u * t * t * c2[0] + t * t * t * e[0],
        u * u * u * s[1] + 3 * u * u * t * c1[1] + 3 * u * t * t * c2[1] + t * t * t * e[1],
      ]);
  }
  return out;
}

export function catmullPts(pts: Vec[], tension: number, closed: boolean, n = 20): Vec[] {
  if (pts.length < 2) return pts.slice();
  const P = closed ? pts : [pts[0], ...pts, pts[pts.length - 1]];
  const out: Vec[] = [];
  const k = tension / 3;
  const count = closed ? pts.length : pts.length - 1;
  for (let i = 0; i < count; i++) {
    const idx = (j: number) => (closed ? P[(j + P.length) % P.length] : P[j]);
    const p0 = closed ? idx(i - 1) : idx(i);
    const p1 = closed ? idx(i) : idx(i + 1);
    const p2 = closed ? idx(i + 1) : idx(i + 2);
    const p3 = closed ? idx(i + 2) : idx(i + 3);
    const c1 = add(p1, mul(sub(p2, p0), k));
    const c2 = sub(p2, mul(sub(p3, p1), k));
    const seg = bezierPts([p1, p2, c1, c2], n);
    out.push(...(i === 0 ? seg : seg.slice(1)));
  }
  return out;
}

export function roundedRectPts(a: Vec, b: Vec, r: number): Vec[] {
  const x0 = Math.min(a[0], b[0]),
    x1 = Math.max(a[0], b[0]),
    y0 = Math.min(a[1], b[1]),
    y1 = Math.max(a[1], b[1]);
  const rr = Math.min(r, (x1 - x0) / 2, (y1 - y0) / 2);
  if (rr <= 1e-6)
    return [
      [x0, y0],
      [x1, y0],
      [x1, y1],
      [x0, y1],
    ];
  return [
    ...ellipsePts([x1 - rr, y0 + rr], rr, rr, 270, 360, 32),
    ...ellipsePts([x1 - rr, y1 - rr], rr, rr, 0, 90, 32),
    ...ellipsePts([x0 + rr, y1 - rr], rr, rr, 90, 180, 32),
    ...ellipsePts([x0 + rr, y0 + rr], rr, rr, 180, 270, 32),
  ];
}

export const ngonPts = (c: Vec, r: number, n: number, rotDeg: number): Vec[] =>
  Array.from({ length: Math.max(3, n) }, (_, i) => polar(c, r, rotDeg + 90 + (360 * i) / Math.max(3, n)));

/** Straight, open CeTZ 0.5.1 coil with its default factor of 150%.
 * Each symmetric arc passes through its midpoint at amplitude / 2;
 * ellipsize-cubic places the controls at 4/3 of that midpoint offset.
 */
export function coilCubics(p1: Vec, p2: Vec, amp: number, segs: number): [Vec, Vec, Vec, Vec][] {
  const L = dist(p1, p2);
  if (L < 1e-9) return [];
  const u = norm(sub(p2, p1));
  const nrm = perp(u);
  const N = Math.max(1, Math.round(segs));
  const phase = L / N;
  const overshoot = phase / 2;
  const over = (i: number) => N === 1 ? 0 : i / (N - 1) * overshoot;
  const at = (d: number) => add(p1, mul(u, d));
  const out: [Vec, Vec, Vec, Vec][] = [];
  const arc = (a: Vec, b: Vec, sign: number) => {
    const offset = mul(nrm, sign * amp * 2 / 3);
    out.push([a, b, add(a, offset), add(b, offset)]);
  };
  for (let i = 0; i < N; i++) {
    const a = at(i * phase - over(i));
    const b = at((i + 1) * phase + over(N - i));
    arc(a, b, 1);
    if (i < N - 1) arc(b, at((i + 1) * phase - over(i + 1)), -1);
  }
  const last = out[out.length - 1][1];
  if (dist(last, p2) > 1e-9) out.push([last, p2, last, p2]);
  return out;
}

export function coilPts(p1: Vec, p2: Vec, amp: number, segs: number): Vec[] {
  const curves = coilCubics(p1, p2, amp, segs);
  return curves.length ? curves.flatMap((c, i) => bezierPts(c, 24).slice(i ? 1 : 0)) : [p1, p2];
}

export function zigzagPts(p1: Vec, p2: Vec, amp: number, segs: number): Vec[] {
  const L = dist(p1, p2);
  const u = norm(sub(p2, p1));
  const nrm = perp(u);
  const N = Math.max(1, Math.round(segs));
  const out: Vec[] = [p1];
  for (let i = 0; i < N; i++) {
    out.push(add(add(p1, mul(u, (L * (i + 0.25)) / N)), mul(nrm, amp)));
    out.push(add(add(p1, mul(u, (L * (i + 0.75)) / N)), mul(nrm, -amp)));
  }
  out.push(p2);
  return out;
}

/** Flat brace preview: spike points to the left of p1→p2 (or right when flipped). */
export function bracePts(p1: Vec, p2: Vec, amp: number, flip: boolean): { pts: Vec[]; spike: Vec; normal: Vec } {
  const u = norm(sub(p2, p1));
  const n = flip ? mul(perp(u), -1) : perp(u);
  const L = dist(p1, p2);
  const m = mid(p1, p2);
  const a = amp;
  const q = Math.min(a * 0.5, L / 4);
  const P = (s: number, h: number): Vec => add(add(p1, mul(u, s)), mul(n, h));
  const curve = (s0: Vec, c: Vec, e: Vec) => bezierPts([s0, e, c], 10);
  const pts: Vec[] = [
    ...curve(p1, P(0, a * 0.5), P(q, a * 0.5)),
    ...curve(P(L / 2 - q, a * 0.5), P(L / 2, a * 0.5), add(m, mul(n, a))).slice(0),
  ];
  const right: Vec[] = [
    ...curve(add(m, mul(n, a)), P(L / 2, a * 0.5), P(L / 2 + q, a * 0.5)),
    ...curve(P(L - q, a * 0.5), P(L, a * 0.5), p2),
  ];
  return { pts: [...pts, ...right], spike: add(m, mul(n, a)), normal: n };
}

export function wavePts(p1: Vec, p2: Vec, A: number, lambda: number, phaseDeg: number): Vec[] {
  const L = dist(p1, p2);
  const u = norm(sub(p2, p1));
  const n = perp(u);
  const N = waveSamples(L, lambda);
  const out: Vec[] = [];
  for (let i = 0; i <= N; i++) {
    const s = (L * i) / N;
    const y = A * Math.sin((2 * Math.PI * s) / Math.max(lambda, 1e-3) + (phaseDeg * Math.PI) / 180);
    out.push(add(add(p1, mul(u, s)), mul(n, y)));
  }
  return out;
}
export const waveSamples = (L: number, lambda: number) =>
  Math.min(400, Math.max(60, Math.ceil((L / Math.max(lambda, 1e-3)) * 40)));

export function plotRuns(s: PlotShape, dense = false): Vec[][] {
  const c = compileExpr(s.expr);
  if (!c.ok) return [];
  return sampleFunction(c.f, s.a, s.b, dense ? Math.max(400, s.samples) : s.samples);
}

/** Angle arc: from OA to OB the inner (≤180°) way. */
export function angleSpan(o: Vec, a: Vec, b: Vec): { a0: number; a1: number } {
  const a0 = angleDeg(o, a);
  let d = angleDeg(o, b) - a0;
  while (d <= -180) d += 360;
  while (d > 180) d -= 360;
  return { a0, a1: a0 + d };
}

export function textHalf(text: string, paddingPt: number, upp: number, fontSize = FONT_PT): Vec {
  const w = labelWidthEm(text) * fontSize * upp;
  const h = (/[_^]/.test(text) ? 1.35 : 1.05) * fontSize * upp;
  const pad = paddingPt * upp;
  return [w / 2 + pad, h / 2 + pad];
}
export const textCenter = (p: Vec, anchor: Anchor, half: Vec): Vec => {
  const u = anchorUnit(anchor);
  return [p[0] - u[0] * half[0], p[1] - u[1] * half[1]];
};

export function nodeHalf(n: NodeShape, upp: number): Vec {
  const h = textHalf(n.text, n.padding, upp);
  if (n.frame === 'circle') {
    const r = Math.hypot(h[0], h[1]);
    return [r, r];
  }
  return h;
}

/** Automatic anchor inference for diagram connectors (n1.east → n2.west …). */
export function connectorAnchors(a: NodeShape, b: NodeShape): [string, string] {
  const dx = b.p[0] - a.p[0];
  const dy = b.p[1] - a.p[1];
  if (Math.abs(dx) >= Math.abs(dy)) return dx >= 0 ? ['east', 'west'] : ['west', 'east'];
  return dy >= 0 ? ['north', 'south'] : ['south', 'north'];
}
export function nodeAnchorPt(n: NodeShape, anchor: string, upp: number): Vec {
  const h = nodeHalf(n, upp);
  switch (anchor) {
    case 'east':
      return [n.p[0] + h[0], n.p[1]];
    case 'west':
      return [n.p[0] - h[0], n.p[1]];
    case 'north':
      return [n.p[0], n.p[1] + h[1]];
    case 'south':
      return [n.p[0], n.p[1] - h[1]];
    default:
      return n.p;
  }
}
export function connectorEnds(c: ConnectorShape, ctx: Ctx): [Vec, Vec] | null {
  const find=(id:string)=>ctx.byId.get(id)??[...ctx.byId.values()].find(s=>s.kind==='node'&&s.name===id);
  const a=find(c.from),b=find(c.to);
  if(!a||!b||!('p' in a)||!('p' in b)||!a.p||!b.p)return null;
  const end=(s:Shape,other:Vec,port:number|undefined):Vec|null=>{
    if(s.kind==='stencil')return stencilPorts(s)[port??0]??null;
    if(s.kind==='point')return s.p;
    if(s.kind==='node'){
      const dx=other[0]-s.p[0],dy=other[1]-s.p[1];
      return nodeAnchorPt(s,Math.abs(dx)>=Math.abs(dy)?dx>=0?'east':'west':dy>=0?'north':'south',ctx.unitsPerPt);
    }
    return null;
  };
  const p=end(a,b.p,c.fromPort),q=end(b,a.p,c.toPort);return p&&q?[p,q]:null;
}

export function connectorShapes(s:ConnectorShape,ctx:Ctx):Shape[] {
  const ends=connectorEnds(s,ctx);if(!ends)return [];
  const [a,b]=ends,t=Math.max(0,Math.min(1,s.bend??.5));
  let pts:Vec[]=[a,b];
  if(s.route==='hv')pts=[a,[b[0],a[1]],b];
  if(s.route==='vh')pts=[a,[a[0],b[1]],b];
  if(s.route==='hvh'){const x=a[0]+(b[0]-a[0])*t;pts=[a,[x,a[1]],[x,b[1]],b];}
  if(s.route==='vhv'){const y=a[1]+(b[1]-a[1])*t;pts=[a,[a[0],y],[b[0],y],b];}
  return [{id:s.id+'-wire',kind:'polyline',pts:pts.filter((p,i)=>!i||dist(p,pts[i-1])>1e-9),closed:false,label:s.label,style:s.style}];
}

export function stencilLocalToWorld(p: Vec, rotDeg: number, scale: number, local: Vec): Vec {
  return add(p, rot(mul(local, scale), rotDeg));
}

function stencilPrims(s: Extract<Shape, { kind: 'stencil' }>, st: PrimStyle): Prim[] {
  const def = stencilDefinition(s);
  const W = (v: Vec) => stencilLocalToWorld(s.p, s.rot, s.scale, s.flip ? [-v[0], v[1]] : v);
  const fillHex = (f?: string) =>
    f === 'black' ? '#000000' : f === 'white' ? '#ffffff' : f === 'gray' ? '#d9d9d9' : f ?? null;
  const out: Prim[] = def.prims.map((sp: SPrim): Prim => {
    if (sp.t === 'text') return {t:'text',p:W(sp.p),text:sp.text,anchor:'center',padding:0,frame:'none',st:{...plain(st),stroke:sp.color??st.stroke,fontSize:sp.size===undefined?undefined:sp.size*Math.abs(s.scale)}};
    // A primitive's own stroke colour, width or dash overrides the symbol's pen.
    const base: PrimStyle = { ...plain(st), stroke: sp.stroke === 'none' ? null : sp.stroke ?? st.stroke, width: sp.w ?? st.width, dash: sp.dash ?? st.dash };
    switch (sp.t) {
      case 'line':
        return { t: 'path', pts: sp.pts.map(W), closed: !!sp.fill, st: { ...base, fill: fillHex(sp.fill), fillOpacity: 1 }, deco: true };
      case 'circle':
        return {
          t: 'path',
          pts: ellipsePts(sp.c, sp.r, sp.r, 0, 360, 48).map(W),
          closed: true,
          st: { ...base, fill: fillHex(sp.fill), fillOpacity: 1 },
          deco: true,
        };
      case 'arc':
        return { t: 'path', pts: ellipsePts(sp.c, sp.r, sp.r, sp.start, sp.stop, 48).map(W), closed: false, st: { ...base, fill: null }, deco: true };
      case 'rect':
        return {
          t: 'path',
          pts: roundedRectPts(sp.a, sp.b, 0).map(W),
          closed: true,
          st: { ...base, fill: fillHex(sp.fill), fillOpacity: 1 },
          deco: true,
        };
    }
  });
  if (s.label)
    out.push({
      t: 'text',
      p: W(def.labelPos),
      text: s.label,
      anchor: def.labelAnchor,
      padding: def.labelAnchor === 'center' ? 0 : 2,
      frame: 'none',
      st: BLACK_LINE,
    });
  return out;
}

// ─────────────────────────── Shape → primitives ──────────────────────────
const primCache = new WeakMap<Shape, Prim[]>();

export function shapePrims(s: Shape, ctx: Ctx): Prim[] {
  const ctxDependent = s.kind === 'boundary-region' || s.kind === 'connector' || s.kind === 'area' || s.kind === 'text' || s.kind === 'node' || s.kind === 'point' || s.kind === 'axes' || s.kind === 'projection' || s.kind === 'brace' || s.kind === 'angle' || s.kind === 'solid' || s.kind === 'stencil';
  if (!ctxDependent) {
    const hit = primCache.get(s);
    if (hit) return hit;
  }
  const res = buildPrims(s, ctx);
  if (!ctxDependent) primCache.set(s, res);
  return res;
}

export function pathAnnotations(s: Shape): Shape[] {
  switch(s.kind) {
    case 'polyline': return pathDecorations(s);
    case 'compound': {
      const h=s.hatch;if(!h)return [];
      const rings=s.polys.flat(),plain={...s.style,stroke:h.color,thickness:h.thickness,dash:'solid' as const,fill:null,markStart:null,markMid:null,markEnd:null};
      return (h.cross?[h.angle,h.angle+90]:[h.angle]).flatMap(a=>hatchRings(rings,h.spacing,a)).map((seg,i):Shape=>({id:s.id+'-h'+i,kind:'polyline',pts:seg,closed:false,style:plain}));
    }
    case 'bezier': return pathDecorations({...s,kind:'polyline',pts:bezierPts(s.pts),closed:false});
    case 'catmull': return pathDecorations({...s,kind:'polyline',pts:catmullPts(s.pts,s.tension,s.closed)});
    case 'arc': return pathDecorations({...s,kind:'polyline',pts:ellipsePts(s.c,s.r,s.r,s.start,s.stop,128),closed:false});
    default: return [];
  }
}

function buildPrims(s: Shape, ctx: Ctx): Prim[] {
  if(s.kind==='boundary-region')return boundaryRegionShapes(s,[...ctx.byId.values()]).flatMap(child=>shapePrims(child,ctx)).map(p=>p.t==='path'?{...p,deco:true}:p);
  if(s.kind==='area')return regionShapes(s,[...ctx.byId.values()]).flatMap(child=>shapePrims(child,ctx)).map(p=>p.t==='path'?{...p,deco:true}:p);
  if (isExpandedTool(s)) return expandTool(s).flatMap(child => shapePrims(child, ctx));
  const st = toPrimStyle(pathBodyStyle(s));
  const annotations=()=>pathAnnotations(s).flatMap(child=>shapePrims(child,ctx)).map(p=>p.t==='path'?{...p,deco:true}:p);
  const labelStyle = BLACK_LINE;
  const txt = (p: Vec, text: string, anchor: Anchor, padding = 3, bg?: string): Prim => ({
    t: 'text',
    p,
    text,
    anchor,
    padding: anchor === 'center' ? 0 : padding,
    frame: 'none',
    st: labelStyle,
    bg,
  });

  switch (s.kind) {
    case 'centroid':
    case 'field':
    case 'dimension':
    case 'spatial':
    case 'parametric':
      return expandTool(s).flatMap(child => shapePrims(child, ctx));
    case 'point': {
      const out: Prim[] = [];
      const ink = s.style.stroke ?? '#000000';
      const P = s.p;
      const r = 0.15;
      const d = 0.106;
      switch (s.marker) {
        case 'dot':
          out.push({ t: 'dot', p: P, r: 1.5, fill: ink, stroke: null, strokeW: 0 });
          break;
        case 'hollow':
          out.push({ t: 'dot', p: P, r: 1.5, fill: '#ffffff', stroke: ink, strokeW: 0.6 });
          break;
        case 'odot':
          out.push({ t: 'path', pts: ellipsePts(P, r, r), closed: true, st: { ...plain(st), fill: '#ffffff', fillOpacity: 1 } });
          out.push({ t: 'dot', p: P, r: 1.2, fill: ink, stroke: null, strokeW: 0 });
          break;
        case 'otimes':
          out.push({ t: 'path', pts: ellipsePts(P, r, r), closed: true, st: { ...plain(st), fill: '#ffffff', fillOpacity: 1 } });
          out.push({ t: 'path', pts: [add(P, [-d, -d]), add(P, [d, d])], closed: false, st: plain(st) });
          out.push({ t: 'path', pts: [add(P, [-d, d]), add(P, [d, -d])], closed: false, st: plain(st) });
          break;
        case 'cross':
          out.push({ t: 'path', pts: [add(P, [-0.1, -0.1]), add(P, [0.1, 0.1])], closed: false, st: plain(st) });
          out.push({ t: 'path', pts: [add(P, [-0.1, 0.1]), add(P, [0.1, -0.1])], closed: false, st: plain(st) });
          break;
      }
      if (s.label) out.push(txt(P, s.label, s.labelAnchor, s.marker === 'odot' || s.marker === 'otimes' ? 6 : 3));
      return out;
    }
    case 'text':
      return [{ t: 'text', p: s.p, text: s.text, anchor: s.anchor, padding: s.padding, frame: s.frame, st }];
    case 'polyline':
      return [{ t: 'path', pts: s.pts, closed: s.closed, st }, ...annotations()];
    case 'compound':
      return [...s.polys.filter(p=>p[0]?.length>2).map((p):Prim=>({ t: 'path', pts: p[0], holes: p.slice(1), closed: true, st })), ...annotations()];
    case 'bezier':
      return [{ t: 'path', pts: bezierPts(s.pts), closed: false, st }, ...annotations()];
    case 'catmull':
      return [{ t: 'path', pts: catmullPts(s.pts, s.tension, s.closed), closed: s.closed, st }, ...annotations()];
    case 'image':
      return [{ t: 'image', p: s.p, w: s.w, h: s.h, src: s.src, opacity: s.opacity }];
    case 'circle':
      return [{ t: 'path', pts: ellipsePts(s.c, s.rx, s.ry, 0, 360, 128).slice(0, -1), closed: true, st: plain(st) }];
    case 'arc': {
      const arc = ellipsePts(s.c, s.r, s.r, s.start, s.stop, 128);
      if (s.mode === 'OPEN') return [{ t: 'path', pts: arc, closed: false, st }, ...annotations()];
      if (s.mode === 'CLOSE') return [{ t: 'path', pts: arc, closed: true, st: plain(st) }, ...annotations()];
      return [{ t: 'path', pts: [s.c, ...arc], closed: true, st: plain(st) }, ...annotations()];
    }
    case 'rect':
      return [{ t: 'path', pts: roundedRectPts(s.a, s.b, s.radius), closed: true, st: plain(st) }];
    case 'ngon':
      return [{ t: 'path', pts: ngonPts(s.c, s.r, s.n, s.rot), closed: true, st: plain(st) }];
    case 'angle': {
      const out: Prim[] = [];
      const ua = norm(sub(s.a, s.o));
      const ub = norm(sub(s.b, s.o));
      if (s.type === 'right') {
        const p1 = add(s.o, mul(ua, s.radius));
        const p3 = add(s.o, mul(ub, s.radius));
        const p2 = add(p1, mul(ub, s.radius));
        out.push({ t: 'path', pts: s.style.fill ? [s.o, p1, p2, p3] : [p1, p2, p3], closed: !!s.style.fill, st: { ...plain(st), stroke: st.stroke } });
        if (s.dot) {
          const center = add(s.o, mul(add(ua, ub), s.radius * 0.45));
          out.push({ t: 'dot', p: center, r: 1.5, fill: st.stroke ?? '#000000', stroke: null, strokeW: 0 });
        }
        if (s.label) {
          const lr = s.radius + 0.25;
          const uMid = norm(add(ua, ub));
          out.push(txt(add(s.o, mul(uMid, lr)), s.label, 'center'));
        }
      } else {
        const { a0, a1 } = angleSpan(s.o, s.a, s.b);
        const arc = ellipsePts(s.o, s.radius, s.radius, a0, a1, 64);
        out.push(s.style.fill ? { t: 'path', pts: [s.o, ...arc], closed: true, st: plain(st) } : { t: 'path', pts: arc, closed: false, st: plain(st) });
        if (s.label) {
          const lr = s.radius + 0.25;
          out.push(txt(polar(s.o, lr, (a0 + a1) / 2), s.label, 'center'));
        }
      }
      return out;
    }
    case 'solid': {
      const g = solidGeom(s);
      const V = new Map(g.vars.map((v) => [v.name, v.p]));
      const out: Prim[] = [];
      const hid = thin(st, 0.5, 'dashed');
      for (const ch of g.hidden) out.push({ t: 'path', pts: ch.map((n) => V.get(n)!), closed: false, st: hid });
      for (const e of g.ellipses) {
        const pts = ellipsePts(V.get(e.c)!, e.rx, e.ry, e.start, e.stop, 96);
        out.push({ t: 'path', pts, closed: !!e.full, st: e.hidden ? hid : plain(st) });
      }
      for (const ch of g.visible) out.push({ t: 'path', pts: ch.map((n) => V.get(n)!), closed: false, st: plain(st) });
      if (s.labels) for (const v of g.vars) out.push(txt(v.p, v.label, v.anchor));
      return out;
    }
    case 'axes': {
      const out: Prim[] = [];
      const lineSt: PrimStyle = { ...st, markStart: null, markMid: null, markEnd: s.axisMark === undefined ? 'stealth' : s.axisMark, fill: null };
      if (s.grid) {
        const gst = thin({ ...st, stroke: '#aaaaaa' }, 0.3);
        const step = s.tickStep > 0 ? s.tickStep : 1;
        for (let x = Math.ceil(s.xmin / step) * step; x <= s.xmax + 1e-9; x += step)
          out.push({ t: 'path', pts: [[x, s.ymin], [x, s.ymax]], closed: false, st: gst, deco: true });
        for (let y = Math.ceil(s.ymin / step) * step; y <= s.ymax + 1e-9; y += step)
          out.push({ t: 'path', pts: [[s.xmin, y], [s.xmax, y]], closed: false, st: gst, deco: true });
      }
      out.push({ t: 'path', pts: [[s.xmin, 0], [s.xmax, 0]], closed: false, st: lineSt });
      out.push({ t: 'path', pts: [[0, s.ymin], [0, s.ymax]], closed: false, st: lineSt });
      if (s.xlabel) out.push(txt([s.xmax, 0], s.xlabel, 'west'));
      if (s.ylabel) out.push(txt([0, s.ymax], s.ylabel, 'south'));
      if (s.origin) out.push(txt([0, 0], '$O$', 'north-east'));
      if (s.ticks) {
        for (const x of tickValues(s.xmin, s.xmax, s.tickStep)) {
          out.push({ t: 'path', pts: [[x, -0.08], [x, 0.08]], closed: false, st: thin(st, 0.6), deco: true });
          if (s.tickLabels) out.push(txt([x, 0], `$${tickLabel(x)}$`, 'north', 4));
        }
        for (const y of tickValues(s.ymin, s.ymax, s.tickStep)) {
          out.push({ t: 'path', pts: [[-0.08, y], [0.08, y]], closed: false, st: thin(st, 0.6), deco: true });
          if (s.tickLabels) out.push(txt([0, y], `$${tickLabel(y)}$`, 'east', 4));
        }
      }
      return out;
    }
    case 'plot':
      return plotRuns(s).map((pts) => ({ t: 'path' as const, pts, closed: false, st: { ...st, fill: null } }));
    case 'wave':
      return [{ t: 'path', pts: wavePts(s.p1, s.p2, s.amplitude, s.wavelength, s.phase), closed: false, st: { ...st, fill: null } }];
    case 'projection': {
      const out: Prim[] = [];
      const [x0, y0] = s.p;
      const [ox, oy] = s.origin ?? [0, 0];
      const lst = { ...plain(st), fill: null };
      if (s.showX && s.showY) out.push({ t: 'path', pts: [[ox, y0], [x0, y0], [x0, oy]], closed: false, st: lst });
      else if (s.showX) out.push({ t: 'path', pts: [[x0, y0], [x0, oy]], closed: false, st: lst });
      else if (s.showY) out.push({ t: 'path', pts: [[ox, y0], [x0, y0]], closed: false, st: lst });
      if (s.dot) out.push({ t: 'dot', p: s.p, r: 1.5, fill: '#000000', stroke: null, strokeW: 0 });
      if (s.footDots) {
        if (s.showX) out.push({ t: 'dot', p: [x0, oy], r: 1.5, fill: '#000000', stroke: null, strokeW: 0 });
        if (s.showY) out.push({ t: 'dot', p: [ox, y0], r: 1.5, fill: '#000000', stroke: null, strokeW: 0 });
      }
      for (const label of projectionLabels(s)) {
        out.push(txt(label.p, label.text, label.anchor, label.padding));
      }
      return out;
    }
    case 'spring':case 'zigzag': {
      const {a,b}=springSpan(s),leads:Prim[]=[{t:'path',pts:[s.p1,a],closed:false,st:plain(st),deco:true},{t:'path',pts:[b,s.p2],closed:false,st:plain(st),deco:true}];
      return [...leads,s.kind==='spring'
        ?{t:'path',pts:coilPts(a,b,s.amplitude,s.segments),cubics:coilCubics(a,b,s.amplitude,s.segments),closed:false,st:plain(st),deco:true}
        :{t:'path',pts:zigzagPts(a,b,s.amplitude,s.segments),closed:false,st:plain(st),deco:true}];
    }
    case 'wall': {
      const out: Prim[] = [{ t: 'path', pts: [s.p1, s.p2], closed: false, st: plain(st) }];
      for (const [a, b] of wallHatches(s)) out.push({ t: 'path', pts: [a, b], closed: false, st: thin(st, 0.5), deco: true });
      return out;
    }
    case 'brace': {
      const b = bracePts(s.p1, s.p2, s.amplitude, s.flip);
      const out: Prim[] = [{ t: 'path', pts: b.pts, closed: false, st: plain(st), deco: true }];
      if (s.label) {
        const anchor = braceLabelAnchor(b.normal);
        out.push(txt(b.spike, s.label, anchor));
      }
      return out;
    }
    case 'stencil':
      return stencilPrims(s, st);
    case 'node':
      return [{ t: 'text', p: s.p, text: s.text, anchor: 'center', padding: s.padding, frame: s.frame, st: { ...st } }];
    case 'connector': {
      return connectorShapes(s,ctx).flatMap(child=>shapePrims(child,ctx));
    }
  }
}

export function braceLabelAnchor(n: Vec): Anchor {
  // label sits on the spike side → anchor opposite to n
  const a = (Math.atan2(n[1], n[0]) * 180) / Math.PI;
  const map: Anchor[] = ['west', 'south-west', 'south', 'south-east', 'east', 'north-east', 'north', 'north-west'];
  return map[(Math.round((a < 0 ? a + 360 : a) / 45) % 8 + 8) % 8];
}

export function wallHatches(s: Extract<Shape, { kind: 'wall' }>): [Vec, Vec][] {
  const L = dist(s.p1, s.p2);
  const u = norm(sub(s.p2, s.p1));
  const n = mul(perp(u), s.side);
  const h = mul(norm(sub(n, u)), s.len); // 45° slanted hatch
  const spacing = s.spacing > 0 ? s.spacing : 0.25;
  const count = Math.floor(L / spacing + 1e-9);
  const out: [Vec, Vec][] = [];
  for (let i = 0; i <= count; i++) {
    const a = add(s.p1, mul(u, i * spacing));
    out.push([a, add(a, h)]);
  }
  return out;
}

export function tickValues(lo: number, hi: number, step: number): number[] {
  const st = step > 0 ? step : 1;
  const out: number[] = [];
  for (let v = Math.ceil((lo + 1e-9) / st) * st; v < hi - st * 0.3; v += st) {
    const r = Number(v.toFixed(6));
    if (Math.abs(r) > 1e-9) out.push(r);
  }
  return out;
}
export const tickLabel = (v: number) => String(Number(v.toFixed(2)));

export function areaPolygon(s: Extract<Shape, { kind: 'area' }>, ctx: Ctx): Vec[] | null {
  return regionGeometry(s,[...ctx.byId.values()]).polygons[0]??null;
}

export function primBBox(p: Prim, upp: number): BBox | null {
  switch(p.t) {
    case 'path':return bboxOf(p.pts);
    case 'dot':return bboxOf([p.p]);
    case 'image':return {x0:p.p[0]-p.w/2,y0:p.p[1]-p.h/2,x1:p.p[0]+p.w/2,y1:p.p[1]+p.h/2};
    case 'text': {
      const h=textHalf(p.text,p.padding,upp,p.st.fontSize),c=textCenter(p.p,p.anchor,h);
      return {x0:c[0]-h[0],y0:c[1]-h[1],x1:c[0]+h[0],y1:c[1]+h[1]};
    }
  }
}
export function shapeBBox(s:Shape,ctx:Ctx):BBox|null {
  let box:BBox|null=null;
  for(const p of shapePrims(s,ctx))box=bboxUnion(box,primBBox(p,ctx.unitsPerPt));
  return box;
}
export function shapeIntersectsBox(s:Shape,ctx:Ctx,box:[number,number,number,number]):boolean {
  const b=shapeBBox(s,ctx);return !!b&&!(b.x1<box[0]||b.x0>box[2]||b.y1<box[1]||b.y0>box[3]);
}
export function hitShape(s:Shape,ctx:Ctx,p:Vec,tol:number):boolean {
  for(const pr of shapePrims(s,ctx)) {
    switch(pr.t) {
      case 'path':
        if(distToPolyline(p,pr.pts,pr.closed)<=tol||pr.closed&&pr.st.fill&&(pr.holes?.length?[pr.pts,...pr.holes].filter(r=>pointInPolygon(p,r)).length%2===1:pointInPolygon(p,pr.pts)))return true;
        if(pr.holes?.some(h=>distToPolyline(p,h,true)<=tol))return true;
        break;
      case 'dot':if(dist(p,pr.p)<=tol*1.4)return true;break;
      case 'image':case 'text': {
        const b=primBBox(pr,ctx.unitsPerPt)!;
        if(p[0]>=b.x0-tol&&p[0]<=b.x1+tol&&p[1]>=b.y0-tol&&p[1]<=b.y1+tol)return true;
        break;
      }
    }
  }
  return false;
}
export function snapPaths(s:Shape,ctx:Ctx):{pts:Vec[];closed:boolean}[] {
  if(s.kind==='field'||s.kind==='parametric'||s.kind==='spatial'||s.kind==='centroid')return [];
  if(s.kind==='plot')return plotRuns(s,true).map(pts=>({pts,closed:false}));
  if(s.kind==='text'||s.kind==='node'||s.kind==='image')return [];
  return shapePrims(s,ctx).filter((p):p is Extract<Prim,{t:'path'}>=>p.t==='path'&&!p.deco).map(p=>({pts:p.pts,closed:p.closed}));
}
export type KeyKind='endpoint'|'center'|'midpoint'|'root'|'extremum'|'intersection';
export interface KeyPoint {p:Vec;kind:KeyKind;src:string[]}
export function shapeKeyPoints(s:Shape,ctx:Ctx):KeyPoint[] {
  const out:KeyPoint[]=[];
  const K=(p:Vec,kind:KeyKind)=>out.push({p,kind,src:[s.id]});
  const segMids=(pts:Vec[],closed:boolean)=>{
    for(let i=0;i<pts.length-1;i++)K(mid(pts[i],pts[i+1]),'midpoint');
    if(closed&&pts.length>2)K(mid(pts.at(-1)!,pts[0]),'midpoint');
  };
  switch(s.kind) {
    case 'centroid':{s.points.forEach(q=>K(q.p,'endpoint'));const c=weightedCenter(s);if(c)K(c,'center');break;}
    case 'parametric': {const p=boundaryPath(s);if(!p.error){K(p.pts[0],'endpoint');K(p.pts.at(-1)!,'endpoint');}break;}
    case 'field': K(s.p, 'center'); break;
    case 'spatial': {
      K(s.p, 'center');
      K(spatialProject(s, [0, 0, 0]), 'endpoint');
      K(spatialProject(s, [s.extent, 0, 0]), 'endpoint');
      K(spatialProject(s, [0, s.extent, 0]), 'endpoint');
      K(spatialProject(s, [0, 0, s.extent]), 'endpoint');
      s.points.forEach((p3) => {
        K(spatialProject(s, p3), 'endpoint');
        if (s.showProjections) {
          K(spatialProject(s, [p3[0], p3[1], 0]), 'endpoint');
          K(spatialProject(s, [p3[0], 0, 0]), 'endpoint');
          K(spatialProject(s, [0, p3[1], 0]), 'endpoint');
          if (Math.abs(p3[2]) > 1e-6) K(spatialProject(s, [0, 0, p3[2]]), 'endpoint');
        }
      });
      break;
    }
    case 'dimension':K(s.p1,'endpoint');K(s.p2,'endpoint');break;
    case 'point':pointPositions(s).forEach(p=>K(p,'endpoint'));break;
    case 'polyline':s.pts.forEach(p=>K(p,'endpoint'));segMids(s.pts,s.closed);break;
    case 'bezier':K(s.pts[0],'endpoint');K(s.pts[1],'endpoint');break;
    case 'catmull':s.pts.forEach(p=>K(p,'endpoint'));break;
    case 'circle':
      K(s.c,'center');[0,90,180,270].forEach(a=>K(circleFrame(s,a).p,'endpoint'));
      if(s.guide)K(circleFrame(s,s.guide.angle).p,'endpoint');
      break;
    case 'arc':K(s.c,'center');K(polar(s.c,s.r,s.start),'endpoint');K(polar(s.c,s.r,s.stop),'endpoint');K(polar(s.c,s.r,(s.start+s.stop)/2),'midpoint');break;
    case 'rect':{const pts:Vec[]=[s.a,[s.b[0],s.a[1]],s.b,[s.a[0],s.b[1]]];pts.forEach(p=>K(p,'endpoint'));segMids(pts,true);K(mid(s.a,s.b),'center');break;}
    case 'ngon':{const pts=ngonPts(s.c,s.r,s.n,s.rot);pts.forEach(p=>K(p,'endpoint'));segMids(pts,true);K(s.c,'center');break;}
    case 'angle':K(s.o,'endpoint');K(s.a,'endpoint');K(s.b,'endpoint');break;
    case 'solid':solidGeom(s).vars.forEach(v=>K(v.p,'endpoint'));break;
    case 'axes':K(s.p??[0,0],'center');break;
    case 'plot':{
      const c=compileExpr(s.expr);if(!c.ok)break;
      const a=c.f(s.a),b=c.f(s.b);
      if(Number.isFinite(a))K([s.a,a],'endpoint');if(Number.isFinite(b))K([s.b,b],'endpoint');
      findRoots(c.f,s.a,s.b).forEach(x=>K([x,0],'root'));findExtrema(c.f,s.a,s.b).forEach(p=>K(p,'extremum'));
      const y=c.f(0);if(s.a<=0&&s.b>=0&&Number.isFinite(y))K([0,y],'root');break;
    }
    case 'wave':case 'spring':case 'zigzag':case 'wall':case 'brace':K(s.p1,'endpoint');K(s.p2,'endpoint');K(mid(s.p1,s.p2),'midpoint');break;
    case 'projection':K(s.p,'endpoint');if(s.showX)K([s.p[0],s.origin?.[1]??0],'endpoint');if(s.showY)K([s.origin?.[0]??0,s.p[1]],'endpoint');break;
    case 'stencil':
      K(s.p,'center');
      stencilPorts(s).forEach(p=>K(p,'endpoint'));stencilAnchors(s).forEach(p=>K(p,'endpoint'));
      if(hasLensProfile(s))lensProfileKeys(s).forEach(p=>K(p,'endpoint'));
      else if(s.type==='lens-conv'||s.type==='lens-div'){K(stencilLocalToWorld(s.p,s.rot,s.scale,[0,1]),'endpoint');K(stencilLocalToWorld(s.p,s.rot,s.scale,[0,-1]),'endpoint');}
      break;
    case 'node':K(s.p,'center');['east','west','north','south'].forEach(a=>K(nodeAnchorPt(s,a,ctx.unitsPerPt),'endpoint'));break;
  }
  return out;
}
export interface Handle {key:string;p:Vec}
export function controlHandles(s:Shape,ctx:Ctx):Handle[] {
  switch(s.kind) {
    case 'centroid':return s.points.map((q,i)=>({key:'v'+i,p:q.p}));
    case 'stencil':return [{key:'p',p:s.p},...stencilHandles(s)];
    case 'field':case 'parametric':case 'spatial':case 'point':case 'text':case 'node':case 'projection':return [{key:'p',p:s.p}];
    case 'dimension':case 'spring':case 'zigzag':case 'wall':case 'brace':return [{key:'p1',p:s.p1},{key:'p2',p:s.p2}];
    case 'image':return [{key:'p',p:s.p},{key:'size',p:[s.p[0]+s.w/2,s.p[1]-s.h/2]}];
    case 'polyline':case 'catmull':case 'bezier':return s.pts.map((p,i)=>({key:'v'+i,p}));
    case 'circle':return [{key:'c',p:s.c},{key:'rx',p:circleFrame(s,0).p},{key:'ry',p:circleFrame(s,90).p}];
    case 'arc':return [{key:'c',p:s.c},{key:'start',p:polar(s.c,s.r,s.start)},{key:'stop',p:polar(s.c,s.r,s.stop)}];
    case 'solid': {
      if(isSpherical(s)){const f=sphericalFrame(s);return [{key:'center',p:f.center},{key:'radius',p:f.point(90,0)}];}
      return [{key:'a',p:s.a},{key:'b',p:s.b}];
    }
    case 'rect':return [{key:'a',p:s.a},{key:'b',p:s.b}];
    case 'ngon':return [{key:'c',p:s.c},{key:'r',p:ngonPts(s.c,s.r,s.n,s.rot)[0]}];
    case 'angle':return [{key:'o',p:s.o},{key:'a',p:s.a},{key:'b',p:s.b}];
    case 'axes':return [{key:'p',p:s.p??[0,0]},{key:'min',p:axesPoint(s,[s.xmin,s.ymin])},{key:'max',p:axesPoint(s,[s.xmax,s.ymax])}];
    case 'plot':case 'area':{
      const plot=s.kind==='plot'?s:ctx.byId.get(s.plotId),c=plot?.kind==='plot'?compileExpr(plot.expr):null;
      const f=(x:number)=>c?.ok&&Number.isFinite(c.f(x))?c.f(x):0;
      return [{key:'a',p:[s.a,f(s.a)]},{key:'b',p:[s.b,f(s.b)]}];
    }
    case 'wave':{const u=norm(sub(s.p2,s.p1)),n=perp(u);return [{key:'p1',p:s.p1},{key:'p2',p:s.p2},{key:'amp',p:add(add(s.p1,mul(u,s.wavelength/4)),mul(n,s.amplitude))}];}
    case 'boundary-region':case 'connector':case 'compound':return [];
  }
}
export function applyHandle(s:Shape,key:string,p:Vec):Shape {
  switch(s.kind) {
    case 'centroid':return {...s,points:s.points.map((q,i)=>i===Number(key.slice(1))?{...q,p}:q)};
    case 'stencil':return key==='p'?{...s,p}:applyStencilHandle(s,key,p);
    case 'field':case 'parametric':case 'spatial':case 'point':case 'text':case 'node':case 'projection':return {...s,p};
    case 'dimension':case 'spring':case 'zigzag':case 'wall':case 'brace':return key==='p1'?{...s,p1:p}:{...s,p2:p};
    case 'image':{if(key==='p')return {...s,p};const w=Math.max(.2,2*Math.abs(p[0]-s.p[0]));return {...s,w,h:w*s.h/s.w};}
    case 'polyline':case 'catmull':case 'bezier':{const pts=s.pts.slice();pts[Number(key.slice(1))]=p;return {...s,pts};}
    case 'circle':{
      if(key==='c')return {...s,c:p};
      if(s.rx===s.ry){const r=Math.max(.05,dist(s.c,p));return {...s,rx:r,ry:r};}
      const local=rot(p,-(s.rotation??0),s.c);
      return key==='rx'?{...s,rx:Math.max(.05,Math.abs(local[0]-s.c[0]))}:{...s,ry:Math.max(.05,Math.abs(local[1]-s.c[1]))};
    }
    case 'arc':{
      if(key==='c')return {...s,c:p};
      if(key==='start')return {...s,start:Math.round(angleDeg(s.c,p)),r:Math.max(.05,dist(s.c,p))};
      let stop=Math.round(angleDeg(s.c,p));while(stop<=s.start)stop+=360;while(stop-s.start>360)stop-=360;
      return {...s,stop,r:Math.max(.05,dist(s.c,p))};
    }
    case 'solid': {
      if(isSpherical(s)){const f=sphericalFrame(s);return {...s,...sphericalBounds(key==='center'?p:f.center,key==='radius'?Math.max(.05,dist(f.center,p)):f.radius)};}
      return key==='a'?{...s,a:p}:{...s,b:p};
    }
    case 'rect':return key==='a'?{...s,a:p}:{...s,b:p};
    case 'ngon':return key==='c'?{...s,c:p}:{...s,r:Math.max(.05,dist(s.c,p)),rot:Math.round(angleDeg(s.c,p)-90)};
    case 'angle':return {...s,[key]:p} as Shape;
    case 'axes':{
      if(key==='p')return {...s,p};const local=axesLocalPoint(s,p);
      return key==='min'?{...s,xmin:Math.min(local[0],s.xmax-.1),ymin:Math.min(local[1],s.ymax-.1)}:{...s,xmax:Math.max(local[0],s.xmin+.1),ymax:Math.max(local[1],s.ymin+.1)};
    }
    case 'plot':case 'area':return key==='a'?{...s,a:Math.min(p[0],s.b-.05)}:{...s,b:Math.max(p[0],s.a+.05)};
    case 'wave':{
      if(key==='p1')return {...s,p1:p};if(key==='p2')return {...s,p2:p};
      const u=norm(sub(s.p2,s.p1)),n=perp(u),a=sub(p,s.p1);
      return {...s,wavelength:Math.max(.1,Number((4*dot(a,u)).toFixed(2))),amplitude:Number(dot(a,n).toFixed(2))};
    }
    case 'boundary-region':case 'connector':case 'compound':return s;
  }
}
export const isLocked=(s:Shape)=>s.kind==='plot'||s.kind==='area'||s.kind==='connector'||s.kind==='boundary-region';
export function mapShape(s:Shape,fn:(p:Vec)=>Vec,scale:number,rotDeg:number):Shape {
  const M=(pts:Vec[])=>pts.map(fn);
  switch(s.kind) {
    case 'centroid':return {...s,points:s.points.map(q=>({...q,p:fn(q.p)})),radius:s.radius*scale};
    case 'parametric':return {...s,p:fn(s.p),scale:s.scale*scale,rotation:(s.rotation??0)+rotDeg};
    case 'spatial':return {...s,p:fn(s.p),scale:s.scale*scale,rotation:s.rotation+rotDeg};
    case 'axes':return {...s,p:fn(s.p??[0,0]),xscale:(s.xscale??1)*scale,yscale:(s.yscale??1)*scale,rotation:(s.rotation??0)+rotDeg};
    case 'dimension':return {...s,p1:fn(s.p1),p2:fn(s.p2),offset:s.offset*scale};
    case 'field':return {...s,p:fn(s.p),scale:s.scale*scale,rotation:s.rotation+rotDeg};
    case 'point':return {...s,p:fn(s.p),repeat:s.repeat?{...s.repeat,dx:s.repeat.dx*scale,dy:s.repeat.dy*scale,rotation:s.repeat.rotation+rotDeg}:undefined};
    case 'text':case 'node':case 'projection':return {...s,p:fn(s.p)};
    case 'stencil':return {...s,p:fn(s.p),rot:s.rot+rotDeg,scale:Number((s.scale*scale).toFixed(3))};
    case 'image':return {...s,p:fn(s.p),w:s.w*scale,h:s.h*scale};
    case 'compound':return {...s,polys:s.polys.map(p=>p.map(M)),...(s.hatch?{hatch:{...s.hatch,spacing:s.hatch.spacing*Math.abs(scale),angle:s.hatch.angle+rotDeg}}:{})};
    case 'polyline':case 'catmull':case 'bezier':return {...s,...mapAnnotations(s,scale,rotDeg),pts:M(s.pts),...(s.kind==='polyline'&&s.hatch?{hatch:{...s.hatch,spacing:s.hatch.spacing*scale,angle:s.hatch.angle+rotDeg}}:{})};
    case 'circle':return {...s,c:fn(s.c),rx:s.rx*scale,ry:s.ry*scale,rotation:(s.rotation??0)+rotDeg,repeat:s.repeat?{...s.repeat,step:mul(s.repeat.step,scale),radiusStep:s.repeat.radiusStep*scale}:undefined,guide:s.guide?{...s.guide,tangentLength:s.guide.tangentLength*scale,radialLength:s.guide.radialLength*scale}:undefined};
    case 'arc':return {...s,...mapAnnotations(s,scale,rotDeg),c:fn(s.c),r:s.r*scale,start:s.start+rotDeg,stop:s.stop+rotDeg};
    case 'rect':{
      if(Math.abs(rotDeg%180)>1e-9)return {id:s.id,kind:'polyline',style:s.style,pts:M([s.a,[s.b[0],s.a[1]],s.b,[s.a[0],s.b[1]]]),closed:true};
      return {...s,a:fn(s.a),b:fn(s.b),radius:s.radius*scale};
    }
    case 'ngon':return {...s,c:fn(s.c),r:s.r*scale,rot:s.rot+rotDeg};
    case 'angle':return {...s,o:fn(s.o),a:fn(s.a),b:fn(s.b),radius:s.radius*scale};
    case 'solid':{
      if(isSpherical(s)){const f=sphericalFrame(s);return {...s,...sphericalBounds(fn(f.center),f.radius*Math.abs(scale)),spherical:{...s.spherical,rotation:f.rotation+rotDeg}};}
      if(Math.abs(rotDeg)>1e-9){const c=mid(s.a,s.b),d=sub(fn(c),c);return {...s,a:add(s.a,d),b:add(s.b,d)};}
      return {...s,a:fn(s.a),b:fn(s.b)};
    }
    case 'wave':return {...s,p1:fn(s.p1),p2:fn(s.p2),amplitude:s.amplitude*scale,wavelength:s.wavelength*scale,tickLength:(s.tickLength??.3)*scale};
    case 'spring':case 'zigzag':return {...s,p1:fn(s.p1),p2:fn(s.p2),amplitude:s.amplitude*scale,leadStart:(s.leadStart??0)*scale,leadEnd:(s.leadEnd??0)*scale};
    case 'wall':case 'brace':return {...s,p1:fn(s.p1),p2:fn(s.p2)};
    default:return s;
  }
}
function mapAnnotations(s: Extract<Shape,{kind:'polyline'|'bezier'|'catmull'|'arc'}>,scale:number,angle:number) {
  return {labelOffset:(s.labelOffset??.15)*scale,vectors:s.vectors?{...s.vectors,angle:s.vectors.angle+angle,startLength:s.vectors.startLength*scale,endLength:s.vectors.endLength*scale,offset:s.vectors.offset*scale}:undefined};
}
export const moveShape=(s:Shape,d:Vec):Shape=>isLocked(s)?s:mapShape(s,p=>add(p,d),1,0);
export const pathLength=(pts:Vec[])=>pts.slice(1).reduce((length,p,i)=>length+len(sub(p,pts[i])),0);

