import type {
  CanvasConfig,
  PointShape,
  Shape,
  Style,
  Vec,
} from '../types';
import { fpt, fs, fnum } from './math';
import { compileExpr } from './expr';
import { STENCILS, stencilDefinition, stencilMacro } from './stencils';
import { solidGeom } from './solids';
import { tickValues, wallHatches, pathAnnotations, connectorShapes } from './geometry';
import { projectionLabels } from './projectionLabels';
import { regionShapes } from './plotRegion';
import { boundaryRegionShapes } from './boundaryRegion';
import { expandTool, isExpandedTool } from './drawingTools';
import { pathBodyStyle, springSpan } from './pathExtras';

// Helper for Typst rgb color: "#0074d9" + alpha -> rgb("0074d9") or rgb(r, g, b, a)
function toTypstColor(hex: string | null, alpha = 1): string | null {
  if (!hex) return null;
  const h = hex.replace('#', '');
  if (h.length === 6) {
    const r = parseInt(h.slice(0, 2), 16);
    const g = parseInt(h.slice(2, 4), 16);
    const b = parseInt(h.slice(4, 6), 16);
    if (alpha < 0.999) {
      return `rgb(${r}, ${g}, ${b}, ${Math.round(alpha * 100)}%)`;
    }
    if (hex === '#000000') return 'black';
    if (hex === '#ffffff') return 'white';
    return `rgb("${hex}")`;
  }
  return `rgb("${hex}")`;
}

// Convert stroke properties to CeTZ stroke dictionary or string
function toTypstStroke(st: Style): string {
  if (!st.stroke) return 'none';
  const col = toTypstColor(st.stroke);
  const parts: string[] = [];

  if (st.thickness !== 0.8) {
    parts.push(`thickness: ${fs(st.thickness)}pt`);
  }
  if (st.dash === 'dashed') {
    parts.push(`dash: "dashed"`);
  } else if (st.dash === 'dotted') {
    parts.push(`dash: "dotted"`);
  }
  if (col && col !== 'black') {
    parts.push(`paint: ${col}`);
  }

  if (parts.length === 0) {
    return col === 'black' ? '0.8pt' : `${col}`;
  }
  if (parts.length === 1 && parts[0].startsWith('thickness:')) {
    return `${fs(st.thickness)}pt`;
  }
  return `(${parts.join(', ')})`;
}

// Arrow mark configuration for line paths
function toTypstMark(st: Style): string | null {
  const parts: string[] = [];
  if (st.markStart) parts.push(`start: "${st.markStart}"`);
  if (st.markMid && st.markEnd) {
    parts.push(`end: ((symbol: "${st.markMid}", pos: ${fs((st.markPosition??.5)*100)}%, shorten-to: none), (symbol: "${st.markEnd}", pos: 100%))`);
  } else if (st.markMid) {
    parts.push(`end: (symbol: "${st.markMid}", pos: ${fs((st.markPosition??.5)*100)}%, shorten-to: none)`);
  } else if (st.markEnd) parts.push(`end: "${st.markEnd}"`);
  if (parts.length === 0) return null;
  parts.push(`fill: ${st.markFill === false ? 'none' : toTypstColor(st.stroke) || 'black'}`);
  parts.push(`length: ${fs(st.markLength??.2)}cm`, `width: ${fs(st.markWidth??.15)}cm`, `inset: ${fs(Math.min(st.markInset??.05,st.markLength??.2))}cm`);
  return `mark: (${parts.join(', ')})`;
}

// Format Typst text content: math string like "$x$" or plain text "[Label]"
function typstContentText(text: string): string {
  const trimmed = text.trim();
  if (trimmed.startsWith('$') && trimmed.endsWith('$')) {
    return trimmed;
  }
  return `[${text}]`;
}

/**
 * Transpiles the JSON AST Scene Graph to clean, idiomatic CeTZ 0.5.1 Typst code.
 */
