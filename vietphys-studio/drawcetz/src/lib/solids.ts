import type { Anchor, SolidShape, Vec } from '../types';
import { sphericalFrame } from './spherical';

/* 3D solids in oblique projection. The geometry is shared by the canvas
 * renderer and the transpiler (hidden edges → dashed thin strokes). */

export interface SolidVar {
  name: string; // Typst identifier
  label: string; // $..$ label
  p: Vec;
  anchor: Anchor;
}
export interface SolidEllipse {
  c: string; // var name of centre
  rx: number;
  ry: number;
  start: number;
  stop: number;
  hidden: boolean;
  full?: boolean;
}
export interface SolidGeom {
  vars: SolidVar[];
  visible: string[][];
  hidden: string[][];
  ellipses: SolidEllipse[];
}

export function solidGeom(s: SolidShape): SolidGeom {
  const x0 = Math.min(s.a[0], s.b[0]);
  const x1 = Math.max(s.a[0], s.b[0]);
  const y0 = Math.min(s.a[1], s.b[1]);
  const y1 = Math.max(s.a[1], s.b[1]);
  const W = x1 - x0;
  const H = y1 - y0;
  const V = (name: string, label: string, p: Vec, anchor: Anchor): SolidVar => ({ name, label, p, anchor });

  switch (s.solid) {
    case 'sphere':
    case 'hemisphere': {
      const f = sphericalFrame(s);
      return { vars: [V('O', '$O$', f.center, 'north-east'), V('S', '$S$', f.point(0, 0), 'south'), V('A', '$A$', f.point(90, 0), 'west'), V('B', '$B$', f.point(90, 180), 'east')], visible: [], hidden: [], ellipses: [] };
    }
    case 'pyramid3':
      return {
        vars: [
          V('S', '$S$', [x0 + 0.45 * W, y1], 'south'),
          V('A', '$A$', [x0, y0 + 0.28 * H], 'east'),
          V('B', '$B$', [x0 + 0.4 * W, y0], 'north'),
          V('C', '$C$', [x1, y0 + 0.28 * H], 'west'),
        ],
        visible: [
          ['S', 'A', 'B', 'C', 'S'],
          ['S', 'B'],
        ],
        hidden: [['A', 'C']],
        ellipses: [],
      };
    case 'pyramid4': {
      const vx = 0.3 * W;
      const vy = 0.28 * H;
      return {
        vars: [
          V('S', '$S$', [x0 + 0.5 * W, y1], 'south'),
          V('A', '$A$', [x0 + vx, y0 + vy], 'south-east'),
          V('B', '$B$', [x0, y0], 'north-east'),
          V('C', '$C$', [x0 + 0.7 * W, y0], 'north-west'),
          V('D', '$D$', [x1, y0 + vy], 'west'),
        ],
        visible: [
          ['S', 'B', 'C', 'D', 'S'],
          ['S', 'C'],
        ],
        hidden: [
          ['B', 'A', 'D'],
          ['S', 'A'],
        ],
        ellipses: [],
      };
    }
    case 'box': {
      const vx = 0.3 * W;
      const vy = 0.25 * H;
      const hh = 0.75 * H;
      return {
        vars: [
          V('A', '$A$', [x0, y0], 'north-east'),
          V('B', '$B$', [x0 + 0.7 * W, y0], 'north-west'),
          V('C', '$C$', [x1, y0 + vy], 'west'),
          V('D', '$D$', [x0 + vx, y0 + vy], 'south-west'),
          V('A1', "$A'$", [x0, y0 + hh], 'east'),
          V('B1', "$B'$", [x0 + 0.7 * W, y0 + hh], 'north-west'),
          V('C1', "$C'$", [x1, y1], 'south-west'),
          V('D1', "$D'$", [x0 + vx, y1], 'south'),
        ],
        visible: [
          ['A', 'B', 'C', 'C1', 'D1', 'A1', 'A'],
          ['A1', 'B1', 'C1'],
          ['B', 'B1'],
        ],
        hidden: [
          ['A', 'D', 'C'],
          ['D', 'D1'],
        ],
        ellipses: [],
      };
    }
    case 'cylinder': {
      const cx = (x0 + x1) / 2;
      const rx = W / 2;
      const ry = Math.min(0.18 * W, H / 4);
      const yb = y0 + ry;
      const yt = y1 - ry;
      return {
        vars: [
          V('O', '$O$', [cx, yb], 'north'),
          V('O1', "$O'$", [cx, yt], 'south'),
          V('A', '$A$', [cx + rx, yb], 'west'),
          V('B', '$B$', [cx - rx, yb], 'east'),
          V('A1', "$A'$", [cx + rx, yt], 'west'),
          V('B1', "$B'$", [cx - rx, yt], 'east'),
        ],
        visible: [
          ['B', 'B1'],
          ['A', 'A1'],
        ],
        hidden: [['O', 'O1']],
        ellipses: [
          { c: 'O', rx, ry, start: 180, stop: 360, hidden: false },
          { c: 'O', rx, ry, start: 0, stop: 180, hidden: true },
          { c: 'O1', rx, ry, start: 0, stop: 360, hidden: false, full: true },
        ],
      };
    }
    case 'cone': {
      const cx = (x0 + x1) / 2;
      const rx = W / 2;
      const ry = Math.min(0.18 * W, H / 4);
      const yb = y0 + ry;
      return {
        vars: [
          V('S', '$S$', [cx, y1], 'south'),
          V('O', '$O$', [cx, yb], 'north-east'),
          V('A', '$A$', [cx + rx, yb], 'west'),
          V('B', '$B$', [cx - rx, yb], 'east'),
        ],
        visible: [['B', 'S', 'A']],
        hidden: [
          ['S', 'O'],
          ['O', 'A'],
        ],
        ellipses: [
          { c: 'O', rx, ry, start: 180, stop: 360, hidden: false },
          { c: 'O', rx, ry, start: 0, stop: 180, hidden: true },
        ],
      };
    }
  }
}

export const SOLID_TITLES: Record<SolidShape['solid'], string> = {
  pyramid3: 'Chóp tam giác (tứ diện)',
  pyramid4: 'Chóp tứ giác',
  box: 'Hình hộp',
  cylinder: 'Hình trụ',
  cone: 'Hình nón',
  sphere: 'Mặt cầu',
  hemisphere: 'Bán cầu',
};
