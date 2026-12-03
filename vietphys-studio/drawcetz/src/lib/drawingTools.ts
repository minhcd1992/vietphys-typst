import type { Anchor, CentroidShape, CircleShape, AxesShape, DimensionShape, ParametricShape, PointShape, PolylineShape, Shape, SpatialShape, Style, Vec, Vec3 } from '../types';
import { compileExpr } from './expr';
import { pathMeasure } from './marks';
import { hatchPolygon } from './pathExtras';
import { fieldGeometry } from './fields';
import { hasLensProfile, lensProfileShapes } from './lensProfile';
import { waveShapes } from './waves';
import { isSpherical, sphericalShapes } from './spherical';
const ink: Style = { stroke: '#334155', thickness: 0.8, dash: 'solid', fill: null, fillOpacity: 1, markStart: null, markMid: null, markEnd: null };
const zero = (): Vec3 => [0,0,0];
export const numberLabel = (n: number) => Math.abs(n)<1e-9?'0':Number(n.toPrecision(4)).toString();
export function project3D(p: Vec3, azimuth: number, elevation: number): Vec {
  const az = azimuth * Math.PI / 180, el = elevation * Math.PI / 180;
  return [Math.cos(az) * p[0] - Math.sin(az) * p[1],
    -Math.sin(el) * (Math.sin(az) * p[0] + Math.cos(az) * p[1]) + Math.cos(el) * p[2]];
}
function place(p: Vec, origin: Vec, scale: number, rotation = 0): Vec {
  const a = rotation * Math.PI / 180;
  return [origin[0] + scale * (p[0] * Math.cos(a) - p[1] * Math.sin(a)), origin[1] + scale * (p[0] * Math.sin(a) + p[1] * Math.cos(a))];
}
class Drawing {
  shapes: Shape[] = [];
  private id: string;
  private style: Style;
  constructor(id: string, style: Style = ink) { this.id = id; this.style = style; }
  line(pts: Vec[], style: Partial<Style> = {}, closed = false) {
    this.shapes.push({ id: `${this.id}-${this.shapes.length}`, kind: 'polyline', pts, closed, style: { ...this.style, ...style } });
  }
  text(p: Vec, text: string, color = '#334155', anchor: Anchor = 'south', padding = 3) {
    this.shapes.push({ id: `${this.id}-${this.shapes.length}`, kind: 'text', p, text, anchor, padding, frame: 'none', style: { ...ink, fontSize: this.style.fontSize, stroke: color } });
  }
  dot(p: Vec, color: string, radius = 0.06, hollow = false) {
    this.shapes.push({ id: `${this.id}-${this.shapes.length}`, kind: 'circle', c: p, rx: radius, ry: radius,
      style: { ...ink, stroke: color, fill: hollow ? '#ffffff' : color, thickness: 0.6 } });
  }
  arrow(a: Vec, b: Vec, color: string, dash: Style['dash'] = 'solid') {
    if (Math.hypot(b[0] - a[0], b[1] - a[1]) > 1e-8) this.line([a, b], { stroke: color, thickness: 1, dash, markEnd: 'stealth' });
  }
}

export function dimensionShapes(s: DimensionShape): Shape[] {
  const d = new Drawing(s.id, s.style);
  const q1: Vec = [...s.p1], q2: Vec = [...s.p2];
  if (s.mode === 'horizontal') q2[1] = q1[1];
  if (s.mode === 'vertical') q2[0] = q1[0];
  const dx = q2[0] - q1[0], dy = q2[1] - q1[1], length = Math.hypot(dx, dy);
  if (length < 1e-9) return [];
  const n: Vec = [-dy / length, dx / length];
  const shift = (p: Vec, f: number): Vec => [p[0] + n[0] * f, p[1] + n[1] * f];
  const a = shift(q1, s.offset), b = shift(q2, s.offset);
  if (s.extensions !== false) [s.p1,s.p2].forEach((p,i)=>d.line([p,shift(i===0?q1:q2,s.offset+Math.sign(s.offset||1)*0.12)],{thickness:0.4,markEnd:null,markStart:null,markMid:null}));
  d.line([a, b]);
  d.text(shift([(q1[0] + q2[0]) / 2, (q1[1] + q2[1]) / 2], s.offset + (s.labelOffset??0.14)), s.label, s.style.stroke??'#334155');
  return d.shapes;
}

