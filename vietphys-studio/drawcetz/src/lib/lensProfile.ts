import type { LensProfile, Shape, StencilShape, Vec } from '../types';

export const isLens = (s:StencilShape) => s.type==='lens-conv'||s.type==='lens-div';
export const hasLensProfile = (s:StencilShape) => isLens(s)&&!!s.lensProfile;
export const defaultLensProfile = (diverging=false):LensProfile => diverging
  ? {height:2,edge:.7,left:-.22,right:-.22}
  : {height:2,edge:.08,left:.3,right:.3};

export function lensProfileError(p:LensProfile):string|undefined {
  if(![p.height,p.edge,p.left,p.right].every(Number.isFinite))return 'Các kích thước phải là số hữu hạn.';
  if(p.height<=0||p.edge<0)return 'Chiều cao phải dương; độ dày mép không được âm.';
  if(Math.max(Math.abs(p.left),Math.abs(p.right))>p.height/2)return 'Độ võng mỗi mặt không được vượt quá nửa chiều cao.';
  if(p.edge+p.left+p.right<=1e-7)return 'Hai mặt chạm hoặc cắt nhau ở giữa. Tăng độ dày mép hoặc giảm độ lõm.';
}

/** Circular face sampled uniformly in angle, including exact chord ends and vertex. */
export function lensFace(p:LensProfile,side:-1|1):Vec[] {
  const sag=side===-1?p.left:p.right,a=p.height/2;
  if(Math.abs(sag)<1e-9)return [[side*p.edge/2,-a],[side*p.edge/2,a]];
  const s=Math.abs(sag),r=(a*a+s*s)/(2*s),theta=2*Math.atan(s/a);
  return Array.from({length:65},(_,i)=>{
    if(i===0||i===64)return [side*p.edge/2,i===0?-a:a];
    const t=-theta+2*theta*i/64;
    const bulge=s-2*r*Math.sin(t/2)**2;
    return [side*(p.edge/2+Math.sign(sag)*bulge),r*Math.sin(t)];
  });
}
export function lensToWorld(s:StencilShape,p:Vec):Vec {
  const a=s.rot*Math.PI/180,c=Math.cos(a),t=Math.sin(a);
  return [s.p[0]+s.scale*(p[0]*c-p[1]*t),s.p[1]+s.scale*(p[0]*t+p[1]*c)];
}
export function lensProfileKeys(s:StencilShape):Vec[] {
  const p=s.lensProfile;
  if(!p||lensProfileError(p))return [];
  return ([[-p.edge/2,-p.height/2],[-p.edge/2,p.height/2],[p.edge/2,-p.height/2],[p.edge/2,p.height/2],[-p.edge/2-p.left,0],[p.edge/2+p.right,0]] as Vec[]).map(q=>lensToWorld(s,q));
}
export function lensProfileShapes(s:StencilShape):Shape[] {
  const p=s.lensProfile;if(!p||lensProfileError(p))return [];
  const pts=[...lensFace(p,-1),...lensFace(p,1).reverse()].map(q=>lensToWorld(s,q));
  const style={...s.style,markStart:null,markMid:null,markEnd:null};
  const shapes:Shape[]=[{id:s.id+'-profile',kind:'polyline',pts,closed:true,style}];
  if(s.label)shapes.push({id:s.id+'-label',kind:'text',p:lensToWorld(s,[0,p.height/2+.12]),text:s.label,anchor:'south',padding:3,frame:'none',style:{...style,fill:null}});
  return shapes;
}
