import type { BoundaryRegionShape, Shape, Style, Vec } from '../types';
import { bezierPts, catmullPts, ellipsePts, ngonPts, roundedRectPts } from './geometry';
import { compileParametric } from './drawingTools';
import { compileExpr } from './expr';
import { dist, rot } from './math';
import { hatchPolygon } from './pathExtras';

const supported = new Set(['polyline', 'bezier', 'catmull', 'arc', 'circle', 'rect', 'ngon', 'parametric', 'plot']);
export const isBoundary = (s: Shape) => supported.has(s.kind);
const titles: Partial<Record<Shape['kind'], string>> = { polyline:'Đường', bezier:'Bézier', catmull:'Đường qua điểm', arc:'Cung', circle:'Tròn / ellipse', rect:'Chữ nhật', ngon:'Đa giác', parametric:'Đường tham số', plot:'Đồ thị' };
export const boundaryTitle = (s: Shape, index: number) => `${index + 1}. ${titles[s.kind] ?? 'Đường'}`;

/** Only the carrier geometry is used: labels, arrowheads and decorations are excluded.
 * Sampling uses the same helpers as the canvas. Geometry imports are called only at
 * runtime, after both modules have initialized.
 */
export function boundaryPath(s: Shape): { pts: Vec[]; closed: boolean; error: string | null } {
  let pts: Vec[] = [], closed = false, error: string | null = null;
  switch (s.kind) {
    case 'polyline': pts=s.pts;closed=s.closed;break;
    case 'bezier': pts=bezierPts(s.pts);break;
    case 'catmull': pts=catmullPts(s.pts,s.tension,s.closed);closed=s.closed;break;
    case 'arc': pts=ellipsePts(s.c,s.r,s.r,s.start,s.stop,128);closed=s.mode!=='OPEN';if(s.mode==='PIE')pts=[s.c,...pts];break;
    case 'circle': pts=ellipsePts(s.c,s.rx,s.ry,0,360,128).map(p=>rot(p,s.rotation??0,s.c));closed=true;break;
    case 'rect': pts=roundedRectPts(s.a,s.b,s.radius);closed=true;break;
    case 'ngon': pts=ngonPts(s.c,s.r,s.n,s.rot);closed=true;break;
    case 'parametric': {
      const curve=compileParametric(s);if(!curve.at){error=curve.error;break;}
      const n=Math.max(8,Math.min(1000,Math.floor(s.samples)));
      pts=Array.from({length:n+1},(_,i)=>curve.at!(s.tmin+(s.tmax-s.tmin)*i/n));break;
    }
    case 'plot': {
      const f=compileExpr(s.expr);if(!f.ok){error='Biểu thức đồ thị chưa hợp lệ.';break;}
      const n=Math.max(10,Math.min(1000,Math.floor(s.samples)));
      pts=Array.from({length:n+1},(_,i)=>{const x=s.a+(s.b-s.a)*i/n;return [x,f.f(x)];});break;
    }
    default: error='Đối tượng này không dùng làm đường biên được.';
  }
  if(pts.length<2||!pts.every(p=>p.every(v=>Number.isFinite(v)&&Math.abs(v)<1e5)))error??='Đường biên có điểm không xác định hoặc chưa đủ điểm.';
  if(pts.length>2&&dist(pts[0],pts.at(-1)!)<1e-7)closed=true;
  return {pts,closed,error};
}

export function newBoundaryRegion(id: string, ids: string[], shapes: Shape[], style: Style): BoundaryRegionShape {
  const paths=ids.map(id=>shapes.find(s=>s.id===id)).filter((s):s is Shape=>!!s&&isBoundary(s));
  return {id,kind:'boundary-region',boundaryIds:paths.map(s=>s.id),mode:paths.length===2&&paths.every(s=>!boundaryPath(s).closed)?'between':'loop',flipPairing:false,showCaps:true,pattern:'fill',style:{...style,fill:style.fill??'#0284c7',fillOpacity:.25,markStart:null,markMid:null,markEnd:null}};
}

