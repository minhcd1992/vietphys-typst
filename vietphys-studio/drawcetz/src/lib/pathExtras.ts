import type { Shape, SpringShape, Style, Vec } from '../types';

/** Parallel hatch lines clipped with the even-odd rule, including concave polygons. */
/** Gạch chéo bên trong nhiều vòng cùng lúc theo quy tắc even-odd (vòng ngoài + lỗ của hình ghép). */
export function hatchRings(rings: Vec[][], spacing: number, angle: number): [Vec, Vec][] {
  const all = rings.filter(r => r.length >= 3 && r.flat().every(Number.isFinite));
  if (!all.length || !Number.isFinite(spacing) || spacing <= 0 || !Number.isFinite(angle)) return [];
  const theta = angle * Math.PI / 180, u: Vec = [Math.cos(theta), Math.sin(theta)], n: Vec = [-u[1], u[0]];
  const dot = (p: Vec, q: Vec) => p[0] * q[0] + p[1] * q[1];
  const values = all.map(r => r.map(p => dot(p, n))), flat = values.flat(), lo = Math.min(...flat), hi = Math.max(...flat);
  const step = Math.max(spacing, (hi - lo) / 400), segments: [Vec, Vec][] = [];
  for (let v = Math.ceil(lo / step) * step; v < hi; v += step) {
    const hits: Vec[] = [];
    all.forEach((ring, k) => ring.forEach((a, j) => {
      const b = ring[(j + 1) % ring.length], va = values[k][j], vb = values[k][(j + 1) % ring.length];
      if ((va <= v && vb > v) || (vb <= v && va > v)) { const t = (v - va) / (vb - va); hits.push([a[0] + t * (b[0] - a[0]), a[1] + t * (b[1] - a[1])]); }
    }));
    hits.sort((a, b) => dot(a, u) - dot(b, u));
    for (let j = 0; j + 1 < hits.length; j += 2) segments.push([hits[j], hits[j + 1]]);
  }
  return segments;
}

export function hatchPolygon(polygon: Vec[], spacing = .16 / Math.SQRT2, angle = 45): [Vec, Vec][] {
  if (polygon.length < 3 || !polygon.flat().every(Number.isFinite) || !Number.isFinite(spacing) || spacing <= 0 || !Number.isFinite(angle)) return [];
  const theta = angle * Math.PI / 180, u: Vec = [Math.cos(theta), Math.sin(theta)], n: Vec = [-u[1], u[0]];
  const dot = (p: Vec, q: Vec) => p[0] * q[0] + p[1] * q[1];
  const values = polygon.map(p => dot(p, n)), lo = Math.min(...values), hi = Math.max(...values);
  const step = Math.max(spacing, (hi - lo) / 300), segments: [Vec, Vec][] = [];
  const first = Math.ceil(lo / step) * step;
  for (let i = 0; i <= 300; i++) {
    const v = first + i * step;
    if (v >= hi) break;
    const hits: Vec[] = [];
    polygon.forEach((a, j) => {
      const b = polygon[(j + 1) % polygon.length], va = values[j], vb = values[(j + 1) % values.length];
      if ((va <= v && vb > v) || (vb <= v && va > v)) {
        const t = (v - va) / (vb - va);
        hits.push([a[0] + t * (b[0] - a[0]), a[1] + t * (b[1] - a[1])]);
      }
    });
    hits.sort((a, b) => dot(a, u) - dot(b, u));
    for (let j = 0; j + 1 < hits.length; j += 2) segments.push([hits[j], hits[j + 1]]);
  }
  return segments;
}

/** Leads shrink proportionally if they would consume more than 90% of the span. */
export function springSpan(s: SpringShape): { a: Vec; b: Vec } {
  const dx = s.p2[0] - s.p1[0], dy = s.p2[1] - s.p1[1], length = Math.hypot(dx, dy);
  if (length < 1e-9) return { a: s.p1, b: s.p2 };
  const safe = (v: number | undefined) => Number.isFinite(v) ? Math.max(0, v!) : 0;
  const start = safe(s.leadStart), end = safe(s.leadEnd), factor = Math.min(1, length * .9 / (start + end || 1));
  return { a: [s.p1[0] + dx / length * start * factor, s.p1[1] + dy / length * start * factor],
    b: [s.p2[0] - dx / length * end * factor, s.p2[1] - dy / length * end * factor] };
}

export function pathBodyStyle(s: Shape): Style {
  return 'vectors' in s && s.vectors?.hidePath ? { ...s.style, stroke: null, markStart: null, markMid: null, markEnd: null } : s.style;
}
