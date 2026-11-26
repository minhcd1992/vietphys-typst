// Nét bút tay → hình học: làm gọn nét, và nhận dạng đoạn thẳng, tròn, elip, tam giác, chữ nhật, đa giác.
export type Vec = [number, number];

const dist = (a: Vec, b: Vec) => Math.hypot(a[0] - b[0], a[1] - b[1]);
function segDist(p: Vec, a: Vec, b: Vec): number {
  const dx = b[0] - a[0], dy = b[1] - a[1], l2 = dx * dx + dy * dy;
  const t = l2 ? Math.max(0, Math.min(1, ((p[0] - a[0]) * dx + (p[1] - a[1]) * dy) / l2)) : 0;
  return dist(p, [a[0] + t * dx, a[1] + t * dy]);
}
// Ramer–Douglas–Peucker
export function simplify(pts: Vec[], eps: number): Vec[] {
  if (pts.length < 3) return pts;
  let k = 0, max = 0;
  for (let i = 1; i < pts.length - 1; i++) { const d = segDist(pts[i], pts[0], pts[pts.length - 1]); if (d > max) { max = d; k = i; } }
  if (max <= eps) return [pts[0], pts[pts.length - 1]];
  return [...simplify(pts.slice(0, k + 1), eps).slice(0, -1), ...simplify(pts.slice(k), eps)];
}
// Trung bình trượt: khử rung tay.
export function smooth(pts: Vec[]): Vec[] {
  if (pts.length < 5) return pts;
  return pts.map((p, i) => {
    if (i < 2 || i > pts.length - 3) return p;
    let x = 0, y = 0;
    for (let k = -2; k <= 2; k++) { x += pts[i + k][0]; y += pts[i + k][1]; }
    return [x / 5, y / 5];
  });
}
// Lấy lại điểm cách đều theo chiều dài: đường cong Catmull qua các điểm đều nhau mới mượt.
function resample(pts: Vec[], step: number): Vec[] {
  const out: Vec[] = [pts[0]];
  let rest = step;
  for (let i = 1; i < pts.length; i++) {
    let a = pts[i - 1];
    let d = dist(a, pts[i]);
    while (d >= rest) { const t = rest / d; a = [a[0] + (pts[i][0] - a[0]) * t, a[1] + (pts[i][1] - a[1]) * t]; out.push(a); d -= rest; rest = step; }
    rest -= d;
  }
  const last = pts[pts.length - 1];
  if (dist(out[out.length - 1], last) > step * 0.4) out.push(last); else out[out.length - 1] = last;
  return out;
}
const r2 = (v: number) => Math.round(v * 100) / 100;
const round = (p: Vec, step: number): Vec => [r2(Math.round(p[0] / step) * step), r2(Math.round(p[1] / step) * step)];

export type Stroke =
  | { kind: 'polyline'; pts: Vec[]; closed: boolean }
  | { kind: 'catmull'; pts: Vec[]; closed: boolean }
  | { kind: 'circle'; c: Vec; rx: number; ry: number }
  | { kind: 'rect'; a: Vec; b: Vec };

