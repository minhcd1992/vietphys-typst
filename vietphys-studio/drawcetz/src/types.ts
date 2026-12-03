// ─────────────────────────────────────────────────────────────
//  JSON AST / Scene Graph — every coordinate is in MATH units
//  (CeTZ canvas units, y-axis pointing up). Never pixels.
// ─────────────────────────────────────────────────────────────

export type Vec = [number, number];
export type Vec3 = [number, number, number];

export interface FieldShape extends Base {
  kind: 'field'; p: Vec; rotation: number; scale: number;
  xmin: number; xmax: number; ymin: number; ymax: number;
  fx: string; fy: string; scalar: string;
  showVectors: boolean; showContours: boolean; normalize: boolean;
  density: number; vectorScale: number; maxLength: number;
  levels: number[]; resolution: number; contourColor: string; contourLabels: boolean;
  heatmap?: { min: number; max: number; low: string; high: string; resolution: number };
  streamlines?: {
    seeds: Vec[]; step: number; maxSteps: number; bothDirections: boolean;
    arrows: number; stops: Vec[]; stopRadius: number;
  };
}

export interface CentroidShape extends Base {
  kind: 'centroid';
  points: { p: Vec; weight: number; label: string }[];
  label: string;
  showPoints: boolean;
  showSpokes: boolean;
  radius: number;
}

export interface DimensionShape extends Base {
  kind: 'dimension'; p1: Vec; p2: Vec; offset: number; label: string;
  mode?: 'aligned' | 'horizontal' | 'vertical';
  extensions?: boolean;
  labelOffset?: number;
}
export interface SpatialShape extends Base {
  kind: 'spatial'; p: Vec; scale: number; rotation: number;
  azimuth: number; elevation: number; extent: number;
  showAxes: boolean; showGrid: boolean; showProjections: boolean;
  gridXZ?: boolean; gridYZ?: boolean;
  hiddenEdges?: number[];
  points: Vec3[]; labels: string[]; edges: [number, number][];
  projectionMode?: 'box' | 'axes' | 'xy';
  showProjectionDots?: boolean;
  showProjectionLabels?: boolean;
}

export interface ParametricShape extends Base {
  kind: 'parametric'; p: Vec; xExpr: string; yExpr: string;
  tmin: number; tmax: number; samples: number; scale: number;
  rotation?: number;
  pointCount: number; showLabels: boolean;
}

export type Dash = 'solid' | 'dashed' | 'dotted';
export type MarkSym = 'stealth' | '>' | '|' | 'o';

export type Anchor =
  | 'center'
  | 'north'
  | 'south'
  | 'east'
  | 'west'
  | 'north-east'
  | 'north-west'
  | 'south-east'
  | 'south-west';

export interface Style {
  stroke: string | null; // hex colour, null = stroke: none
  thickness: number; // pt
  dash: Dash;
  fill: string | null; // hex colour, null = no fill
  fillOpacity: number; // 0..1
  markStart: MarkSym | null;
  markEnd: MarkSym | null;
  markMid: MarkSym | null;
  markLength?: number; // cm
  markWidth?: number; // cm
  markInset?: number; // cm
  markPosition?: number; // 0..1 along path
  fontSize?: number; // pt
  markFill?: boolean; // default true: fill closed arrowheads with stroke colour
}

interface Base {
  id: string;
  style: Style;
  /** Nhóm: các hình cùng mã nhóm được chọn, kéo, biến đổi cùng nhau (Ctrl+G / Ctrl+Shift+G). */
  group?: string;
  /** Tên do người dùng đặt (hiện trong danh sách chọn vật chồng nhau). */
  name?: string;
}

export interface PathVectors {
  heads?: boolean; // false: plain strokes, useful for normals and surface hatching
  tilt?: number; // degrees relative to the tangent/normal; fixed mode uses angle
  count: number;
  mode: 'tangent' | 'normal' | 'fixed';
  angle: number;
  startLength: number;
  endLength: number;
  anchor: 'tail' | 'center' | 'tip';
  start: number;
  end: number;
  offset: number;
  hidePath: boolean;
}
interface AnnotatedPath extends Base {
  label?: string;
  labelPosition?: number;
  labelOffset?: number;
  vectors?: PathVectors;
}
export interface Hatch {
  spacing: number;
  angle: number;
  cross: boolean;
  color: string;
  thickness: number;
}

export type PointMarker = 'dot' | 'hollow' | 'odot' | 'otimes' | 'cross';
export type TextFrame = 'none' | 'rect' | 'circle' | 'oval';
export type ArcMode = 'OPEN' | 'CLOSE' | 'PIE';
export type SolidType = 'pyramid3' | 'pyramid4' | 'box' | 'cylinder' | 'cone' | 'sphere' | 'hemisphere';
export type AreaPattern = 'fill' | 'hatch' | 'lines';
export type StencilType =
  | import('./lib/physicsCatalog').PhysicsStencilType
  | 'capacitor'
  | 'inductor'
  | 'battery'
  | 'resistor'
  | 'switch'
  | 'meter'
  | 'lamp'
  | 'ground'
  | 'voltage-source'
  | 'current-source'
  | 'ac-source'
  | 'diode'
  | 'pulley'
  | 'mass'
  | 'lens-conv'
  | 'lens-div';

