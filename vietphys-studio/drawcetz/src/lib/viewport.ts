import type { Vec } from '../types';

/** Pixels per centimetre at zoom = 1. */
export const PX_PER_CM = 40;
/** 1 cm = 28.3465 pt */
export const PT_PER_CM = 28.3465;

export interface Viewport {
  ox: number; // screen x of math origin (0,0)
  oy: number; // screen y of math origin (0,0)
  zoom: number;
}

export interface View {
  /** pixels per math unit */
  k: number;
  /** pixels per typographic point */
  pt: number;
  toScreen: (p: Vec) => Vec;
  toMath: (s: Vec) => Vec;
  /** math units per typographic point */
  unitsPerPt: number;
}

/**
 * Mathematical coordinate transform.
 * Screen: origin top-left, Y down.  CeTZ: origin (0,0), Y up, 1 unit = `length` cm.
 *   mathX = (screenX - originX) / (scale * pixelsPerUnit)
 *   mathY = (originY - screenY) / (scale * pixelsPerUnit)
 */
export function makeView(vp: Viewport, lengthCm: number): View {
  const k = PX_PER_CM * lengthCm * vp.zoom;
  const pt = (PX_PER_CM * vp.zoom) / PT_PER_CM;
  return {
    k,
    pt,
    unitsPerPt: 1 / (PT_PER_CM * lengthCm),
    toScreen: ([x, y]): Vec => [vp.ox + x * k, vp.oy - y * k],
    toMath: ([sx, sy]): Vec => [(sx - vp.ox) / k, (vp.oy - sy) / k],
  };
}