export function strokeToShape(raw: Vec[], recognize: boolean, grid: number): Stroke | null {
  if (raw.length < 2) return null;
  const pts = smooth(raw);
  let length = 0;
  for (let i = 1; i < pts.length; i++) length += dist(pts[i - 1], pts[i]);
  const xs = pts.map((p) => p[0]), ys = pts.map((p) => p[1]);
  const x0 = Math.min(...xs), x1 = Math.max(...xs), y0 = Math.min(...ys), y1 = Math.max(...ys);
  const diag = Math.hypot(x1 - x0, y1 - y0);
  if (diag < 0.08) return null;
  const first = pts[0], last = pts[pts.length - 1];
  const closed = dist(first, last) < Math.max(0.22 * diag, 0.15) && length > 1.8 * diag;
  const free = (): Stroke => ({ kind: 'catmull', pts: resample(smooth(smooth(closed ? [...pts, pts[0]] : pts)), Math.max(0.1, Math.min(0.35, length / 24))).slice(0, closed ? -1 : undefined).map((p): Vec => [r2(p[0]), r2(p[1])]), closed });
  if (!recognize) return free();

  const step = grid > 0 ? Math.min(grid, 0.25) : 0.1;
  if (!closed) {
    // Gần thẳng → đoạn thẳng; gần ngang/dọc thì nắn cho ngang/dọc hẳn.
    const off = Math.max(...pts.map((p) => segDist(p, first, last)));
    if (off < 0.07 * dist(first, last)) {
      const a = round(first, step);
      let b = round(last, step);
      const ang = Math.abs((Math.atan2(last[1] - first[1], last[0] - first[0]) * 180) / Math.PI);
      if (ang < 6 || ang > 174) b = [b[0], a[1]];
      else if (Math.abs(ang - 90) < 6) b = [a[0], b[1]];
      return dist(a, b) < 0.05 ? null : { kind: 'polyline', pts: [a, b], closed: false };
    }
    // Vài góc nhọn rõ → đường gấp khúc.
    const c = simplify(pts, 0.05 * diag);
    if (c.length <= 5 && c.length >= 3) {
      let sharp = true;
      for (let i = 1; i < c.length - 1; i++) {
        const u: Vec = [c[i][0] - c[i - 1][0], c[i][1] - c[i - 1][1]], v: Vec = [c[i + 1][0] - c[i][0], c[i + 1][1] - c[i][1]];
        const turn = Math.abs((Math.atan2(u[0] * v[1] - u[1] * v[0], u[0] * v[0] + u[1] * v[1]) * 180) / Math.PI);
        if (turn < 50) sharp = false;
      }
      const tight = Math.max(...pts.map((p) => Math.min(...c.slice(1).map((q, i) => segDist(p, c[i], q))))) < 0.035 * diag;
      if (sharp && tight) return { kind: 'polyline', pts: c.map((p) => round(p, step)), closed: false };
    }
    return free();
  }

  // Nét khép kín: so độ khớp với elip trước.
  const cx = (x0 + x1) / 2, cy = (y0 + y1) / 2, rx = (x1 - x0) / 2, ry = (y1 - y0) / 2;
  const radii = pts.map((p) => Math.hypot((p[0] - cx) / rx, (p[1] - cy) / ry));
  const rms = Math.sqrt(radii.reduce((s, v) => s + (v - 1) ** 2, 0) / radii.length);
  if (rms < 0.075) {
    const c = round([cx, cy], step);
    if (Math.abs(rx - ry) < 0.16 * Math.max(rx, ry)) { const r = Math.max(step, r2(Math.round((rx + ry) / 2 / step) * step)); return { kind: 'circle', c, rx: r, ry: r }; }
    return { kind: 'circle', c, rx: r2(Math.max(step, Math.round(rx / step) * step)), ry: r2(Math.max(step, Math.round(ry / step) * step)) };
  }
  // Đa giác: bắt đầu từ điểm xa tâm nhất để góc không rơi vào giữa cạnh.
  let far = 0;
  pts.forEach((p, i) => { if (dist(p, [cx, cy]) > dist(pts[far], [cx, cy])) far = i; });
  const loop = [...pts.slice(far), ...pts.slice(1, far + 1)];
  let c = simplify(loop, 0.09 * diag);
  if (c.length > 1 && dist(c[0], c[c.length - 1]) < 0.25 * diag) c = c.slice(0, -1);
  if (c.length >= 3 && c.length <= 7) {
    const off = Math.max(...pts.map((p) => Math.min(...c.map((q, i) => segDist(p, q, c[(i + 1) % c.length])))));
    if (off < 0.1 * diag) {
      if (c.length === 4 && c.every((p) => Math.min(Math.abs(p[0] - x0), Math.abs(p[0] - x1)) < 0.12 * (x1 - x0) && Math.min(Math.abs(p[1] - y0), Math.abs(p[1] - y1)) < 0.14 * (y1 - y0))) {
        return { kind: 'rect', a: round([x0, y0], step), b: round([x1, y1], step) };
      }
      return { kind: 'polyline', pts: c.map((p) => round(p, step)), closed: true };
    }
  }
  return free();
}
