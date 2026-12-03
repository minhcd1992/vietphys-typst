import type { Anchor, StencilShape, StencilType, Vec } from '../types';
import { fpt, fs } from './math';
import { EXTRA_STENCILS } from './physicsCatalog';

/* Physics stencils are defined ONCE as local primitives. The same data
 * drives the canvas renderer and the generated Typst `#let` macro. */

/** `stroke`: hex colour or 'none'; omitted = the symbol's pen. `w` in pt. */
interface SStroke { stroke?: string; w?: number; dash?: 'dashed' | 'dotted' }
export type SPrim =
  | { t: 'text'; p: Vec; text: string; size?: number; color?: string } // size: pt at scale 1, follows the symbol's scale
  | ({ t: 'line'; pts: Vec[]; fill?: string } & SStroke)
  | ({ t: 'circle'; c: Vec; r: number; fill?: string } & SStroke)
  | ({ t: 'arc'; c: Vec; r: number; start: number; stop: number } & SStroke)
  | ({ t: 'rect'; a: Vec; b: Vec; fill?: string } & SStroke);

/* Parametric stencils ("mẫu tùy biến"): a model builds the primitives from per-shape
 * parameters (`StencilShape.params`), so one catalogue entry covers many sizes and variants. */
export type ParamValue = number | string | boolean;
export type ParamValues = Record<string, ParamValue>;
export type ParamSpec = { key: string; label: string } & (
  | { kind: 'number'; value: number; min: number; max: number }
  | { kind: 'text'; value: string }
  | { kind: 'bool'; value: boolean }
  | { kind: 'color'; value: string }
  | { kind: 'choice'; value: string; options: [string, string][] });
/** Drag handle in local coordinates; `drag` maps the pointer (local) to new parameter values. */
export interface StencilHandle { key: string; p: Vec; drag: (local: Vec) => ParamValues }
export interface StencilBuild {
  prims: SPrim[];
  ports?: Vec[]; // wire terminals
  anchors?: Vec[]; // snap-only points (hooks, pan centres…)
  handles?: StencilHandle[];
}
export interface StencilModel { params: ParamSpec[]; build: (v: ParamValues) => StencilBuild; note?: string }

export interface StencilDef {
  category?: string;
  ports?: Vec[];
  anchors?: Vec[];
  handles?: StencilHandle[];
  model?: StencilModel;
  type: StencilType;
  macro: string;
  title: string;
  prims: SPrim[];
  labelPos: Vec;
  labelAnchor: Anchor;
  defaultLabel: string;
}

const inductorArcs: SPrim[] = [-0.3, -0.1, 0.1, 0.3].map((cx) => ({
  t: 'arc' as const,
  c: [cx, 0] as Vec,
  r: 0.1,
  start: 180,
  stop: 0,
}));

const resistorZig: Vec[] = [
  [-0.5, 0],
  [-0.3, 0],
  [-0.25, 0.12],
  [-0.15, -0.12],
  [-0.05, 0.12],
  [0.05, -0.12],
  [0.15, 0.12],
  [0.25, -0.12],
  [0.3, 0],
  [0.5, 0],
];

const sourceBody:SPrim[]=[{t:'line',pts:[[-.5,0],[-.3,0]]},{t:'circle',c:[0,0],r:.3,fill:'white'},{t:'line',pts:[[.3,0],[.5,0]]}];
const source=(type:StencilType,title:string,prims:SPrim[],defaultLabel:string):StencilDef=>({type,macro:type.replaceAll('-','_'),title,prims,labelPos:[0,.38],labelAnchor:'south',defaultLabel});

