// Hình vector tự dựng; nét liền/nét đứt vẫn phân biệt được khi in đen trắng.
#import "../../vietphys.typ": vp-canvas, vp-draw
#import vp-draw: *

#let xanh = rgb("175E79")
#let cam = rgb("B65A26")
#let mo = (paint: luma(55%), thickness: 0.55pt, dash: "dashed")
#let do-do(a, b, nhan, y: -0.8) = {
  draw.line((a, y + 0.15), (a, y - 0.15), stroke: 0.6pt)
  draw.line((b, y + 0.15), (b, y - 0.15), stroke: 0.6pt)
  draw.line((a, y), (b, y), stroke: 0.6pt, mark: head(black, size: 0.65, start: true))
  on-line(((a+b)/2, y), nhan, pad: 0.08)
}

#let hinh-song-co-ban() = vp-canvas(length: 1cm, text-size: 9pt, {
  for (ox, title, lab) in ((0, [Ảnh chụp tại một thời điểm], $x$), (8, [Theo dõi một điểm theo thời gian], $t$)) {
    axes(origin: (ox, 0), x: (0, 6.2), y: (-1.1, 1.4), x-label: lab, y-label: $u$)
    plot(x => calc.sin(2*calc.pi*x/4), domain: (0, 5.8), origin: (ox, 0), stroke: 1.5pt+xanh)
    draw.content((ox+3, 2), title)
    do-do(ox+1, ox+5, if ox==0 {$lambda$} else {$T$}, y: -1.65)
    draw.line((ox+1, 0), (ox+1, 1), stroke: mo)
    tag((ox+1, 0.5), $A$, pos: "east")
  }
})

#let hinh-cong-song() = vp-canvas(length: 1cm, text-size: 9pt, {
  for (ox, s, title) in ((0, 1, [Cùng pha tại M]), (8, -1, [Ngược pha tại N])) {
    draw.content((ox+2.7, 3.1), title)
    for (yy, amp, lab, color) in ((2, 0.35, $u_1$, xanh), (1, 0.35*s, $u_2$, cam), (-0.4, 0.35*(1+s), $u_1+u_2$, xanh)) {
      draw.line((ox, yy), (ox+5.6, yy), stroke: mo)
      plot(x => amp*calc.sin(2*calc.pi*x/2.8), domain: (0, 5.6), origin: (ox, yy), stroke: 1.3pt+color)
      tag((ox, yy), lab, pos: "west")
    }
    draw.content((ox+2.7, -1.5), if s==1 {[$A_M=2A_0$: cực đại]} else {[$A_N=0$: cực tiểu]})
  }
})

#let hinh-van-nuoc() = vp-canvas(length: 1.25cm, text-size: 9pt, {
  draw.rect((-3.5,-2.25),(3.5,2.25), fill: rgb("F5FAFC"), stroke: 0.5pt+luma(75%))
  for delta in (0.6,1.8,3.0) {
    let aa = delta/2
    let bb = calc.sqrt(4-aa*aa)
    for s in (-1,1) { parametric(t=>s*aa*calc.sqrt(1+t*t/(bb*bb)),t=>t,domain:(-2.1,2.1),stroke:(paint:cam,thickness:0.8pt,dash:"dashed")) }
  }
  for delta in (1.2,2.4,3.6) {
    let aa = delta/2
    let bb = calc.sqrt(4-aa*aa)
    let yy = calc.min(2.1, bb*calc.sqrt(calc.pow(3.4/aa,2) - 1))
    for s in (-1,1) { parametric(t=>s*aa*calc.sqrt(1+t*t/(bb*bb)),t=>t,domain:(-yy,yy),stroke:1.15pt+xanh) }
  }
  draw.line((0,-2.1),(0,2.1),stroke:1.3pt+xanh)
  draw.line((-2,0),(2,0),stroke:mo)
  dot((-2,0),radius:0.075,label:$S_1$,pos:"south-west")
  dot((2,0),radius:0.075,label:$S_2$,pos:"south-east")
  on-line((0,1.7),$k=0$)
  draw.content((6,1.45), [Hai nguồn cùng pha])
  draw.line((4,0.65),(4.8,0.65),stroke:1.3pt+xanh)
  draw.content((5,0.65),[Cực đại],anchor:"west")
  draw.line((4,-0.15),(4.8,-0.15),stroke:(paint:cam,thickness:0.8pt,dash:"dashed"))
  draw.content((5,-0.15),[Cực tiểu],anchor:"west")
  draw.content((6,-1.2),[Trung trực: $d_1=d_2$])
  draw.content((1.3,-2.8),[Sơ đồ các vị trí biên độ lớn/nhỏ; không phải ảnh chụp gợn sóng.])
})