function selfIntersects(pts: Vec[]) {
  const cross=(a:Vec,b:Vec,c:Vec)=>(b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0]);
  const segments=pts.map((a,i)=>{const b=pts[(i+1)%pts.length];return {a,b,i,x0:Math.min(a[0],b[0]),x1:Math.max(a[0],b[0]),y0:Math.min(a[1],b[1]),y1:Math.max(a[1],b[1])};}).sort((a,b)=>a.x0-b.x0);
  for(let i=0;i<segments.length;i++)for(let j=i+1;j<segments.length&&segments[j].x0<=segments[i].x1+1e-10;j++){
    const a=segments[i],b=segments[j];
    if(Math.abs(a.i-b.i)===1||Math.abs(a.i-b.i)===pts.length-1||b.y0>a.y1+1e-10||a.y0>b.y1+1e-10)continue;
    const c1=cross(a.a,a.b,b.a),c2=cross(a.a,a.b,b.b),c3=cross(b.a,b.b,a.a),c4=cross(b.a,b.b,a.b);
    if(c1*c2<=0&&c3*c4<=0)return true;
  }
  return false;
}

// Split proper crossings into simple loops. Touching or overlapping segments
// remain subject to validation; bound the number of pieces for complex input.
function splitLoops(pts: Vec[], budget = {left: 32}): Vec[][] | null {
  if(--budget.left<0)return null;
  const cross=(a:Vec,b:Vec)=>a[0]*b[1]-a[1]*b[0];
  const sub=(a:Vec,b:Vec):Vec=>[a[0]-b[0],a[1]-b[1]];
  for(let i=0;i<pts.length;i++)for(let j=i+2;j<pts.length;j++){
    if(i===0&&j===pts.length-1)continue;
    const a=pts[i],b=pts[(i+1)%pts.length],c=pts[j],d=pts[(j+1)%pts.length];
    if(Math.max(a[0],b[0])<Math.min(c[0],d[0])||Math.max(c[0],d[0])<Math.min(a[0],b[0])||Math.max(a[1],b[1])<Math.min(c[1],d[1])||Math.max(c[1],d[1])<Math.min(a[1],b[1]))continue;
    const r=sub(b,a),v=sub(d,c),den=cross(r,v);
    if(Math.abs(den)<1e-12)continue;
    const t=cross(sub(c,a),v)/den,u=cross(sub(c,a),r)/den;
    if(t<=1e-8||t>=1-1e-8||u<=1e-8||u>=1-1e-8)continue;
    const q:Vec=[a[0]+t*r[0],a[1]+t*r[1]];
    const first=splitLoops([q,...pts.slice(i+1,j+1)],budget);
    if(!first)return null;
    const second=splitLoops([q,...pts.slice(j+1),...pts.slice(0,i+1)],budget);
    return second?[...first,...second]:null;
  }
  return selfIntersects(pts)?null:[pts];
}