export const STENCILS: Record<StencilType, StencilDef> = {
  ...EXTRA_STENCILS,
  switch:source('switch','Công tắc',[
    {t:'line',pts:[[-.5,0],[-.2,0]]},{t:'line',pts:[[.2,0],[.5,0]]},
    {t:'line',pts:[[-.2,0],[.18,.23]]},{t:'circle',c:[-.2,0],r:.035,fill:'white'},{t:'circle',c:[.2,0],r:.035,fill:'white'},
  ],'$K$'),
  meter:{...source('meter','Đồng hồ đo (A / V / G)',sourceBody,'$A$'),labelPos:[0,0],labelAnchor:'center'},
  lamp:source('lamp','Bóng đèn', [...sourceBody,{t:'line',pts:[[-.2,-.2],[.2,.2]]},{t:'line',pts:[[-.2,.2],[.2,-.2]]}],'$L$'),
  ground:source('ground','Nối đất',[
    {t:'line',pts:[[0,.5],[0,0]]},{t:'line',pts:[[-.3,0],[.3,0]]},{t:'line',pts:[[-.2,-.1],[.2,-.1]]},{t:'line',pts:[[-.1,-.2],[.1,-.2]]},
  ],''),
  'voltage-source':source('voltage-source','Nguồn điện áp', [...sourceBody,{t:'text',p:[-.13,0],text:'$+$'},{t:'text',p:[.13,0],text:'$-$'}],'$U$'),
  'current-source':source('current-source','Nguồn dòng', [...sourceBody,{t:'line',pts:[[-.18,0],[.18,0],[.08,.07],[.18,0],[.08,-.07]]}],'$I$'),
  'ac-source':source('ac-source','Nguồn xoay chiều', [...sourceBody,{t:'line',pts:Array.from({length:25},(_,i)=>[-.2+i/60,.1*Math.sin(i*Math.PI/12)] as Vec)}],'$u(t)$'),
  diode:source('diode','Diode',[
    {t:'line',pts:[[-.5,0],[-.18,0]]},{t:'line',pts:[[-.18,-.2],[.18,0],[-.18,.2],[-.18,-.2]]},
    {t:'line',pts:[[.18,-.2],[.18,.2]]},{t:'line',pts:[[.18,0],[.5,0]]},
  ],'$D$'),
  capacitor: {
    type: 'capacitor',
    macro: 'capacitor',
    title: 'Tụ điện (C)',
    prims: [
      { t: 'line', pts: [[-0.5, 0], [-0.08, 0]] },
      { t: 'line', pts: [[0.08, 0], [0.5, 0]] },
      { t: 'line', pts: [[-0.08, -0.25], [-0.08, 0.25]], w: 1.2 },
      { t: 'line', pts: [[0.08, -0.25], [0.08, 0.25]], w: 1.2 },
    ],
    labelPos: [0, 0.3],
    labelAnchor: 'south',
    defaultLabel: '$C$',
  },
  inductor: {
    type: 'inductor',
    macro: 'inductor',
    title: 'Cuộn cảm (L)',
    prims: [{ t: 'line', pts: [[-0.5, 0], [-0.4, 0]] }, ...inductorArcs, { t: 'line', pts: [[0.4, 0], [0.5, 0]] }],
    labelPos: [0, 0.15],
    labelAnchor: 'south',
    defaultLabel: '$L$',
  },
  battery: {
    type: 'battery',
    macro: 'battery',
    title: 'Nguồn điện (E)',
    prims: [
      { t: 'line', pts: [[-0.5, 0], [-0.06, 0]] },
      { t: 'line', pts: [[0.06, 0], [0.5, 0]] },
      { t: 'line', pts: [[-0.06, -0.28], [-0.06, 0.28]] },
      { t: 'line', pts: [[0.06, -0.14], [0.06, 0.14]], w: 1.6 },
    ],
    labelPos: [0, 0.32],
    labelAnchor: 'south',
    defaultLabel: '$E, r$',
  },
  resistor: {
    type: 'resistor',
    macro: 'resistor',
    title: 'Điện trở (R)',
    prims: [{ t: 'line', pts: resistorZig }],
    labelPos: [0, 0.15],
    labelAnchor: 'south',
    defaultLabel: '$R$',
  },
  pulley: {
    type: 'pulley',
    macro: 'pulley',
    title: 'Ròng rọc',
    prims: [
      { t: 'line', pts: [[0, 0], [0, 0.7]] },
      { t: 'line', pts: [[-0.3, 0.7], [0.3, 0.7]], w: 1.2 },
      { t: 'circle', c: [0, 0], r: 0.4, fill: 'white' },
      { t: 'circle', c: [0, 0], r: 0.05, fill: 'black' },
    ],
    labelPos: [0.42, 0],
    labelAnchor: 'west',
    defaultLabel: '',
  },
  mass: {
    type: 'mass',
    macro: 'mass',
    title: 'Vật nặng (m)',
    prims: [{ t: 'rect', a: [-0.35, -0.35], b: [0.35, 0.35], fill: 'gray' }],
    labelPos: [0, 0],
    labelAnchor: 'center',
    defaultLabel: '$m$',
  },
  'lens-conv': {
    type: 'lens-conv',
    macro: 'lens-conv',
    title: 'Thấu kính hội tụ',
    prims: [
      { t: 'line', pts: [[0, -1], [0, 1]] },
      { t: 'line', pts: [[-0.12, 0.85], [0, 1], [0.12, 0.85]] },
      { t: 'line', pts: [[-0.12, -0.85], [0, -1], [0.12, -0.85]] },
    ],
    labelPos: [0.1, 1],
    labelAnchor: 'south-west',
    defaultLabel: '$L$',
  },
  'lens-div': {
    type: 'lens-div',
    macro: 'lens-div',
    title: 'Thấu kính phân kỳ',
    prims: [
      { t: 'line', pts: [[0, -1], [0, 1]] },
      { t: 'line', pts: [[-0.12, 1.12], [0, 1], [0.12, 1.12]] },
      { t: 'line', pts: [[-0.12, -1.12], [0, -1], [0.12, -1.12]] },
    ],
    labelPos: [0.1, 1],
    labelAnchor: 'south-west',
    defaultLabel: '$L$',
  },
};