function spatialFrame(d: Drawing, project: (p: Vec3) => Vec, extent: number, axes: boolean, grid: boolean) {
  if (grid) {
    for (let i = 0; i <= 5; i++) {
      const u = extent * i / 5;
      const gridStyle: Partial<Style> = { stroke: '#cbd5e1', thickness: 0.3, markStart: null, markMid: null, markEnd: null, fill: null };
      d.line([project([u, 0, 0]), project([u, extent, 0])], gridStyle);
      d.line([project([0, u, 0]), project([extent, u, 0])], gridStyle);
    }
  }
  if (axes) {
    ['x', 'y', 'z'].forEach((name, i) => {
      const end = zero(); end[i] = extent;
      d.arrow(project(zero()), project(end), '#64748b'); d.text(project(end), `$${name}$`);
    });
    d.text(project(zero()), '$O$', '#64748b', 'north');
  }
}

export function createSpatial(id: string, p: Vec): SpatialShape {
  return { id, kind: 'spatial', p, scale: 1, rotation: 0, style: { ...ink, stroke: '#0284c7' }, azimuth: 35, elevation: 25,
    extent: 4, showAxes: true, showGrid: true, showProjections: true,
    projectionMode: 'box', showProjectionDots: true, showProjectionLabels: false,
    points: [], labels: [], edges: [] };
}
export function spatialProject(s: SpatialShape, p: Vec3): Vec {
  return place(project3D(p, s.azimuth, s.elevation), s.p, s.scale, s.rotation);
}
export function spatialShapes(s: SpatialShape): Shape[] {
  const d = new Drawing(s.id, s.style);
  const project = (p: Vec3) => spatialProject(s, p);
  spatialFrame(d, project, s.extent, s.showAxes, s.showGrid);
  if (s.gridXZ) spatialFrame(d, p => project([p[0], 0, p[1]]), s.extent, false, true);
  if (s.gridYZ) spatialFrame(d, p => project([0, p[0], p[1]]), s.extent, false, true);
  s.edges.forEach(([i, j], edge) => {
    if (s.points[i] && s.points[j])
      d.line([project(s.points[i]), project(s.points[j])], {
        ...s.style,
        dash: s.hiddenEdges?.includes(edge) ? 'dashed' : s.style.dash,
      });
  });

  const projMode = s.projectionMode ?? 'box';
  const showDots = s.showProjectionDots ?? true;
  const showLabels = s.showProjectionLabels ?? false;

  s.points.forEach((p, i) => {
    if (s.showProjections) {
      const [x, y, z] = p;
      const footXY: Vec3 = [x, y, 0];
      const footXZ: Vec3 = [x, 0, z];
      const footYZ: Vec3 = [0, y, z];
      const footX: Vec3 = [x, 0, 0];
      const footY: Vec3 = [0, y, 0];
      const footZ: Vec3 = [0, 0, z];

      const projectionStyle: Partial<Style> = {
        stroke: '#94a3b8',
        dash: 'dashed',
        thickness: 0.4,
        markStart: null,
        markMid: null,
        markEnd: null,
        fill: null,
      };

      if (projMode === 'xy') {
        d.line([project(p), project(footXY), project(footX)], projectionStyle);
        d.line([project(footXY), project(footY)], projectionStyle);
      } else if (projMode === 'axes') {
        d.line([project(p), project(footXY), project(footX)], projectionStyle);
        d.line([project(footXY), project(footY)], projectionStyle);
        if (Math.abs(z) > 1e-6) {
          d.line([project(p), project(footZ)], projectionStyle);
        }
      } else {
        // 'box': Canonical 3D coordinate cuboid / projections onto 3 planes & 3 axes
        d.line([project(footX), project(footXY), project(footY)], projectionStyle);
        if (Math.abs(z) > 1e-6) {
          d.line([project(footXY), project(p)], projectionStyle);
          d.line([project(footX), project(footXZ), project(footZ)], projectionStyle);
          d.line([project(footY), project(footYZ), project(footZ)], projectionStyle);
          d.line([project(footXZ), project(p), project(footYZ)], projectionStyle);
        } else {
          d.line([project(p), project(footX)], projectionStyle);
          d.line([project(p), project(footY)], projectionStyle);
        }
      }

      if (showDots) {
        const dotCol = '#64748b';
        const r = 0.045;
        if (Math.hypot(x, y) > 1e-4) d.dot(project(footXY), dotCol, r, true);
        if (Math.abs(x) > 1e-4) d.dot(project(footX), dotCol, r);
        if (Math.abs(y) > 1e-4) d.dot(project(footY), dotCol, r);
        if (Math.abs(z) > 1e-4) d.dot(project(footZ), dotCol, r);
      }

      if (showLabels) {
        if (Math.abs(x) > 1e-4) d.text(project(footX), numberLabel(x), '#64748b', 'north-east', 2);
        if (Math.abs(y) > 1e-4) d.text(project(footY), numberLabel(y), '#64748b', 'north-west', 2);
        if (Math.abs(z) > 1e-4) d.text(project(footZ), numberLabel(z), '#64748b', 'east', 2);
      }
    }
    d.dot(project(p), s.style.stroke ?? '#0284c7');
    d.text(project(p), s.labels[i] ?? String(i + 1));
  });
  return d.shapes;
}

