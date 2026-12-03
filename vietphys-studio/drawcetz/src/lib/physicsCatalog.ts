import type { Vec } from '../types';
import type { SPrim, StencilDef } from './stencils';
import { APPARATUS_MODELS, defaultApparatus } from './apparatus';

const line = (pts: Vec[], fill?: string): SPrim => ({ t: 'line', pts, fill });
const rect = (a: Vec, b: Vec, fill?: string): SPrim => ({ t: 'rect', a, b, fill });
const circle = (c: Vec, r: number, fill?: string): SPrim => ({ t: 'circle', c, r, fill });
const text = (p: Vec, value: string): SPrim => ({ t: 'text', p, text: value });
const arc = (c: Vec, r: number, start: number, stop: number): SPrim => ({ t: 'arc', c, r, start, stop });
const arrow = (a: Vec, b: Vec): SPrim[] => {
  const t = Math.atan2(b[1]-a[1], b[0]-a[0]);
  return [line([a,b]),line([[b[0]-.13*Math.cos(t-.5),b[1]-.13*Math.sin(t-.5)],b,[b[0]-.13*Math.cos(t+.5),b[1]-.13*Math.sin(t+.5)]])];
};
const ellipse = (rx: number, ry: number, angle = 0): SPrim => line(Array.from({length:65},(_,i)=>{
  const t=i*Math.PI/32,x=rx*Math.cos(t),y=ry*Math.sin(t),a=angle*Math.PI/180;
  return [x*Math.cos(a)-y*Math.sin(a),x*Math.sin(a)+y*Math.cos(a)];
}));
const coil = (x: number): SPrim[] => Array.from({length:4},(_,i)=>arc([x,-.3+i*.2],.1,-90,90));
const meter = (s:string): SPrim[] => [line([[-.5,0],[-.3,0]]),circle([0,0],.3,'white'),text([0,0],s),line([[.3,0],[.5,0]])];
const diode: SPrim[] = [line([[-.5,0],[-.18,0]]),line([[-.18,-.2],[.18,0],[-.18,.2],[-.18,-.2]]),line([[.18,-.2],[.18,.2]]),line([[.18,0],[.5,0]])];
const box: SPrim[] = [rect([-.6,-.25],[.5,.25],'white'),line([[-.6,.25],[-.4,.45],[.7,.45],[.5,.25]],'gray'),line([[.5,-.25],[.7,-.05],[.7,.45],[.5,.25],[.5,-.25]],'gray')];
const car: SPrim[] = [line([[-.8,-.15],[-.8,.15],[-.4,.2],[-.2,.5],[.35,.5],[.6,.2],[.8,.1],[.8,-.15],[-.8,-.15]],'white'),line([[-.3,.2],[-.15,.4],[.25,.4],[.4,.2],[-.3,.2]]),circle([-.48,-.2],.18,'gray'),circle([.48,-.2],.18,'gray')];
const nucleus: SPrim[] = Array.from({length:7},(_,i)=>circle(i===0?[0,0]:[.22*Math.cos(i*Math.PI/3),.22*Math.sin(i*Math.PI/3)],.14,i%2?'gray':'white'));
const thermometer: SPrim[] = [circle([0,-.5],.2,'white'),line([[-.1,-.33],[-.1,.65],[.1,.65],[.1,-.33]]),line([[0,-.5],[0,.35]]),...Array.from({length:8},(_,i)=>line([[.1,-.25+i*.12],[.22,-.25+i*.12]]))];

// ---- Trợ giúp cho các mẫu bổ sung (cơ, nhiệt, điện, từ, quang, sóng, hạt nhân, lượng tử, toán) ----
/** Gạch chéo kiểu mặt đất/trần: đoạn [x0,x1] ở độ cao y, gạch nghiêng về phía `side` (1: phía trên, -1: phía dưới). */
const hatch = (x0: number, x1: number, y: number, side = -1, n = 8): SPrim[] => [line([[x0,y],[x1,y]]),...Array.from({length:n},(_,i)=>{const x=x0+(x1-x0)*(i+.5)/n;return line([[x,y],[x-.12,y+side*.14]]);})];
/** Gạch chéo theo chiều dọc (tường): đoạn [y0,y1] ở hoành độ x, gạch về phía `side` (-1: trái, 1: phải). */
const vhatch = (y0: number, y1: number, x: number, side = -1, n = 7): SPrim[] => [line([[x,y0],[x,y1]]),...Array.from({length:n},(_,i)=>{const y=y0+(y1-y0)*(i+.5)/n;return line([[x,y],[x+side*.14,y-.12]]);})];
/** Đường sin từ a tới b, biên độ amp, số bước sóng k. */
const sine = (a: Vec, b: Vec, amp: number, k: number, n = 64): SPrim => {
  const dx=b[0]-a[0],dy=b[1]-a[1],L=Math.hypot(dx,dy),u:Vec=[dx/L,dy/L],v:Vec=[-u[1],u[0]];
  return line(Array.from({length:n+1},(_,i)=>{const t=i/n,h=amp*Math.sin(2*Math.PI*k*t);return [a[0]+dx*t+v[0]*h,a[1]+dy*t+v[1]*h] as Vec;}));
};
/** Lò xo zíc zắc từ a tới b (bề rộng w, số nhịp n). */
const zig = (a: Vec, b: Vec, w = .12, n = 8): SPrim => {
  const dx=b[0]-a[0],dy=b[1]-a[1],L=Math.hypot(dx,dy),u:Vec=[dx/L,dy/L],v:Vec=[-u[1],u[0]],lead=L*.12;
  const pts:Vec[]=[a,[a[0]+u[0]*lead,a[1]+u[1]*lead]];
  for(let i=0;i<n;i++){const t=lead+(L-2*lead)*(i+.5)/n,h=(i%2?-1:1)*w;pts.push([a[0]+u[0]*t+v[0]*h,a[1]+u[1]*t+v[1]*h]);}
  pts.push([b[0]-u[0]*lead,b[1]-u[1]*lead],b);return line(pts);
};
/** Mũi tên gợn sóng (photon, tia γ) từ a tới b. */
const wavyArrow = (a: Vec, b: Vec, k = 3): SPrim[] => { const t=Math.atan2(b[1]-a[1],b[0]-a[0]),c:Vec=[b[0]-.16*Math.cos(t),b[1]-.16*Math.sin(t)]; return [sine(a,c,.07,k),line([c,b]),line([[b[0]-.13*Math.cos(t-.5),b[1]-.13*Math.sin(t-.5)],b,[b[0]-.13*Math.cos(t+.5),b[1]-.13*Math.sin(t+.5)]])]; };
const ticks = (n: number, r0: number, r1: number, a0 = 0, a1 = 180): SPrim[] => Array.from({length:n+1},(_,i)=>{const a=(a0+(a1-a0)*i/n)*Math.PI/180,len=i%5===0?r1:r0+(r1-r0)*.5;return line([[r0*Math.cos(a),r0*Math.sin(a)],[len*Math.cos(a),len*Math.sin(a)]]);});