export const STENCIL_LIST = Object.values(STENCILS);

/** Stored parameters merged with the model defaults; wrong types fall back, numbers are clamped. */
export function stencilParams(model:StencilModel,raw?:ParamValues):ParamValues {
  const out:ParamValues={};
  for(const p of model.params){
    const v=raw?.[p.key];
    if(p.kind==='number')out[p.key]=typeof v==='number'&&Number.isFinite(v)?Math.min(p.max,Math.max(p.min,v)):p.value;
    else if(p.kind==='bool')out[p.key]=typeof v==='boolean'?v:p.value;
    else if(p.kind==='color')out[p.key]=typeof v==='string'&&/^#[0-9a-f]{6}$/i.test(v)?v:p.value;
    else if(p.kind==='choice')out[p.key]=typeof v==='string'&&p.options.some(o=>o[0]===v)?v:p.value;
    else out[p.key]=typeof v==='string'?v.slice(0,120):p.value;
  }
  return out;
}
const hash=(s:string)=>{let h=2166136261;for(let i=0;i<s.length;i++){h^=s.charCodeAt(i);h=Math.imul(h,16777619);}return (h>>>0).toString(36);};
const primCoords=(p:SPrim):Vec[]=>p.t==='line'?p.pts:p.t==='rect'?[p.a,p.b]:p.t==='text'?[p.p]:[[p.c[0]-p.r,p.c[1]-p.r],[p.c[0]+p.r,p.c[1]+p.r]];
const built=new WeakMap<ParamValues,StencilDef>();
/** Non-default parameters get their own macro name, so every variant exports as one reusable `#let`. */
function modelDefinition(def:StencilDef,model:StencilModel,raw?:ParamValues):StencilDef {
  const hit=raw&&built.get(raw);if(hit&&hit.type===def.type)return hit;
  const v=stencilParams(model,raw),changed=model.params.filter(p=>v[p.key]!==p.value).map(p=>[p.key,v[p.key]]);
  const b=model.build(v),pts=b.prims.flatMap(primCoords),xs=pts.map(p=>p[0]),ys=pts.map(p=>p[1]);
  const out:StencilDef={...def,prims:b.prims,ports:b.ports??[],anchors:b.anchors,handles:b.handles,
    labelPos:pts.length?[(Math.min(...xs)+Math.max(...xs))/2,Math.min(...ys)-.12]:def.labelPos,
    macro:changed.length?def.macro+'_'+hash(JSON.stringify(changed)):def.macro};
  if(raw)built.set(raw,out);
  return out;
}