export function pointShapes(s: PointShape): Shape[] {
  if(s.repeat)return pointPositions(s).flatMap((p,i)=>pointShapes({...s,id:s.id+'-repeat-'+i,p,repeat:undefined,label:i===0?s.label:''}));
  const d=new Drawing(s.id,s.style), r=s.radius??0.1, color=s.style.stroke??'#000000';
  if(s.marker!=='cross') {
    const circle: Shape={id:s.id+'-body',kind:'circle',c:s.p,rx:r,ry:r,style:{...s.style,fill:s.style.fill??(s.marker==='dot'?color:'#ffffff'),fillOpacity:s.style.fill?s.style.fillOpacity:1,markStart:null,markMid:null,markEnd:null}};
    d.shapes.push(circle);
  }
  if(s.marker==='odot')d.dot(s.p,color,r*.25);
  if(s.marker==='cross'||s.marker==='otimes') {
    const a=r*(s.marker==='otimes'?.65:1);
    for(const sign of [-1,1])d.line([[s.p[0]-a,s.p[1]-sign*a],[s.p[0]+a,s.p[1]+sign*a]],{markStart:null,markMid:null,markEnd:null,fill:null});
  }
  if(s.symbol)d.text(s.p,s.symbol,color,'center',0);
  if(s.label)d.text([s.p[0]+(s.labelOffset?.[0]??0),s.p[1]+(s.labelOffset?.[1]??0)],s.label,color,s.labelAnchor,s.labelPadding??4);
  return d.shapes;
}

