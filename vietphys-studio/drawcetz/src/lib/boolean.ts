// Ghép hình kiểu phần mềm vẽ: hợp (union), trừ (subtract), giao (intersect), loại trừ (xor) các hình kín.
// Hình kín bất kì (chữ nhật, tròn, elip, đa giác, đường cong đóng, ký hiệu, hình ghép…) được lấy theo đường viền
// đã lấy mẫu của nó, ghép bằng polygon-clipping, kết quả là một hình `compound` (có thể có lỗ).
import polygonClipping, { type MultiPolygon, type Polygon } from 'polygon-clipping';
import type { CompoundShape, Shape, Vec } from '../types';
import { shapePrims, type Ctx } from './geometry';
import { uid } from './math';

export type BoolOp = 'union' | 'subtract' | 'intersect' | 'xor';
export const BOOL_OPS: [BoolOp, string, string][] = [
  ['union', 'Hợp', 'Gộp các hình thành một hình'],
  ['subtract', 'Trừ', 'Lấy hình dưới cùng trừ đi các hình nằm trên nó'],
  ['intersect', 'Giao', 'Chỉ giữ phần chung của các hình'],
  ['xor', 'Loại trừ', 'Giữ phần không chồng lên nhau'],
];

const ring = (pts: Vec[]): [number, number][] => {
  const r = pts.map(p => [p[0], p[1]] as [number, number]);
  if (r.length && (r[0][0] !== r.at(-1)![0] || r[0][1] !== r.at(-1)![1])) r.push([r[0][0], r[0][1]]);
  return r;
};

/** Đa giác (các vòng) của một hình kín; null nếu hình không kín. */
export function shapePolygons(s: Shape, ctx: Ctx): MultiPolygon | null {
  if (s.kind === 'compound') return s.polys.map(p => p.map(ring)) as MultiPolygon;
  const paths = shapePrims(s, ctx).filter((p): p is Extract<ReturnType<typeof shapePrims>[number], { t: 'path' }> => p.t === 'path' && p.closed && !p.deco && p.pts.length > 2);
  if (!paths.length) return null;
  // Nhiều vòng kín trong một hình: hợp lại (vd ký hiệu gồm nhiều mảnh).
  const polys = paths.map(p => [ring(p.pts), ...(p.holes ?? []).map(ring)] as Polygon);
  return polys.length === 1 ? [polys[0]] : polygonClipping.union(polys[0], ...polys.slice(1));
}
export const isClosedShape = (s: Shape, ctx: Ctx) => { try { return !!shapePolygons(s, ctx); } catch { return false; } };

/** Ghép các hình theo thứ tự vẽ (hình đầu là hình dưới cùng). Trả về hình ghép, giữ kiểu nét/nền của hình dưới cùng. */
export function combineShapes(shapes: Shape[], op: BoolOp, ctx: Ctx): CompoundShape | null {
  const polys = shapes.map(s => shapePolygons(s, ctx)).filter((p): p is MultiPolygon => !!p && p.length > 0);
  if (polys.length < (op === 'union' ? 1 : 2)) return null;
  const [first, ...rest] = polys;
  const out = op === 'union' ? polygonClipping.union(first, ...rest)
    : op === 'subtract' ? polygonClipping.difference(first, ...rest)
    : op === 'intersect' ? polygonClipping.intersection(first, ...rest)
    : polygonClipping.xor(first, ...rest);
  const base = shapes[0];
  const clean = out.map(poly => poly.map(r => {
    const pts = r.map(([x, y]) => [Number(x.toFixed(4)), Number(y.toFixed(4))] as Vec);
    return pts.length > 1 && pts[0][0] === pts.at(-1)![0] && pts[0][1] === pts.at(-1)![1] ? pts.slice(0, -1) : pts;
  }).filter(r => r.length > 2)).filter(p => p.length);
  return {
    id: uid('ghep'), kind: 'compound', polys: clean,
    style: { ...base.style, fill: base.style.fill ?? (op === 'union' ? null : '#cbd5e1'), fillOpacity: base.style.fill ? base.style.fillOpacity : 1, markStart: null, markMid: null, markEnd: null },
    ...(base.group ? { group: base.group } : {}),
  };
}
