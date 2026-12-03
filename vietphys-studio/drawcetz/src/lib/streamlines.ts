import type { Vec } from '../types';

export interface TraceOptions {
  bounds:[number,number,number,number]; step:number; maxSteps:number;
  stops:Vec[]; stopRadius:number;
}
const distance=(a:Vec,b:Vec)=>Math.hypot(a[0]-b[0],a[1]-b[1]);
/** Integral curve of the normalized field. RK4 advances in arc-length units. */
export function traceField(fx:(x:number,y:number)=>number,fy:(x:number,y:number)=>number,seed:Vec,options:TraceOptions,sign=1) {
  const {bounds,stops}=options,[xmin,xmax,ymin,ymax]=bounds;
  const radius=Math.max(.001,options.stopRadius);
  const inside=(p:Vec)=>p[0]>=xmin&&p[0]<=xmax&&p[1]>=ymin&&p[1]<=ymax;
  const direction=(p:Vec):Vec|null=>{
    if(stops.some(q=>distance(p,q)<=radius))return null;
    const x=fx(...p),y=fy(...p),m=Math.hypot(x,y);
    return Number.isFinite(m)&&m>1e-10&&m<1e14?[sign*x/m,sign*y/m]:null;
  };
  const pts:Vec[]=[];
  if(!seed.every(Number.isFinite)||!inside(seed)||!direction(seed))return {pts,closed:false};
  pts.push(seed);
  const step=Math.min(Math.max(.001,options.step),Math.min(xmax-xmin,ymax-ymin)/8,stops.length?radius/2:Infinity);
  const max=Math.max(1,Math.min(2000,Math.round(options.maxSteps)));
  const advance=(p:Vec,h:number):Vec|null=>{
    const add=(v:Vec,k:number):Vec=>[p[0]+h*k*v[0],p[1]+h*k*v[1]];
    const a=direction(p);if(!a)return null;
    const b=direction(add(a,.5));if(!b)return null;
    const c=direction(add(b,.5));if(!c)return null;
    const d=direction(add(c,1));if(!d)return null;
    const q:Vec=[p[0]+h/6*(a[0]+2*b[0]+2*c[0]+d[0]),p[1]+h/6*(a[1]+2*b[1]+2*c[1]+d[1])];
    const end=direction(q);
    return end&&a[0]*end[0]+a[1]*end[1]>0?q:null;
  };
  let travelled=0;
  for(let i=0;i<max;i++) {
    const p=pts.at(-1)!;let h=step,q=advance(p,h);
    for(let n=0;!q&&n<5;n++){h/=2;q=advance(p,h);}
    if(!q||distance(p,q)<step*1e-5)break;
    if(!inside(q)) {
      const dx=q[0]-p[0],dy=q[1]-p[1],t=Math.min(1,dx>0?(xmax-p[0])/dx:dx<0?(xmin-p[0])/dx:1,dy>0?(ymax-p[1])/dy:dy<0?(ymin-p[1])/dy:1);
      if(t>1e-8)pts.push([p[0]+t*dx,p[1]+t*dy]);break;
    }
    travelled+=distance(p,q);
    const u=direction(seed),v=direction(q);
    if(travelled>12*step&&distance(q,seed)<step*.8&&u&&v&&u[0]*v[0]+u[1]*v[1]>.8){pts.push(seed);return {pts,closed:true};}
    pts.push(q);
  }
  return {pts,closed:false};
}

export function fieldLine(fx:(x:number,y:number)=>number,fy:(x:number,y:number)=>number,seed:Vec,options:TraceOptions,both=true):Vec[] {
  const forward=traceField(fx,fy,seed,options,1);
  if(forward.closed||!both)return forward.pts;
  const backward=traceField(fx,fy,seed,options,-1);
  if(backward.closed)return backward.pts.reverse();
  return [...backward.pts.slice(1).reverse(),...forward.pts];
}