// Local mathematical coordinates: every object remains a scalable, rotatable CeTZ stencil.
// Entries built with defaultApparatus() are parametric: see APPARATUS_MODELS in apparatus.ts.
export const PHYSICS_CATALOG = [
  ['car','Xe ô tô','Cơ học',car],
  ['cart','Xe lăn thí nghiệm','Cơ học',[rect([-.6,-.1],[.6,.3],'white'),circle([-.4,-.2],.16),circle([.4,-.2],.16)]],
  ['truck','Xe tải','Cơ học',[rect([-.8,-.1],[.2,.6]),rect([.2,-.1],[.7,.35]),circle([-.5,-.2],.18),circle([.5,-.2],.18)]],
  ['pendulum','Con lắc đơn','Cơ học',[line([[-.3,.7],[.3,.7]]),line([[0,.7],[.35,-.4]]),circle([.35,-.4],.18,'gray')]],
  ['double-pulley','Bộ ròng rọc','Cơ học',[circle([0,.45],.25),circle([0,-.35],.25),line([[-.25,-.35],[-.25,.45]]),line([[.25,-.35],[.25,.45]]),line([[0,.7],[0,.9]]),line([[0,-.6],[0,-.85]])]],
  ['incline','Mặt phẳng nghiêng','Cơ học',[line([[-.7,-.4],[.7,-.4],[.7,.5],[-.7,-.4]],'gray')]],
  ['lever','Đòn bẩy','Cơ học',[line([[-.8,.1],[.8,.1]]),line([[0,.1],[-.2,-.3],[.2,-.3],[0,.1]])]],
  ['balance','Cân đòn','Cơ học',[line([[0,-.6],[0,.6]]),line([[-.7,.4],[.7,.4]]),line([[-.7,.4],[-.9,-.2],[-.5,-.2],[-.7,.4]]),line([[.7,.4],[.5,-.2],[.9,-.2],[.7,.4]]),rect([-.3,-.65],[.3,-.55])]],
  ['gear','Bánh răng','Cơ học',[line(Array.from({length:49},(_,i)=>{const a=i*Math.PI/24,r=i%4<2?.55:.43;return [r*Math.cos(a),r*Math.sin(a)];})),circle([0,0],.14)]],
  ['support-stand','Giá đỡ cố định','Cơ học',defaultApparatus('support-stand')],
  ['clamp-stand','Giá đỡ có khớp kẹp','Cơ học',defaultApparatus('clamp-stand')],
  ['lab-table','Bàn thí nghiệm','Cơ học',defaultApparatus('lab-table')],
  ['box-3d','Khối hộp 3D','Cơ học',defaultApparatus('box-3d')],
  ['tilted-balance','Cân đòn (góc lệch, quả cân, móc)','Cơ học',defaultApparatus('tilted-balance')],
  ['electronic-scale','Cân điện tử','Đo lường',defaultApparatus('electronic-scale')],
  ['digital-dynamometer','Lực kế điện tử (TARE)','Đo lường',defaultApparatus('digital-dynamometer')],
  ['spring-balance','Lực kế','Đo lường',[rect([-.2,-.5],[.2,.6]),line([[0,.6],[0,.8]]),line([[0,-.5],[0,-.7]]),arc([.1,-.7],.1,180,360),...Array.from({length:7},(_,i)=>line([[-.15,-.35+i*.13],[.05,-.35+i*.13]]))]],
  ['ruler','Thước đo','Đo lường',[rect([-.9,-.15],[.9,.15]),...Array.from({length:19},(_,i)=>line([[-.9+i*.1,.15],[-.9+i*.1,i%5===0?-.08:.03]]))]],
  ['caliper','Thước cặp','Đo lường',[rect([-.8,-.08],[.8,.08]),line([[-.65,.3],[-.65,-.4],[-.4,-.4]]),line([[.2,.3],[.2,-.4],[-.05,-.4]]),rect([.1,-.13],[.3,.13])]],
  ['stopwatch','Đồng hồ bấm giây','Đo lường',[circle([0,0],.5),rect([-.1,.5],[.1,.65]),line([[0,.32],[0,0],[.23,-.12]]),...Array.from({length:12},(_,i)=>{const a=i*Math.PI/6;return line([[.4*Math.cos(a),.4*Math.sin(a)],[.46*Math.cos(a),.46*Math.sin(a)]]);})]],
  ['thermometer','Nhiệt kế','Nhiệt học',thermometer],
  ['beaker','Cốc chất lỏng','Nhiệt học',[line([[-.4,.6],[-.4,-.5],[.4,-.5],[.4,.6]]),line([[-.4,.1],[.4,.1]]),...Array.from({length:5},(_,i)=>line([[.2,-.3+i*.15],[.4,-.3+i*.15]]))]],
  ['piston','Xi lanh và piston','Nhiệt học',[line([[-.5,.65],[-.5,-.5],[.5,-.5],[.5,.65]]),rect([-.48,.1],[.48,.2],'gray'),rect([-.06,.2],[.06,.8]),text([0,-.2],'p, V')]],
  ['burner','Đèn cồn','Nhiệt học',[rect([-.35,-.5],[.35,-.1],'white'),line([[0,-.1],[0,.12]]),line([[0,.12],[-.14,.32],[0,.65],[.14,.32],[0,.12]])]],
  ['ice','Khối băng','Nhiệt học',box],
  ['heat-engine','Động cơ nhiệt','Nhiệt học',[rect([-.4,-.3],[.4,.3]),text([0,0],'W'),...arrow([0,.8],[0,.3]),...arrow([0,-.3],[0,-.8]),...arrow([.4,0],[.9,0])]],
  ['voltmeter','Vôn kế','Điện học',meter('V')],
  ['ammeter','Ampe kế','Điện học',meter('A')],
  ['galvanometer','Điện kế','Điện học',meter('G')],
  ['ohmmeter','Ôm kế','Điện học',meter('Ω')],
  ['motor','Động cơ điện','Điện học',meter('M')],
  ['generator','Máy phát điện','Điện học',meter('G~')],
  ['resistor-iec','Điện trở chữ nhật','Điện học',[line([[-.5,0],[-.3,0]]),rect([-.3,-.12],[.3,.12]),line([[.3,0],[.5,0]])]],
  ['rheostat','Biến trở','Điện học',[line([[-.5,0],[-.3,0]]),rect([-.3,-.12],[.3,.12]),line([[.3,0],[.5,0]]),...arrow([-.25,-.35],[.25,.35])]],
  ['fuse','Cầu chì','Điện học',[rect([-.3,-.12],[.3,.12]),line([[-.5,0],[.5,0]])]],
  ['led','LED phát sáng','Điện học',[...diode,...arrow([.05,.3],[.3,.55]),...arrow([.25,.25],[.5,.5])]],
  ['photodiode','Photodiode','Điện học',[...diode,...arrow([.3,.55],[.05,.3]),...arrow([.5,.5],[.25,.25])]],
  ['zener','Diode Zener','Điện học',[...diode,line([[.08,-.27],[.18,-.2],[.18,.2],[.28,.27]])]],
  ['polar-capacitor','Tụ điện phân cực','Điện học',[line([[-.5,0],[-.08,0]]),line([[.08,0],[.5,0]]),line([[-.08,-.25],[-.08,.25]]),line([[.08,-.25],[.08,.25]]),text([-.25,.25],'+')]],
  ['variable-capacitor','Tụ điện biến đổi','Điện học',[line([[-.5,0],[-.08,0]]),line([[.08,0],[.5,0]]),line([[-.08,-.25],[-.08,.25]]),line([[.08,-.25],[.08,.25]]),...arrow([-.3,-.35],[.3,.35])]],
  ['battery-pack','Bộ pin ký hiệu','Điện học',[line([[-.5,0],[-.25,0]]),line([[.25,0],[.5,0]]),...[-.25,.1].flatMap(x=>[line([[x,-.25],[x,.25]]),line([[x+.12,-.12],[x+.12,.12]])])]],
  ['battery-3d','Pin 3D','Điện học',[...box,rect([-.18,.45],[.12,.55],'gray'),text([-.35,0],'+'),text([.25,0],'−')]],
  ['transformer','Máy biến thế','Điện từ học',[...coil(-.2),...coil(.2),line([[-.04,-.5],[-.04,.5]]),line([[.04,-.5],[.04,.5]]),line([[-.5,-.4],[-.2,-.4]]),line([[-.5,.4],[-.2,.4]]),line([[.2,-.4],[.5,-.4]]),line([[.2,.4],[.5,.4]])]],
  ['solenoid','Ống dây điện','Điện từ học',[line(Array.from({length:161},(_,i)=>{const t=i/160;return [-.7+1.4*t,.3*Math.sin(t*16*Math.PI)];})),line([[-.9,0],[-.7,0]]),line([[.7,0],[.9,0]])]],
  ['rect-coil-3d','Khung dây nhiều vòng 3D','Điện từ học',defaultApparatus('rect-coil-3d')],
  ['magnet-3d','Nam châm thẳng 3D','Điện từ học',[...box,line([[-.05,-.25],[-.05,.25],[.15,.45]]),text([-.33,0],'N'),text([.23,0],'S')]],
  ['magnet-u-3d','Nam châm chữ U 3D','Điện từ học',defaultApparatus('magnet-u-3d')],
  ['compass','La bàn','Điện từ học',[circle([0,0],.55),line([[0,.4],[-.12,0],[0,-.4],[.12,0],[0,.4]]),text([0,.7],'N')]],
  ['charge-positive','Điện tích dương','Điện từ học',[circle([0,0],.3),text([0,0],'+')]],
  ['charge-negative','Điện tích âm','Điện từ học',[circle([0,0],.3),text([0,0],'−')]],
  ['field-out','Từ trường đi ra','Điện từ học',[circle([0,0],.25),circle([0,0],.045,'black')]],
  ['field-in','Từ trường đi vào','Điện từ học',[circle([0,0],.25),line([[-.15,-.15],[.15,.15]]),line([[-.15,.15],[.15,-.15]])]],
  ['mirror','Gương phẳng','Quang học',[line([[0,-.7],[0,.7]]),...Array.from({length:8},(_,i)=>line([[0,-.7+i*.2],[.15,-.55+i*.2]]))]],
  ['concave-mirror','Gương cầu lõm','Quang học',[arc([-.8,0],1,-45,45)]],
  ['prism','Lăng kính','Quang học',[line([[-.6,-.4],[.6,-.4],[0,.65],[-.6,-.4]])]],
  ['screen','Màn hứng ảnh','Quang học',[rect([-.5,-.4],[.5,.5],'white'),line([[0,-.4],[0,-.7]]),line([[-.3,-.7],[.3,-.7]])]],
  ['candle','Ngọn nến','Quang học',[rect([-.12,-.6],[.12,.15]),line([[0,.15],[-.1,.35],[0,.6],[.1,.35],[0,.15]])]],
  ['eye','Mắt quan sát','Quang học',[line(Array.from({length:49},(_,i)=>{const t=i*Math.PI/24;return [.6*Math.cos(t),.25*Math.sin(t)];})),circle([0,0],.2),circle([0,0],.08,'black')]],
  ['laser','Nguồn laser','Quang học',[rect([-.6,-.2],[.2,.2]),...arrow([.2,0],[.9,0])]],
  ['double-slit','Khe Young','Quang học',[line([[0,-.7],[0,-.25]]),line([[0,-.15],[0,.15]]),line([[0,.25],[0,.7]])]],
  ['tuning-fork','Âm thoa','Sóng và âm',[line([[-.3,.7],[-.3,-.15],[0,-.35],[.3,-.15],[.3,.7]]),line([[0,-.35],[0,-.75]])]],
  ['speaker','Loa','Sóng và âm',[rect([-.5,-.2],[-.2,.2]),line([[-.2,.2],[.2,.5],[.2,-.5],[-.2,-.2]]),arc([.1,0],.45,-50,50),arc([.1,0],.65,-50,50)]],
  ['microphone','Micro','Sóng và âm',[circle([0,.2],.3),arc([0,.2],.4,180,360),line([[0,-.2],[0,-.6]]),line([[-.3,-.6],[.3,-.6]])]],
  ['wavefronts','Mặt sóng tròn','Sóng và âm',[circle([0,0],.06,'black'),circle([0,0],.25),circle([0,0],.45),circle([0,0],.65)]],
  ['atom','Nguyên tử','Nguyên tử và hạt nhân',[ellipse(.7,.24),ellipse(.7,.24,60),ellipse(.7,.24,120),circle([0,0],.12,'gray'),circle([.7,0],.055,'black')]],
  ['nucleus','Hạt nhân','Nguyên tử và hạt nhân',nucleus],
  ['electron','Electron','Nguyên tử và hạt nhân',[circle([0,0],.2),text([0,0],'e−')]],
  ['proton','Proton','Nguyên tử và hạt nhân',[circle([0,0],.2),text([0,0],'p+')]],
  ['neutron','Neutron','Nguyên tử và hạt nhân',[circle([0,0],.2,'gray'),text([0,0],'n')]],
  ['radioactive','Ký hiệu phóng xạ','Nguyên tử và hạt nhân',[circle([0,0],.09,'black'),...[90,210,330].map(a=>line([[.16*Math.cos((a-30)*Math.PI/180),.16*Math.sin((a-30)*Math.PI/180)],...Array.from({length:17},(_,i)=>{const t=(a-30+i*60/16)*Math.PI/180;return [.55*Math.cos(t),.55*Math.sin(t)] as Vec;}),[.16*Math.cos((a+30)*Math.PI/180),.16*Math.sin((a+30)*Math.PI/180)],[.16*Math.cos((a-30)*Math.PI/180),.16*Math.sin((a-30)*Math.PI/180)]],'black'))]],
  ['decay','Phân rã phóng xạ','Nguyên tử và hạt nhân',[...nucleus,...arrow([.4,.1],[.9,.5]),circle([1,.55],.1),...arrow([.4,-.1],[.9,-.5])]],
  ['energy-levels','Mức năng lượng','Nguyên tử và hạt nhân',[...[-.5,0,.3,.5,.65].map(y=>line([[-.55,y],[.55,y]])),...arrow([0,-.5],[0,.3])]],
  ['tree','Cái cây','Thiên văn và môi trường',[rect([-.1,-.7],[.1,.1],'gray'),circle([0,.35],.4,'white'),circle([-.3,.15],.3,'white'),circle([.3,.15],.3,'white')]],
  ['earth','Trái Đất','Thiên văn và môi trường',[circle([0,0],.6),ellipse(.6,.2),ellipse(.25,.6),line([[-.6,0],[.6,0]])]],
  ['sun','Mặt Trời','Thiên văn và môi trường',[circle([0,0],.35),...Array.from({length:12},(_,i)=>{const a=i*Math.PI/6;return line([[.45*Math.cos(a),.45*Math.sin(a)],[.65*Math.cos(a),.65*Math.sin(a)]]);})]],
  ['satellite','Vệ tinh','Thiên văn và môi trường',[rect([-.2,-.2],[.2,.2]),rect([-.8,-.3],[-.3,.3]),rect([.3,-.3],[.8,.3]),line([[-.3,0],[.3,0]]),...arrow([0,.2],[.3,.6])]],
  ['rocket','Tên lửa','Thiên văn và môi trường',[line([[0,.8],[-.2,.4],[-.2,-.4],[.2,-.4],[.2,.4],[0,.8]]),circle([0,.25],.1),line([[-.2,-.2],[-.4,-.5],[-.2,-.4]]),line([[.2,-.2],[.4,-.5],[.2,-.4]]),line([[-.12,-.4],[0,-.8],[.12,-.4]])]],
  // ---- Cơ học (bổ sung) ----
  ['ball','Quả cầu','Cơ học',[circle([0,0],.35,'white'),arc([0,0],.25,100,160)]],
  ['block-m','Vật nặng khối hộp','Cơ học',[rect([-.4,-.3],[.4,.3],'white'),text([0,0],'m')]],
  ['ceiling','Trần treo (gạch chéo)','Cơ học',hatch(-.8,.8,0,1,10)],
  ['floor','Mặt sàn (gạch chéo)','Cơ học',hatch(-.9,.9,0,-1,11)],
  ['wall-left','Tường bên trái (gạch chéo)','Cơ học',vhatch(-.7,.7,0,-1,8)],
  ['hanging-mass','Vật treo vào dây','Cơ học',[...hatch(-.4,.4,.8,1,5),line([[0,.8],[0,.25]]),rect([-.25,-.25],[.25,.25],'white'),text([0,0],'m')]],
  ['spring-mass-h','Con lắc lò xo nằm ngang','Cơ học',[...vhatch(-.3,.45,-.9,-1,5),...hatch(-.9,.9,-.3,-1,11),zig([-.9,.05],[.2,.05],.1,10),rect([.2,-.3],[.65,.4],'white'),text([.43,.05],'m')]],
  ['spring-mass-v','Con lắc lò xo treo','Cơ học',[...hatch(-.4,.4,.85,1,5),zig([0,.85],[0,-.1],.12,10),rect([-.25,-.6],[.25,-.1],'white'),text([0,-.35],'m')]],
  ['wheel','Bánh xe / đĩa quay','Cơ học',[circle([0,0],.55,'white'),circle([0,0],.06,'black'),...[0,45,90,135].map(a=>line([[.55*Math.cos(a*Math.PI/180),.55*Math.sin(a*Math.PI/180)],[-.55*Math.cos(a*Math.PI/180),-.55*Math.sin(a*Math.PI/180)]])),arc([0,0],.72,20,110),line([[.72*Math.cos(110*Math.PI/180)+.12,.72*Math.sin(110*Math.PI/180)+.02],[.72*Math.cos(110*Math.PI/180),.72*Math.sin(110*Math.PI/180)],[.72*Math.cos(110*Math.PI/180)+.04,.72*Math.sin(110*Math.PI/180)-.12]])]],
  ['rod-pivot','Thanh cứng quay quanh trục','Cơ học',[rect([-.85,-.05],[.85,.05],'gray'),circle([-.75,0],.07,'white'),line([[-.75,0],[-.9,-.25],[-.6,-.25],[-.75,0]]),...hatch(-.95,-.55,-.25,-1,4)]],
  ['fixed-pulley','Ròng rọc cố định treo trần','Cơ học',[...hatch(-.5,.5,.85,1,6),line([[0,.85],[0,.4]]),circle([0,.4],.3,'white'),circle([0,.4],.05,'black'),line([[-.3,.4],[-.3,-.6]]),line([[.3,.4],[.3,-.3]]),rect([.15,-.6],[.45,-.3],'white')]],
  ['person','Người (dáng đẩy/kéo)','Cơ học',[circle([0,.6],.15),line([[0,.45],[0,-.1]]),line([[0,.3],[.35,.15],[.55,.25]]),line([[0,.3],[.3,.35]]),line([[0,-.1],[-.25,-.6]]),line([[0,-.1],[.2,-.6]])]],
  ['u-tube','Bình thông nhau (ống chữ U)','Cơ học',[line([[-.5,.7],[-.5,-.4],[-.4,-.55],[.4,-.55],[.5,-.4],[.5,.7]]),line([[-.3,.7],[-.3,-.35],[.3,-.35],[.3,.7]]),line([[-.5,.2],[-.3,.2]],),line([[.3,.2],[.5,.2]]),...Array.from({length:4},(_,i)=>line([[-.48,-.1-i*.12],[-.32,-.1-i*.12]])),...Array.from({length:4},(_,i)=>line([[.32,-.1-i*.12],[.48,-.1-i*.12]]))]],
  ['projectile','Ném xiên (quỹ đạo)','Cơ học',[...hatch(-.9,.9,-.5,-1,10),{t:'line',pts:Array.from({length:33},(_,i)=>{const x=-.8+1.6*i/32;return [x,-.5+1.6*(1-((x)/.8)**2)*.55] as Vec;}),dash:'dashed'},...arrow([-.8,-.5],[-.45,.05]),text([-.72,-.05],'v₀'),circle([-.8,-.5],.05,'black')]],
  ['block-forces','Vật và các lực (P, N, F, Fms)','Cơ học',[...hatch(-.9,.9,-.3,-1,10),rect([-.3,-.3],[.3,.2],'white'),...arrow([0,-.05],[0,-.7]),text([.12,-.62],'P'),...arrow([0,.2],[0,.65]),text([.12,.58],'N'),...arrow([.3,-.05],[.85,-.05]),text([.78,.08],'F'),...arrow([-.3,-.25],[-.75,-.25]),text([-.7,-.12],'Fms')]],
  // ---- Nhiệt học (bổ sung) ----
  ['gas-cylinder','Bình khí kín có van','Nhiệt học',[line([[-.35,-.7],[-.35,.35],[-.2,.5],[.2,.5],[.35,.35],[.35,-.7],[-.35,-.7]],'white'),rect([-.08,.5],[.08,.7]),line([[-.18,.7],[.18,.7]]),...[[-.2,-.5],[.15,-.35],[-.05,-.15],[.2,.05],[-.2,.15],[.05,.3],[-.15,-.32]].map(c=>circle(c as Vec,.035,'black'))]],
  ['pressure-gauge','Áp kế (đồng hồ kim)','Nhiệt học',[circle([0,.1],.45,'white'),...ticks(10,.36,.42,-20,200),line([[0,.1],[.25,.3]]),circle([0,.1],.04,'black'),rect([-.08,-.55],[.08,-.35]),text([0,-.12],'p')]],
  ['hot-plate','Bếp điện','Nhiệt học',[rect([-.6,-.5],[.6,-.15],'white'),line([[-.5,-.1],[.5,-.1]]),sine([-.45,-.32],[.45,-.32],.06,4),circle([.45,-.42],.04,'black')]],
  ['calorimeter','Nhiệt lượng kế','Nhiệt học',[line([[-.5,.5],[-.5,-.6],[.5,-.6],[.5,.5]]),line([[-.35,.45],[-.35,-.45],[.35,-.45],[.35,.45]]),line([[-.35,.15],[.35,.15]]),line([[-.6,.5],[.6,.5]]),line([[.15,.75],[.15,-.3]]),rect([-.25,.6],[-.15,-.3]),line([[-.3,.75],[-.1,.75]])]],
  ['gas-molecules','Phân tử khí trong hộp','Nhiệt học',[rect([-.6,-.5],[.6,.5],'white'),...[[-.4,.3],[.1,.35],[.4,.1],[-.2,-.1],[.25,-.3],[-.45,-.35],[0,.05]].flatMap(([x,y],i)=>[circle([x,y],.05,'black'),...arrow([x,y],[x+.18*Math.cos(i*1.7),y+.18*Math.sin(i*1.7)])])]],
  // ---- Điện học, điện từ (bổ sung) ----
  ['bulb','Bóng đèn tròn','Điện học',[circle([0,.2],.4,'white'),line([[-.18,-.15],[-.18,-.45],[.18,-.45],[.18,-.15]]),rect([-.18,-.65],[.18,-.45],'gray'),line([[-.1,-.15],[-.1,.15],[-.05,.25],[0,.15],[.05,.25],[.1,.15],[.1,-.15]])]],
  ['plate-capacitor','Tụ điện phẳng (hai bản)','Điện học',[rect([-.5,-.6],[-.4,.6],'gray'),rect([.4,-.6],[.5,.6],'gray'),...[-.4,-.1,.2,.5].map(y=>text([-.6,y],'+')),...[-.4,-.1,.2,.5].map(y=>text([.6,y],'−')),...[-.35,0,.35].flatMap(y=>arrow([-.35,y],[.35,y]))]],
  ['electroscope','Điện nghiệm','Điện học',[circle([0,.7],.12,'white'),line([[0,.58],[0,-.1]]),line([[0,-.1],[-.15,-.45]]),line([[0,-.1],[.15,-.45]]),line([[-.45,.2],[-.45,-.6],[.45,-.6],[.45,.2],[-.45,.2]])]],
  ['wire-field','Dòng điện thẳng và đường sức từ','Điện từ học',[circle([0,0],.08,'black'),circle([0,0],.3),circle([0,0],.52),circle([0,0],.74),...[.3,.52,.74].map(r=>line([[r-.06,.1],[r,0],[r+.06,.1]])),text([.18,.18],'I')]],
  ['magnetic-needle','Kim nam châm','Điện từ học',[line([[0,0],[-.7,0],[0,.1],[0,0]],'black'),line([[0,0],[.7,0],[0,.1],[0,0]],'white'),line([[0,0],[-.7,0],[0,-.1],[0,0]],'black'),line([[0,0],[.7,0],[0,-.1],[0,0]],'white'),circle([0,0],.04,'white'),text([-.55,.2],'N'),text([.55,.2],'S')]],
  ['rail-rod','Thanh dẫn trượt trên hai ray','Điện từ học',[line([[-.9,.5],[.9,.5]]),line([[-.9,-.5],[.9,-.5]]),line([[-.9,.5],[-.9,-.5]]),rect([.15,-.6],[.25,.6],'gray'),...arrow([.25,0],[.7,0]),text([.62,.12],'v'),...[[-.6,.2],[-.6,-.2],[-.3,.2],[-.3,-.2]].map(c=>circle(c as Vec,.04,'black'))]],
  // ---- Quang học (bổ sung) ----
  ['object-arrow','Vật sáng AB (mũi tên)','Quang học',[...arrow([0,0],[0,.7]),text([.12,-.08],'A'),text([.12,.7],'B')]],
  ['light-ray','Tia sáng','Quang học',[line([[-.8,0],[.8,0]]),line([[-.05,.1],[.12,0],[-.05,-.1]])]],
  ['convex-mirror','Gương cầu lồi','Quang học',[arc([.8,0],1,135,225),...Array.from({length:8},(_,i)=>{const a=(140+i*11)*Math.PI/180;return line([[.8+Math.cos(a),Math.sin(a)],[.8+1.12*Math.cos(a),Math.sin(a)*1.12+.05]]);})]],
  ['glass-block','Bản mặt song song (khối thủy tinh)','Quang học',[rect([-.6,-.35],[.6,.35],'gray')]],
  ['magnifier','Kính lúp','Quang học',[circle([-.15,.15],.4,'white'),circle([-.15,.15],.32),line([[.13,-.13],[.6,-.6]]),line([[.18,-.08],[.65,-.55]])]],
  // ---- Sóng (bổ sung) ----
  ['standing-wave','Sóng dừng trên dây','Sóng và âm',[sine([-.9,0],[.9,0],.3,1.5),({...sine([-.9,0],[.9,0],-.3,1.5),dash:'dashed'} as SPrim),circle([-.9,0],.05,'black'),circle([.9,0],.05,'black'),line([[-.9,-.4],[-.9,.4]]),line([[.9,-.4],[.9,.4]])]],
  ['two-sources','Hai nguồn sóng (giao thoa)','Sóng và âm',[circle([-.4,0],.05,'black'),circle([.4,0],.05,'black'),...[.25,.5,.75].flatMap(r=>[circle([-.4,0],r),circle([.4,0],r)]),text([-.4,-.88],'S₁'),text([.4,-.88],'S₂')]],
  // ---- Hạt nhân (bổ sung) ----
  ['alpha-ray','Tia alpha (α)','Nguyên tử và hạt nhân',[circle([-.62,.07],.09,'gray'),circle([-.48,.07],.09,'white'),circle([-.62,-.07],.09,'white'),circle([-.48,-.07],.09,'gray'),...arrow([-.3,0],[.8,0]),text([.25,.15],'α')]],
  ['beta-ray','Tia beta (β)','Nguyên tử và hạt nhân',[circle([-.6,0],.1,'black'),...arrow([-.45,0],[.8,0]),text([.25,.15],'β')]],
  ['gamma-ray','Tia gamma (γ)','Nguyên tử và hạt nhân',[...wavyArrow([-.8,0],[.8,0],4),text([0,.22],'γ')]],
  ['fission','Phân hạch hạt nhân','Nguyên tử và hạt nhân',[circle([-.95,0],.07,'gray'),...arrow([-.85,0],[-.5,0]),circle([-.25,0],.22,'white'),text([-.25,0],'U'),...arrow([0,.1],[.35,.4]),...arrow([0,-.1],[.35,-.4]),circle([.5,.5],.15,'white'),circle([.5,-.5],.15,'white'),...arrow([.05,0],[.55,0]),circle([.62,0],.06,'gray'),...arrow([.7,0],[.95,0])]],
  ['fusion','Phản ứng nhiệt hạch','Nguyên tử và hạt nhân',[circle([-.75,.25],.12,'white'),circle([-.75,-.25],.12,'white'),...arrow([-.6,.2],[-.25,.05]),...arrow([-.6,-.2],[-.25,-.05]),circle([0,0],.2,'gray'),...arrow([.22,.05],[.6,.3]),circle([.7,.35],.06,'gray'),...wavyArrow([.22,-.08],[.85,-.4],2)]],
  // ---- Lượng tử ----
  ['photon','Photon (hf)','Lượng tử',[...wavyArrow([-.8,0],[.7,0],4),text([0,.25],'hf')]],
  ['photoelectric','Hiệu ứng quang điện','Lượng tử',[rect([.1,-.7],[.3,.7],'gray'),...wavyArrow([-.85,.6],[.05,.1],3),...wavyArrow([-.85,.2],[.05,-.25],3),circle([.55,.3],.06,'black'),...arrow([.35,.15],[.8,.5]),text([.6,-.1],'e')]],
  ['photocell','Tế bào quang điện','Lượng tử',[circle([0,0],.6,'white'),arc([-.2,0],.35,110,250),line([[.25,-.2],[.25,.2]]),line([[-.33,-.33],[-.33,-.8]]),line([[.25,-.2],[.25,-.8]]),text([-.45,0],'K'),text([.38,0],'A')]],
  ['potential-well','Giếng thế','Lượng tử',[line([[-.9,.6],[-.5,.6],[-.5,-.5],[.5,-.5],[.5,.6],[.9,.6]]),...[-.35,-.05,.35].map(y=>({t:'line',pts:[[-.5,y],[.5,y]],dash:'dashed'} as SPrim)),text([.65,-.35],'n=1'),text([.65,-.05],'n=2'),text([.65,.35],'n=3')]],
  ['bohr-model','Mẫu nguyên tử Bohr','Lượng tử',[circle([0,0],.1,'gray'),circle([0,0],.3),circle([0,0],.5),circle([0,0],.7),circle([.5,0],.05,'black'),...arrow([.48,.06],[.32,.06]),...wavyArrow([.2,.15],[.85,.75],2)]],
  ['spectrum','Quang phổ vạch','Lượng tử',[rect([-.9,-.25],[.9,.25],'white'),...[-.6,-.45,-.05,.3,.62].map(x=>line([[x,-.25],[x,.25]]))]],
  // ---- Toán học ----
  ['protractor','Thước đo góc','Toán học',[arc([0,0],.8,0,180),line([[-.8,0],[.8,0]]),arc([0,0],.25,0,180),...ticks(18,.7,.8)]],
  ['set-square','Ê ke','Toán học',[line([[-.6,-.5],[.6,-.5],[-.6,.6],[-.6,-.5]]),line([[-.45,-.35],[.15,-.35],[-.45,.2],[-.45,-.35]]),line([[-.6,-.38],[-.48,-.38],[-.48,-.5]])]],
  ['compass-tool','Compa','Toán học',[circle([0,.6],.08,'white'),line([[0,.52],[-.35,-.6]]),line([[0,.52],[.35,-.6]]),line([[-.2,0],[.2,0]]),line([[.35,-.6],[.33,-.68]])]],
  ['right-triangle','Tam giác vuông','Toán học',[line([[-.6,-.45],[.6,-.45],[-.6,.5],[-.6,-.45]]),line([[-.6,-.3],[-.45,-.3],[-.45,-.45]]),text([-.72,-.55],'A'),text([.7,-.55],'B'),text([-.72,.58],'C')]],
  ['circle-center','Đường tròn tâm O','Toán học',[circle([0,0],.6),circle([0,0],.035,'black'),line([[0,0],[.6*Math.cos(.6),.6*Math.sin(.6)]]),text([-.1,-.12],'O'),text([.3,.38],'R')]],
  ['unit-circle','Đường tròn lượng giác','Toán học',[circle([0,0],.6),...arrow([-.85,0],[.85,0]),...arrow([0,-.85],[0,.85]),line([[0,0],[.6*Math.cos(.8),.6*Math.sin(.8)]]),{t:'line',pts:[[.6*Math.cos(.8),.6*Math.sin(.8)],[.6*Math.cos(.8),0]],dash:'dashed'},arc([0,0],.18,0,46),text([.75,-.12],'x'),text([-.12,.75],'y')]],
  ['number-line','Trục số','Toán học',[...arrow([-.9,0],[.95,0]),...Array.from({length:9},(_,i)=>line([[-.8+i*.2,-.05],[-.8+i*.2,.05]])),text([0,-.2],'0'),text([.4,-.2],'2'),text([-.4,-.2],'−2')]],
  ['grid-paper','Lưới ô vuông','Toán học',[...Array.from({length:9},(_,i)=>({t:'line',pts:[[-.8+i*.2,-.8],[-.8+i*.2,.8]],w:.3,stroke:'#94a3b8'} as SPrim)),...Array.from({length:9},(_,i)=>({t:'line',pts:[[-.8,-.8+i*.2],[.8,-.8+i*.2]],w:.3,stroke:'#94a3b8'} as SPrim))]],
] as const satisfies readonly (readonly [string,string,string,SPrim[]])[];

export type PhysicsStencilType = typeof PHYSICS_CATALOG[number][0];
export const EXTRA_STENCILS = Object.fromEntries(PHYSICS_CATALOG.map(([type,title,category,prims])=>[type,{
  type, title, category, prims, macro: `physics_${type.replaceAll('-','_')}`,
  model: (APPARATUS_MODELS as Partial<Record<string,StencilDef['model']>>)[type],
  labelPos: [0,-.95], labelAnchor:'north', defaultLabel:'',
  ports: ['voltmeter','ammeter','galvanometer','ohmmeter','motor','generator','resistor-iec','rheostat','fuse','led','photodiode','zener','polar-capacitor','variable-capacitor','battery-pack'].includes(type) ? [[-.5,0],[.5,0]] : type==='transformer' ? [[-.5,-.4],[-.5,.4],[.5,-.4],[.5,.4]] : [],
}])) as Record<PhysicsStencilType,StencilDef>;
