import type { Anchor, Shape, StencilShape, Style, Vec } from '../types';
import { uid } from './math';
import { moveShape } from './geometry';

/* Ready-made set-ups ("bộ thí nghiệm dựng sẵn"). An assembly is NOT one stencil: it inserts
 * ordinary shapes (parametric stencils, lines, text) already stacked in the right order, so every
 * part stays editable, movable and removable. Coordinates follow the hand-written CeTZ figures. */

const ink='#1e293b',blue='#1d4ed8',teal='#0369a1',red='#dc2626';
const base:Style={stroke:ink,thickness:.85,dash:'solid',fill:null,fillOpacity:1,markStart:null,markEnd:null,markMid:null};
const part=(type:StencilShape['type'],p:Vec,scale:number,params?:StencilShape['params']):Shape=>({id:uid('st'),kind:'stencil',type,p,rot:0,scale,label:'',params,style:{...base}});
const txt=(p:Vec,text:string,size=10,color=ink,anchor:Anchor='center'):Shape=>({id:uid('txt'),kind:'text',p,text,anchor,padding:2,frame:'none',style:{...base,stroke:color,fontSize:size}});
const line=(pts:Vec[],color=ink,thickness=.8):Shape=>({id:uid('ln'),kind:'polyline',pts,closed:false,style:{...base,stroke:color,thickness}});
const arrow=(a:Vec,b:Vec,color=ink,thickness=.75):Shape=>({id:uid('ar'),kind:'polyline',pts:[a,b],closed:false,style:{...base,stroke:color,thickness,markEnd:'stealth',markLength:.16,markWidth:.11,markInset:.04}});
const wire=(a:Vec,b:Vec,c1:Vec,c2:Vec,color=blue,thickness=1.1):Shape=>({id:uid('bez'),kind:'bezier',pts:[a,b,c1,c2],style:{...base,stroke:color,thickness}});
const plate=(pts:Vec[],fill:string):Shape=>({id:uid('pl'),kind:'polyline',pts,closed:true,style:{...base,fill}});
const dot=(c:Vec,fill:string):Shape=>({id:uid('dot'),kind:'circle',c,rx:.06,ry:.06,style:{...base,fill}});

const magnet={gap:.52,arm:.3,poleH:.39,bodyH:.9,dx:.14,dy:.13,size:6};

