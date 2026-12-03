import type { FieldShape, Shape, Style, Vec } from '../types';
import { compileExpr2 } from './expr';
import { fieldLine } from './streamlines';
import { pathMeasure } from './marks';

export function createField(id:string,p:Vec,style:Style):FieldShape {
  return {id,kind:'field',p,rotation:0,scale:1,xmin:-2,xmax:2,ymin:-1.5,ymax:1.5,fx:'1',fy:'0',scalar:'x',showVectors:true,showContours:false,normalize:true,density:7,vectorScale:.35,maxLength:.5,levels:[-1,0,1],resolution:48,contourColor:'#b45309',contourLabels:false,style};
}

export const fieldPoint=(s:FieldShape,p:Vec):Vec=>{
  const a=s.rotation*Math.PI/180;
  return [s.p[0]+s.scale*(p[0]*Math.cos(a)-p[1]*Math.sin(a)),s.p[1]+s.scale*(p[0]*Math.sin(a)+p[1]*Math.cos(a))];
};

function stitch(segments:[Vec,Vec][]):Vec[][] {
  const key=(p:Vec)=>p.map(v=>v.toFixed(8)).join(','),adj=new Map<string,number[]>();
  segments.forEach((seg,i)=>seg.forEach(p=>{const k=key(p);adj.set(k,[...(adj.get(k)??[]),i]);}));
  const used=new Set<number>(),paths:Vec[][]=[];
  const walk=(index:number,start:Vec)=>{
    const path:Vec[]=[start];let current=start,next:number|undefined=index;
    while(next!==undefined&&!used.has(next)){
      used.add(next);const seg=segments[next];current=key(seg[0])===key(current)?seg[1]:seg[0];path.push(current);
      next=adj.get(key(current))?.find(i=>!used.has(i));
    }
    if(path.length>1)paths.push(path);
  };
  segments.forEach((seg,i)=>{for(const p of seg)if(adj.get(key(p))?.length===1&&!used.has(i))walk(i,p);});
  segments.forEach((seg,i)=>{if(!used.has(i))walk(i,seg[0]);});return paths;
}

/** Linear contours on a triangulated sampling grid; invalid cells are omitted. */
export function contourPaths(f:(x:number,y:number)=>number,bounds:[number,number,number,number],levels:number[],resolution:number) {
  const [xmin,xmax,ymin,ymax]=bounds,n=Math.max(8,Math.min(80,Math.round(resolution)));
  const values:number[][]=[];let skipped=0;
  const at=(i:number,j:number):Vec=>[xmin+(xmax-xmin)*i/n,ymin+(ymax-ymin)*j/n];
  for(let j=0;j<=n;j++)values.push(Array.from({length:n+1},(_,i)=>{const v=f(...at(i,j));if(!Number.isFinite(v))skipped++;return v;}));
  const contours:{level:number;paths:Vec[][]}[]=[];
  for(const level of [...new Set(levels.filter(Number.isFinite))].slice(0,12)) {
    const segments:[Vec,Vec][]=[];
    for(let j=0;j<n;j++)for(let i=0;i<n;i++) {
      const ps=[at(i,j),at(i+1,j),at(i+1,j+1),at(i,j+1)],vs=[values[j][i],values[j][i+1],values[j+1][i+1],values[j+1][i]];
      if(!vs.every(Number.isFinite))continue;
      for(const indices of [[0,1,2],[0,2,3]]) {
        const hits:Vec[]=[];
        for(let k=0;k<3;k++) {
          const a=indices[k],b=indices[(k+1)%3],va=vs[a]-level,vb=vs[b]-level;
          if((va<0&&vb>=0)||(vb<0&&va>=0)) {
            const t=va/(va-vb);hits.push([ps[a][0]+t*(ps[b][0]-ps[a][0]),ps[a][1]+t*(ps[b][1]-ps[a][1])]);
          }
        }
        if(hits.length===2&&Math.hypot(hits[0][0]-hits[1][0],hits[0][1]-hits[1][1])>1e-10)segments.push([hits[0],hits[1]]);
      }
    }
    contours.push({level,paths:stitch(segments)});
  }
  return {contours,skipped};
}

