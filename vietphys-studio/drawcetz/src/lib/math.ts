import type { Anchor, Vec } from '../types';

// ── Clean number formatting (mandatory for all CeTZ output) ───────────
export const fmt = (n: number): number => {
  const v = Number(n.toFixed(2));
  return Object.is(v, -0) ? 0 : v;
};
export const fs = (n: number): string => String(fmt(n));
export const fpt = (p: Vec): string => `(${fs(p[0])}, ${fs(p[1])})`;

/** Higher-precision formatting for expression constants (keeps up to 6 decimals). */
export const fnum = (n: number): string => {
  const v = Number(n.toFixed(6));
  return String(Object.is(v, -0) ? 0 : v);
};

// ── Vector helpers ───────────────────────────────────────────────────
export const add = (a: Vec, b: Vec): Vec => [a[0] + b[0], a[1] + b[1]];
export const sub = (a: Vec, b: Vec): Vec => [a[0] - b[0], a[1] - b[1]];
export const mul = (a: Vec, s: number): Vec => [a[0] * s, a[1] * s];
export const dot = (a: Vec, b: Vec): number => a[0] * b[0] + a[1] * b[1];
export const cross = (a: Vec, b: Vec): number => a[0] * b[1] - a[1] * b[0];
export const len = (a: Vec): number => Math.hypot(a[0], a[1]);
export const dist = (a: Vec, b: Vec): number => Math.hypot(a[0] - b[0], a[1] - b[1]);
export const lerp = (a: Vec, b: Vec, t: number): Vec => [a[0] + (b[0] - a[0]) * t, a[1] + (b[1] - a[1]) * t];
export const mid = (a: Vec, b: Vec): Vec => lerp(a, b, 0.5);
export const norm = (a: Vec): Vec => {
  const l = len(a);
  return l < 1e-12 ? [1, 0] : [a[0] / l, a[1] / l];
};
export const perp = (a: Vec): Vec => [-a[1], a[0]];
export const rot = (a: Vec, deg: number, c: Vec = [0, 0]): Vec => {
  const r = (deg * Math.PI) / 180;
  const x = a[0] - c[0];
  const y = a[1] - c[1];
  return [c[0] + x * Math.cos(r) - y * Math.sin(r), c[1] + x * Math.sin(r) + y * Math.cos(r)];
};
export const polar = (c: Vec, r: number, deg: number): Vec => [
  c[0] + r * Math.cos((deg * Math.PI) / 180),
  c[1] + r * Math.sin((deg * Math.PI) / 180),
];
export const angleDeg = (from: Vec, to: Vec): number =>
  (Math.atan2(to[1] - from[1], to[0] - from[0]) * 180) / Math.PI;

export const roundTo = (v: number, step: number): number => Number((Math.round(v / step) * step).toFixed(6));
export const clamp = (v: number, a: number, b: number): number => Math.min(b, Math.max(a, v));

export function distToSegment(p: Vec, a: Vec, b: Vec): number {
  const ab = sub(b, a);
  const l2 = dot(ab, ab);
  if (l2 < 1e-18) return dist(p, a);
  const t = clamp(dot(sub(p, a), ab) / l2, 0, 1);
  return dist(p, lerp(a, b, t));
}

export function distToPolyline(p: Vec, pts: Vec[], closed = false): number {
  let d = Infinity;
  for (let i = 0; i < pts.length - 1; i++) d = Math.min(d, distToSegment(p, pts[i], pts[i + 1]));
  if (closed && pts.length > 2) d = Math.min(d, distToSegment(p, pts[pts.length - 1], pts[0]));
  if (pts.length === 1) d = dist(p, pts[0]);
  return d;
}

export function pointInPolygon(p: Vec, poly: Vec[]): boolean {
  let inside = false;
  for (let i = 0, j = poly.length - 1; i < poly.length; j = i++) {
    const [xi, yi] = poly[i];
    const [xj, yj] = poly[j];
    if (yi > p[1] !== yj > p[1] && p[0] < ((xj - xi) * (p[1] - yi)) / (yj - yi) + xi) inside = !inside;
  }
  return inside;
}