#let hinh-hieu-duong-di(d1: $d_1$, d2: $d_2$) = vp-canvas(length: 1cm,text-size:10pt,{
  let A=(0,0); let B=(8,0); let M=(2.7,3.2)
  draw.line(A,B,stroke:mo)
  draw.line(A,M,stroke:1.4pt+xanh)
  draw.line(B,M,stroke:1.4pt+cam)
  tag-segment(A,M,d1,offset:0.35)
  tag-segment(M,B,d2,offset:0.35)
  dot(A,label:$S_1$);dot(B,label:$S_2$);dot(M,label:$M$,pos:"north")
  draw.content((4,-0.85),[$delta=d_2-d_1$; xét $abs(delta)/lambda$])
})

#let hinh-doan-nguon() = vp-canvas(length: 1.35cm,text-size:9pt,{
  draw.line((0,0),(10,0),stroke:0.8pt)
  for k in range(-3,4) {
    let xx=(10 - 3*k)/2
    dot((xx,0),radius:0.065,fill:xanh)
    tag((xx,0.12),[$#k$],pos:"north")
  }
  for k in range(-3,3) {
    let xx=(10 - 3*(k+0.5))/2
    draw.circle((xx,0),radius:0.065,fill:white,stroke:1pt+cam)
  }
  draw.circle((0,0),radius:0.09,stroke:1pt,fill:white)
  draw.circle((10,0),radius:0.09,stroke:1pt,fill:white)
  tag((0,0),$S_1$,pos:"south");tag((10,0),$S_2$,pos:"south")
  do-do(0,10,[$ell=10 "cm"$],y:-0.85)
  do-do(3.5,5,[$lambda/2$],y:1)
  draw.content((5,-1.65),[● Cực đại (ghi $k$)   ○ Cực tiểu; không tính hai nguồn])
})

#let hinh-young() = vp-canvas(length:1cm,text-size:9pt,{
  draw.rect((-2.3,-0.5),(-0.9,0.5),fill:rgb("E8EFF3"),stroke:0.7pt)
  draw.content((-1.6,0),[Laser])
  draw.line((-0.9,0),(0,0.75),mark:head(cam,size:0.65),stroke:0.9pt+cam)
  draw.line((-0.9,0),(0,-0.75),mark:head(cam,size:0.65),stroke:0.9pt+cam)
  for (a,b) in ((-2,-0.82),(-0.68,0.68),(0.82,2)) {draw.line((0,a),(0,b),stroke:2pt+luma(35%))}
  let S1=(0,0.75); let S2=(0,-0.75); let M=(9,1.65)
  draw.line(S1,M,stroke:1.1pt+xanh);draw.line(S2,M,stroke:1.1pt+cam)
  draw.line((0,0),(9,0),stroke:mo)
  draw.line((9,-2.2),(9,2.4),stroke:2pt+luma(30%))
  dot(S1,label:$S_1$,pos:"north-west");dot(S2,label:$S_2$,pos:"south-west")
  dot(M,label:$M$,pos:"east");dot((9,0),label:$O$,pos:"east")
  tag-segment(S1,M,$d_1$,offset:0.3);tag-segment(S2,M,$d_2$,offset:-0.3)
  draw.line((9.9,0),(9.9,1.65),stroke:0.6pt,mark:head(black,size:0.7,start:true))
  on-line((9.9,0.8),$x$)
  draw.line((-0.5,-0.75),(-0.5,0.75),stroke:0.6pt,mark:head(black,size:0.7,start:true))
  on-line((-0.5,0),$a$)
  do-do(0,9,$D$,y:-2.8)
  draw.content((0,2.6),[Hai khe hẹp]);draw.content((9,2.9),[Màn])
  draw.content((4.5,-3.6),[Khe – màn song song; $D >> a$, góc quan sát nhỏ. Hình không theo tỉ lệ.])
})

