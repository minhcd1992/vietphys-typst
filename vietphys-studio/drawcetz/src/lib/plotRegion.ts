import type { AreaShape, Shape, Vec } from '../types';
import { compileExpr } from './expr';
import { hatchPolygon } from './pathExtras';

export function regionGeometry(s: AreaShape, shapes: Shape[]) {
  const upper=shapes.find(p=>p.id===s.plotId),lower=s.lowerId?shapes.find(p=>p.id===s.lowerId):null;
  const empty=(error:string)=>({polygons:[] as Vec[][],stripes:[] as [Vec,Vec][],signedArea:null as number|null,absoluteArea:null as number|null,error});
  if(!upper||upper.kind!=='plot')return empty('Chọn đồ thị thứ nhất.');
  if(s.lowerId&&(!lower||lower.kind!=='plot'))return empty('Đồ thị thứ hai không còn tồn tại.');
  const f=compileExpr(upper.expr),g=lower?.kind==='plot'?compileExpr(lower.expr):null;
  if(!f.ok||(g&&!g.ok))return empty('Biểu thức đồ thị chưa hợp lệ.');
  const a=Math.max(s.a,upper.a,lower?.kind==='plot'?lower.a:-Infinity);
  const b=Math.min(s.b,upper.b,lower?.kind==='plot'?lower.b:Infinity);
  if(!Number.isFinite(a)||!Number.isFinite(b)||b<=a)return empty('Khoảng tô không giao với miền của đồ thị.');
  const polygons:Vec[][]=[],stripes:[Vec,Vec][]=[],n=320;
  let top:Vec[]=[],bottom:Vec[]=[],signedArea=0,absoluteArea=0,gap=false;
  const flush=()=>{if(top.length>1)polygons.push([...top,...bottom.slice().reverse()]);top=[];bottom=[];};
  for(let i=0;i<=n;i++) {
    const x=a+(b-a)*i/n,y=f.f(x),z=g?.ok?g.f(x):s.baseline??0;
    if(![y,z].every(v=>Number.isFinite(v)&&Math.abs(v)<1e5)){gap=true;flush();continue;}
    if(top.length) {
      const prev=top.at(-1)!,prevLower=bottom.at(-1)!,d0=prev[1]-prevLower[1],d1=y-z,dx=x-prev[0];
      if(d0*d1<0) {
        const u=d0/(d0-d1),cross:Vec=[prev[0]+u*dx,prev[1]+u*(y-prev[1])];
        signedArea+=(d0+d1)*dx/2;absoluteArea+=(Math.abs(d0)*u+Math.abs(d1)*(1-u))*dx/2;
        top.push(cross);bottom.push(cross);flush();top=[cross];bottom=[cross];
      } else {signedArea+=(d0+d1)*dx/2;absoluteArea+=(Math.abs(d0)+Math.abs(d1))*dx/2;}
    }
    top.push([x,y]);bottom.push([x,z]);
    if(i%8===0)stripes.push([[x,z],[x,y]]);
  }
  flush();
  return {polygons,stripes,signedArea:gap?null:signedArea,absoluteArea:gap?null:absoluteArea,error:gap?'Miền có điểm không xác định; các khoảng đó được bỏ qua.':null};
}
export function regionShapes(s:AreaShape,shapes:Shape[]):Shape[] {
  const region=regionGeometry(s,shapes),color=s.style.fill??'#0074d9';
  const paths=s.pattern==='lines'?region.stripes:s.pattern==='hatch'?region.polygons.flatMap(p=>hatchPolygon(p)):region.polygons;
  return paths.map((pts,i)=>({id:s.id+'-region-'+i,kind:'polyline',pts,closed:s.pattern==='fill',style:{...s.style,stroke:s.pattern==='fill'?null:color,thickness:.4,fill:s.pattern==='fill'?color:null,markStart:null,markMid:null,markEnd:null}}));
}