export function stencilDefinition(s:StencilShape):StencilDef {
  const def=STENCILS[s.type];
  if(def.model)return modelDefinition(def,def.model,s.params);
  return s.type==='switch'?{...def,macro:s.switchClosed?'switch_closed':'switch_open',prims:def.prims.map((p,i)=>i===2?{t:'line',pts:[[-.2,0],s.switchClosed?[.2,0]:[.18,.23]]}:p)}:def;
}
const toWorld=(s:StencilShape)=>{const a=s.rot*Math.PI/180,c=Math.cos(a),t=Math.sin(a),f=s.flip?-1:1;return ([x0,y]:Vec):Vec=>{const x=f*x0;return [s.p[0]+s.scale*(x*c-y*t),s.p[1]+s.scale*(x*t+y*c)];};};
/** Terminal order follows local left/right axes, then the symbol's rotation and scale. */
export function stencilPorts(s:StencilShape):Vec[] {
  const local:Vec[]=stencilDefinition(s).ports ?? (s.type==='ground'?[[0,.5]]:['pulley','mass','lens-conv','lens-div'].includes(s.type)?[]:[[-.5,0],[.5,0]]);
  return local.map(toWorld(s));
}
/** Snap-only points of a parametric stencil (hooks, pan centres, gap centre…). */
export const stencilAnchors=(s:StencilShape):Vec[]=>(stencilDefinition(s).anchors??[]).map(toWorld(s));
/** Drag handles of a parametric stencil in world coordinates; keys carry the `h:` prefix. */
export const stencilHandles=(s:StencilShape):{key:string;p:Vec}[]=>(stencilDefinition(s).handles??[]).map(h=>({key:'h:'+h.key,p:toWorld(s)(h.p)}));
export function applyStencilHandle(s:StencilShape,key:string,p:Vec):StencilShape {
  const h=stencilDefinition(s).handles?.find(h=>'h:'+h.key===key);if(!h||!s.scale)return s;
  const a=-s.rot*Math.PI/180,dx=(p[0]-s.p[0])/s.scale,dy=(p[1]-s.p[1])/s.scale;
  const patch=h.drag([(s.flip?-1:1)*(dx*Math.cos(a)-dy*Math.sin(a)),dx*Math.sin(a)+dy*Math.cos(a)]);
  for(const k in patch){const v=patch[k];if(typeof v==='number'){if(!Number.isFinite(v))return s;patch[k]=Number(v.toFixed(3));}}
  return {...s,params:{...s.params,...patch}};
}

const fillStr = (f?: string) =>
  f === 'black' ? ', fill: black' : f === 'white' ? ', fill: white' : f === 'gray' ? ', fill: luma(85%)' : f ? `, fill: rgb("${f}")` : '';
const strokeStr = (p: SStroke) => {
  if (p.stroke === 'none') return ', stroke: none';
  if (!p.stroke && !p.dash) return p.w ? `, stroke: ${fs(p.w)}pt` : '';
  // A partial dictionary keeps the remaining keys of the symbol's pen.
  const parts = [p.stroke ? `paint: rgb("${p.stroke}")` : '', p.w ? `thickness: ${fs(p.w)}pt` : '', p.dash ? `dash: "${p.dash}"` : ''].filter(Boolean);
  return `, stroke: (${parts.join(', ')}${parts.length === 1 ? ',' : ''})`;
};

function primToTypst(p: SPrim): string {
  switch (p.t) {
    case 'text': {
      const body = p.text.length > 1 && p.text.startsWith('$') && p.text.endsWith('$') ? p.text : JSON.stringify(p.text);
      if (p.size === undefined && !p.color) return `content(${fpt(p.p)}, ${body})`;
      const opts = [p.size !== undefined ? `size: ${fs(p.size)}pt * s` : '', p.color ? `fill: rgb("${p.color}")` : ''].filter(Boolean).join(', ');
      return `content(${fpt(p.p)}, text(${opts}, ${body}))`;
    }
    case 'line': {
      const closed = !!p.fill && p.pts.length > 2 && (p.pts[0][0] !== p.pts.at(-1)![0] || p.pts[0][1] !== p.pts.at(-1)![1]);
      return `line(${p.pts.map(fpt).join(', ')}${closed ? ', close: true' : ''}${strokeStr(p)}${fillStr(p.fill)})`;
    }
    case 'circle':
      return `circle(${fpt(p.c)}, radius: ${fs(p.r)}${strokeStr(p)}${fillStr(p.fill)})`;
    case 'arc':
      return `arc(${fpt(p.c)}, start: ${fs(p.start)}deg, stop: ${fs(p.stop)}deg, radius: ${fs(p.r)}, anchor: "origin"${strokeStr(p)})`;
    case 'rect':
      return `rect(${fpt(p.a)}, ${fpt(p.b)}${strokeStr(p)}${fillStr(p.fill)})`;
  }
}

/** `#let` macro (emitted once at the top of the file when the stencil is used). */
export function stencilMacro(def: StencilDef): string {
  const lab =
    def.labelAnchor === 'center'
      ? `content(${fpt(def.labelPos)}, label)`
      : `content(${fpt(def.labelPos)}, label, anchor: "${def.labelAnchor}", padding: 2pt)`;
  return [
    `#let ${def.macro}(pos, rot: 0deg, s: 1, label: none, pen: 0.8pt) = cetz.draw.group({`,
    `  import cetz.draw: *`,
    `  set-origin(pos)`,
    `  rotate(rot)`,
    `  scale(s)`,
    `  set-style(stroke: pen)`,
    ...def.prims.map((p) => `  ${primToTypst(p)}`),
    `  if label != none { ${lab} }`,
    `})`,
  ].join('\n');
}
