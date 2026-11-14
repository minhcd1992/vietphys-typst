// Sơ đồ vector dựng trực tiếp bằng Typst/CeTZ. Kích thước vẽ là minh họa.
#import "@preview/cetz:0.5.2": canvas, draw
#import "ve-hinh.typ": r, nut, mui
#import "cong-cu.typ": chieu, mt, mau
#let dut = (thickness: 0.6pt, dash: "dashed")
#let cham(p, lab, dau: none) = {
  draw.circle(p, radius: 0.14, fill: white)
  if dau != none { draw.content(p,dau) }
  draw.content((p.at(0),p.at(1)-0.35),lab)
}
// Ống dây quấn trên lõi trụ nằm ngang (P4/4.1). Hai ống dùng cùng hàm nên cùng chiều quấn.
// Vòng xoắn bắt đầu ở đáy, nửa trước đi lên từ đáy lên đỉnh; dây ra ở đáy hai đầu ống.
#let _xoan(xs, n, p, a, truoc) = {
  let m = 24
  for k in range(2 * n) {
    if (calc.rem(k, 2) == 0) == truoc {
      let pts = range(m + 1).map(i => {
        let t = (k + i / m) * calc.pi
        (xs + p * t / (2 * calc.pi) + 0.07 * calc.sin(t), -a * calc.cos(t))
      })
      if truoc {
        draw.line(..pts, stroke: (paint: luma(40%), thickness: 2.8pt, cap: "round"))
        draw.line(..pts, stroke: (paint: luma(88%), thickness: 1.4pt, cap: "round"))
      } else {
        draw.line(..pts, stroke: (paint: luma(55%), thickness: 2.2pt, cap: "round"))
      }
    }
  }
}
#let _ong-day(xs, n: 6, p: 0.42, a: 0.62, h: 0.45) = {
  let xe = xs + n * p
  let (c0, c1) = (xs - 0.55, xe + 0.55)
  let than = rgb("dcbf9f")
  _xoan(xs, n, p, a, false)
  draw.circle((c0, 0), radius: (0.15, h), fill: than, stroke: 0.6pt)
  draw.rect((c0, -h), (c1, h), fill: than, stroke: none)
  draw.line((c0, h), (c1, h), stroke: 0.6pt)
  draw.line((c0, -h), (c1, -h), stroke: 0.6pt)
  draw.circle((c1, 0), radius: (0.15, h), fill: rgb("c39b78"), stroke: 0.6pt)
  _xoan(xs, n, p, a, true)
}
#let _dien-tro-rang-cua(a, b, w: 0.13) = {
  let (x0, x1, y) = (a.at(0), b.at(0), a.at(1))
  let m = (x0 + x1) / 2
  let pts = ((x0, y), (m - 0.45, y))
  for i in range(6) { pts.push((m - 0.45 + (i + 0.5) * 0.15, y + if calc.rem(i, 2) == 0 { w } else { -w })) }
  pts += ((m + 0.45, y), (x1, y))
  draw.line(..pts, stroke: 0.9pt + rgb("c0392b"))
}
// che-do: "de" (hình đề, khóa mở), "dong" (ngay sau khi đóng S), "mo" (ngay sau khi mở S).
// Hai ống quấn cùng chiều: đi dọc dây từ trái sang phải thì dây đi LÊN ở mặt trước, đi XUỐNG ở mặt sau.
#let _hai-ong-day(che-do: "de") = {
  import draw: *
  let dong = che-do == "dong"
  let day = 0.7pt + luma(25%)
  let yd = -2.1
  let (n, p) = (6, 0.42)
  // Ống sơ cấp: khóa S, pin (cực dương bên phải như hình gốc).
  let (s0, s1) = (0, n * p)
  _ong-day(s0)
  let ytk = -1.15
  line((s0, -0.62), (s0, ytk), stroke: day)
  if dong { line((s0, ytk), (s0, yd), stroke: 1pt + rgb("c0392b")) } else {
    line((s0, yd), (s0 - 0.48, ytk + 0.12), stroke: 1pt + rgb("c0392b"))
  }
  for y in (ytk, yd) { circle((s0, y), radius: 0.06, fill: white, stroke: 0.7pt + rgb("c0392b")) }
  content((s0 - 0.75, (ytk + yd) / 2), $S$)
  let xb = (s0 + s1) / 2
  line((s0, yd), (xb - 0.08, yd), stroke: day)
  line((xb + 0.08, yd), (s1, yd), (s1, -0.62), stroke: day)
  line((xb - 0.08, yd - 0.16), (xb - 0.08, yd + 0.16), stroke: 2pt + rgb("1e8449"))
  line((xb + 0.08, yd - 0.32), (xb + 0.08, yd + 0.32), stroke: 0.9pt + rgb("1e8449"))
  content((xb - 0.32, yd - 0.28), $-$); content((xb + 0.32, yd - 0.28), $+$)
  content((xb, yd - 0.62), $cal(E)$)
  // Ống thứ cấp: điện trở R.
  let (t0, t1) = (5.2, 5.2 + n * p)
  _ong-day(t0)
  line((t0, -0.62), (t0, yd), stroke: day)
  line((t1, -0.62), (t1, yd), stroke: day)
  _dien-tro-rang-cua((t0, yd), (t1, yd))
  content(((t0 + t1) / 2, yd - 0.45), $R$)
  if che-do != "de" {
    let (do, tim, xanh) = (mau.do, mau.tim, mau.xanh)
    // Điểm giữa mặt trước của vòng thứ j (tính từ 0) và góc của dây tại đó (đi lên theo chiều trái → phải).
    let truoc(x0, j) = (x0 + p * (j + 0.25) + 0.07, 0)
    let (len, xuong) = (84deg, 264deg)
    // Sơ cấp: dòng I1 vào ống ở đầu phải nên đi XUỐNG ở mặt trước các vòng; B1 hướng sang phải.
    chieu((s1, -1.35), 90deg, ten: if dong { $I_1$ } else { [$I_1$ giảm] }, vt: "east", c: do)
    for j in (1, 3, 5) { chieu(truoc(s0, j), xuong, c: do, l: 0.14) }
    mt((s0 - 0.35, 1.0), (t1 + 0.35, 1.0), c: xanh, w: 1.1pt)
    content(((s1 + t0) / 2, 1.28), text(fill: xanh, if dong { [$arrow(B)_1$ (đang tăng)] } else { [$arrow(B)_1$ (đang giảm)] }))
    // Thứ cấp: từ trường cảm ứng ngược chiều B1 khi đóng, cùng chiều B1 khi mở.
    let xm = (t0 + t1) / 2
    if dong {
      mt((t1 - 0.2, 1.55), (t0 + 0.2, 1.55), c: tim, w: 1.1pt)
      for j in (1, 3, 5) { chieu(truoc(t0, j), len, c: tim, l: 0.14) }
      chieu((t1, -1.35), -90deg, c: tim)
      chieu((t0, -1.35), 90deg, c: tim)
      chieu((xm + 0.85, yd), 180deg, c: tim)
      chieu((xm - 0.85, yd), 180deg, ten: $I_c$, vt: "north", c: tim)
    } else {
      mt((t0 + 0.2, 1.55), (t1 - 0.2, 1.55), c: tim, w: 1.1pt)
      for j in (1, 3, 5) { chieu(truoc(t0, j), xuong, c: tim, l: 0.14) }
      chieu((t1, -1.35), 90deg, c: tim)
      chieu((t0, -1.35), -90deg, c: tim)
      chieu((xm - 0.85, yd), 0deg, c: tim)
      chieu((xm + 0.85, yd), 0deg, ten: $I_c$, vt: "north", c: tim)
    }
    content((xm, 1.83), text(fill: tim, $arrow(B)_c$))
  }
}

