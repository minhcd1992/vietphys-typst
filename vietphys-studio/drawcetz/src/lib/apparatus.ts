import type { Vec } from '../types';
import type { ParamSpec, ParamValues, SPrim, StencilBuild, StencilModel } from './stencils';

/* Parametric lab apparatus ("mẫu tùy biến"). Every model builds local primitives from its
 * parameters; the defaults reproduce the former fixed stencils, so older drawings keep their look.
 * Oblique 3D: a depth vector (dx, dy) shifts the back plane; faces are shaded from one colour. */

const num=(key:string,label:string,value:number,min:number,max:number):ParamSpec=>({key,label,kind:'number',value,min,max});
const text=(key:string,label:string,value:string):ParamSpec=>({key,label,kind:'text',value});
const bool=(key:string,label:string,value:boolean):ParamSpec=>({key,label,kind:'bool',value});
const color=(key:string,label:string,value:string):ParamSpec=>({key,label,kind:'color',value});
const choice=(key:string,label:string,value:string,options:[string,string][]):ParamSpec=>({key,label,kind:'choice',value,options});
const N=(v:ParamValues,k:string)=>v[k] as number,S=(v:ParamValues,k:string)=>v[k] as string,B=(v:ParamValues,k:string)=>v[k] as boolean;

type Line=Extract<SPrim,{t:'line'}>;
const poly=(pts:Vec[],fill?:string,extra:Partial<Line>={}):SPrim=>({t:'line',pts,fill,...extra});
const box=(x0:number,y0:number,x1:number,y1:number,fill?:string):SPrim=>poly([[x0,y0],[x1,y0],[x1,y1],[x0,y1]],fill);
const label=(p:Vec,value:string,size?:number,col?:string):SPrim[]=>value.trim()?[{t:'text',p,text:value,size,color:col}]:[];