#let hinh-van-sang(do-rong: false) = vp-canvas(length:1.45cm,text-size:9pt,{
  for j in range(-140,141) {
    let xx=j/40
    let z=calc.pow(calc.cos(calc.pi*xx),2)
    draw.rect((xx - 0.014,0.15),(xx+0.014,0.85),fill:rgb((0.08+0.92*z)*100%,(0.12+0.88*z)*100%,(0.15+0.55*z)*100%),stroke:none)
  }
  draw.line((-3.7,0),(3.9,0),stroke:0.6pt,mark:head(black,size:0.7))
  for k in range(-3,4) {
    draw.line((k,-0.08),(k,0.08),stroke:0.7pt)
    tag((k,-0.1),if k==0 {[$O$]} else {[$#k i$]})
  }
  for k in range(-3,3) {draw.line((k+0.5,0.95),(k+0.5,1.1),stroke:0.6pt+cam)}
  tag((3.9,0),$x$,pos:"east")
  do-do(0,1,$i$,y:1.45)
  draw.content((0,-1),[Sáng: $x=k i$  •  Tối: $x=(k+1/2)i$])
  if do-rong {
    draw.line((-3.5,-0.2),(-3.5,1),stroke:1pt+cam)
    draw.line((3.5,-0.2),(3.5,1),stroke:1pt+cam)
    do-do(-3.5,3.5,[$L=7i$; hai mép là vân tối],y:-1.85)
  }
})

#let hinh-do-van() = vp-canvas(length:1.15cm,text-size:9pt,{
  for k in range(7) {
    draw.rect((k*1.6 - 0.07,0),(k*1.6+0.07,0.8),fill:xanh,stroke:none)
    tag((k*1.6,0.95),[S#(k+1)],pos:"north")
  }
  do-do(0,9.6,[$L=6i$: từ tâm sáng thứ 1 đến tâm sáng thứ 7],y:-0.6)
  draw.line((-0.4,-1.3),(10,-1.3),stroke:0.7pt)
  for j in range(49) {draw.line((j*0.2,-1.3),(j*0.2,-1.3-if calc.rem(j,8)==0 {0.28}else{0.12}),stroke:0.5pt)}
  draw.content((4.8,-2.1),[Đếm khoảng trước khi chia; đo nhiều khoảng để giảm sai số tương đối.])
})

#let hinh-phan-xa() = vp-canvas(length:1cm,text-size:9pt,{
  for (ox,s,title) in ((0,-1,[Đầu cố định: đảo dấu li độ]),(8,1,[Đầu tự do lí tưởng: giữ dấu])) {
    draw.content((ox+2.6,2.1),title)
    for (yy,amp,lab) in ((1,0.5,[Tới]),(-0.7,0.5*s,[Phản xạ])) {
      draw.line((ox,yy),(ox+5.2,yy),stroke:mo)
      plot(x=>amp*calc.exp(-calc.pow((x - 2.6)/0.55,2)),domain:(0,5.2),origin:(ox,yy),stroke:1.4pt+xanh)
      tag((ox,yy),lab,pos:"west")
      if yy>0 {draw.line((ox+3.6,yy+0.6),(ox+4.7,yy+0.6),mark:head(cam),stroke:0.8pt+cam)}
      else {draw.line((ox+2,yy - 0.75),(ox+0.9,yy - 0.75),mark:head(cam),stroke:0.8pt+cam)}
    }
    draw.line((ox+5.2,-1.3),(ox+5.2,1.6),stroke:if s==-1 {2pt}else{0.6pt})
    if s==1 {for y in (1,-0.7) {draw.circle((ox+5.2,y),radius:0.1,fill:white,stroke:0.8pt)}}
  }
})