export function pathDecorations(s: PolylineShape): Shape[] {
  const d=new Drawing(s.id,{...s.style,markStart:null,markEnd:null,markMid:null,fill:null});
  const pts=s.closed&&s.pts.length>2?[...s.pts,s.pts[0]]:s.pts;
  const measure=pathMeasure(pts);
  if(s.closed&&s.hatch) {
    const h=s.hatch;
    for(const angle of h.cross?[h.angle,h.angle+90]:[h.angle])
      for(const segment of hatchPolygon(s.pts,h.spacing,angle))d.line(segment,{stroke:h.color,thickness:h.thickness,dash:'solid'});
  }
  if(s.label) {
    const {p,direction}=measure.at(measure.total*(s.labelPosition??.5));
    const offset=s.labelOffset??.15;
    d.text([p[0]-direction[1]*offset,p[1]+direction[0]*offset],s.label,s.style.stroke??'#334155','center',0);
  }
  if(s.components&&s.pts.length===2) {
    const [a,b]=s.pts,angle=(s.componentAngle??0)*Math.PI/180;
    const u:Vec=[Math.cos(angle),Math.sin(angle)],length=(b[0]-a[0])*u[0]+(b[1]-a[1])*u[1];
    const foot:Vec=[a[0]+length*u[0],a[1]+length*u[1]];
    d.arrow(a,foot,s.style.stroke??'#334155','dashed');d.arrow(foot,b,s.style.stroke??'#334155','dashed');
    if(s.componentLabels?.[0])d.text([(a[0]+foot[0])/2,(a[1]+foot[1])/2],s.componentLabels[0],s.style.stroke??'#334155');
    if(s.componentLabels?.[1])d.text([(b[0]+foot[0])/2,(b[1]+foot[1])/2],s.componentLabels[1],s.style.stroke??'#334155','west');
  }
  const count=Math.max(0,Math.min(100,Math.floor(s.pointCount??0)));
  for(let i=0;i<count;i++)d.dot(measure.at(measure.total*(count===1?.5:i/(count-1))).p,s.style.stroke??'#334155');
  if(s.vectors&&measure.total>1e-9) {
    const v=s.vectors,count=Math.max(1,Math.min(80,Math.round(v.count)));
    const start=Math.max(0,Math.min(1,v.start)),end=Math.max(start,Math.min(1,v.end));
    for(let i=0;i<count;i++) {
      const t=count===1?.5:i/(count-1),sample=measure.at(measure.total*(start+(end-start)*t));
      const normal:Vec=[-sample.direction[1],sample.direction[0]],a=v.angle*Math.PI/180;
      const base:Vec=v.mode==='fixed'?[Math.cos(a),Math.sin(a)]:v.mode==='normal'?normal:sample.direction;
      const tilt=(v.mode==='fixed'?0:v.tilt??0)*Math.PI/180;
      const direction:Vec=[base[0]*Math.cos(tilt)-base[1]*Math.sin(tilt),base[0]*Math.sin(tilt)+base[1]*Math.cos(tilt)];
      const length=v.startLength+(v.endLength-v.startLength)*t;
      if(!Number.isFinite(length)||Math.abs(length)<1e-9)continue;
      const p:Vec=[sample.p[0]+normal[0]*v.offset,sample.p[1]+normal[1]*v.offset];
      const shift=v.anchor==='tip'?-1:v.anchor==='center'?-.5:0;
      const at=(f:number):Vec=>[p[0]+direction[0]*length*f,p[1]+direction[1]*length*f];
      d.line([at(shift),at(shift+1)],{markEnd:v.heads===false?null:s.style.markEnd??'stealth',dash:'solid'});
    }
  }
  return d.shapes;
}

export function axesPoint(s: AxesShape, p: Vec): Vec {
  return place([p[0]*(s.xscale??1),p[1]*(s.yscale??1)],s.p??[0,0],1,s.rotation??0);
}
export function axesLocalPoint(s: AxesShape, p: Vec): Vec {
  const q=place([p[0]-(s.p?.[0]??0),p[1]-(s.p?.[1]??0)],[0,0],1,-(s.rotation??0));
  return [q[0]/(s.xscale??1),q[1]/(s.yscale??1)];
}
export function axisTicks(lo:number,hi:number,step:number): number[] {
  if(!Number.isFinite(step)||step<=0||hi<lo)return [];
  const start=Math.ceil(lo/step)*step,count=Math.floor((hi-start)/step+1e-8)+1;
  if(count>300)return [];
  return Array.from({length:Math.max(0,count)},(_,i)=>start+i*step).filter(v=>Math.abs(v)>1e-8);
}
export function axesShapes(s: AxesShape): Shape[] {
  const d=new Drawing(s.id,s.style),color=s.style.stroke??'#334155';
  const project=(p:Vec)=>axesPoint(s,p);
  const tick=(p:Vec,delta:Vec)=>place(delta,p,1,s.rotation??0);
  const xt=axisTicks(s.xmin,s.xmax,s.xstep??s.tickStep),yt=axisTicks(s.ymin,s.ymax,s.ystep??s.tickStep);
  if(s.grid&&s.showX!==false&&s.showY!==false) {
    for(const x of xt)d.line([project([x,s.ymin]),project([x,s.ymax])],{stroke:'#cbd5e1',thickness:.3,markStart:null,markEnd:null,markMid:null,fill:null});
    for(const y of yt)d.line([project([s.xmin,y]),project([s.xmax,y])],{stroke:'#cbd5e1',thickness:.3,markStart:null,markEnd:null,markMid:null,fill:null});
  }
  const style:Partial<Style>={markStart:null,markMid:null,markEnd:s.axisMark===undefined?'stealth':s.axisMark,fill:null};
  if(s.showX!==false){d.line([project([s.xmin,0]),project([s.xmax,0])],style);if(s.xlabel)d.text(project([s.xmax,0]),s.xlabel,color,'west');}
  if(s.showY!==false){d.line([project([0,s.ymin]),project([0,s.ymax])],style);if(s.ylabel)d.text(project([0,s.ymax]),s.ylabel,color);}
  if(s.origin)d.text(project([0,0]),'$O$',color,'north-east');
  if(s.ticks) {
    if(s.showX!==false)for(const x of xt){const p=project([x,0]);d.line([tick(p,[0,-.08]),tick(p,[0,.08])],{thickness:.5,markStart:null,markMid:null,markEnd:null});if(s.tickLabels)d.text(p,numberLabel(x),color,'north',4);}
    if(s.showY!==false)for(const y of yt){const p=project([0,y]);d.line([tick(p,[-.08,0]),tick(p,[.08,0])],{thickness:.5,markStart:null,markMid:null,markEnd:null});if(s.tickLabels)d.text(p,numberLabel(y),color,'east',4);}
  }
  return d.shapes;
}

