// Khung biến đổi kiểu phần mềm vẽ: co giãn theo 8 tay nắm, xoay quanh tâm, lật; áp cho mọi loại hình.
import type { Shape, Vec } from '../types';
import { mapShape, shapeBBox, isLocked, type Ctx } from './geometry';

export interface Box { x0: number; y0: number; x1: number; y1: number }

/** Khung bao của nhiều hình (đơn vị toán). */
export function selectionBox(shapes: Shape[], ctx: Ctx): Box | null {
  let b: Box | null = null;
  for (const s of shapes) {
    let r: Box | null = null;
    try { r = shapeBBox(s, ctx) as Box | null; } catch { r = null; }
    if (!r || ![r.x0, r.y0, r.x1, r.y1].every(Number.isFinite)) continue;
    b = b ? { x0: Math.min(b.x0, r.x0), y0: Math.min(b.y0, r.y0), x1: Math.max(b.x1, r.x1), y1: Math.max(b.y1, r.y1) } : { ...r };
  }
  return b;
}

/** Ma trận afin [a, b, c, d, e, f]: p -> (a·x + c·y + e, b·x + d·y + f). */
export type Affine = [number, number, number, number, number, number];
export const applyAffine = (m: Affine, p: Vec): Vec => [m[0] * p[0] + m[2] * p[1] + m[4], m[1] * p[0] + m[3] * p[1] + m[5]];
export const scaleAbout = (c: Vec, sx: number, sy: number): Affine => [sx, 0, 0, sy, c[0] * (1 - sx), c[1] * (1 - sy)];
export const rotateAbout = (c: Vec, deg: number): Affine => {
  const t = deg * Math.PI / 180, cs = Math.cos(t), sn = Math.sin(t);
  return [cs, sn, -sn, cs, c[0] - cs * c[0] + sn * c[1], c[1] - sn * c[0] - cs * c[1]];
};

const r6 = (v: number) => Number(v.toFixed(6));
/** Biến đổi một hình theo ma trận afin. Phép quay + phóng đều thì chính xác cho mọi loại; co giãn không đều thì
 *  chính xác cho đường, đa giác, chữ nhật, elip không xoay, hình ghép; ký hiệu và chữ phóng theo trung bình nhân. */
export function transformShape(s: Shape, m: Affine): Shape {
  if (isLocked(s)) return s;
  const fn = (p: Vec): Vec => { const q = applyAffine(m, p); return [r6(q[0]), r6(q[1])]; };
  const sx = Math.hypot(m[0], m[1]), sy = Math.hypot(m[2], m[3]), det = m[0] * m[3] - m[1] * m[2];
  const rot = Math.atan2(m[1], m[0]) * 180 / Math.PI;
  const uniform = Math.abs(sx - sy) < 1e-6 && det > 0;
  if (uniform) return mapShape(s, fn, sx, rot);
  const mean = Math.sqrt(Math.abs(det));
  const axisAligned = Math.abs(m[1]) < 1e-9 && Math.abs(m[2]) < 1e-9;
  if (axisAligned && s.kind === 'circle' && !s.rotation) {
    const moved = mapShape(s, fn, 1, 0) as Extract<Shape, { kind: 'circle' }>;
    return { ...moved, rx: Number((s.rx * Math.abs(m[0])).toFixed(4)), ry: Number((s.ry * Math.abs(m[3])).toFixed(4)) };
  }
  if (axisAligned && s.kind === 'rect') return mapShape(s, fn, mean, 0);
  if (s.kind === 'stencil' && det < 0) {
    // Lật ký hiệu: lật ngang trong hệ của ký hiệu; lật theo trục ngang của khung = lật ngang + quay 180°.
    const moved = mapShape(s, fn, mean, 0) as Extract<Shape, { kind: 'stencil' }>;
    const vertical = Math.abs(m[0]) > 0 && m[3] < 0 && m[0] > 0;
    return { ...moved, flip: !s.flip, rot: ((vertical ? 180 - s.rot : -s.rot) % 360 + 360) % 360 };
  }
  return mapShape(s, fn, mean, det < 0 ? 0 : rot);
}

/** 8 tay nắm co giãn (theo thứ tự góc/cạnh) + tay nắm xoay phía trên. */
export type GripKey = 'nw' | 'n' | 'ne' | 'e' | 'se' | 's' | 'sw' | 'w' | 'rot';
export function grips(b: Box): { key: GripKey; p: Vec }[] {
  const cx = (b.x0 + b.x1) / 2, cy = (b.y0 + b.y1) / 2;
  return [
    { key: 'nw', p: [b.x0, b.y1] }, { key: 'n', p: [cx, b.y1] }, { key: 'ne', p: [b.x1, b.y1] }, { key: 'e', p: [b.x1, cy] },
    { key: 'se', p: [b.x1, b.y0] }, { key: 's', p: [cx, b.y0] }, { key: 'sw', p: [b.x0, b.y0] }, { key: 'w', p: [b.x0, cy] },
  ];
}
/** Điểm cố định khi kéo một tay nắm (góc/cạnh đối diện), hoặc tâm khi giữ Alt. */
export function gripAnchor(b: Box, key: GripKey, fromCenter: boolean): Vec {
  if (fromCenter) return [(b.x0 + b.x1) / 2, (b.y0 + b.y1) / 2];
  const x = key.includes('w') ? b.x1 : key.includes('e') ? b.x0 : (b.x0 + b.x1) / 2;
  const y = key.includes('n') ? b.y0 : key.includes('s') ? b.y1 : (b.y0 + b.y1) / 2;
  return [x, y];
}
/** Ma trận co giãn khi kéo tay nắm `key` từ điểm start tới p. Shift: giữ tỉ lệ. */
export function gripScale(b: Box, key: GripKey, start: Vec, p: Vec, keepRatio: boolean, fromCenter: boolean): Affine {
  const a = gripAnchor(b, key, fromCenter);
  const fx = key.includes('e') || key.includes('w'), fy = key.includes('n') || key.includes('s');
  const ratio = (cur: number, orig: number) => (Math.abs(orig) < 1e-9 ? 1 : cur / orig);
  let sx = fx ? ratio(p[0] - a[0], start[0] - a[0]) : 1;
  let sy = fy ? ratio(p[1] - a[1], start[1] - a[1]) : 1;
  if (keepRatio) {
    if (fx && fy) { const k = Math.abs(sx) > Math.abs(sy) ? sx : sy; sx = Math.sign(sx || 1) * Math.abs(k); sy = Math.sign(sy || 1) * Math.abs(k); }
    else if (fx) sy = Math.abs(sx); else if (fy) sx = Math.abs(sy);
  }
  const clamp = (v: number) => (Math.abs(v) < 0.02 ? (v < 0 ? -0.02 : 0.02) : v);
  return scaleAbout(a, clamp(sx), clamp(sy));
}