const cache=new WeakMap<FieldShape,ReturnType<typeof computeField>>();
export function fieldGeometry(s:FieldShape){const hit=cache.get(s);if(hit)return hit;const data=computeField(s);cache.set(s,data);return data;}
function computeField(s:FieldShape) {
  const shapes:Shape[]=[],errors:string[]=[];let skipped=0;
  if(![s.xmin,s.xmax,s.ymin,s.ymax,s.scale,s.rotation,s.density,s.resolution,s.vectorScale,s.maxLength,...s.p].every(Number.isFinite)||s.xmax<=s.xmin||s.ymax<=s.ymin||s.scale<=0)return {shapes,errors:['Miền cần min < max, tỉ lệ dương và các giá trị hữu hạn.'],skipped};
  const line=(pts:Vec[],color:string,arrow=false)=>shapes.push({id:s.id+'-field-'+shapes.length,kind:'polyline',pts:pts.map(p=>fieldPoint(s,p)),closed:false,style:{...s.style,fill:null,stroke:color,markStart:null,markMid:null,markEnd:arrow?'stealth':null}});
  if(s.heatmap) {
    const h=s.heatmap,f=compileExpr2(s.scalar);
    if(!f.ok)errors.push('Bản đồ màu: '+f.error);
    else if(![h.min,h.max,h.resolution].every(Number.isFinite)||h.max<=h.min
      || !/^#[0-9a-f]{6}$/i.test(h.low)||!/^#[0-9a-f]{6}$/i.test(h.high))
      errors.push('Bản đồ màu cần min < max, độ phân giải hữu hạn và hai màu hex hợp lệ.');
    else {
      const n=Math.max(4,Math.min(80,Math.round(h.resolution))),dx=(s.xmax-s.xmin)/n,dy=(s.ymax-s.ymin)/n;
      const channels=(color:string)=>[1,3,5].map(i=>parseInt(color.slice(i,i+2),16));
      const low=channels(h.low),high=channels(h.high);
      for(let j=0;j<n;j++)for(let i=0;i<n;i++){
        const x=s.xmin+i*dx,y=s.ymin+j*dy,value=f.f(x+dx/2,y+dy/2);
        if(!Number.isFinite(value)){skipped++;continue;}
        const t=Math.max(0,Math.min(1,(value-h.min)/(h.max-h.min)));
        const fill='#'+low.map((v,k)=>Math.round(v+(high[k]-v)*t).toString(16).padStart(2,'0')).join('');
        shapes.push({id:s.id+'-cell-'+i+'-'+j,kind:'polyline',closed:true,
          pts:([[x,y],[x+dx,y],[x+dx,y+dy],[x,y+dy]] as Vec[]).map(p=>fieldPoint(s,p)),
          style:{...s.style,stroke:null,fill,markStart:null,markMid:null,markEnd:null}});
      }
    }
  }
  if(s.showContours) {
    const f=compileExpr2(s.scalar);
    if(!f.ok)errors.push('Đường mức: '+f.error);
    else {
      const data=contourPaths(f.f,[s.xmin,s.xmax,s.ymin,s.ymax],s.levels,s.resolution);skipped+=data.skipped;
      for(const {level,paths} of data.contours) {
        paths.forEach(p=>line(p,s.contourColor));
        const longest=[...paths].sort((a,b)=>b.length-a.length)[0];
        if(s.contourLabels&&longest)shapes.push({id:s.id+'-level-'+level,kind:'text',p:fieldPoint(s,longest[Math.floor(longest.length/2)]),text:String(Number(level.toPrecision(5))),anchor:'south',padding:3,frame:'none',style:{...s.style,stroke:s.contourColor}});
      }
    }
  }
  if(s.showVectors||s.streamlines) {
    const fx=compileExpr2(s.fx),fy=compileExpr2(s.fy);
    if(!fx.ok)errors.push('F_x: '+fx.error);if(!fy.ok)errors.push('F_y: '+fy.error);
    if(fx.ok&&fy.ok){
      if(s.streamlines) {
        const v=s.streamlines;
        const valid=[v.step,v.maxSteps,v.arrows,v.stopRadius,...v.seeds.flat(),...v.stops.flat()].every(Number.isFinite);
        if(!valid||v.step<=0||v.stopRadius<=0)errors.push('Đường sức cần bước vẽ, bán kính dừng dương và tọa độ hữu hạn.');
        else for(const seed of v.seeds.slice(0,40)) {
          const pts=fieldLine(fx.f,fy.f,seed,{bounds:[s.xmin,s.xmax,s.ymin,s.ymax],step:v.step,maxSteps:v.maxSteps,stops:v.stops,stopRadius:v.stopRadius},v.bothDirections);
          if(pts.length<2){skipped++;continue;}
          line(pts,s.style.stroke??'#0284c7');
          const measure=pathMeasure(pts),count=Math.max(0,Math.min(6,Math.round(v.arrows)));
          for(let i=0;i<count;i++) {
            const d=measure.total*(i+1)/(count+1),half=Math.min(.1,measure.total/(count+1)*.2);
            line([measure.at(d-half).p,measure.at(d+half).p],s.style.stroke??'#0284c7',true);
          }
        }
      }
      if(s.showVectors){const n=Math.max(2,Math.min(25,Math.round(s.density))),dx=(s.xmax-s.xmin)/n,dy=(s.ymax-s.ymin)/n;
      const cap=Math.max(0,Math.min(s.maxLength,.85*Math.min(dx,dy)));
      for(let j=0;j<n;j++)for(let i=0;i<n;i++) {
        const p:Vec=[s.xmin+dx*(i+.5),s.ymin+dy*(j+.5)],v:Vec=[fx.f(...p),fy.f(...p)],m=Math.hypot(...v);
        if(!Number.isFinite(m)){skipped++;continue;}if(m<1e-12)continue;
        const length=Math.min(cap,s.normalize?s.vectorScale:m*s.vectorScale);
        if(length<=0)continue;
        line([p,[p[0]+v[0]/m*length,p[1]+v[1]/m*length]],s.style.stroke??'#0284c7',true);
      }
      }
    }
  }
  return {shapes,errors,skipped};
}
