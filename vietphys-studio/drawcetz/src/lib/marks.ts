import type { MarkSym, Vec } from '../types';
import { add, dist, mul, norm, sub } from './math';

export const MARK_OPTIONS: { value: MarkSym; label: string }[] = [
  { value: '>', label: 'Tam giác (khoa học)' },
  { value: 'stealth', label: 'Mũi tên lõm' },
  { value: '|', label: 'Vạch' },
  { value: 'o', label: 'Tròn' },
];

export function pathMeasure(pts: Vec[]) {
  const lengths = pts.slice(1).map((p, i) => dist(pts[i], p));
  const total = lengths.reduce((a, b) => a + b, 0);
  const at = (distance: number): { p: Vec; direction: Vec } => {
    let d = Math.max(0, Math.min(total, distance));
    for (let i = 0; i < lengths.length; i++) {
      if (lengths[i] < 1e-9) continue;
      if (d <= lengths[i] || i === lengths.length - 1) {
        const direction = norm(sub(pts[i + 1], pts[i]));
        return { p: add(pts[i], mul(direction, d)), direction };
      }
      d -= lengths[i];
    }
    return { p: pts[pts.length - 1] ?? [0, 0], direction: [1, 0] };
  };
  const trim = (start: number, end: number): Vec[] => {
    if (start + end >= total) return [];
    const result = [at(start).p];
    let d = 0;
    for (let i = 1; i < pts.length; i++) {
      d += lengths[i - 1];
      if (d > start && d < total - end) result.push(pts[i]);
    }
    result.push(at(total - end).p);
    return result;
  };
  return { total, at, trim };
}