export function compileParametric(s: ParametricShape) {
  const x=compileExpr(s.xExpr.replace(/\bt\b/g,'x')),y=compileExpr(s.yExpr.replace(/\bt\b/g,'x'));
  if('error' in x)return {error:`x(t): ${x.error}`,at:null};
  if('error' in y)return {error:`y(t): ${y.error}`,at:null};
  if(s.tmax<=s.tmin)return {error:'Cận cuối phải lớn hơn cận đầu.',at:null};
  return {error:null,at:(t:number):Vec=>place([x.f(t),y.f(t)],s.p,s.scale,s.rotation??0)};
}
export function parametricShapes(s: ParametricShape): Shape[] {
  const d=new Drawing(s.id,s.style),curve=compileParametric(s);
  if(!curve.at)return [];
  const n=Math.max(8,Math.min(1000,Math.floor(s.samples)));
  let pts:Vec[]=[];
  for(let i=0;i<=n;i++) {
    const p=curve.at(s.tmin+(s.tmax-s.tmin)*i/n);
    if(p.every(Number.isFinite)&&p.every(v=>Math.abs(v)<1e5))pts.push(p);
    else {if(pts.length>1)d.line(pts);pts=[];}
  }
  if(pts.length>1)d.line(pts);
  const count=Math.max(0,Math.min(100,Math.floor(s.pointCount)));
  for(let i=0;i<count;i++) {
    const t=s.tmin+(s.tmax-s.tmin)*(count===1?.5:i/(count-1)),p=curve.at(t);
    if(!p.every(Number.isFinite)||p.some(v=>Math.abs(v)>1e5))continue;
    d.dot(p,s.style.stroke??'#334155');
    if(s.showLabels)d.text(p,numberLabel(t),s.style.stroke??'#334155','north');
  }
  return d.shapes;
}


