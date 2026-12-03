import type { Shape, SolidShape, Style, Vec } from '../types';

const rad = Math.PI / 180;
const clamp = (x: number, low: number, high: number) => Math.max(low, Math.min(high, x));
const finite = (x: number | undefined, fallback: number) => Number.isFinite(x) ? x! : fallback;
export const isSpherical = (s: SolidShape) => s.solid === 'sphere' || s.solid === 'hemisphere';

export function sphericalFrame(s: SolidShape) {
  const center: Vec = [(s.a[0] + s.b[0]) / 2, (s.a[1] + s.b[1]) / 2];
  const radius = Math.max(.01, Math.min(Math.abs(s.b[0] - s.a[0]), Math.abs(s.b[1] - s.a[1])) / 2);
  const elevation = clamp(finite(s.spherical?.elevation, 13), 0, 90);
  const rotation = finite(s.spherical?.rotation, 0);
  const beta = elevation * rad, angle = rotation * rad;
  const place = (x: number, y: number): Vec => [center[0] + x * Math.cos(angle) - y * Math.sin(angle), center[1] + x * Math.sin(angle) + y * Math.cos(angle)];
  // Orthographic projection of one sphere: x'=x, y'=z cos(beta)+y sin(beta).
  const point = (theta: number, azimuth: number, r = radius): Vec => place(
    r * Math.sin(theta * rad) * Math.cos(azimuth * rad),
    r * (Math.cos(theta * rad) * Math.cos(beta) + Math.sin(theta * rad) * Math.sin(azimuth * rad) * Math.sin(beta)),
  );
  return { center, radius, elevation, rotation, place, point };
}

export function sphericalBounds(center: Vec, radius: number): Pick<SolidShape, 'a' | 'b'> {
  return { a: [center[0] - radius, center[1] - radius], b: [center[0] + radius, center[1] + radius] };
}

export function sphericalBand(s: SolidShape) {
  const band = s.spherical?.band;
  if (!band) return null;
  const limit = s.solid === 'hemisphere' ? 90 : 180;
  const theta = clamp(finite(band.theta, 42), 0, limit);
  const width = clamp(finite(band.width, 4), .1, limit);
  return { ...band, theta, width, lower: Math.max(0, theta - width / 2), upper: Math.min(limit, theta + width / 2), opacity: clamp(finite(band.opacity, .5), 0, 1) };
}

export const defaultSphericalBand = () => ({ theta: 42, width: 4, color: '#ea580c', opacity: .45, label: '$dif q$', showRadii: true });

/** Expand into ordinary editable geometry for the same canvas/export pipeline.
 * Rear semicircles use the textbook wireframe convention, not opaque-surface culling.
 * In particular, the band is a surface strip between two latitudes, never a disk.
 */