#let hinh-song-dung(n:3, tu-do:false, nhan:true, dai:$ell$, cao:0.75) = vp-canvas(length:1.25cm,text-size:9pt,{
  let q=if tu-do {n - 0.5}else{n}
  draw.line((0,0),(10,0),stroke:mo)
  for (s,st) in ((1,1.6pt+xanh),(-1,(paint:cam,thickness:1pt,dash:"dashed"))) {
    plot(x=>s*cao*calc.sin(q*calc.pi*x/10),domain:(0,10),samples:150,stroke:st)
  }
  draw.line((0,-1.1),(0,1.1),stroke:2pt+luma(35%))
  draw.line((10,-1.1),(10,1.1),stroke:if tu-do {0.6pt}else{2pt+luma(35%)})
  let nodes=if tu-do {n}else{n+1}
  for k in range(nodes) {
    let xx=k*10/q
    dot((xx,0),radius:0.065)
    if nhan {tag((xx,-0.1),[N#k],pos:"south")}
  }
  for k in range(n) {
    let xx=(k+0.5)*10/q
    if nhan {tag((xx,cao+0.08),[B#(k+1)],pos:"north")}
  }
  if tu-do {draw.circle((10,cao*calc.sin(q*calc.pi)),radius:0.085,stroke:0.8pt,fill:white)}
  do-do(0,10,dai,y:-1.5)
  if nhan {do-do(0,5/q,[$lambda/4$],y:1.65)}
})

#let hinh-mode(tu-do:false) = vp-canvas(length:1cm,text-size:9pt,{
  for n in range(1,4) {
    let yy=-(n - 1)*1.65
    let q=if tu-do {n - 0.5}else{n}
    draw.line((0,yy),(8,yy),stroke:mo)
    for s in (-1,1) {plot(x=>s*0.48*calc.sin(q*calc.pi*x/8),domain:(0,8),origin:(0,yy),stroke:if s==1 {1.3pt+xanh}else{mo})}
    for k in range(if tu-do {n}else{n+1}) {dot((k*8/q,yy),radius:0.05)}
    draw.line((0,yy - 0.65),(0,yy+0.65),stroke:1.5pt)
    if not tu-do {draw.line((8,yy - 0.65),(8,yy+0.65),stroke:1.5pt)}
    draw.content((8.5,yy), if tu-do {[$n=#n$: $f=#(2*n - 1)f_1$]}else{[$n=#n$: $f=#n f_1$]},anchor:"west")
  }
  draw.content((4,-4.3),if tu-do {[Một đầu nút – một đầu bụng]}else{[Hai đầu là nút: $n$ chính là số bụng]})
})

#let hinh-bien-do() = vp-canvas(length:1cm,text-size:9pt,{
  axes(x:(0,12.6),y:(-0.2,2.3),x-label:$x$,y-label:$A(x)$)
  plot(x=>1.7*calc.abs(calc.sin(calc.pi*x/4)),domain:(0,12),samples:180,stroke:1.5pt+xanh)
  for (xx,lab) in ((0,[$0$]),(2,[$lambda/4$]),(4,[$lambda/2$]),(6,[$3lambda/4$]),(8,[$lambda$]),(10,[$5lambda/4$]),(12,[$3lambda/2$])) {
    draw.line((xx,0),(xx,-0.08),stroke:0.6pt)
    tag((xx,-0.15),lab)
  }
  draw.line((0,1.7),(12,1.7),stroke:mo)
  tag((0,1.7),$A_b$,pos:"west")
  draw.content((6,2.8),[Đường biên độ luôn không âm; gốc $x=0$ đặt tại một nút.])
})

#let hinh-ong-am() = vp-canvas(length:1cm,text-size:9pt,{
  for (ox,L,q,title) in ((0,2.2,0.5,[$ell_1$]),(6,6.6,1.5,[$ell_2$])) {
    // Ống nằm ngang, piston ở trái, miệng hở bên phải.
    draw.line((ox,0.7),(ox,0),(ox+L,0),stroke:1pt)
    draw.line((ox,0.7),(ox+L,0.7),stroke:1pt)
    draw.rect((ox - 0.15,-0.1),(ox+0.08,0.8),fill:luma(70%),stroke:0.7pt)
    for s in (-1,1) {plot(x=>s*0.7*calc.sin(q*calc.pi*x/L),domain:(0,L),origin:(ox,-1.5),stroke:if s==1 {1.2pt+xanh}else{mo})}
    dot((ox,-1.5),label:[N],pos:"west")
    tag((ox+L,-0.6),[B],pos:"north")
    do-do(ox,ox+L,title,y:-2.6)
    draw.content((ox+L+0.45,0.35),[Âm],anchor:"west")
  }
  draw.content((6,1.5),[Nguồn âm cùng tần số đặt gần miệng ống; dịch piston để tìm cộng hưởng.])
  draw.content((6,-3.5),[N, B là nút, bụng LI ĐỘ của không khí; đường cong biểu diễn li độ dọc.])
})