export function boundaryRegionGeometry(s: BoundaryRegionShape, shapes: Shape[]) {
  const empty=(error:string)=>({polygon:[] as Vec[],polygons:[] as Vec[][],caps:[] as Vec[][],error});
  if(!s.boundaryIds.length)return empty('Chọn các đường bao quanh miền cần tô.');
  if(s.boundaryIds.length>16)return empty('Mỗi miền dùng tối đa 16 đường biên.');
  if(new Set(s.boundaryIds).size!==s.boundaryIds.length)return empty('Một đường biên đang được chọn nhiều lần.');
  const paths=[];
  for(const id of s.boundaryIds){
    const shape=shapes.find(q=>q.id===id);if(!shape)return empty('Một đường biên không còn tồn tại. Chọn lại đường biên.');
    const path=boundaryPath(shape);if(path.error)return empty(path.error);paths.push(path);
  }
  let polygon: Vec[]=[],caps: Vec[][]=[];
  if(s.mode==='between'){
    if(paths.length!==2||paths.some(p=>p.closed))return empty('Chế độ này cần đúng hai đường hở.');
    const a=paths[0].pts,b=paths[1].pts;
    const direct=dist(a.at(-1)!,b[0])+dist(b.at(-1)!,a[0]);
    const reversed=dist(a.at(-1)!,b.at(-1)!)+dist(b[0],a[0]);
    const reverse=(reversed<=direct)!==s.flipPairing;
    const ordered=reverse?[...b].reverse():b;
    polygon=[...a,...ordered];caps=[[a.at(-1)!,ordered[0]],[ordered.at(-1)!,a[0]]];
  }else if(paths.length===1){
    if(!paths[0].closed)return empty('Đường chưa khép kín. Dùng một đường kín hoặc ghép các đường có đầu mút trùng nhau.');
    polygon=paths[0].pts;
  }else{
    if(paths.some(p=>p.closed))return empty('Khi ghép nhiều đường, hãy dùng các đường hở nối thành một vòng kín.');
    const tolerance=.01;
    polygon=[...paths[0].pts];const remaining=paths.slice(1);
    while(remaining.length){
      const end=polygon.at(-1)!;
      const matches=remaining.flatMap((p,i)=>[{i,reverse:false,d:dist(end,p.pts[0])},{i,reverse:true,d:dist(end,p.pts.at(-1)!)}]).filter(m=>m.d<=tolerance).sort((a,b)=>a.d-b.d);
      if(!matches.length)return empty('Các đầu mút chưa nối kín. Bật Snap và nối các đường biên, hoặc chọn chế độ hai đường.');
      if(new Set(matches.map(m=>m.i)).size>1)return empty('Có nhiều nhánh cùng gặp tại một đầu mút. Chọn các đường của một vòng kín.');
      const match=matches[0],next=remaining.splice(match.i,1)[0].pts;
      polygon.push(...(match.reverse?[...next].reverse():next).slice(1));
    }
    if(dist(polygon[0],polygon.at(-1)!)>tolerance)return empty('Đầu và cuối của chuỗi đường biên chưa khép kín.');
    polygon=polygon.slice(0,-1);
  }
  polygon=polygon.filter((p,i)=>i===0||dist(p,polygon[i-1])>1e-8);
  if(polygon.length>1&&dist(polygon[0],polygon.at(-1)!)<1e-7)polygon=polygon.slice(0,-1);
  if(polygon.length<3)return empty('Miền chưa có đủ ba điểm phân biệt.');
  const polygons=s.mode==='between'&&s.splitCrossings?splitLoops(polygon):selfIntersects(polygon)?null:[polygon];
  if(!polygons)return empty('Đường biên tự cắt hoặc hai đầu nối bị chéo. Thử Tách miền tại giao điểm, đảo ghép hai đầu hoặc chia thành các miền nhỏ.');
  const valid=polygons.filter(loop=>Math.abs(loop.reduce((area,p,i)=>{const q=loop[(i+1)%loop.length];return area+p[0]*q[1]-q[0]*p[1];},0))>=1e-9);
  if(!valid.length)return empty('Miền có diện tích bằng không.');
  return {polygon,polygons:valid,caps,error:null};
}

export function boundaryRegionShapes(s: BoundaryRegionShape, shapes: Shape[]): Shape[] {
  const {polygons,caps,error}=boundaryRegionGeometry(s,shapes);if(error)return [];
  const color=s.style.fill??'#0284c7';
  const paths=s.pattern==='hatch'?polygons.flatMap(polygon=>hatchPolygon(polygon)):polygons;
  const result:Shape[]=paths.map((pts,i)=>({id:`${s.id}-fill-${i}`,kind:'polyline',pts,closed:s.pattern==='fill',style:{...s.style,stroke:s.pattern==='fill'?null:color,fill:s.pattern==='fill'?color:null,markStart:null,markMid:null,markEnd:null}}));
  if(s.mode==='between'&&s.showCaps)caps.forEach((pts,i)=>result.push({id:`${s.id}-cap-${i}`,kind:'polyline',pts,closed:false,style:{...s.style,fill:null,markStart:null,markMid:null,markEnd:null}}));
  return result;
}
