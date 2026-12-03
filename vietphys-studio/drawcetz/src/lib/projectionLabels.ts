import type { Anchor, ProjectionShape, Vec } from '../types';

/** Shared label defaults for existing AST files, Canvas and CeTZ output. */
export function projectionLabels(s: ProjectionShape): {
  p: Vec; text: string; anchor: Anchor; padding: number;
}[] {
  const [x, y] = s.p;
  const [ox, oy] = s.origin ?? [0, 0];
  const labels: ReturnType<typeof projectionLabels> = [];
  if (s.showX && s.labelX) labels.push({
    p: [x, oy], text: s.labelX,
    anchor: s.labelXAnchor ?? (y >= oy ? 'north' : 'south'),
    padding: s.labelXPadding ?? 3,
  });
  if (s.showY && s.labelY) labels.push({
    p: [ox, y], text: s.labelY,
    anchor: s.labelYAnchor ?? (x >= ox ? 'east' : 'west'),
    padding: s.labelYPadding ?? 3,
  });
  return labels;
}