export interface Assembly { id:string; title:string; note:string; center:Vec; build:()=>Shape[] }
export const ASSEMBLIES:Assembly[]=[
  {
    id:'current-balance-dynamometer',title:'Cân dòng điện — lực kế điện tử',center:[.3,1.3],
    note:'Giá kẹp treo lực kế, khung dây N vòng trong khe nam châm chữ U.',
    build:()=>[
      part('lab-table',[-.22,-1.3],1,{w:8.3,dx:1.05,dy:2,h:.4}),
      part('clamp-stand',[-2.16,.68],2,{height:2.415,baseW:.8,clampY:2.015,arm:.465}),
      part('digital-dynamometer',[.435,3.485],2,{w:.965,h:.535,reading:'68,9 mN',size:5.5}),
      line([[1.56,3.7],[1.92,3.88]],blue,1),txt([2,3.92],'Nút TARE',10,ink,'west'),txt([.45,4.62],'Lực kế điện tử',10.5),
      part('magnet-u-3d',[.42,.35],2,{...magnet,lines:4,part:'back'}),
      part('rect-coil-3d',[.52,1.6],2,{style:'band',w:.26,skew:.215,h:.575,hook:.04}),
      txt([.4,1.72],'$arrow(B)$',11,teal),
      wire([.55,2.4],[2.25,3.05],[1.05,2.85],[1.65,3.05],ink),wire([.66,2.4],[2.35,2.75],[1.18,2.68],[1.78,2.78],red),
      arrow([1.4,2.88],[1.78,2.98],red),arrow([1.95,2.66],[1.58,2.58],red),txt([2.48,2.9],'$I = "4,48 A"$',10,red,'west'),
      arrow([.4,1.06],[.4,.22],red,1),
      part('magnet-u-3d',[.42,.35],2,{...magnet,part:'front'}),
      arrow([1.58,2.15],[.76,1.92],blue),txt([1.65,2.18],'Khung dây ($N = 4$ vòng)',10,ink,'west'),
    ],
  },
  {
    id:'current-balance-scale',title:'Đo B bằng cân điện tử và đoạn dây AB',center:[.1,-.3],
    note:'Nam châm đặt trên cân điện tử, dây AB cố định trên hai giá đỡ xuyên qua khe.',
    build:()=>[
      part('lab-table',[-.47,-2.25],1,{w:10,dx:1.4,dy:2.95,h:.5}),txt([-4.7,-2.75],'Bàn',11),
      part('electronic-scale',[-.24,-.91],2,{w:1.75,depth:1.09,reading:'499,72 g',size:5.5}),txt([-1.05,-2.22],'Cân điện tử',10.5),
      part('support-stand',[2.96,.95],2),
      part('magnet-u-3d',[0,.6],2,{lines:4,lineColor:ink,part:'back',size:6}),txt([.05,1.95],'$arrow(B)$',11),
      plate([[-2.15,.45],[2.35,1.53],[2.35,1.61],[-2.15,.53]],'#ffffff'),txt([-2.1,.2],'A',11,blue),txt([2.25,1.82],'B',11,blue),
      part('magnet-u-3d',[0,.6],2,{part:'front',size:6}),
      part('support-stand',[-2.84,.05],2),
      wire([-2.82,.58],[-2.15,.5],[-2.55,.62],[-2.41,.43]),wire([-3.02,.58],[-4.8,-.35],[-3.55,.55],[-3.85,-.45],blue,1),dot([-4.8,-.35],'#60a5fa'),
      wire([2.35,1.57],[2.88,1.68],[2.55,1.63],[2.72,1.68],blue,1.2),wire([3.05,1.65],[5.45,-.15],[3.85,1.55],[3.95,-.25]),dot([5.45,-.15],'#93c5fd'),
      txt([-4.1,2.25],'Giá đỡ cố định',10.5),arrow([-3.9,2.02],[-3.08,1.32],blue),
      txt([-1.35,2.38],'Dây AB = 10 cm',10.5),arrow([-1.6,2.1],[-1.72,.65],blue),
    ],
  },
  {
    id:'current-balance-beam',title:'Cân dòng điện — đòn cân và khung dây',center:[.9,1.2],
    note:'Khung dây treo dưới đĩa cân phải, cạnh dưới nằm trong khe nam châm chữ U.',
    build:()=>[
      line([[-3.2,2.35],[3.4,2.35]],'#64748b'),
      part('tilted-balance',[0,3.25],2.25,{angle:-8,column:.53}),txt([0,4.62],'Đòn cân (bị lệch)',10.5),
      part('lab-table',[1.13,-1.6],1,{w:6.2,dx:.75,dy:1.7,h:.33}),
      part('magnet-u-3d',[1.72,-.05],2,{...magnet,lines:4,part:'back'}),
      part('rect-coil-3d',[1.83,1.11],2,{style:'band',w:.27,skew:.22,h:.51,hook:.035}),
      arrow([1.3,1.52],[1.3,1.05],red),arrow([2.14,1.12],[2.14,1.62],red),txt([1.18,1.48],'$I$',10,red,'east'),txt([1.7,1.22],'$arrow(B)$',10.5,teal),
      arrow([1.71,.64],[1.71,-.18],red,1),txt([1.92,-.1],'$arrow(F)$',10,red,'west'),
      part('magnet-u-3d',[1.72,-.05],2,{...magnet,part:'front'}),
      arrow([.15,1.82],[1.35,1.62],blue),txt([.08,1.85],'Khung dây ($N = 200$ vòng)',10,ink,'east'),
    ],
  },
];

/** Fresh shapes of an assembly, shifted so its centre lands at `at`. */
export function buildAssembly(id:string,at:Vec=[0,0]):Shape[] {
  const a=ASSEMBLIES.find(a=>a.id===id);if(!a)return [];
  const d:Vec=[at[0]-a.center[0],at[1]-a.center[1]];
  return a.build().map(s=>moveShape(s,d));
}