export interface PointShape extends Base {
  kind: 'point';
  p: Vec;
  marker: PointMarker;
  label: string;
  labelAnchor: Anchor;
  radius?: number; // canvas units; omitted = legacy marker size
  symbol?: string;
  labelOffset?: Vec;
  labelPadding?: number;
  repeat?: { rows: number; columns: number; dx: number; dy: number; rotation: number };
}
export interface TextShape extends Base {
  kind: 'text';
  p: Vec;
  text: string;
  anchor: Anchor;
  padding: number; // pt
  frame: TextFrame;
}
export interface PolylineShape extends AnnotatedPath {
  kind: 'polyline';
  pts: Vec[];
  closed: boolean;
  components?: boolean;
  componentAngle?: number;
  componentLabels?: [string, string];
  label?: string;
  labelPosition?: number;
  labelOffset?: number;
  pointCount?: number;
  hatch?: Hatch;
}
export interface BezierShape extends AnnotatedPath {
  kind: 'bezier';
  pts: Vec[]; // [start, end, ctrl1, ctrl2?]
}
export interface CatmullShape extends AnnotatedPath {
  kind: 'catmull';
  pts: Vec[];
  tension: number;
  closed: boolean;
}
export interface ImageShape extends Base {
  kind: 'image';
  p: Vec; // centre
  w: number;
  h: number;
  src: string;
  opacity: number;
  exportImage: boolean;
  fileName: string;
}
export interface CircleShape extends Base {
  kind: 'circle';
  c: Vec;
  rx: number;
  ry: number;
  rotation?: number;
  repeat?: { count: number; step: Vec; radiusStep: number };
  guide?: {
    angle: number; showPoint: boolean; showRadius: boolean;
    tangentLength: number; radialLength: number;
    pointLabel: string; tangentLabel: string; radialLabel: string;
  };
}
export interface ArcShape extends AnnotatedPath {
  kind: 'arc';
  c: Vec;
  r: number;
  start: number; // deg
  stop: number; // deg
  mode: ArcMode;
}
export interface RectShape extends Base {
  kind: 'rect';
  a: Vec;
  b: Vec;
  radius: number;
}
export interface NgonShape extends Base {
  kind: 'ngon';
  c: Vec;
  r: number;
  n: number;
  rot: number; // deg
}
export interface AngleShape extends Base {
  kind: 'angle';
  o: Vec;
  a: Vec;
  b: Vec;
  type: 'angle' | 'right';
  label: string;
  radius: number;
  dot?: boolean;
}
export interface SolidShape extends Base {
  kind: 'solid';
  solid: SolidType;
  a: Vec; // bbox corner
  b: Vec; // bbox corner
  labels: boolean;
  spherical?: {
    elevation?: number;
    rotation?: number;
    showBack?: boolean;
    showEquator?: boolean;
    showAxis?: boolean;
    band?: {
      theta: number;
      width: number;
      color: string;
      opacity: number;
      label: string;
      showRadii: boolean;
    };
  };
}
export interface AxesShape extends Base {
  kind: 'axes';
  axisMark?: MarkSym | null; // omitted in older files = stealth; null = no tips
  p?: Vec;
  showX?: boolean;
  showY?: boolean;
  xscale?: number;
  yscale?: number;
  rotation?: number; // degrees in the drawing plane
  xstep?: number;
  ystep?: number;
  xmin: number;
  xmax: number;
  ymin: number;
  ymax: number;
  xlabel: string;
  ylabel: string;
  origin: boolean;
  ticks: boolean;
  tickLabels: boolean;
  tickStep: number;
  grid: boolean;
}
export interface PlotShape extends Base {
  kind: 'plot';
  expr: string;
  a: number;
  b: number;
  samples: number;
}
export interface WaveShape extends Base {
  kind: 'wave';
  p1: Vec;
  p2: Vec;
  amplitude: number;
  wavelength: number;
  phase: number; // deg
  mode?: 'transverse' | 'longitudinal';
  particles?: number;
  tickLength?: number;
  envelope?: { center: number; width: number }; // fractions of baseline length
}
export interface ProjectionShape extends Base {
  kind: 'projection';
  origin?: Vec;
  p: Vec;
  showX: boolean;
  showY: boolean;
  dot: boolean;
  footDots: boolean;
  labelX: string;
  labelY: string;
  labelXAnchor?: Anchor; // omitted = choose from the point's quadrant
  labelYAnchor?: Anchor;
  labelXPadding?: number; // pt; omitted = 3
  labelYPadding?: number;
}
export interface AreaShape extends Base {
  kind: 'area';
  plotId: string;
  lowerId: string | null; // null = Ox axis
  a: number;
  b: number;
  pattern: AreaPattern;
  baseline?: number;
}
export interface BoundaryRegionShape extends Base {
  kind: 'boundary-region';
  boundaryIds: string[];
  mode: 'between' | 'loop';
  flipPairing: boolean;
  splitCrossings?: boolean;
  showCaps: boolean;
  pattern: 'fill' | 'hatch';
}
export interface SpringShape extends Base {
  kind: 'spring' | 'zigzag';
  p1: Vec;
  p2: Vec;
  amplitude: number;
  segments: number;
  leadStart?: number;
  leadEnd?: number;
}
export interface WallShape extends Base {
  kind: 'wall';
  p1: Vec;
  p2: Vec;
  side: 1 | -1;
  spacing: number;
  len: number;
}
export interface BraceShape extends Base {
  kind: 'brace';
  p1: Vec;
  p2: Vec;
  amplitude: number;
  label: string;
  flip: boolean;
}
export interface StencilShape extends Base {
  kind: 'stencil';
  type: StencilType;
  p: Vec;
  rot: number; // deg
  scale: number;
  label: string;
  switchClosed?: boolean;
  lensProfile?: LensProfile;
  /** Overrides for a parametric stencil ("mẫu tùy biến"); omitted keys use the model defaults. */
  params?: Record<string, number | string | boolean>;
  /** Lật ngang ký hiệu (gương theo trục dọc của ký hiệu, trước khi xoay). */
  flip?: boolean;
}
export interface LensProfile {
  height: number;
  edge: number;
  left: number; // signed sagitta: positive outward, negative inward, zero flat
  right: number;
}
export interface NodeShape extends Base {
  kind: 'node';
  p: Vec;
  text: string;
  name: string;
  frame: 'rect' | 'circle';
  padding: number; // pt
}
export interface ConnectorShape extends Base {
  kind: 'connector';
  from: string;
  to: string;
  label: string;
  fromPort?: number;
  toPort?: number;
  route?: 'straight' | 'hv' | 'vh' | 'hvh' | 'vhv';
  bend?: number; // relative middle bend, 0..1
}