/** Parametric angle on an ellipse; its tangent is perpendicular to the radius only for circles. */
export function circleFrame(s: CircleShape, angle: number) {
  const t=angle*Math.PI/180;
  const p=place([s.rx*Math.cos(t),s.ry*Math.sin(t)],s.c,1,s.rotation??0);
  const delta=place([-s.rx*Math.sin(t),s.ry*Math.cos(t)],[0,0],1,s.rotation??0);
  const n=Math.hypot(...delta),radial:Vec=[p[0]-s.c[0],p[1]-s.c[1]],r=Math.hypot(...radial);
  return {p,tangent:[delta[0]/(n||1),delta[1]/(n||1)] as Vec,radial:[radial[0]/(r||1),radial[1]/(r||1)] as Vec};
}
export function circleShapes(s: CircleShape): Shape[] {
  if(s.repeat) {
    const r=s.repeat;
    if(![r.count,...r.step,r.radiusStep].every(Number.isFinite))return [];
    return Array.from({length:Math.max(1,Math.min(40,Math.round(r.count)))},(_,i)=>{
      const rx=s.rx+i*r.radiusStep,ry=s.ry+i*r.radiusStep;
      if(rx<=0||ry<=0)return [];
      return circleShapes({...s,id:s.id+'-repeat-'+i,repeat:undefined,rx,ry,
        c:place([i*r.step[0],i*r.step[1]],s.c,1,s.rotation??0)});
    }).flat();
  }
  const d=new Drawing(s.id,s.style);
  if(s.rotation) {
    const pts=Array.from({length:160},(_,i)=>circleFrame(s,i*360/160).p);
    d.line(pts,{markStart:null,markMid:null,markEnd:null},true);
  } else d.shapes.push({...s,id:s.id+'-outline',rotation:undefined,guide:undefined});
  const guide=s.guide;if(!guide)return d.shapes;
  const {p,tangent,radial}=circleFrame(s,guide.angle),color=s.style.stroke??'#334155';
  if(guide.showRadius)d.line([s.c,p],{dash:'dashed',fill:null,markStart:null,markMid:null,markEnd:null});
  const arrow=(direction:Vec,length:number,label:string)=>{
    if(!length)return;
    const end:Vec=[p[0]+direction[0]*length,p[1]+direction[1]*length];
    d.line([p,end],{fill:null,markStart:null,markMid:null,markEnd:'stealth'});
    if(label)d.text(end,label,color);
  };
  arrow(tangent,guide.tangentLength,guide.tangentLabel);arrow(radial,guide.radialLength,guide.radialLabel);
  if(guide.showPoint)d.dot(p,color,.075);
  if(guide.pointLabel)d.text(p,guide.pointLabel,color,'south-west');
  return d.shapes;
}
export function weightedCenter(s: CentroidShape): Vec | null {
  if(!s.points.length||s.points.some(q=>q.weight<0||!Number.isFinite(q.weight)||!q.p.every(Number.isFinite)))return null;
  // Normalize weights to avoid overflow when users enter large values.
  const max=Math.max(...s.points.map(q=>q.weight));if(max<=0)return null;
  const total=s.points.reduce((sum,q)=>sum+q.weight/max,0);
  return s.points.reduce<Vec>((sum,q)=>[sum[0]+q.p[0]*(q.weight/max/total),sum[1]+q.p[1]*(q.weight/max/total)],[0,0]);
}
export function centroidShapes(s: CentroidShape): Shape[] {
  const d=new Drawing(s.id,s.style),center=weightedCenter(s),color=s.style.stroke??'#334155';
  for(const q of s.points) {
    if(center&&s.showSpokes)d.line([q.p,center],{dash:'dashed',fill:null,thickness:.4,markStart:null,markMid:null,markEnd:null});
    if(s.showPoints){d.dot(q.p,color,s.radius*.65);if(q.label)d.text(q.p,q.label,color);}
  }
  if(center) {
    d.shapes.push(...pointShapes({id:s.id+'-center',kind:'point',p:center,marker:'odot',radius:s.radius,label:s.label,labelAnchor:'north',labelPadding:4,style:s.style}));
  }
  return d.shapes;
}

export function isExpandedTool(s: Shape): boolean {
  if(s.kind==='solid'&&isSpherical(s))return true;
  if(s.kind==='stencil'&&hasLensProfile(s))return true;
  return ['wave','field','centroid','dimension','spatial','parametric','axes'].includes(s.kind) || s.kind==='circle'&&(!!s.rotation||!!s.guide||!!s.repeat) || s.kind==='point'&&(!!s.repeat||s.radius!==undefined||s.symbol!==undefined||s.labelOffset!==undefined||s.labelPadding!==undefined);
}
export function expandTool(s: Shape): Shape[] {
  switch(s.kind) {
    case 'solid':return isSpherical(s)?sphericalShapes(s):[s];
    case 'wave':return waveShapes(s);
    case 'stencil':return hasLensProfile(s)?lensProfileShapes(s):[s];
    case 'field':return fieldGeometry(s).shapes;
    case 'centroid':return centroidShapes(s);
    case 'circle':return circleShapes(s);
    case 'dimension':return dimensionShapes(s);
    case 'spatial':return spatialShapes(s);
    case 'point':return pointShapes(s);
    case 'axes':return axesShapes(s);
    case 'parametric':return parametricShapes(s);
    default:return [s];
  }
}

export function pointPositions(s:PointShape):Vec[] {
  const r=s.repeat;if(!r)return [s.p];
  const rows=Math.max(1,Math.min(20,Math.round(r.rows))),cols=Math.max(1,Math.min(20,Math.round(r.columns)));
  return Array.from({length:rows*cols},(_,i)=>place([i%cols*r.dx,Math.floor(i/cols)*r.dy],s.p,1,r.rotation));
}

