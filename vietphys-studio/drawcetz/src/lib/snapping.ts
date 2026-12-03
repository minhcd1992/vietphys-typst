import type { CanvasConfig, Shape, Vec } from '../types';
import { dist, fmt, segIntersect } from './math';
import { shapeKeyPoints, snapPaths, type Ctx, type KeyPoint } from './geometry';

export interface SnapResult {
  p: Vec;
  snapped: boolean;
  priority: 1 | 2 | 3 | 0;
  kind?: string;
  label?: string;
  guideLines: [Vec, Vec][];
  guidePoint?: Vec;
}

const KIND_NAMES: Record<string, string> = {
  intersection: 'Giao điểm',
  extremum: 'Cực trị',
  root: 'Nghiệm / Trục',
  endpoint: 'Đầu mút / Đỉnh',
  center: 'Tâm',
  midpoint: 'Trung điểm',
  axis: 'Hình chiếu trục',
  grid: 'Lưới',
};

/**
 * Snap a scalar value to the nearest clean multiple of step without floating-point artifacts.
 * e.g. step = 1.0 -> 0, 1, 2, 3 (pure integers)
 *      step = 0.5 -> 0, 0.5, 1, 1.5, 2
 *      step = 0.2 -> 0, 0.2, 0.4, 0.6, 0.8
 *      step = 0.1 -> 0, 0.1, 0.2, 0.3
 */
export function snapToGridStep(val: number, step: number): number {
  if (step <= 0) return fmt(val);
  const rounded = Math.round(val / step) * step;
  const decimals = step >= 1 ? 0 : step >= 0.1 ? 2 : 4;
  const res = Number(rounded.toFixed(decimals));
  return Object.is(res, -0) ? 0 : res;
}

/** Compute all pairwise intersections between polylines in the scene */
export function computeIntersections(shapes: Shape[], ctx: Ctx): Vec[] {
  const allPaths: Vec[][] = [];
  for (const s of shapes) {
    if (s.kind === 'text' || s.kind === 'image' || s.kind === 'node') continue;
    const paths = snapPaths(s, ctx);
    for (const p of paths) {
      if (p.pts.length >= 2) {
        allPaths.push(p.closed ? [...p.pts, p.pts[0]] : p.pts);
      }
    }
  }

  const hits: Vec[] = [];
  const count = allPaths.length;
  for (let i = 0; i < count; i++) {
    const p1 = allPaths[i];
    for (let j = i + 1; j < count; j++) {
      const p2 = allPaths[j];
      for (let a = 0; a < p1.length - 1; a++) {
        for (let b = 0; b < p2.length - 1; b++) {
          const pt = segIntersect(p1[a], p1[a + 1], p2[b], p2[b + 1]);
          if (pt) hits.push(pt);
        }
      }
    }
  }
  return hits;
}

/**
 * Core Magnetic Snapping Engine (3-tier priority)
 * Priority 1: Key Points (Intersections, Extrema, Roots, Endpoints, Center, Midpoints)
 * Priority 2: Axis Projection (Perpendicular onto Ox, Oy or aligned with key points)
 * Priority 3: Grid Snap (Clean multiples of gridStep: 0.1, 0.2, 0.5, 1.0)
 */
export function findSnap(
  rawP: Vec,
  shapes: Shape[],
  ctx: Ctx,
  config: CanvasConfig,
  tolMath: number,
  excludeShapeId?: string
): SnapResult {
  // If user turned OFF snap, keep raw continuous coordinates
  if (!config.snap) {
    return {
      p: [fmt(rawP[0]), fmt(rawP[1])],
      snapped: false,
      priority: 0,
      guideLines: [],
    };
  }

  const activeShapes = excludeShapeId
    ? shapes.filter((s) => s.id !== excludeShapeId)
    : shapes;

  const step = config.gridStep > 0 ? config.gridStep : 0.5;

  // -------------------------------------------------------------
  // Priority 1: Key Points (Magnetic lock within tolMath distance)
  // -------------------------------------------------------------
  if (config.snapKeyPoints) {
    let bestDist = tolMath;
    let bestKey: KeyPoint | null = null;

    // 1.1 All explicit key points
    for (const s of activeShapes) {
      const kps = shapeKeyPoints(s, ctx);
      for (const kp of kps) {
        const d = dist(rawP, kp.p);
        if (d < bestDist) {
          bestDist = d;
          bestKey = kp;
        }
      }
    }

    // 1.2 Intersections
    const inters = computeIntersections(activeShapes, ctx);
    for (const ip of inters) {
      const d = dist(rawP, ip);
      if (d < bestDist) {
        bestDist = d;
        bestKey = { p: ip, kind: 'intersection', src: [] };
      }
    }

    if (bestKey) {
      const resP: Vec = [fmt(bestKey.p[0]), fmt(bestKey.p[1])];
      return {
        p: resP,
        snapped: true,
        priority: 1,
        kind: bestKey.kind,
        label: KIND_NAMES[bestKey.kind] || bestKey.kind,
        guidePoint: resP,
        guideLines: [
          [[resP[0], 0], resP],
          [[0, resP[1]], resP],
        ],
      };
    }
  }

  // -------------------------------------------------------------
  // Priority 2: Axis Projection (Ox, Oy projection or orthogonal alignment)
  // -------------------------------------------------------------
  if (config.snapAxis) {
    const guides: [Vec, Vec][] = [];
    let px = rawP[0];
    let py = rawP[1];
    let snappedAxis = false;

    // Snap to Ox axis (y = 0)
    if (Math.abs(py) <= tolMath) {
      py = 0;
      px = snapToGridStep(px, step);
      snappedAxis = true;
      guides.push([[px, -2], [px, 2]]);
    }

    // Snap to Oy axis (x = 0)
    if (Math.abs(px) <= tolMath) {
      px = 0;
      py = snapToGridStep(py, step);
      snappedAxis = true;
      guides.push([[-2, py], [2, py]]);
    }

    // Check perpendicular projections from key points
    for (const s of activeShapes) {
      const kps = shapeKeyPoints(s, ctx);
      for (const kp of kps) {
        if (!snappedAxis && Math.abs(rawP[0] - kp.p[0]) <= tolMath * 0.8) {
          px = fmt(kp.p[0]);
          py = snapToGridStep(py, step);
          snappedAxis = true;
          guides.push([[px, Math.min(rawP[1], kp.p[1]) - 0.5], [px, Math.max(rawP[1], kp.p[1]) + 0.5]]);
        }
        if (!snappedAxis && Math.abs(rawP[1] - kp.p[1]) <= tolMath * 0.8) {
          py = fmt(kp.p[1]);
          px = snapToGridStep(px, step);
          snappedAxis = true;
          guides.push([[Math.min(rawP[0], kp.p[0]) - 0.5, py], [Math.max(rawP[0], kp.p[0]) + 0.5, py]]);
        }
      }
    }

    if (snappedAxis) {
      const res: Vec = [px, py];
      return {
        p: res,
        snapped: true,
        priority: 2,
        kind: 'axis',
        label: KIND_NAMES.axis,
        guidePoint: res,
        guideLines: guides,
      };
    }
  }

  // -------------------------------------------------------------
  // Priority 3: Grid Snap (When snap is ON, always locks to clean grid steps)
  // -------------------------------------------------------------
  const gx = snapToGridStep(rawP[0], step);
  const gy = snapToGridStep(rawP[1], step);
  const res: Vec = [gx, gy];

  return {
    p: res,
    snapped: true,
    priority: 3,
    kind: 'grid',
    label: `${KIND_NAMES.grid} (${step})`,
    guidePoint: res,
    guideLines: [],
  };
}