export function sphericalShapes(s: SolidShape): Shape[] {
  const f = sphericalFrame(s), options = s.spherical ?? {}, shapes: Shape[] = [];
  const style: Style = { ...s.style, fill: null, markStart: null, markMid: null, markEnd: null };
  const back = options.showBack !== false;
  const samples = (from: number, to: number, at: (t: number) => Vec) => {
    const n = Math.max(1, Math.ceil(Math.abs(to - from) / 2));
    return Array.from({ length: n + 1 }, (_, i) => at(from + (to - from) * i / n));
  };
  const line = (pts: Vec[], extra: Partial<Style> = {}, closed = false) => {
    shapes.push({ id: `${s.id}-surface-${shapes.length}`, kind: 'polyline', pts, closed, style: { ...style, ...extra } });
  };
  const text = (p: Vec, value: string, color = style.stroke, anchor: 'west' | 'south' | 'north-east' = 'west') => {
    shapes.push({ id: `${s.id}-surface-${shapes.length}`, kind: 'text', p, text: value, anchor, padding: 4, frame: 'none', style: { ...style, stroke: color } });
  };
  const silhouette = s.solid === 'sphere'
    ? samples(0, 360, a => f.place(f.radius * Math.cos(a * rad), f.radius * Math.sin(a * rad)))
    : [...samples(0, 180, a => f.place(f.radius * Math.cos(a * rad), f.radius * Math.sin(a * rad))), ...samples(180, 360, a => f.point(90, a))];
  if (s.style.fill) line(silhouette, { stroke: null, fill: s.style.fill }, true);
  const band = sphericalBand(s);
  // Paint all fills first so no later fill obscures the dashed or solid borders.
  if (band) for (const rear of [true, false]) {
    if (rear && !back) continue;
    // Project the entire surface strip, including any silhouette inside it.
    // Merely joining its two latitude boundaries loses the fill when those
    // boundaries coincide in a pole view (e.g. a band straddling the equator).
    const zLow = f.radius * Math.cos(band.upper * rad), zHigh = f.radius * Math.cos(band.lower * rad);
    const nearestZ = clamp(0, zLow, zHigh);
    const xMax = Math.sqrt(Math.max(0, f.radius ** 2 - nearestZ ** 2));
    const beta = f.elevation * rad, sign = rear ? 1 : -1;
    const top: Vec[] = [], bottom: Vec[] = [];
    for (let i = 0; i <= 180; i++) {
      const x = xMax * Math.cos(i * rad), crossRadius = Math.sqrt(Math.max(0, f.radius ** 2 - x ** 2));
      const lo = clamp(zLow, -crossRadius, crossRadius), hi = clamp(zHigh, -crossRadius, crossRadius);
      const projectedY = (z: number) => z * Math.cos(beta) + sign * Math.sqrt(Math.max(0, crossRadius ** 2 - z ** 2)) * Math.sin(beta);
      const ys = [projectedY(lo), projectedY(hi)];
      const extremum = sign * crossRadius * Math.cos(beta);
      if (extremum >= lo && extremum <= hi) ys.push(projectedY(extremum));
      top.push(f.place(x, Math.max(...ys)));
      bottom.push(f.place(x, Math.min(...ys)));
    }
    line([...top, ...bottom.reverse()], { stroke: null, fill: band.color, fillOpacity: band.opacity * (rear ? .4 : 1) }, true);
  }
  if (options.showEquator !== false) {
    if (back) line(samples(0, 180, a => f.point(90, a)), { dash: 'dashed', thickness: style.thickness * .65 });
    line(samples(180, 360, a => f.point(90, a)));
  }
  line(s.solid === 'sphere' ? silhouette : samples(0, 180, a => f.place(f.radius * Math.cos(a * rad), f.radius * Math.sin(a * rad))), {}, s.solid === 'sphere');
  if (band) {
    for (const rear of [true, false]) {
      if (rear && !back) continue;
      for (const theta of [band.lower, band.upper]) line(samples(rear ? 0 : 180, rear ? 180 : 360, a => f.point(theta, a)), {
        stroke: band.color, dash: rear ? 'dashed' : 'solid', thickness: style.thickness * (rear ? .65 : 1),
      });
    }
    if (band.showRadii) {
      for (const a of [0, 180]) line([f.center, f.point(band.theta, a)], { stroke: band.color, dash: 'dashed', thickness: style.thickness * .65 });
      // Reference polar axis and angle use the same projection as the surface.
      line([f.center, f.point(0, 0)], { dash: 'dotted', thickness: style.thickness * .65 });
      line(samples(0, band.theta, theta => f.point(theta, 0, f.radius * .28)), { stroke: band.color });
      text(f.point(band.theta / 2, 0, f.radius * .4), '$theta$', band.color);
    }
    if (band.label) {
      const end = f.place(f.radius * 1.12, f.radius * Math.cos(band.theta * rad) * Math.cos(f.elevation * rad) + f.radius * .08);
      line([f.point(band.theta, 0), end], { stroke: band.color, thickness: style.thickness * .6 });
      text(end, band.label, band.color);
    }
  }
  if (options.showAxis) {
    line([f.place(0, -f.radius * 1.2), f.place(0, f.radius * 1.2)], { dash: 'dotted', markEnd: 'stealth', thickness: style.thickness * .65 });
    text(f.place(0, f.radius * 1.25), '$z$', style.stroke, 'south');
  }
  if (s.labels) {
    text(f.center, '$O$', style.stroke, 'north-east');
    text(f.point(0, 0), '$S$', style.stroke, 'south');
  }
  return shapes;
}