/** Proper segment intersection (returns point or null). */
export function segIntersect(a: Vec, b: Vec, c: Vec, d: Vec): Vec | null {
  const r = sub(b, a);
  const s = sub(d, c);
  const den = cross(r, s);
  if (Math.abs(den) < 1e-14) return null;
  const t = cross(sub(c, a), s) / den;
  const u = cross(sub(c, a), r) / den;
  if (t < -1e-9 || t > 1 + 1e-9 || u < -1e-9 || u > 1 + 1e-9) return null;
  return [a[0] + t * r[0], a[1] + t * r[1]];
}

export interface BBox {
  x0: number;
  y0: number;
  x1: number;
  y1: number;
}
export function bboxOf(pts: Vec[]): BBox | null {
  if (!pts.length) return null;
  let x0 = Infinity,
    y0 = Infinity,
    x1 = -Infinity,
    y1 = -Infinity;
  for (const [x, y] of pts) {
    if (!Number.isFinite(x) || !Number.isFinite(y)) continue;
    if (x < x0) x0 = x;
    if (y < y0) y0 = y;
    if (x > x1) x1 = x;
    if (y > y1) y1 = y;
  }
  if (x0 === Infinity) return null;
  return { x0, y0, x1, y1 };
}
export function bboxUnion(a: BBox | null, b: BBox | null): BBox | null {
  if (!a) return b;
  if (!b) return a;
  return { x0: Math.min(a.x0, b.x0), y0: Math.min(a.y0, b.y0), x1: Math.max(a.x1, b.x1), y1: Math.max(a.y1, b.y1) };
}
export const bboxOverlap = (a: BBox, b: BBox, eps = 1e-9) =>
  a.x0 <= b.x1 + eps && b.x0 <= a.x1 + eps && a.y0 <= b.y1 + eps && b.y0 <= a.y1 + eps;

// ── CeTZ anchor inference (inverse of TikZ!) ────────────────────────
// The anchor is the point of the label box that is glued to (x, y).
// Label direction (from point to label) → anchor on the opposite side of the box.
const DIR_ANCHORS: Anchor[] = [
  'west', // label to the right   (0°)
  'south-west', // label upper-right (45°)
  'south', // label above        (90°)
  'south-east', // label upper-left  (135°)
  'east', // label to the left   (180°)
  'north-east', // label lower-left  (225°)
  'north', // label below        (270°)
  'north-west', // label lower-right (315°)
];

/** atan2(labelY - pointY, labelX - pointX) → CeTZ anchor. */
export function anchorFromDelta(dx: number, dy: number): Anchor {
  if (Math.abs(dx) < 1e-9 && Math.abs(dy) < 1e-9) return 'center';
  let a = (Math.atan2(dy, dx) * 180) / Math.PI;
  if (a < 0) a += 360;
  const idx = Math.round(a / 45) % 8;
  return DIR_ANCHORS[idx];
}

/** Unit position of the anchor on the box: west → (-1,0), north → (0,1)… */
export function anchorUnit(a: Anchor): Vec {
  switch (a) {
    case 'north':
      return [0, 1];
    case 'south':
      return [0, -1];
    case 'east':
      return [1, 0];
    case 'west':
      return [-1, 0];
    case 'north-east':
      return [1, 1];
    case 'north-west':
      return [-1, 1];
    case 'south-east':
      return [1, -1];
    case 'south-west':
      return [-1, -1];
    default:
      return [0, 0];
  }
}

export const ANCHORS: Anchor[] = [
  'center',
  'north',
  'south',
  'east',
  'west',
  'north-east',
  'north-west',
  'south-east',
  'south-west',
];

let idCounter = 0;
export const uid = (prefix = 's'): string =>
  `${prefix}${Date.now().toString(36)}${(idCounter++).toString(36)}${Math.random().toString(36).slice(2, 5)}`;