export type Shape =
  | FieldShape
  | CentroidShape
  | ParametricShape
  | DimensionShape
  | SpatialShape
  | PointShape
  | TextShape
  | PolylineShape
  | BezierShape
  | CatmullShape
  | ImageShape
  | CircleShape
  | ArcShape
  | RectShape
  | NgonShape
  | AngleShape
  | SolidShape
  | AxesShape
  | PlotShape
  | WaveShape
  | ProjectionShape
  | AreaShape
  | BoundaryRegionShape
  | SpringShape
  | WallShape
  | BraceShape
  | StencilShape
  | NodeShape
  | ConnectorShape
  | CompoundShape;

/** Kết quả ghép hình (hợp, trừ, giao, loại trừ): các đa giác, mỗi đa giác = vòng ngoài + các lỗ; tô theo even-odd. */
export interface CompoundShape extends Base {
  kind: 'compound';
  polys: Vec[][][];
  hatch?: Hatch;
}

export type ShapeKind = Shape['kind'];

export interface CanvasConfig {
  length: number; // cm per unit (cetz.canvas length)
  gridStep: number;
  snap: boolean;
  showGrid: boolean;
  snapKeyPoints: boolean;
  snapAxis: boolean;
}

export type ToolId =
  | 'field'
  | 'centroid'
  | 'line'
  | 'arrow'
  | 'parametric'
  | 'dimension'
  | 'spatial'
  | 'select'
  | 'text'
  | 'point'
  | 'polyline'
  | 'bezier'
  | 'catmull'
  | 'image'
  | 'circle'
  | 'arc'
  | 'rect'
  | 'polygon'
  | 'ngon'
  | 'angle'
  | 'right-angle'
  | 'solid'
  | 'axes'
  | 'plot'
  | 'wave'
  | 'projection'
  | 'area'
  | 'boundary-region'
  | 'spring'
  | 'zigzag'
  | 'wall'
  | 'brace'
  | 'stencil'
  | 'node'
  | 'connector';

export interface ToolOptions {
  pointMarker: PointMarker;
  textFrame: TextFrame;
  textDefault: string;
  circleMode: 'circle' | 'ellipse';
  arcMode: ArcMode;
  rectRadius: number;
  ngonSides: number;
  angleType: 'angle' | 'right';
  angleLabel: string;
  solidType: SolidType;
  plotExpr: string;
  plotA: number;
  plotB: number;
  plotSamples: number;
  waveA: number;
  waveLambda: number;
  wavePhase: number;
  projShowX: boolean;
  projShowY: boolean;
  projFootDots: boolean;
  areaPattern: AreaPattern;
  springAmp: number;
  springSeg: number;
  zigzagAmp: number;
  zigzagSeg: number;
  wallSide: 1 | -1;
  braceLabel: string;
  stencilType: StencilType;
  nodeFrame: 'rect' | 'circle';
  connectorLabel: string;
}