#let ve(id) = canvas({
  import draw: *
  if id=="hai-ong-day" { _hai-ong-day() }
  else if id=="hai-ong-day-dong" { _hai-ong-day(che-do: "dong") }
  else if id=="hai-ong-day-mo" { _hai-ong-day(che-do: "mo") }
  else if id=="tam-giac" {
    line((0,0),(4,0),(2,3.464),close:true,stroke:dut)
    cham((0,0),[$2$ μC],dau:[$+$]);cham((4,0),[$-4$ μC],dau:[$-$]);cham((2,3.464),[$7$ μC],dau:[$+$])
    content((3.5,1.9),[$a=0.500$ m]);line((0,0),(5,0),mark:mui);line((0,0),(0,3),mark:mui)
    content((5.1,0),$x$);content((0,3.2),$y$)
  } else if id=="hai-ban" {
    line((0,0),(6,0),stroke:1.8pt);line((0,2),(6,2),stroke:1.8pt)
    for x in (1,2.5,4,5.5) {line((x,1.8),(x,0.2),mark:mui,stroke:0.6pt+gray)}
    content((6.4,1),$arrow(E)$)
    line((-1,1),(0.8,1),mark:mui);content((-0.6,1.35),$arrow(v)_0$)
    line(..range(61).map(i=>{let x=i/10; (x,1 + x*x/36)}),stroke:1.2pt+rgb("267587"))
    content((3,2.45),[$L=2.00$ cm]);content((3,-0.55),[$d=1.00$ cm; electron đi lên])
  } else if id=="thanh" {
    line((0,-0.3),(0,3.2),mark:mui);line((-0.3,0),(4.6,0),mark:mui)
    line((0,0),(0,2.5),stroke:3pt+rgb("267587"));content((-0.4,1.3),$Q$);content((-0.2,2.5),$a$,anchor:"east")
    cham((3.6,0),$-q$);content((4.7,0),$x$);content((0,3.4),$y$)
    line((0,1.6),(3.6,0),stroke:dut);content((0.2,1.6),$dif q$,anchor:"west")
  } else if id=="hai-cau" {
    line((-1.6,0),(0,3),(1.6,0));line((0,3),(0,-0.2),stroke:dut)
    cham((-1.6,0),$q_1$);cham((1.6,0),$q_2$)
    content((-1.1,1.6),$L$);content((1.1,1.6),$L$);content((-0.25,2),$theta$);content((0.25,2),$theta$)
  } else if id=="cau-hoc" {
    circle((0,0),radius:2,fill:rgb("eaf3f6"));circle((0.7,0.3),radius:0.9,fill:white)
    line((0,0),(0.7,0.3),mark:mui);content((0.25,0.35),$arrow(a)$)
    content((-0.2,-0.2),$O$);content((0.8,0.1),$O'$);content((-1,1),$rho$)
  } else if id=="vong" {
    circle((0,0),radius:1.5);circle((0,0),radius:0.035,fill:black)
    line((0,0),(1.2,0.9));content((0.45,0.6),$R$)
    line((0,0),(4,0),stroke:dut);nut((3.6,0),$P$);content((2.4,-0.3),$z$)
    content((0,-2),[Sơ đồ các khoảng cách: trục thực vuông góc mặt vòng])
  } else if id=="tu-song-song" {
    rect((0,0),(2,1.6),fill:rgb("fff0c2"),stroke:none);rect((2,0),(4,1.6),fill:rgb("e4f1f7"),stroke:none)
    line((0,0),(4,0),stroke:2pt);line((0,1.6),(4,1.6),stroke:2pt)
    content((1,0.8),$kappa_1$);content((3,0.8),$kappa_2$);content((1,-0.4),$A/2$);content((3,-0.4),$A/2$);content((4.4,0.8),$d$)
  } else if id=="tu-cau" {
    circle((0,0),radius:2,fill:rgb("e4f1f7"));circle((0,0),radius:1.35,fill:rgb("fff0c2"));circle((0,0),radius:0.65,fill:luma(92%))
    line((0,0),(2,0),stroke:dut);content((0.45,-0.2),$a$);content((1.1,-0.2),$b$);content((1.8,-0.2),$c$)
    content((0,0.95),$kappa_1$);content((0,1.65),$kappa_2$)
  } else if id=="hai-day" {
    line((-1.5,0),(6.2,0));cham((0,0),$A$,dau:[$dot$]);cham((4,0),$B$,dau:[$times$]);content((0,0.55),$I_1$);content((4,0.55),$I_2$)
    for (x,lab) in ((-1,$M_1$),(1.6,$M_2$),(5.2,$M_3$)) {nut((x,0),lab)}
    content((2,-0.9),[$A B=10$ cm])
  } else if id=="hinh-thang" {
    line((-2,0),(-1,1),(1,1),(2,0),close:true,stroke:1.1pt)
    line((-1,1),(0,2),(1,1),stroke:dut);nut((0,2),$A$)
    line((-0.4,1),(0.4,1),mark:mui);line((0.4,0),(-0.4,0),mark:mui)
    line((0,2),(2,2),stroke:dut);line((1.6,1),(1.6,2));content((1.85,1.5),$b$);content((0,0.7),$l$);content((0,-0.3),$2l$)
  } else if id=="khung-khuyet" {
    line((0,4),(0,0),(4,0),(4,2),(2,2),(2,4),close:true)
    line((2,4),(4,4),(4,2),stroke:dut);nut((4,4),$P$)
    line((0.3,3),(0.3,2),mark:mui);content((0.65,2.5),$I$)
    content((-0.3,2),$2a$);content((1,4.35),$a$);content((3,4.35),$a$);content((4.4,1),$a$)
  } else if id=="dai-tu" {
    line((0,-0.3),(0,3.3),stroke:dut);line((4,-0.3),(4,3.3),stroke:dut)
    line((0,2.5),(1,2.5),mark:mui);content((0.8,2.9),$arrow(v)_0$)
    content((2,1.5),[$times$ $arrow(B)$]);line((0,-0.5),(4,-0.5));content((2,-0.8),$d$)
  } else if id=="rl-ngat" {
    line((0,0),(0,3));line((4,0),(4,2));r((0,0),(4,0),$R_1$);r((0,1.5),(2,1.5),$R$)
    line((2,1.5),(2.3,1.5));line((3.7,1.5),(4,1.5))
    line(..range(101).map(i=>{let t=i/100; (2.3+1.4*t,1.5+0.14*calc.sin(t*8*180deg))}));content((3,1.9),$L$)
    line((0,3),(1.5,3));line((2.5,3),(4,3));content((2,3),$U$);r((4,2),(4,3),$K$,kind:"k");nut((0,1.5),$A$);nut((4,1.5),$B$)
  }
})