/** k > 0 mixes with white, k < 0 with black. */
export function shade(hex:string,k:number):string {
  const m=/^#([0-9a-f]{6})$/i.exec(hex);if(!m)return hex;
  const t=k>0?255:0,a=Math.abs(k);
  return '#'+[0,2,4].map(i=>{const c=parseInt(m[1].slice(i,i+2),16);return Math.round(c+(t-c)*a).toString(16).padStart(2,'0');}).join('');
}
const luminance=(hex:string)=>{const m=/^#([0-9a-f]{6})$/i.exec(hex);return m?(.299*parseInt(m[1].slice(0,2),16)+.587*parseInt(m[1].slice(2,4),16)+.114*parseInt(m[1].slice(4,6),16))/255:1;};
interface Faces {front:string;top:string;side:string}
const faces=(c:string):Faces=>({front:c,top:luminance(c)>.88?shade(c,-.04):shade(c,.35),side:shade(c,-.2)});
/** Box with front face (x, y, w, h); the side and top/bottom faces follow the sign of the depth vector. */
function box3(x:number,y:number,w:number,h:number,dx:number,dy:number,f:Faces):SPrim[] {
  const sx=dx>=0?x+w:x,ty=dy>=0?y+h:y;
  return [
    poly([[sx,y],[sx+dx,y+dy],[sx+dx,y+h+dy],[sx,y+h]],f.side),
    poly([[x,ty],[x+w,ty],[x+w+dx,ty+dy],[x+dx,ty+dy]],f.top),
    box(x,y,x+w,y+h,f.front),
  ];
}
function arrow(a:Vec,b:Vec,col:string,w=.7,head=.12):SPrim[] {
  const d=Math.hypot(b[0]-a[0],b[1]-a[1]);if(d<1e-9)return [];
  const u:Vec=[(b[0]-a[0])/d,(b[1]-a[1])/d],n:Vec=[-u[1],u[0]],q:Vec=[b[0]-u[0]*head,b[1]-u[1]*head];
  return [poly([a,q],undefined,{stroke:col,w}),poly([b,[q[0]+n[0]*head*.36,q[1]+n[1]*head*.36],[q[0]-n[0]*head*.36,q[1]-n[1]*head*.36]],col,{stroke:col,w:.3})];
}

// ───────────────────────────── Khối hộp 3D ─────────────────────────────
const boxModel:StencilModel={
  note:'Khối hộp xiên dùng để tự dựng bàn, đế, trụ, cực nam châm, thân máy. Chồng nhiều khối và đổi thứ tự lớp để tạo dụng cụ mới.',
  params:[num('w','Rộng mặt trước',1.2,.02,40),num('h','Cao mặt trước',.8,.02,40),num('dx','Độ sâu theo phương ngang',.3,-20,20),num('dy','Độ sâu theo phương dọc',.25,-20,20),
    color('color','Màu khối','#f8fafc'),text('text','Chữ trên mặt trước',''),num('size','Cỡ chữ (pt)',9,3,60),color('ink','Màu chữ','#1e293b')],
  build(v){
    const w=N(v,'w'),h=N(v,'h'),dx=N(v,'dx'),dy=N(v,'dy');
    return {
      prims:[...box3(-w/2,-h/2,w,h,dx,dy,faces(S(v,'color'))),...label([0,0],S(v,'text'),N(v,'size'),S(v,'ink'))],
      anchors:[[0,0],[-w/2,-h/2],[w/2,-h/2],[w/2,h/2],[-w/2,h/2],[dx,h/2+dy]],
      handles:[
        {key:'size',p:[w/2,h/2],drag:l=>({w:Math.max(.02,2*Math.abs(l[0])),h:Math.max(.02,2*Math.abs(l[1]))})},
        {key:'depth',p:[w/2+dx,h/2+dy],drag:l=>({dx:l[0]-w/2,dy:l[1]-h/2})},
      ],
    };
  },
};

// ───────────────────────────── Bàn thí nghiệm ─────────────────────────────
const tableModel:StencilModel={
  params:[num('w','Rộng mặt bàn',1.7,.2,40),num('dx','Độ sâu theo phương ngang',.24,-20,20),num('dy','Độ sâu theo phương dọc',.5,.02,20),num('h','Bề dày mặt bàn',.09,.01,5),color('color','Màu mặt bàn','#f8fafc')],
  build(v){
    const w=N(v,'w'),dx=N(v,'dx'),dy=N(v,'dy'),h=N(v,'h'),c=S(v,'color'),xc=-.13,x0=xc-w/2,y=-.25;
    return {
      prims:box3(x0,y-h,w,h,dx,dy,{top:c,front:shade(c,-.03),side:shade(c,-.1)}),
      anchors:[[xc+dx/2,y+dy/2],[x0,y],[x0+w,y]],
      handles:[
        {key:'w',p:[x0+w,y],drag:l=>({w:Math.max(.2,2*(l[0]-xc))})},
        {key:'depth',p:[x0+w+dx,y+dy],drag:l=>({dx:l[0]-x0-w,dy:Math.max(.02,l[1]-y)})},
      ],
    };
  },
};

// ───────────────────────────── Giá đỡ (có / không có khớp kẹp) ─────────────────────────────
interface StandFrame {cx:number;bcx:number;by:number;bt:number;bd:Vec;pw:number;py:number;pd:Vec}
const standModel=(k:StandFrame,d:{height:number;baseW:number;clamp:boolean}):StencilModel=>({
  note:'Vòng móc ở đầu tay kẹp là điểm bám của dây nối và điểm bắt dính để treo lực kế.',
  params:[num('height','Chiều cao trụ',d.height,.2,40),num('baseW','Rộng đế',d.baseW,.1,20),bool('clamp','Có khớp kẹp và tay ngang',d.clamp),
    num('clampY','Độ cao khớp kẹp',1.04,.1,40),num('arm','Chiều dài tay ngang',.42,.02,20),choice('side','Tay ngang hướng về','right',[['right','Bên phải'],['left','Bên trái']])],
  build(v){
    const H=N(v,'height'),bw=N(v,'baseW'),arm=N(v,'arm'),m=S(v,'side')==='left'?-1:1,yc=k.py+Math.min(N(v,'clampY'),H),X=(d:number)=>k.cx+m*d;
    const prims:SPrim[]=[
      ...box3(k.bcx-bw/2,k.by-k.bt,bw,k.bt,k.bd[0],k.bd[1],{front:'#e2e8f0',top:'#f8fafc',side:'#cbd5e1'}),
      ...box3(k.cx-k.pw/2,k.py,k.pw,H,k.pd[0],k.pd[1],{front:'#ffffff',top:'#f1f5f9',side:'#cbd5e1'}),
    ];
    const handles:StencilBuild['handles']=[
      {key:'height',p:[k.cx,k.py+H],drag:l=>({height:Math.max(.2,l[1]-k.py)})},
      {key:'base',p:[k.bcx+bw/2,k.by],drag:l=>({baseW:Math.max(.1,2*(l[0]-k.bcx))})},
    ];
    if(!B(v,'clamp'))return {prims,anchors:[[k.cx,k.py+H]],handles};
    const ring:Vec=[X(.36+arm),yc];
    prims.push(
      box(X(-.22),yc-.03,X(-.1),yc+.03,'#cbd5e1'),{t:'circle',c:[X(-.25),yc],r:.06,fill:'#93c5fd'},
      box(X(-.1),yc-.1,X(.15),yc+.1,'#93c5fd'),box(X(.15),yc-.07,X(.3),yc+.07,'#bae6fd'),box(X(.3),yc-.04,X(.3+arm),yc+.04,'#f1f5f9'),
      {t:'arc',c:ring,r:.06,start:m>0?40:-140,stop:m>0?320:140},
    );
    handles.push({key:'clamp',p:ring,drag:l=>({arm:Math.max(.02,m*(l[0]-k.cx)-.36),clampY:Math.min(H,Math.max(.1,l[1]-k.py))})});
    return {prims,ports:[ring],anchors:[[k.cx,k.py+H]],handles};
  },
});

// ───────────────────────────── Nam châm chữ U 3D ─────────────────────────────
const magnetUModel:StencilModel={
  note:'Để dây hoặc khung dây nằm trong khe: đặt một nam châm với “Phần vẽ = Thân và cực trái”, đặt khung dây, rồi nhân bản nam châm (Ctrl+D), kéo trùng vị trí và chọn “Chỉ cực phải” để cực phải che phía trước.',
  params:[num('gap','Bề rộng khe',.48,.05,20),num('arm','Bề dày nhánh',.27,.04,10),num('poleH','Chiều cao cực',.35,.03,20),num('bodyH','Chiều cao thân chữ U',.805,.15,40),
    num('dx','Độ sâu theo phương ngang',.13,0,10),num('dy','Độ sâu theo phương dọc',.125,0,10),
    text('left','Nhãn cực trái','N'),text('right','Nhãn cực phải','S'),color('leftColor','Màu cực trái','#ef4444'),color('rightColor','Màu cực phải','#0284c7'),num('size','Cỡ chữ cực (pt)',8,3,60),
    num('lines','Số đường sức trong khe',0,0,12),color('lineColor','Màu đường sức','#0369a1'),
    choice('part','Phần vẽ','all',[['all','Cả nam châm'],['back','Thân và cực trái (lớp sau)'],['front','Chỉ cực phải (lớp trước)']])],
  build(v){
    const g=N(v,'gap'),t=N(v,'arm'),hp=N(v,'poleH'),H=N(v,'bodyH'),dx=N(v,'dx'),dy=N(v,'dy'),part=S(v,'part');
    const ri=g/2,ro=ri+t,y0=.175,s=H*.466,yc=y0-s,ryo=H-s,ryi=Math.max(.02,ryo-.78*t);
    // Lower half-ellipse sampled left → right (or right → left); n < 16 stops before the far end.
    const arc=(rx:number,ry:number,n:number,rev=false,sx=0,sy=0):Vec[]=>Array.from({length:n+1},(_,i)=>{const a=(rev?2-i/16:1+i/16)*Math.PI;return [rx*Math.cos(a)+sx,yc+ry*Math.sin(a)+sy];});
    const pole=(x:number,col:string,name:string):SPrim[]=>[...box3(x,y0,t,hp,dx,dy,faces(col)),...label([x+t/2,y0+hp/2],name,N(v,'size'))];
    const prims:SPrim[]=[];
    if(part!=='front'){
      prims.push(
        poly([[-ri,y0],[-ri+dx,y0+dy],...arc(ri,ryi,12,false,dx,dy),...arc(ri,ryi,12).reverse()],'#cbd5e1'),
        poly([[ro,y0],[ro+dx,y0+dy],...arc(ro,ryo,11,true,dx,dy),...arc(ro,ryo,11,true).reverse()],'#cbd5e1'),
        poly([[-ro,y0],[-ri,y0],...arc(ri,ryi,16),[ri,y0],[ro,y0],...arc(ro,ryo,16,true)],'#ffffff'),
        ...pole(-ro,S(v,'leftColor'),S(v,'left')),
      );
      const n=Math.round(N(v,'lines')),toLeft=S(v,'right').trim().toUpperCase()==='N'&&S(v,'left').trim().toUpperCase()!=='N';
      for(let i=0;i<n;i++){
        const y=y0+dy*.6+(hp-.06)*(i+.5)/n,a:Vec=[-ri+dx*.65,y],b:Vec=[ri-.01,y];
        prims.push(...(toLeft?arrow(b,a,S(v,'lineColor')):arrow(a,b,S(v,'lineColor'))));
      }
    }
    if(part!=='back')prims.push(...pole(ri,S(v,'rightColor'),S(v,'right')));
    return {
      prims,
      anchors:[[dx/2,y0+hp/2+dy/2],[0,y0],[0,y0+hp]],
      handles:[
        {key:'gap',p:[ri,y0+hp],drag:l=>({gap:Math.max(.05,2*l[0]),poleH:Math.max(.03,l[1]-y0)})},
        {key:'arm',p:[ro,y0-s/2],drag:l=>({arm:Math.max(.04,l[0]-ri)})},
        {key:'body',p:[0,yc-ryo],drag:l=>({bodyH:Math.max(.15,y0-l[1])})},
        {key:'depth',p:[ro+dx,y0+hp+dy],drag:l=>({dx:Math.max(0,l[0]-ro),dy:Math.max(0,l[1]-y0-hp)})},
      ],
    };
  },
};

// ───────────────────────────── Khung dây nhiều vòng 3D ─────────────────────────────
const coilModel:StencilModel={
  note:'“Dải dây đôi” vẽ một khung nét dày hai màu như dây đồng quấn sát; “Từng vòng” vẽ các vòng lệch nhau.',
  params:[num('w','Độ rộng cạnh xiên (ngang)',.6,.05,20),num('skew','Độ nâng cạnh xiên (dọc)',.34,-10,10),num('h','Chiều cao khung',.74,.05,20),
    choice('style','Kiểu vẽ','loops',[['loops','Từng vòng'],['band','Dải dây đôi']]),num('turns','Số vòng vẽ',4,1,12),num('spacing','Khoảng cách các vòng',.06,.01,1),
    color('color','Màu dây','#b45309'),num('hook','Chiều dài móc treo (0 = không có)',.3,0,10)],
  build(v){
    const w=N(v,'w'),sk=N(v,'skew'),h=N(v,'h'),col=S(v,'color'),hook=N(v,'hook'),c:Vec=[-.06,.02],len=Math.hypot(w,sk);
    const loop=(d:number):Vec[]=>{
      const ox=d*w/len*.695,oy=d*sk/len*.695,x0=c[0]-w/2+ox,x1=c[0]+w/2+ox,yb=c[1]-sk/2-h/2+oy;
      return [[x0,yb],[x1,yb+sk],[x1,yb+sk+h],[x0,yb+h],[x0,yb]];
    };
    const prims:SPrim[]=[];
    if(S(v,'style')==='band')prims.push(poly(loop(0),undefined,{stroke:col,w:2.2}),poly(loop(0),undefined,{stroke:shade(col,.45),w:1}));
    else{const n=Math.round(N(v,'turns'));for(let i=0;i<n;i++)prims.push(poly(loop((i-(n-1)/2)*N(v,'spacing')),undefined,{stroke:col}));}
    const top:Vec=[c[0],c[1]+h/2],tip:Vec=[top[0]+.025,top[1]+hook+.085];
    if(hook>0)prims.push(box(top[0],top[1],top[0]+.05,top[1]+hook,'#ffffff'),{t:'arc',c:[top[0]+.025,top[1]+hook+.04],r:.045,start:0,stop:240});
    return {
      prims,ports:hook>0?[tip]:[],
      anchors:[c,[c[0],c[1]-h/2],top,[c[0]-w/2,c[1]-sk/2],[c[0]+w/2,c[1]+sk/2]],
      handles:[
        {key:'size',p:[c[0]+w/2,c[1]+sk/2+h/2],drag:l=>({w:Math.max(.05,2*(l[0]-c[0])),h:Math.max(.05,2*(l[1]-c[1])-sk)})},
        {key:'skew',p:[c[0]+w/2,c[1]+sk/2-h/2],drag:l=>({skew:2*(l[1]-c[1])+h})},
      ],
    };
  },
};

// ───────────────────────────── Cân điện tử ─────────────────────────────
const scaleModel:StencilModel={
  note:'Tâm đĩa cân là điểm bắt dính để đặt nam châm hoặc vật lên cân.',
  params:[text('reading','Số hiển thị','499,72 g'),num('size','Cỡ chữ số (pt)',8,3,60),num('w','Bề rộng cân',1.59,.6,20),num('depth','Hệ số độ sâu',1,.2,6),bool('buttons','Hiện hai phím bấm',true)],
  build(v){
    const W=N(v,'w'),d=N(v,'depth'),xc=-.155,xl=xc-W/2,D:Vec=[.39*d,.64*d],P:Vec=[.38*d,.6*d],pl=xl+.16,pw=Math.max(.2,W-.14),dl=xl+.14,dw=W*.667,b=xl+W-.27;
    const prims:SPrim[]=[
      poly([[xl,-.52],[xl+W,-.52],[xl+W+.08,-.14],[xl+.08,-.14]],'#f1f5f9'),
      poly([[xl+W,-.52],[xl+W+1.2*D[0],-.52+1.2*D[1]],[xl+W+.08+D[0],-.14+D[1]],[xl+W+.08,-.14]],'#cbd5e1'),
      poly([[xl+.08,-.14],[xl+W+.08,-.14],[xl+W+.08+D[0],-.14+D[1]],[xl+.08+D[0],-.14+D[1]]],'#f8fafc'),
      box(pl,-.07,pl+pw,0,'#e2e8f0'),
      poly([[pl+pw,-.07],[pl+pw+P[0],-.07+P[1]],[pl+pw+P[0],P[1]],[pl+pw,0]],'#94a3b8'),
      poly([[pl,0],[pl+pw,0],[pl+pw+P[0],P[1]],[pl+P[0],P[1]]],'#ffffff'),
      poly([[dl,-.45],[dl+dw,-.45],[dl+dw+.06,-.19],[dl+.06,-.19]],'#ffffff'),
      ...label([dl+dw/2+.03,-.32],S(v,'reading'),N(v,'size')),
    ];
    if(B(v,'buttons'))prims.push(poly([[b,-.29],[b+.18,-.29],[b+.2,-.21],[b+.02,-.21]],'#e2e8f0'),poly([[b-.03,-.43],[b+.15,-.43],[b+.17,-.35],[b-.01,-.35]],'#e2e8f0'));
    return {
      prims,
      anchors:[[pl+pw/2+P[0]/2,P[1]/2],[pl+pw/2,0],[pl+pw/2+P[0],P[1]]],
      handles:[
        {key:'w',p:[xl+W,-.52],drag:l=>({w:Math.max(.6,2*(l[0]-xc))})},
        {key:'depth',p:[xl+W+.08+D[0],-.14+D[1]],drag:l=>({depth:Math.max(.2,(l[1]+.14)/.64)})},
      ],
    };
  },
};

// ───────────────────────────── Lực kế điện tử ─────────────────────────────
const dynamometerModel:StencilModel={
  note:'Vòng treo bên trái và móc dưới là hai điểm bám: treo lực kế vào tay kẹp của giá đỡ, treo khung dây vào móc dưới.',
  params:[text('reading','Số hiển thị','68,9 mN'),num('size','Cỡ chữ số (pt)',8,3,60),num('w','Bề rộng thân',1.15,.4,20),num('h','Chiều cao thân',.56,.25,20),
    bool('ring','Vòng treo bên trái',true),bool('hook','Móc treo phía dưới',true),bool('tare','Nút TARE',true)],
  build(v){
    const w=N(v,'w'),h=N(v,'h'),bx=-.025,x0=bx-w/2,x1=bx+w/2,y0=-h/2,y1=h/2,ring:Vec=[x0-.18,.02],tip:Vec=[bx+.025,y0-.31];
    const prims:SPrim[]=[];
    if(B(v,'ring'))prims.push({t:'arc',c:ring,r:.09,start:45,stop:315},box(x0-.09,-.02,x0,.06,'#cbd5e1'));
    prims.push(...box3(x0,y0,w,h,.15,.14,{front:'#f8fafc',top:'#ffffff',side:'#cbd5e1'}),box(x0+.12,y0+.13,x1-.13,y1-.12,'#ffffff'),...label([(x0+x1)/2-.005,.005],S(v,'reading'),N(v,'size')));
    if(B(v,'tare'))prims.push({t:'circle',c:[x1+.07,.08],r:.055,fill:'#60a5fa'});
    if(B(v,'hook'))prims.push(box(bx+.005,y0-.17,bx+.055,y0,'#e2e8f0'),{t:'arc',c:[bx+.025,y0-.24],r:.07,start:150,stop:390});
    return {
      prims,ports:[...(B(v,'ring')?[ring]:[]),...(B(v,'hook')?[tip]:[])],
      anchors:[[bx,0],[x1+.07,.08]],
      handles:[{key:'size',p:[x1,y1],drag:l=>({w:Math.max(.4,2*(l[0]-bx)),h:Math.max(.25,2*l[1])})}],
    };
  },
};

// ───────────────────────────── Cân đòn ─────────────────────────────
const balanceModel:StencilModel={
  note:'Góc lệch dương: đầu phải đi lên; 0 là cân bằng. Kéo tay nắm ở đầu đòn để đổi góc và chiều dài; móc dưới đĩa là điểm bám để treo khung dây.',
  params:[num('angle','Góc lệch đòn cân (°)',-7.64,-35,35),num('arm','Nửa chiều dài đòn',.82,.3,20),num('string','Chiều dài dây treo đĩa',.49,.1,20),num('column','Chiều cao trụ',.81,.2,20),
    bool('pointer','Bảng chia độ và kim',true),bool('leftWeight','Quả cân trên đĩa trái',true),bool('rightWeight','Quả cân trên đĩa phải',false),
    bool('leftHook','Móc dưới đĩa trái',false),bool('rightHook','Móc dưới đĩa phải',true)],
  build(v){
    const th=N(v,'angle')*Math.PI/180,L=N(v,'arm'),str=N(v,'string'),u:Vec=[Math.cos(th),Math.sin(th)],n:Vec=[-u[1],u[0]],P:Vec=[0,.28],yb=.25-N(v,'column');
    const at=(a:number,b:number):Vec=>[P[0]+a*u[0]+b*n[0],P[1]+a*u[1]+b*n[1]];
    const prims:SPrim[]=[poly([[-.32,yb-.12],[.32,yb-.12],[.24,yb],[-.24,yb]],'#e2e8f0'),box(-.05,yb,.05,.25,'#f8fafc')];
    if(B(v,'pointer')){
      const a=-2.6*th;
      prims.push(poly([[-.16,.28],[.16,.28],[.22,.5],[-.22,.5]],'#ffffff'),...arrow(P,[P[0]+.2*Math.sin(a),P[1]+.2*Math.cos(a)],'#dc2626',.8,.07));
    }
    prims.push(poly([at(-L,-.03),at(L,-.03),at(L,.03),at(-L,.03)],'#f1f5f9'),{t:'circle',c:P,r:.035,fill:'black'});
    const ports:Vec[]=[],anchors:Vec[]=[];
    const pan=(m:number,weight:boolean,hook:boolean)=>{
      const e=at(m*(L-.04),0),y=e[1]-str;
      prims.push(poly([e,[e[0]-.2,y]]),poly([e,[e[0]+.2,y]]),poly([[e[0]-.24,y],[e[0]+.24,y],[e[0]+.16,y-.08],[e[0]-.16,y-.08]],'#e2e8f0'));
      if(weight)prims.push(poly([[e[0]-.07,y],[e[0]+.07,y],[e[0]+.05,y+.14],[e[0]-.05,y+.14]],'#94a3b8'),{t:'circle',c:[e[0],y+.17],r:.03,fill:'#64748b'});
      if(hook){prims.push(poly([[e[0],y-.08],[e[0],y-.28]]));ports.push([e[0],y-.28]);}
      anchors.push([e[0],y]);
      return [e[0],y] as Vec;
    };
    pan(-1,B(v,'leftWeight'),B(v,'leftHook'));
    const right=pan(1,B(v,'rightWeight'),B(v,'rightHook'));
    return {
      prims,ports,anchors:[...anchors,P],
      handles:[
        {key:'beam',p:at(L,0),drag:l=>({angle:Math.max(-35,Math.min(35,Math.atan2(l[1]-P[1],Math.max(.01,l[0]))*180/Math.PI)),arm:Math.max(.3,Math.hypot(l[0],l[1]-P[1]))})},
        {key:'string',p:right,drag:l=>({string:Math.max(.1,right[1]+str-l[1])})},
        {key:'column',p:[0,yb-.12],drag:l=>({column:Math.max(.2,.13-l[1])})},
      ],
    };
  },
};

export const APPARATUS_MODELS={
  'box-3d':boxModel,
  'lab-table':tableModel,
  'support-stand':standModel({cx:-.04,bcx:-.045,by:-.65,bt:.08,bd:[.09,.17],pw:.1,py:-.6,pd:[.07,.08]},{height:1.25,baseW:.43,clamp:false}),
  'clamp-stand':standModel({cx:-.26,bcx:-.3,by:-.68,bt:.1,bd:[.17,.23],pw:.12,py:-.58,pd:[.06,.05]},{height:1.36,baseW:.7,clamp:true}),
  'magnet-u-3d':magnetUModel,
  'rect-coil-3d':coilModel,
  'electronic-scale':scaleModel,
  'digital-dynamometer':dynamometerModel,
  'tilted-balance':balanceModel,
} satisfies Record<string,StencilModel>;
export type ApparatusType=keyof typeof APPARATUS_MODELS;
/** Primitives of a model at its default parameters (library preview and legacy drawings). */
export const defaultApparatus=(type:ApparatusType):SPrim[]=>{
  const m:StencilModel=APPARATUS_MODELS[type];
  return m.build(Object.fromEntries(m.params.map(p=>[p.key,p.value]))).prims;
};