export function transpileToCeTZ(shapes: Shape[], config: CanvasConfig): string {
  const ctx={byId:new Map(shapes.map(s=>[s.id,s])),unitsPerPt:1/(28.3465*config.length)};
  shapes=shapes.flatMap(s=>s.kind==='connector'?connectorShapes(s,ctx):[s]);
  const regions=shapes.flatMap(s=>s.kind==='area'?regionShapes(s,shapes):s.kind==='boundary-region'?boundaryRegionShapes(s,shapes):[]);
  const backgroundIds=new Set(regions.map(s=>s.id));
  shapes=[...regions,...shapes.filter(s=>s.kind!=='area'&&s.kind!=='boundary-region')];
  shapes = shapes.flatMap(s => isExpandedTool(s) ? expandTool(s) : [{...s,style:pathBodyStyle(s)},...pathAnnotations(s)]);
  const lines: string[] = [];

  // 1. Identify used physics stencils to declare #let macros at top
  //    Parametric variants are numbered in order of appearance: physics_x, physics_x_v1, physics_x_v2…
  const usedStencils = new Map<string, ReturnType<typeof stencilDefinition>>();
  const variantCount = new Map<string, number>();
  for (const s of shapes) {
    if (s.kind === 'stencil') {
      const def=stencilDefinition(s),base=STENCILS[s.type].macro;
      if(usedStencils.has(def.macro))continue;
      const n=def.model&&def.macro!==base?(variantCount.get(base)??0)+1:0;
      if(n)variantCount.set(base,n);
      usedStencils.set(def.macro,n?{...def,macro:`${base}_v${n}`}:def);
    }
  }

  const macroDefs: string[] = [];
  for (const def of usedStencils.values()) {
    if (def) {
      macroDefs.push(stencilMacro(def));
    }
  }

  // 2. Identify and group simple dots (for loop optimization if >= 3)
  const groupedDots: PointShape[] = [];
  const otherShapes: Shape[] = [];

  for (const s of shapes) {
    if (
      s.kind === 'point' &&
      s.marker === 'dot' &&
      !s.label &&
      (!s.style.stroke || s.style.stroke === '#000000')
    ) {
      groupedDots.push(s);
    } else {
      otherShapes.push(s);
    }
  }

  const shapeMap = new Map<string, Shape>();
  shapes.forEach((s) => shapeMap.set(s.id, s));

  // 3. Body generation
  let plotIndex = 1;
  const plotVarMap = new Map<string, string>(); // shapeId -> pts var name

  // First pass: declare plot sample ranges
  for (const s of shapes) {
    if (s.kind === 'plot') {
      const varName = `pts${plotIndex++}`;
      plotVarMap.set(s.id, varName);
      const c = compileExpr(s.expr);
      const typstExpr = c.ok ? c.typst : '0';
      const N = Math.max(10, s.samples || 100);

      lines.push(
        `  // Đồ thị hàm số: f(x) = ${s.expr}`,
        `  let ${varName} = range(0, ${N + 1}).map(i => {`,
        `    let x = ${fs(s.a)} + (${fs(s.b)} - ${fs(s.a)}) * i / ${N}`,
        `    (x, ${typstExpr})`,
        `  })`,
        `  line(..${varName}, stroke: ${toTypstStroke(s.style)})`,
        ``
      );
    }
  }

  // Third pass: grouped dots optimization
  if (groupedDots.length >= 3) {
    const ptsList = groupedDots.map((d) => fpt(d.p)).join(', ');
    lines.push(
      `  // Tối ưu gộp ${groupedDots.length} điểm đặc vào vòng lặp for`,
      `  for pt in (${ptsList}) {`,
      `    circle(pt, radius: 1.5pt, fill: black, stroke: none)`,
      `  }`,
      ``
    );
  } else {
    // If < 3, just add them back to individual rendering
    otherShapes.push(...groupedDots);
  }

  // Fourth pass: all other shapes
  for (const s of otherShapes) {
    if (s.kind === 'plot' || s.kind === 'area') continue; // already handled
    const stroke = toTypstStroke(s.style);
    const fill = s.style.fill ? toTypstColor(s.style.fill, s.style.fillOpacity) : null;
    const mark = toTypstMark(s.style);

    switch (s.kind) {
      case 'point': {
        const p = fpt(s.p);
        if (s.marker === 'dot') {
          lines.push(`  circle(${p}, radius: 1.5pt, fill: ${fill || 'black'}, stroke: none)`);
        } else if (s.marker === 'hollow') {
          lines.push(`  circle(${p}, radius: 1.5pt, fill: white, stroke: ${stroke})`);
        } else if (s.marker === 'odot') {
          lines.push(
            `  circle(${p}, radius: 0.15, fill: white, stroke: ${stroke})`,
            `  circle(${p}, radius: 1.2pt, fill: black, stroke: none)`
          );
        } else if (s.marker === 'otimes') {
          const d = 0.106;
          lines.push(
            `  circle(${p}, radius: 0.15, fill: white, stroke: ${stroke})`,
            `  line((${fs(s.p[0] - d)}, ${fs(s.p[1] - d)}), (${fs(s.p[0] + d)}, ${fs(s.p[1] + d)}), stroke: ${stroke})`,
            `  line((${fs(s.p[0] - d)}, ${fs(s.p[1] + d)}), (${fs(s.p[0] + d)}, ${fs(s.p[1] - d)}), stroke: ${stroke})`
          );
        } else if (s.marker === 'cross') {
          lines.push(
            `  line((${fs(s.p[0] - 0.1)}, ${fs(s.p[1] - 0.1)}), (${fs(s.p[0] + 0.1)}, ${fs(s.p[1] + 0.1)}), stroke: ${stroke})`,
            `  line((${fs(s.p[0] - 0.1)}, ${fs(s.p[1] + 0.1)}), (${fs(s.p[0] + 0.1)}, ${fs(s.p[1] - 0.1)}), stroke: ${stroke})`
          );
        }
        if (s.label) {
          lines.push(
            `  content(${p}, ${typstContentText(s.label)}, anchor: "${s.labelAnchor}", padding: 3pt)`
          );
        }
        break;
      }

      case 'text': {
        const frameOpt = s.frame !== 'none' ? `, frame: "${s.frame}"` : '';
        const padOpt = s.padding !== 3 ? `, padding: ${fs(s.padding)}pt` : ', padding: 3pt';
        lines.push(
          `  content(${fpt(s.p)}, text(size: ${fs(s.style.fontSize??8)}pt, fill: ${toTypstColor(s.style.stroke) || 'black'}, ${typstContentText(s.text)}), anchor: "${s.anchor}"${padOpt}${frameOpt})`
        );
        break;
      }

      case 'compound': {
        // Hình ghép: tô nền một lần theo even-odd (giữ lỗ), rồi vẽ viền từng vòng (merge-path nối các vòng bằng một nét).
        const ring = (r: Vec[]) => `line(${r.map(p=>`(${fnum(p[0])}, ${fnum(p[1])})`).join(', ')}, close: true)`;
        for (const poly of s.polys.filter(p => p[0]?.length > 2)) {
          if (fill) lines.push(`  merge-path(fill: ${fill}, stroke: none, fill-rule: "even-odd", { ${poly.map(ring).join('; ')} })`);
          if (s.style.stroke) for (const r of poly) lines.push(`  ${ring(r).slice(0, -1)}, stroke: ${stroke})`);
        }
        break;
      }

      case 'polyline': {
        // Sampled curves need sub-centimetre precision to keep smooth outlines.
        const pts = s.pts.map(p=>`(${fnum(p[0])}, ${fnum(p[1])})`).join(', ');
        const closeOpt = s.closed ? ', close: true' : '';
        const fillOpt = fill ? `, fill: ${fill}` : '';
        const markOpt = mark ? `, ${mark}` : '';
        lines.push(`  ${backgroundIds.has(s.id)?"on-layer(-1, ":""}line(${pts}${closeOpt}, stroke: ${stroke}${fillOpt}${markOpt})${backgroundIds.has(s.id)?")":""}`);
        break;
      }

      case 'bezier': {
        const [start, end, c1, c2] = s.pts;
        const ptsStr = c2
          ? `${fpt(start)}, ${fpt(end)}, ${fpt(c1)}, ${fpt(c2)}`
          : `${fpt(start)}, ${fpt(end)}, ${fpt(c1)}`;
        lines.push(`  bezier(${ptsStr}, stroke: ${stroke}${fill ? `, fill: ${fill}` : ''}${mark ? `, ${mark}` : ''})`);
        break;
      }

      case 'catmull': {
        const pts = s.pts.map(fpt).join(', ');
        const closeOpt = s.closed ? ', close: true' : '';
        lines.push(`  catmull(${pts}, tension: ${fs(s.tension)}${closeOpt}, stroke: ${stroke}${fill ? `, fill: ${fill}` : ''}${mark ? `, ${mark}` : ''})`);
        break;
      }

      case 'circle': {
        const fillOpt = fill ? `, fill: ${fill}` : '';
        if (s.rx === s.ry) {
          lines.push(`  circle(${fpt(s.c)}, radius: ${fs(s.rx)}, stroke: ${stroke}${fillOpt})`);
        } else {
          lines.push(
            `  circle(${fpt(s.c)}, radius: (${fs(s.rx)}, ${fs(s.ry)}), stroke: ${stroke}${fillOpt})`
          );
        }
        break;
      }

      case 'arc': {
        // CeTZ 0.5.1 arc rule: anchor: "origin" when drawing around center
        const fillOpt = fill ? `, fill: ${fill}` : '';
        const modeOpt = s.mode !== 'OPEN' ? `, mode: "${s.mode}"` : '';
        lines.push(
          `  arc(${fpt(s.c)}, start: ${fs(s.start)}deg, stop: ${fs(s.stop)}deg, radius: ${fs(s.r)}, anchor: "origin"${modeOpt}, stroke: ${stroke}${fillOpt}${s.mode==='OPEN'&&mark ? `, ${mark}` : ''})`
        );
        break;
      }

      case 'rect': {
        const fillOpt = fill ? `, fill: ${fill}` : '';
        const radOpt = s.radius > 0 ? `, radius: ${fs(s.radius)}` : '';
        lines.push(`  rect(${fpt(s.a)}, ${fpt(s.b)}${radOpt}, stroke: ${stroke}${fillOpt})`);
        break;
      }

      case 'ngon': {
        const fillOpt = fill ? `, fill: ${fill}` : '';
        lines.push(
          `  // Đa giác đều ${s.n} cạnh`,
          `  line(..(range(0, ${s.n}).map(i => {`,
          `    let a = ${fs(s.rot + 90)}deg + i * 360deg / ${s.n}`,
          `    (${fs(s.c[0])} + ${fs(s.r)} * calc.cos(a), ${fs(s.c[1])} + ${fs(s.r)} * calc.sin(a))`,
          `  })), close: true, stroke: ${stroke}${fillOpt})`
        );
        break;
      }

      case 'angle': {
        const rad = fs(s.radius);
        if (s.type === 'right') {
          const lab = s.label ? `, label: ${typstContentText(s.label)}` : (s.dot ? ', label: "•"' : ', label: none');
          lines.push(`  cetz.angle.right-angle(${fpt(s.o)}, ${fpt(s.a)}, ${fpt(s.b)}, radius: ${rad}${lab})`);
        } else {
          const lab = s.label ? `, label: ${typstContentText(s.label)}` : '';
          lines.push(`  cetz.angle.angle(${fpt(s.o)}, ${fpt(s.a)}, ${fpt(s.b)}${lab}, radius: ${rad})`);
        }
        break;
      }

      case 'solid': {
        const g = solidGeom(s);
        lines.push(`  // Hình không gian: ${s.solid}`);
        for (const v of g.vars) {
          lines.push(`  let ${v.name} = ${fpt(v.p)}`);
        }
        // Hidden lines (dashed, 0.5pt)
        for (const ch of g.hidden) {
          lines.push(`  line(${ch.join(', ')}, stroke: (thickness: 0.5pt, dash: "dashed"))`);
        }
        // Visible lines
        for (const ch of g.visible) {
          lines.push(`  line(${ch.join(', ')}, stroke: ${stroke})`);
        }
        // Ellipses (cylinder / cone)
        for (const e of g.ellipses) {
          const dashOpt = e.hidden ? ', stroke: (thickness: 0.5pt, dash: "dashed")' : `, stroke: ${stroke}`;
          lines.push(
            `  arc(${e.c}, start: ${fs(e.start)}deg, stop: ${fs(e.stop)}deg, radius: (${fs(e.rx)}, ${fs(e.ry)}), anchor: "origin"${dashOpt})`
          );
        }
        if (s.labels) {
          for (const v of g.vars) {
            lines.push(`  content(${v.name}, ${typstContentText(v.label)}, anchor: "${v.anchor}", padding: 3pt)`);
          }
        }
        break;
      }

      case 'axes': {
        const axisMark = toTypstMark({ ...s.style, markStart: null, markMid: null, markEnd: s.axisMark === undefined ? 'stealth' : s.axisMark });
        const marks = axisMark ? `, ${axisMark}` : '';
        lines.push(
          `  // Hệ trục tọa độ Đề-các`,
          `  line((${fs(s.xmin)}, 0), (${fs(s.xmax)}, 0)${marks}, stroke: ${stroke})`,
          `  line((0, ${fs(s.ymin)}), (0, ${fs(s.ymax)})${marks}, stroke: ${stroke})`
        );
        if (s.xlabel) {
          lines.push(`  content((${fs(s.xmax)}, 0), ${typstContentText(s.xlabel)}, anchor: "west", padding: 3pt)`);
        }
        if (s.ylabel) {
          lines.push(`  content((0, ${fs(s.ymax)}), ${typstContentText(s.ylabel)}, anchor: "south", padding: 3pt)`);
        }
        if (s.origin) {
          lines.push(`  content((0, 0), $O$, anchor: "north-east", padding: 3pt)`);
        }
        if (s.ticks) {
          const step = s.tickStep > 0 ? s.tickStep : 1;
          const xTicks = tickValues(s.xmin, s.xmax, step);
          const yTicks = tickValues(s.ymin, s.ymax, step);
          if (xTicks.length > 0) {
            lines.push(
              `  for x in (${xTicks.map(fs).join(', ')}) {`,
              `    line((x, -0.08), (x, 0.08), stroke: 0.5pt)`,
              s.tickLabels ? `    content((x, 0), [#{x}], anchor: "north", padding: 3pt)` : '',
              `  }`
            );
          }
          if (yTicks.length > 0) {
            lines.push(
              `  for y in (${yTicks.map(fs).join(', ')}) {`,
              `    line((-0.08, y), (0.08, y), stroke: 0.5pt)`,
              s.tickLabels ? `    content((0, y), [#{y}], anchor: "east", padding: 3pt)` : '',
              `  }`
            );
          }
        }
        break;
      }

      case 'wave': {
        lines.push(
          `  // Sóng hình sin (A: ${fs(s.amplitude)}, λ: ${fs(s.wavelength)}, φ: ${fs(s.phase)}°)`,
          `  line(..range(0, 101).map(i => {`,
          `    let t = i / 100`,
          `    let px = ${fs(s.p1[0])} + (${fs(s.p2[0])} - ${fs(s.p1[0])}) * t`,
          `    let py = ${fs(s.p1[1])} + (${fs(s.p2[1])} - ${fs(s.p1[1])}) * t`,
          `    let s = calc.hypot(${fs(s.p2[0])} - ${fs(s.p1[0])}, ${fs(s.p2[1])} - ${fs(s.p1[1])}) * t`,
          `    let y = ${fs(s.amplitude)} * calc.sin(2 * calc.pi * s / ${fs(s.wavelength)} + ${fs(s.phase)}deg)`,
          `    (px, py + y)`,
          `  }), stroke: ${stroke})`
        );
        break;
      }

      case 'projection': {
        const [x0, y0] = s.p;
        const [ox, oy] = s.origin ?? [0, 0];
        lines.push(`  // Smart Projection Point (${fs(x0)}, ${fs(y0)})`);
        if (s.showX && s.showY) {
          lines.push(
            `  line((${fs(ox)}, ${fs(y0)}), (${fs(x0)}, ${fs(y0)}), (${fs(x0)}, ${fs(oy)}), stroke: ${stroke})`
          );
        } else if (s.showX) {
          lines.push(
            `  line((${fs(x0)}, ${fs(y0)}), (${fs(x0)}, ${fs(oy)}), stroke: ${stroke})`
          );
        } else if (s.showY) {
          lines.push(
            `  line((${fs(ox)}, ${fs(y0)}), (${fs(x0)}, ${fs(y0)}), stroke: ${stroke})`
          );
        }
        if (s.dot) {
          lines.push(`  circle((${fs(x0)}, ${fs(y0)}), radius: 1.5pt, fill: black, stroke: none)`);
        }
        if (s.footDots) {
          if (s.showX) lines.push(`  circle((${fs(x0)}, ${fs(oy)}), radius: 1.5pt, fill: black, stroke: none)`);
          if (s.showY) lines.push(`  circle((${fs(ox)}, ${fs(y0)}), radius: 1.5pt, fill: black, stroke: none)`);
        }
        for (const label of projectionLabels(s)) {
          lines.push(
            `  content(${fpt(label.p)}, ${typstContentText(label.text)}, anchor: "${label.anchor}", padding: ${fs(label.padding)}pt)`
          );
        }
        break;
      }

      case 'spring': {
        const {a,b}=springSpan(s);
        if(s.leadStart)lines.push(`  line(${fpt(s.p1)}, ${fpt(a)}, stroke: ${stroke})`);
        if(s.leadEnd)lines.push(`  line(${fpt(b)}, ${fpt(s.p2)}, stroke: ${stroke})`);
        lines.push(
          `  cetz.decorations.coil(line(${fpt(a)}, ${fpt(b)}), amplitude: ${fs(s.amplitude)}, segments: ${Math.max(1, Math.round(s.segments))}, stroke: ${stroke})`
        );
        break;
      }

      case 'zigzag': {
        const {a,b}=springSpan(s);
        if(s.leadStart)lines.push(`  line(${fpt(s.p1)}, ${fpt(a)}, stroke: ${stroke})`);
        if(s.leadEnd)lines.push(`  line(${fpt(b)}, ${fpt(s.p2)}, stroke: ${stroke})`);
        lines.push(
          `  cetz.decorations.zigzag(line(${fpt(a)}, ${fpt(b)}), amplitude: ${fs(s.amplitude)}, segments: ${Math.max(1,Math.round(s.segments))}, stroke: ${stroke})`
        );
        break;
      }

      case 'wall': {
        lines.push(
          `  // Mặt phẳng / tường cố định`,
          `  line(${fpt(s.p1)}, ${fpt(s.p2)}, stroke: ${stroke})`
        );
        const hatches = wallHatches(s);
        const hatchStroke = toTypstStroke({ ...s.style, thickness: 0.5, dash: 'solid' });
        if (hatches.length) {
          lines.push(`  for (a, b) in (${hatches.map(([a, b]) => `(${fpt(a)}, ${fpt(b)})`).join(', ')},) {`,
            `    line(a, b, stroke: ${hatchStroke})`, `  }`);
        }
        break;
      }

      case 'brace': {
        const lab = s.label
          ? `\n  content("b.spike", ${typstContentText(s.label)}, anchor: "south", padding: 3pt)`
          : '';
        lines.push(
          `  cetz.decorations.flat-brace(${fpt(s.p1)}, ${fpt(s.p2)}, amplitude: ${fs(s.amplitude)}, name: "b")${lab}`
        );
        break;
      }

      case 'stencil': {
        const def = usedStencils.get(stencilDefinition(s).macro);
        if (def) {
          const labOpt = s.label ? `, label: ${typstContentText(s.label)}` : '';
          const rotOpt = s.rot !== 0 ? `, rot: ${fs(s.rot)}deg` : '';
          const scaleOpt = s.scale !== 1 ? `, s: ${fs(s.scale)}` : '';
          // Lật ngang: đặt gốc tại vị trí ký hiệu, gương theo trục x, quay ngược chiều để giữ đúng hướng.
          if (s.flip) lines.push(`  group({ translate(${fpt(s.p)}); scale(x: -1); ${def.macro}((0, 0)${s.rot !== 0 ? `, rot: ${fs(-s.rot)}deg` : ''}${scaleOpt}${labOpt}, pen: ${stroke}) })`);
          else lines.push(`  ${def.macro}(${fpt(s.p)}${rotOpt}${scaleOpt}${labOpt}, pen: ${stroke})`);
        }
        break;
      }

      case 'node': {
        lines.push(
          `  content(${fpt(s.p)}, ${typstContentText(s.text)}, frame: "${s.frame}", name: "${s.name}", padding: ${fs(s.padding)}pt)`
        );
        break;
      }

      case 'image': {
        if (s.exportImage) {
          lines.push(
            `  on-layer(-1, content(${fpt(s.p)}, image("${s.fileName || 'figure.png'}", width: ${fs(s.w)}cm, height: ${fs(s.h)}cm)))`
          );
        }
        break;
      }
    }
  }

  // 4. Combine into complete Typst file
  const header = [
    `#import "@preview/cetz:0.5.1"`,
    `#set page(width: auto, height: auto, margin: 5pt)`,
    `#set text(size: 8pt)`,
    ``,
    ...macroDefs,
    macroDefs.length > 0 ? '' : null,
    `#cetz.canvas(length: ${fs(config.length)}cm, {`,
    `  import cetz.draw: *`,
    ``,
  ].filter((line): line is string => line !== null);

  const footer = [`})`, ``];

  return [...header, ...lines, ...footer].join('\n');
}
