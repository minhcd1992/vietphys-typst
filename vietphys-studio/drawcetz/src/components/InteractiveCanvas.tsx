import React, { useRef, useState, useEffect, useMemo, useCallback } from 'react';
import { useStore, DEFAULT_STYLE } from '../store/useStore';
import type { MarkSym, Shape, Vec } from '../types';
import { makeView, PX_PER_CM, type View } from '../lib/viewport';
import { pathMeasure } from '../lib/marks';
import {
  fmt,
  fs,
  dist,
  add,
  sub,
  uid,
  mid,
  norm,
  perp,
  mul,
  anchorUnit,
} from '../lib/math';
import {
  shapePrims,
  hitShape,
  shapeIntersectsBox,
  controlHandles,
  applyHandle,
  moveShape,
  FONT_PT,
  type Ctx,
  type Prim,
} from '../lib/geometry';
import { findSnap, type SnapResult } from '../lib/snapping';
import { TWO_POINT_TOOLS } from '../lib/toolHints';
import { labelSegments } from '../lib/mathText';
import { STENCILS, stencilPorts } from '../lib/stencils';
import { createSpatial } from '../lib/drawingTools';
import { createField } from '../lib/fields';
import { isBoundary } from '../lib/boundaryRegion';
import { selectionBox, grips, gripScale, rotateAbout, transformShape, type GripKey, type Box } from '../lib/transform';
import { BOOL_OPS, isClosedShape } from '../lib/boolean';
import { saveMyObject } from '../lib/myObjects';
import { askText } from '../lib/askText';
import { duplicateDrawing } from '../lib/duplicateDrawing';
import { isLocked } from '../lib/geometry';

// Bộ nhớ tạm Ctrl+C / Ctrl+V trong bảng vẽ.
let clipboard: Shape[] = [];
const ROT_GAP = 26; // px: tay nắm xoay nằm trên khung chọn
const SQUARE_TOOLS = new Set(['rect', 'solid']);
// Shift khi vẽ: góc làm tròn 15°, hoặc hình vuông cho chữ nhật/khối.
const constrainPoint = (a: Vec, b: Vec, square: boolean): Vec => {
  const dx = b[0] - a[0], dy = b[1] - a[1];
  if (square) { const k = Math.max(Math.abs(dx), Math.abs(dy)); return [fmt(a[0] + Math.sign(dx || 1) * k), fmt(a[1] + Math.sign(dy || 1) * k)]; }
  const ang = Math.round(Math.atan2(dy, dx) / (Math.PI / 12)) * (Math.PI / 12), r = Math.hypot(dx, dy);
  const r4 = (v: number) => Number(v.toFixed(4)); // đủ chính xác để góc đúng bội 15°
  return [r4(a[0] + r * Math.cos(ang)), r4(a[1] + r * Math.sin(ang))];
};
const KIND_VI: Record<string, string> = {
  polyline: 'Đường', bezier: 'Đường cong Bézier', catmull: 'Đường cong', circle: 'Tròn / elip', arc: 'Cung', rect: 'Chữ nhật', ngon: 'Đa giác đều',
  text: 'Chữ', point: 'Điểm', angle: 'Góc', axes: 'Hệ trục', plot: 'Đồ thị', parametric: 'Đường tham số', field: 'Trường', wave: 'Sóng', spring: 'Lò xo',
  zigzag: 'Zíc zắc', wall: 'Tường / mặt đất', brace: 'Dấu ngoặc', dimension: 'Kích thước', solid: 'Khối không gian', spatial: 'Hệ Oxyz', area: 'Miền tô',
  'boundary-region': 'Miền theo biên', projection: 'Phép chiếu', centroid: 'Khối tâm', node: 'Nút sơ đồ', connector: 'Dây nối', image: 'Ảnh', compound: 'Hình ghép',
};
export function shapeTitle(s: Shape): string {
  if (s.name) return s.name;
  if (s.kind === 'stencil') return (STENCILS as any)[s.type]?.title ?? 'Ký hiệu';
  const base = s.kind === 'polyline' && s.closed ? 'Đa giác' : KIND_VI[s.kind] ?? s.kind;
  const label = s.kind === 'text' ? s.text : (s as any).label;
  return label ? `${base} ${String(label).replace(/\$/g, '').slice(0, 18)}` : base;
}

export const InteractiveCanvas: React.FC = () => {
  const {
    shapes,
    selectedIds,
    activeTool,
    toolOptions,
    canvasConfig,
    viewport,
    setViewport,
    setSelectedIds,
    addShape,
    updateShape,
    updateShapes,
  } = useStore();
  const spaceDown = useRef(false);
  const [menu, setMenu] = useState<{ x: number; y: number; hits: Shape[] } | null>(null);
  const [cursor, setCursor] = useState<string | null>(null);

  const svgRef = useRef<SVGSVGElement | null>(null);

  // Mouse / Pointer states
  const [mathPos, setMathPos] = useState<Vec>([0, 0]); // math
  const [isPanning, setIsPanning] = useState(false);
  const [panStart, setPanStart] = useState<Vec>([0, 0]);

  // Snapping state
  const [snap, setSnap] = useState<SnapResult>({
    p: [0, 0],
    snapped: false,
    priority: 0,
    guideLines: [],
  });

  // Interactive drawing states
  const [dragState, setDragState] = useState<{
    mode: 'none' | 'draw' | 'move' | 'handle' | 'marquee' | 'transform';
    /** Khung biến đổi: tay nắm đang kéo, hình gốc lúc nhấn, khung bao lúc nhấn, góc xoay hiện tại. */
    grip?: GripKey;
    orig?: Shape[];
    box?: Box;
    angle?: number;
    startMath: Vec;
    currentMath: Vec;
    handleKey?: string;
    shapeId?: string;
    port?: number;
    points?: Vec[];
    /** Two-point tools: the first point is placed and the next click sets the end point. */
    armed?: boolean;
  }>({ mode: 'none', startMath: [0, 0], currentMath: [0, 0] });

  // Multi-point tool buffer (for polyline, catmull, angle, connector)
  const [clickBuffer, setClickBuffer] = useState<Vec[]>([]);
  // Switching tools drops a pending start point or point list.
  const [toolSeen, setToolSeen] = useState(activeTool);
  if (toolSeen !== activeTool) {
    setToolSeen(activeTool);
    setClickBuffer([]);
    if (dragState.mode === 'draw') setDragState({ mode: 'none', startMath: [0, 0], currentMath: [0, 0] });
  }

  // Coordinate view transform
  const view: View = useMemo(
    () => makeView(viewport, canvasConfig.length),
    [viewport, canvasConfig.length]
  );

  const ctx: Ctx = useMemo(() => {
    const byId = new Map<string, Shape>();
    shapes.forEach((s) => byId.set(s.id, s));
    return { byId, unitsPerPt: view.unitsPerPt };
  }, [shapes, view.unitsPerPt]);
  // Hình cùng nhóm được chọn cùng nhau (Ctrl+bấm: chọn riêng một hình trong nhóm).
  const unitIds = (id: string, single = false): string[] => {
    const s = shapes.find((x) => x.id === id);
    return !s || single || !s.group ? [id] : shapes.filter((x) => x.group === s.group).map((x) => x.id);
  };
  const selShapes = useMemo(() => shapes.filter((s) => selectedIds.includes(s.id)), [shapes, selectedIds]);
  const selBox = useMemo(() => (activeTool === 'select' && selShapes.length && !selShapes.every(isLocked) ? selectionBox(selShapes, ctx) : null), [activeTool, selShapes, ctx]);
  const drawingOrder=useMemo(()=>[...shapes.filter(s=>s.kind==='area'||s.kind==='boundary-region'),...shapes.filter(s=>s.kind!=='area'&&s.kind!=='boundary-region')],[shapes]);

  // Convert client mouse event to SVG screen coordinates
  const getScreenPos = useCallback((e: React.MouseEvent | React.PointerEvent): Vec => {
    if (!svgRef.current) return [0, 0];
    const rect = svgRef.current.getBoundingClientRect();
    return [e.clientX - rect.left, e.clientY - rect.top];
  }, []);

  // Handle Pan & Zoom
  const handleWheel = (e: React.WheelEvent) => {
    e.preventDefault();
    const zoomFactor = e.deltaY < 0 ? 1.08 : 0.92;
    const nextZoom = Math.min(4.0, Math.max(0.25, viewport.zoom * zoomFactor));

    const [sx, sy] = getScreenPos(e);
    const newOx = sx - (sx - viewport.ox) * (nextZoom / viewport.zoom);
    const newOy = sy - (sy - viewport.oy) * (nextZoom / viewport.zoom);

    setViewport({ zoom: nextZoom, ox: newOx, oy: newOy });
  };

  const handlePointerDown = (e: React.PointerEvent) => {
    const sPos = getScreenPos(e);
    setMenu(null);
    const hitsAt = (m: Vec) => [...drawingOrder].reverse().filter((s) => { try { return hitShape(s, ctx, m, 12 / view.k); } catch { return false; } });

    // Dịch khung nhìn: chuột giữa, Space + kéo, hoặc Alt + kéo trên chỗ trống (Alt + bấm lên hình là chọn vật bên dưới).
    if (e.button === 1 || spaceDown.current || (e.altKey && (activeTool !== 'select' || !hitsAt(view.toMath(sPos)).length))) {
      setIsPanning(true);
      setPanStart(sPos);
      try {
        e.currentTarget.setPointerCapture(e.pointerId);
      } catch {
        // ignore
      }
      return;
    }

    if (e.button !== 0) return; // Only primary button for drawing

    const rawMath = view.toMath(sPos);
    const currentSnap = findSnap(rawMath, shapes, ctx, canvasConfig, 18 / view.k);
    const p: Vec = currentSnap.snapped ? currentSnap.p : [fmt(rawMath[0]), fmt(rawMath[1])];

    // 1. SELECT Tool: Check handles first, then shapes
    // 1. SELECT Tool: Check handles first, then shapes, then marquee
    if (activeTool === 'select') {
      // Khung biến đổi: 8 tay nắm co giãn + tay nắm xoay. Tay nắm xoay luôn được ưu tiên; giữ Shift/Alt thì cả
      // tay nắm co giãn được ưu tiên hơn tay nắm riêng của hình (vd góc chữ nhật: Shift giữ tỉ lệ).
      const tryGrip = (onlyRotate: boolean): boolean => {
        if (!selBox) return false;
        const top = view.toScreen([(selBox.x0 + selBox.x1) / 2, selBox.y1]);
        const gs = grips(selBox).map((g) => ({ ...g, s: view.toScreen(g.p) }));
        const wide = Math.abs(gs[2].s[0] - gs[0].s[0]) > 14 || Math.abs(gs[4].s[1] - gs[2].s[1]) > 14;
        let grip: GripKey | null = dist(sPos, [top[0], top[1] - ROT_GAP]) <= 8 ? 'rot' : null;
        if (!grip && wide && !onlyRotate) for (const g of gs) if (dist(sPos, g.s) <= 6) { grip = g.key; break; }
        if (!grip) return false;
        useStore.getState().beginBatch();
        setDragState({ mode: 'transform', startMath: rawMath, currentMath: rawMath, grip, orig: selShapes, box: selBox, angle: 0 });
        try { e.currentTarget.setPointerCapture(e.pointerId); } catch { /* ignore */ }
        return true;
      };
      if (tryGrip(!(e.shiftKey || e.altKey))) return;
      if (selectedIds.length === 1) {
        const s = shapes.find((x) => x.id === selectedIds[0]);
        if (s) {
          const handles = controlHandles(s, ctx);
          for (const h of handles) {
            const hs = view.toScreen(h.p);
            if (dist(sPos, hs) <= 10) {
              useStore.getState().beginBatch();
              setDragState({
                mode: 'handle',
                startMath: p,
                currentMath: p,
                handleKey: h.key,
                shapeId: s.id,
              });
              try {
                e.currentTarget.setPointerCapture(e.pointerId);
              } catch {
                // ignore
              }
              return;
            }
          }
        }
      }

      if (tryGrip(false)) return;

      // Các hình tại chỗ bấm, từ trên xuống.
      const hits = hitsAt(rawMath);
      let hitId: string | null = hits[0]?.id ?? null;
      const single = e.ctrlKey || e.metaKey;
      if (e.altKey && hits.length) {
        // Alt + bấm: lần lượt chọn các vật nằm chồng nhau tại chỗ bấm.
        const cur = hits.findIndex((h) => selectedIds.includes(h.id));
        hitId = hits[(cur + 1) % hits.length].id;
        setSelectedIds(unitIds(hitId, single));
      } else if (hitId) {
        const unit = unitIds(hitId, single);
        if (e.shiftKey) {
          setSelectedIds(selectedIds.includes(hitId) ? selectedIds.filter((id) => !unit.includes(id)) : [...selectedIds, ...unit.filter((id) => !selectedIds.includes(id))]);
        } else if (!selectedIds.includes(hitId) || single) {
          setSelectedIds(unit);
        }
      }

      if (hitId) {
        useStore.getState().beginBatch();
        setDragState({
          mode: 'move',
          startMath: p,
          currentMath: p,
          shapeId: hitId,
        });
      } else {
        // Click on empty space: start marquee / box area selection
        if (!e.shiftKey) {
          setSelectedIds([]);
        }
        setDragState({
          mode: 'marquee',
          startMath: rawMath,
          currentMath: rawMath,
        });
      }
      try {
        e.currentTarget.setPointerCapture(e.pointerId);
      } catch {
        // ignore
      }
      return;
    }

    if(activeTool==='boundary-region') {
      const boundary=[...shapes].reverse().find(s=>isBoundary(s)&&hitShape(s,ctx,rawMath,8/view.k));
      if(boundary)setSelectedIds(selectedIds.includes(boundary.id)?selectedIds.filter(id=>id!==boundary.id):[...selectedIds.filter(id=>shapes.some(s=>s.id===id&&isBoundary(s))),boundary.id]);
      return;
    }
    if(activeTool==='field') {
      const id=uid('field');addShape(createField(id,p,{...DEFAULT_STYLE,stroke:'#0284c7',thickness:.7}));
      useStore.getState().setActiveTool('select');useStore.getState().setSelectedIds([id]);return;
    }
    if(activeTool==='centroid') {
      const id=uid('center');
      addShape({id,kind:'centroid',points:[{p:[p[0]-1,p[1]],weight:1,label:'A'},{p:[p[0]+1,p[1]],weight:1,label:'B'}],label:'$G$',showPoints:true,showSpokes:false,radius:.12,style:{...DEFAULT_STYLE}});
      useStore.getState().setActiveTool('select');useStore.getState().setSelectedIds([id]);return;
    }
    if(activeTool==='area') {
      const plots=shapes.filter(s=>s.kind==='plot');
      const plot=plots.find(s=>hitShape(s,ctx,p,8/view.k))??(plots.length===1?plots[0]:undefined);
      if(plot){const id=uid('area');addShape({id,kind:'area',plotId:plot.id,lowerId:null,a:plot.a,b:plot.b,pattern:'fill',style:{...DEFAULT_STYLE,fill:'#0284c7',fillOpacity:.2}});useStore.getState().setActiveTool('select');useStore.getState().setSelectedIds([id]);}
      return;
    }
    // Objects placed with a single click.
    if (activeTool === 'spatial' || activeTool === 'parametric') {
      addShape(activeTool === 'spatial' ? createSpatial(uid('space'), p) : { id: uid('curve'), kind: 'parametric', p, xExpr: 't', yExpr: '0', tmin: 0, tmax: 4, samples: 120, scale: 1, pointCount: 0, showLabels: false, style: { ...DEFAULT_STYLE } });
      useStore.getState().setActiveTool('select');
      useStore.getState().setSelectedIds([useStore.getState().shapes.at(-1)!.id]);
      return;
    }
    if (activeTool === 'projection') {
      const projId = uid('proj');
      const newShape: Shape = {
        id: projId,
        kind: 'projection',
        p: p,
        showX: toolOptions.projShowX,
        showY: toolOptions.projShowY,
        dot: true,
        footDots: toolOptions.projFootDots,
        labelX: fs(p[0]),
        labelY: fs(p[1]),
        style: { ...DEFAULT_STYLE, thickness: 0.4, dash: 'dashed' },
      };
      addShape(newShape);
      return;
    }

    // 3. POINT / MARKER (1-Click Instant)
    if (activeTool === 'point') {
      const newShape: Shape = {
        id: uid('pt'),
        kind: 'point',
        p: p,
        marker: toolOptions.pointMarker,
        label: '',
        labelAnchor: 'north',
        style: { ...DEFAULT_STYLE },
      };
      addShape(newShape);
      return;
    }

    // 4. TEXT / MATH (1-Click Instant - No blocking prompt!)
    if (activeTool === 'text') {
      const newShape: Shape = {
        id: uid('txt'),
        kind: 'text',
        p: p,
        text: toolOptions.textDefault || '$A$',
        anchor: 'west',
        padding: 3,
        frame: toolOptions.textFrame,
        style: { ...DEFAULT_STYLE },
      };
      addShape(newShape);
      return;
    }

    // 5. STENCIL (1-Click Instant)
    if (activeTool === 'stencil') {
      const def = STENCILS[toolOptions.stencilType];
      const newShape: Shape = {
        id: uid('st'),
        kind: 'stencil',
        type: toolOptions.stencilType,
        p: p,
        rot: 0,
        scale: 1,
        label: def?.defaultLabel || '',
        style: { ...DEFAULT_STYLE },
      };
      addShape(newShape);
      return;
    }

    // 6. NODE (1-Click Instant)
    if (activeTool === 'node') {
      const nodeCount = shapes.filter((x) => x.kind === 'node').length + 1;
      const newShape: Shape = {
        id: uid('node'),
        kind: 'node',
        p: p,
        text: `Node ${nodeCount}`,
        name: `n${nodeCount}`,
        frame: toolOptions.nodeFrame,
        padding: 6,
        style: { ...DEFAULT_STYLE, fill: '#ffffff', fillOpacity: 0.9 },
      };
      addShape(newShape);
      return;
    }

    // 7. Connect a terminal, junction point or diagram node to another.
    if (activeTool === 'connector') {
      const candidates=shapes.flatMap<{s:Shape;p:Vec;port:number;d:number}>(s=>s.kind==='stencil'?stencilPorts(s).map((q,port)=>({s,p:q,port,d:dist(q,p)})):s.kind==='point'||s.kind==='node'?[{s,p:s.p,port:0,d:dist(s.p,p)}]:[]);
      const target=candidates.filter(q=>q.d<Math.max(12/view.k,q.s.kind==='node'?.5:0)).sort((a,b)=>a.d-b.d)[0];
      if (target) {
        if (clickBuffer.length === 0) {
          setClickBuffer([target.p]);
          setDragState({ mode: 'draw', startMath: target.p, currentMath: target.p, shapeId: target.s.id, port:target.port });
        } else {
          const fromNode = shapes.find(s=>s.id===dragState.shapeId);
          if (fromNode && (fromNode.id!==target.s.id||dragState.port!==target.port)) {
            const diagram=fromNode.kind==='node'&&target.s.kind==='node';
            const newConn: Shape = {
              id: uid('conn'),
              kind: 'connector',
              from: fromNode.id,
              to: target.s.id,
              fromPort:dragState.port,toPort:target.port,route:diagram?'straight':'hv',
              label: diagram?toolOptions.connectorLabel:'',
              style: { ...DEFAULT_STYLE, markEnd: diagram?'stealth':null },
            };
            addShape(newConn);
            useStore.getState().setActiveTool('select');useStore.getState().setSelectedIds([newConn.id]);
          }
          setClickBuffer([]);
          setDragState({ mode: 'none', startMath: [0, 0], currentMath: [0, 0] });
        }
      }
      return;
    }

    // 8. ANGLE (Click 3 points: A -> O -> B)
    if (activeTool === 'angle' || activeTool === 'right-angle') {
      const nextBuf = [...clickBuffer, p];
      if (nextBuf.length === 3) {
        const [ptA, ptO, ptB] = nextBuf;
        const isRight = activeTool === 'right-angle' || toolOptions.angleType === 'right';
        const newAngle: Shape = {
          id: uid('ang'),
          kind: 'angle',
          a: ptA,
          o: ptO,
          b: ptB,
          type: isRight ? 'right' : 'angle',
          label: isRight ? '' : toolOptions.angleLabel,
          radius: 0.5,
          style: { ...DEFAULT_STYLE },
        };
        addShape(newAngle);
        setClickBuffer([]);
      } else {
        setClickBuffer(nextBuf);
      }
      return;
    }

    // 9. POLYLINE & CATMULL (Sequence of clicks)
    if (activeTool === 'polyline' || activeTool === 'catmull' || activeTool === 'polygon') {
      const nextBuf = [...clickBuffer, e.shiftKey && clickBuffer.length ? constrainPoint(clickBuffer[clickBuffer.length - 1], p, false) : p];
      setClickBuffer(nextBuf);
      setDragState({ mode: 'draw', startMath: p, currentMath: p, points: nextBuf });
      return;
    }

    // 10. TWO-POINT TOOLS (Line, Rect, Circle, Arc, Solid, Axes, Wave, Spring, Zigzag, Wall, Brace, Plot…)
    //     Click the start, then click the end; dragging from start to end works too.
    if (dragState.mode === 'draw' && dragState.armed) {
      const q = e.shiftKey ? constrainPoint(dragState.startMath, p, SQUARE_TOOLS.has(activeTool)) : p;
      if (dist(dragState.startMath, q) > 1e-6) {
        createShapeFromInteraction(dragState.startMath, q);
        setDragState({ mode: 'none', startMath: [0, 0], currentMath: [0, 0] });
      }
      return;
    }
    if (!TWO_POINT_TOOLS.has(activeTool)) return;
    setDragState({
      mode: 'draw',
      startMath: p,
      currentMath: p,
    });

    try {
      e.currentTarget.setPointerCapture(e.pointerId);
    } catch {
      // ignore
    }
  };

  const handlePointerMove = (e: React.PointerEvent) => {
    const sPos = getScreenPos(e);

    if (isPanning) {
      const dx = sPos[0] - panStart[0];
      const dy = sPos[1] - panStart[1];
      setViewport({ ox: viewport.ox + dx, oy: viewport.oy + dy });
      setPanStart(sPos);
      return;
    }

    const rawMath = view.toMath(sPos);

    // Compute magnetic snap
    const curSnap = findSnap(rawMath, shapes, ctx, canvasConfig, 18 / view.k);
    setSnap(curSnap);

    const activeP: Vec = curSnap.snapped ? curSnap.p : [fmt(rawMath[0]), fmt(rawMath[1])];
    setMathPos(activeP);

    if (dragState.mode === 'none' && activeTool === 'select' && selBox) {
      // Con trỏ đổi hình khi đi qua tay nắm của khung biến đổi.
      const top = view.toScreen([(selBox.x0 + selBox.x1) / 2, selBox.y1]);
      const g = dist(sPos, [top[0], top[1] - ROT_GAP]) <= 8 ? 'rot' : grips(selBox).find((q) => dist(sPos, view.toScreen(q.p)) <= 6)?.key;
      const next = !g ? null : g === 'rot' ? 'grab' : g === 'n' || g === 's' ? 'ns-resize' : g === 'e' || g === 'w' ? 'ew-resize' : g === 'nw' || g === 'se' ? 'nwse-resize' : 'nesw-resize';
      if (next !== cursor) setCursor(next);
    }

    if (dragState.mode === 'draw') {
      const q = e.shiftKey ? constrainPoint(dragState.startMath, activeP, SQUARE_TOOLS.has(activeTool) && !['polyline', 'catmull', 'polygon'].includes(activeTool)) : activeP;
      setDragState((prev) => ({ ...prev, currentMath: q }));
    } else if (dragState.mode === 'transform' && dragState.orig && dragState.box && dragState.grip) {
      const b = dragState.box;
      let m, angle = 0;
      if (dragState.grip === 'rot') {
        const c: Vec = [(b.x0 + b.x1) / 2, (b.y0 + b.y1) / 2];
        const a0 = Math.atan2(dragState.startMath[1] - c[1], dragState.startMath[0] - c[0]), a1 = Math.atan2(rawMath[1] - c[1], rawMath[0] - c[0]);
        angle = (a1 - a0) * 180 / Math.PI;
        angle = e.shiftKey ? Math.round(angle / 15) * 15 : Math.round(angle);
        m = rotateAbout(c, angle);
      } else m = gripScale(b, dragState.grip, dragState.startMath, rawMath, e.shiftKey, e.altKey);
      updateShapes(dragState.orig.map((s) => transformShape(s, m)));
      setDragState((prev) => ({ ...prev, currentMath: rawMath, angle }));
    } else if (dragState.mode === 'move' && dragState.shapeId) {
      // Shift: chỉ đi ngang hoặc dọc.
      let target = activeP;
      if (e.shiftKey) {
        const dx = activeP[0] - dragState.startMath[0], dy = activeP[1] - dragState.startMath[1];
        target = Math.abs(dx) >= Math.abs(dy) ? [activeP[0], dragState.startMath[1]] : [dragState.startMath[0], activeP[1]];
      }
      const d: Vec = [target[0] - dragState.currentMath[0], target[1] - dragState.currentMath[1]];
      const idsToMove = selectedIds.includes(dragState.shapeId) ? selectedIds : unitIds(dragState.shapeId);
      if (d[0] || d[1]) updateShapes(shapes.filter((s) => idsToMove.includes(s.id)).map((s) => moveShape(s, d)));
      setDragState((prev) => ({ ...prev, currentMath: target }));
    } else if (dragState.mode === 'handle' && dragState.shapeId && dragState.handleKey) {
      const target = shapes.find((s) => s.id === dragState.shapeId);
      if (target) {
        // Parameter handles of a stencil ("h:…") follow the pointer freely: grid snapping would
        // quantise small sizes such as a magnet gap to whole grid steps.
        const handleP: Vec = dragState.handleKey.startsWith('h:') ? [Number(rawMath[0].toFixed(2)), Number(rawMath[1].toFixed(2))] : activeP;
        updateShape(target.id, applyHandle(target, dragState.handleKey, handleP));
      }
      setDragState((prev) => ({ ...prev, currentMath: activeP }));
    } else if (dragState.mode === 'marquee') {
      setDragState((prev) => ({ ...prev, currentMath: rawMath }));
      const x0 = Math.min(dragState.startMath[0], rawMath[0]);
      const y0 = Math.min(dragState.startMath[1], rawMath[1]);
      const x1 = Math.max(dragState.startMath[0], rawMath[0]);
      const y1 = Math.max(dragState.startMath[1], rawMath[1]);
      if (dist(dragState.startMath, rawMath) > 0.05) {
        const matched = shapes
          .filter((s) => shapeIntersectsBox(s, ctx, [x0, y0, x1, y1]))
          .flatMap((s) => unitIds(s.id));
        setSelectedIds([...new Set(matched)]);
      }
    }
  };

  const handlePointerUp = (e: React.PointerEvent) => {
    try {
      e.currentTarget.releasePointerCapture(e.pointerId);
    } catch {
      // ignore
    }

    if (isPanning) {
      setIsPanning(false);
      return;
    }

    if (dragState.mode === 'draw' && activeTool !== 'polyline' && activeTool !== 'catmull' && activeTool !== 'polygon' && activeTool !== 'connector') {
      if (dragState.armed) return;
      const p1 = dragState.startMath;
      const p2 = dragState.currentMath;
      // A real drag (a few pixels) creates the shape at once; a plain click only places the start point.
      if (dist(view.toScreen(p1), view.toScreen(p2)) > 4) {
        createShapeFromInteraction(p1, p2);
        setDragState({ mode: 'none', startMath: [0, 0], currentMath: [0, 0] });
      } else {
        setDragState((prev) => ({ ...prev, armed: true }));
      }
    } else if (dragState.mode === 'move' || dragState.mode === 'handle' || dragState.mode === 'marquee' || dragState.mode === 'transform') {
      useStore.getState().endBatch();
      setDragState({ mode: 'none', startMath: [0, 0], currentMath: [0, 0] });
    }
  };

  // Finish multi-click tools on double-click or Enter key
  const finishMultiPointTool = () => {
    if ((activeTool === 'polyline' || activeTool === 'catmull' || activeTool === 'polygon') && clickBuffer.length >= (activeTool==='polygon'?3:2)) {
      if (activeTool === 'polyline'||activeTool==='polygon') {
        addShape({
          id: uid('poly'),
          kind: 'polyline',
          pts: clickBuffer,
          closed: activeTool==='polygon',
          style: { ...DEFAULT_STYLE },
        });
      } else {
        addShape({
          id: uid('cat'),
          kind: 'catmull',
          pts: clickBuffer,
          tension: 0.5,
          closed: false,
          style: { ...DEFAULT_STYLE },
        });
      }
      setClickBuffer([]);
      setDragState({ mode: 'none', startMath: [0, 0], currentMath: [0, 0] });
    }
  };

  // Create a shape from its start and end points (two clicks or one drag).
  const createShapeFromInteraction = (p1: Vec, p2: Vec) => {

    switch (activeTool) {
      case 'line':
        addShape({ id: uid('line'), kind: 'polyline', pts: [p1, p2], closed: false, style: { ...DEFAULT_STYLE, markEnd: null } });
        break;
      case 'arrow':
        addShape({ id: uid('line'), kind: 'polyline', pts: [p1, p2], closed: false, style: { ...DEFAULT_STYLE, markEnd: 'stealth' } });
        break;
      case 'dimension':
        addShape({ id: uid('dim'), kind: 'dimension', p1, p2: p2, label: '$d$', offset: -0.6, style: { ...DEFAULT_STYLE, markStart: 'stealth', markEnd: 'stealth' } });
        break;
      case 'rect': {
        const cornerA = p1;
        const cornerB = p2;
        addShape({
          id: uid('rect'),
          kind: 'rect',
          a: cornerA,
          b: cornerB,
          radius: toolOptions.rectRadius,
          style: { ...DEFAULT_STYLE },
        });
        break;
      }

      case 'circle': {
        const r = fmt(dist(p1, p2));
        addShape({
          id: uid('circ'),
          kind: 'circle',
          c: p1,
          rx: r,
          ry: r,
          style: { ...DEFAULT_STYLE },
        });
        break;
      }

      case 'arc': {
        const r = fmt(dist(p1, p2));
        const a1 = Math.round((Math.atan2(p2[1] - p1[1], p2[0] - p1[0]) * 180) / Math.PI);
        const normA1 = a1 < 0 ? a1 + 360 : a1;
        addShape({
          id: uid('arc'),
          kind: 'arc',
          c: p1,
          r,
          start: normA1,
          stop: normA1 + 90,
          mode: toolOptions.arcMode,
          style: { ...DEFAULT_STYLE },
        });
        break;
      }

      case 'ngon': {
        const r = fmt(dist(p1, p2));
        addShape({
          id: uid('ngon'),
          kind: 'ngon',
          c: p1,
          r,
          n: toolOptions.ngonSides,
          rot: 0,
          style: { ...DEFAULT_STYLE },
        });
        break;
      }

      case 'axes': {
        const xmin = Math.min(p1[0], p2[0]);
        const xmax = Math.max(p1[0], p2[0]);
        const ymin = Math.min(p1[1], p2[1]);
        const ymax = Math.max(p1[1], p2[1]);
        addShape({
          id: uid('ax'),
          kind: 'axes',
          axisMark: '>',
          xmin,
          xmax,
          ymin,
          ymax,
          xlabel: '$x$',
          ylabel: '$y$',
          origin: true,
          ticks: true,
          tickLabels: false,
          tickStep: 1,
          grid: false,
          style: { ...DEFAULT_STYLE },
        });
        break;
      }

      case 'plot': {
        const a = Math.min(p1[0], p2[0]);
        const b = Math.max(p1[0], p2[0]);
        addShape({
          id: uid('plt'),
          kind: 'plot',
          expr: toolOptions.plotExpr,
          a,
          b,
          samples: toolOptions.plotSamples,
          style: { ...DEFAULT_STYLE, stroke: '#0284c7', thickness: 1.2 },
        });
        break;
      }

      case 'wave': {
        const pt2: Vec = p2;
        addShape({
          id: uid('wave'),
          kind: 'wave',
          p1,
          p2: pt2,
          amplitude: toolOptions.waveA,
          wavelength: toolOptions.waveLambda,
          phase: toolOptions.wavePhase,
          style: { ...DEFAULT_STYLE, stroke: '#0284c7', thickness: 1.2 },
        });
        break;
      }

      case 'solid': {
        const a = p1;
        const b = p2;
        addShape({
          id: uid('sol'),
          kind: 'solid',
          solid: toolOptions.solidType,
          a,
          b,
          labels: true,
          style: { ...DEFAULT_STYLE },
        });
        break;
      }

      case 'spring': {
        const pt2: Vec = p2;
        addShape({
          id: uid('sp'),
          kind: 'spring',
          p1,
          p2: pt2,
          amplitude: toolOptions.springAmp,
          segments: toolOptions.springSeg,
          style: { ...DEFAULT_STYLE },
        });
        break;
      }

      case 'zigzag': {
        const pt2: Vec = p2;
        addShape({
          id: uid('zz'),
          kind: 'zigzag',
          p1,
          p2: pt2,
          amplitude: toolOptions.zigzagAmp,
          segments: toolOptions.zigzagSeg,
          style: { ...DEFAULT_STYLE },
        });
        break;
      }

      case 'wall': {
        const pt2: Vec = p2;
        addShape({
          id: uid('wl'),
          kind: 'wall',
          p1,
          p2: pt2,
          side: toolOptions.wallSide,
          spacing: 0.25,
          len: 0.2,
          style: { ...DEFAULT_STYLE },
        });
        break;
      }

      case 'brace': {
        const pt2: Vec = p2;
        addShape({
          id: uid('brc'),
          kind: 'brace',
          p1,
          p2: pt2,
          amplitude: 0.35,
          label: toolOptions.braceLabel,
          flip: false,
          style: { ...DEFAULT_STYLE },
        });
        break;
      }

      case 'bezier': {
        const pt2: Vec = p2;
        const m = mid(p1, pt2);
        const normal = mul(perp(norm(sub(pt2, p1))), 0.8);
        addShape({
          id: uid('bez'),
          kind: 'bezier',
          pts: [p1, pt2, add(m, normal)],
          style: { ...DEFAULT_STYLE },
        });
        break;
      }
    }
  };

  // Keyboard shortcut listener
  const pendingStart = dragState.mode === 'draw' && !!dragState.armed;
  useEffect(() => {
    const handleKeyDown = (e: KeyboardEvent) => {
      if (e.target instanceof HTMLInputElement || e.target instanceof HTMLTextAreaElement || e.target instanceof HTMLSelectElement) return;

      const st = useStore.getState(), ctrl = e.ctrlKey || e.metaKey;
      const picked = () => st.shapes.filter((s) => st.selectedIds.includes(s.id));
      if (e.key === ' ') { spaceDown.current = true; if (e.target === document.body) e.preventDefault(); return; }
      if (ctrl && (e.key === 'g' || e.key === 'G')) { e.preventDefault(); if (e.shiftKey) st.ungroupSelected(); else st.groupSelected(); return; }
      if (ctrl && (e.key === 'c' || e.key === 'C' || e.key === 'x' || e.key === 'X') && st.selectedIds.length) {
        clipboard = picked();
        if (e.key === 'x' || e.key === 'X') st.deleteSelected();
        return;
      }
      if (ctrl && (e.key === 'v' || e.key === 'V') && clipboard.length) {
        e.preventDefault();
        const step = st.canvasConfig.gridStep;
        const copies = duplicateDrawing(clipboard, clipboard.map((s) => s.id), [step, -step]);
        st.setActiveTool('select'); st.insertShapes(copies); clipboard = copies;
        return;
      }
      if (e.key.startsWith('Arrow') && st.selectedIds.length && !ctrl) {
        // Mũi tên: dịch 0,1 đơn vị; Shift + mũi tên: 1 đơn vị.
        e.preventDefault();
        const k = e.shiftKey ? 1 : 0.1, d: Vec = e.key === 'ArrowLeft' ? [-k, 0] : e.key === 'ArrowRight' ? [k, 0] : e.key === 'ArrowUp' ? [0, k] : [0, -k];
        st.updateShapes(picked().map((s) => moveShape(s, d)));
        return;
      }
      if (e.key === 'Delete' || e.key === 'Backspace') {
        useStore.getState().deleteSelected();
      } else if (e.key === 'z' && (e.ctrlKey || e.metaKey) && !e.shiftKey) {
        e.preventDefault();
        useStore.getState().undo();
      } else if ((e.key === 'y' && (e.ctrlKey || e.metaKey)) || (e.key === 'z' && (e.ctrlKey || e.metaKey) && e.shiftKey)) {
        e.preventDefault();
        useStore.getState().redo();
      } else if ((e.key === 'a' || e.key === 'A') && (e.ctrlKey || e.metaKey)) {
        e.preventDefault();
        useStore.getState().setActiveTool('select');
        useStore.getState().selectAll();
      } else if ((e.key === 'd' || e.key === 'D') && (e.ctrlKey || e.metaKey)) {
        // Ctrl+D: nhân bản nhanh, lệch một bước lưới.
        e.preventDefault();
        const step = useStore.getState().canvasConfig.gridStep;
        useStore.getState().duplicateSelected([step, -step]);
      } else if (e.key === ']' || e.key === '}' || e.key === '[' || e.key === '{') {
        // ] / [ : lên / xuống một lớp; Shift: trên cùng / dưới cùng.
        if (e.ctrlKey || e.metaKey || e.altKey) return;
        useStore.getState().reorderSelected(e.key === ']' ? 'forward' : e.key === '}' ? 'front' : e.key === '[' ? 'backward' : 'back');
      } else if (e.key === 'Escape' && pendingStart) {
        // Esc with only the start point placed cancels that point and keeps the tool.
        setDragState({ mode: 'none', startMath: [0, 0], currentMath: [0, 0] });
      } else if (e.key === 'Escape') {
        setClickBuffer([]);
        setDragState({ mode: 'none', startMath: [0, 0], currentMath: [0, 0] });
        useStore.getState().setActiveTool('select');
      } else if (e.key === 'Enter') {
        finishMultiPointTool();
      }
    };

    const handleKeyUp = (e: KeyboardEvent) => { if (e.key === ' ') spaceDown.current = false; };
    window.addEventListener('keydown', handleKeyDown);
    window.addEventListener('keyup', handleKeyUp);
    return () => { window.removeEventListener('keydown', handleKeyDown); window.removeEventListener('keyup', handleKeyUp); };
  }, [clickBuffer, activeTool, pendingStart]);

  // Render SVG background grid
  const renderGrid = () => {
    if (!canvasConfig.showGrid) return null;
    const step = canvasConfig.gridStep * view.k;
    // Offset by -step / 2 so that inner circle at (step / 2, step / 2) aligns exactly with (viewport.ox, viewport.oy)
    const ox = (((viewport.ox - step / 2) % step) + step) % step;
    const oy = (((viewport.oy - step / 2) % step) + step) % step;

    return (
      <g className={"pointer-events-none opacity-40"}>
        <defs>
          <pattern
            id="canvasGrid"
            width={step}
            height={step}
            patternUnits="userSpaceOnUse"
            x={ox}
            y={oy}
          >
            <circle cx={step / 2} cy={step / 2} r={0.75} fill={'#64748b'} />
          </pattern>
        </defs>
        <rect width="100%" height="100%" fill="url(#canvasGrid)" />
      </g>
    );
  };

  // Render origin axes crosshair
  const renderOriginAxes = () => {
    const [ox, oy] = view.toScreen([0, 0]);
    return (
      <g className="pointer-events-none opacity-30">
        <line x1={0} y1={oy} x2="100%" y2={oy} stroke={'#0284c7'} strokeWidth={0.8} strokeDasharray="3 3" />
        <line x1={ox} y1={0} x2={ox} y2="100%" stroke={'#0284c7'} strokeWidth={0.8} strokeDasharray="3 3" />
        <circle cx={ox} cy={oy} r={2.5} fill={'#0284c7'} />
      </g>
    );
  };

  // Keep white strokes visible against the light canvas.
  const resolveColor = (c: string | null | undefined, fallback: string) => {
    if (!c) return fallback;
    if (c === '#ffffff' || c.toLowerCase() === 'white') return '#0f172a';
    return c;
  };

  // Render individual SVG Primitive
  const renderPrimitive = (pr: Prim, idx: number, isSelected: boolean) => {
    switch (pr.t) {
      case 'path': {
        if (pr.pts.length < 2) return null;
        const ptsScreen = pr.pts.map(view.toScreen);
        const measure = pathMeasure(pr.closed ? [...ptsScreen, ptsScreen[0]] : ptsScreen);
        const cmPixels = PX_PER_CM * viewport.zoom;
        const markLength=pr.st.markLength??.2,markInset=Math.min(pr.st.markInset??.05,markLength);
        const shorten = (mark: MarkSym | null) => !mark || mark === '|' ? 0 : (mark === 'stealth' ? markLength-markInset : markLength) * cmPixels;
        const trimmed = pr.closed ? ptsScreen : measure.trim(shorten(pr.st.markStart), shorten(pr.st.markEnd));
        const coords = (p: Vec) => `${p[0].toFixed(3)},${p[1].toFixed(3)}`;
        const d = pr.cubics?.length
          ? `M ${coords(view.toScreen(pr.cubics[0][0]))} ` + pr.cubics.map(([, end, c1, c2]) => `C ${coords(view.toScreen(c1))} ${coords(view.toScreen(c2))} ${coords(view.toScreen(end))}`).join(' ')
          : trimmed.length ? `M ${trimmed.map(coords).join(' L ')} ${pr.closed ? 'Z' : ''}` : '';
        // Hình ghép: thêm các lỗ, tô theo even-odd.
        const holesD = pr.holes?.length ? ' ' + pr.holes.map((h) => `M ${h.map(view.toScreen).map(coords).join(' L ')} Z`).join(' ') : '';
        const strokeColor = pr.st.stroke===null?'none':isSelected ? '#38bdf8' : resolveColor(pr.st.stroke, '#0f172a');
        const strokeW = pr.st.width * view.pt;
        const strokeDash = pr.st.dash === 'dashed' ? '5 4' : pr.st.dash === 'dotted' ? '2 3' : undefined;

        return (
          <g key={idx}>
            <path
              d={d + holesD}
              fillRule={holesD ? 'evenodd' : undefined}
              fill={pr.st.fill ? pr.st.fill : 'none'}
              fillOpacity={pr.st.fill ? pr.st.fillOpacity : 1}
              stroke={strokeColor}
              strokeWidth={strokeW}
              strokeDasharray={strokeDash}
              strokeLinecap="round"
              strokeLinejoin="round"
            />
            {/* Arrow at end */}
            {pr.st.markEnd && measure.total > 0 && renderArrowHead(measure.at(measure.total).p, measure.at(measure.total).direction, pr.st.markEnd, pr.st.markFill !== false, strokeColor, strokeW,pr.st)}
            {/* Arrow at start */}
            {pr.st.markStart && measure.total > 0 && renderArrowHead(measure.at(0).p, mul(measure.at(0).direction, -1), pr.st.markStart, pr.st.markFill !== false, strokeColor, strokeW,pr.st)}
            {/* Arrow at mid */}
            {pr.st.markMid && measure.total > 0 && renderArrowHead(measure.at(measure.total*(pr.st.markPosition??.5)).p, measure.at(measure.total*(pr.st.markPosition??.5)).direction, pr.st.markMid, pr.st.markFill !== false, strokeColor, strokeW,pr.st)}
          </g>
        );
      }

      case 'dot': {
        const [sx, sy] = view.toScreen(pr.p);
        const rPix = Math.max(2, pr.r * view.pt);
        return (
          <circle
            key={idx}
            cx={sx}
            cy={sy}
            r={rPix}
            fill={isSelected ? '#38bdf8' : resolveColor(pr.fill, '#0f172a')}
            stroke={pr.stroke ? resolveColor(pr.stroke, '#0f172a') : undefined}
            strokeWidth={pr.strokeW * view.pt}
          />
        );
      }

      case 'text': {
        const [sx, sy] = view.toScreen(pr.p);
        const u = anchorUnit(pr.anchor);
        const segs = labelSegments(pr.text);
        const fontPx = (pr.st.fontSize??FONT_PT) * view.pt;
        const hasVector = segs.some(s => s.vector);
        const widths = segs.map(s => [...s.text].length * (s.kind === 'normal' ? .55 : .4) * fontPx);
        const textWidth = widths.reduce((a,b) => a+b,0);
        const textLeft = u[0] > .3 ? -textWidth : u[0] < -.3 ? 0 : -textWidth/2;
        const segmentX = (i: number) => textLeft + widths.slice(0,i).reduce((a,b) => a+b,0);
        const baselineShift = { normal: 0, sub: fontPx / 3, sup: -fontPx / 3 };
        const paddingPx = pr.padding * view.pt;
        const offX = -u[0] * paddingPx;
        const offY = u[1] * (fontPx / 2 + paddingPx);

        return (
          <g key={idx} transform={`translate(${sx + offX}, ${sy + offY})`}>
            {pr.frame === 'rect' && (
              <rect
                x={-24}
                y={-12}
                width={48}
                height={22}
                rx={2}
                fill={pr.bg || ('#ffffff')}
                stroke={isSelected ? '#38bdf8' : pr.st.stroke || '#64748b'}
                strokeWidth={1}
              />
            )}
            <text
              textAnchor={hasVector ? 'start' : u[0] > 0.3 ? 'end' : u[0] < -0.3 ? 'start' : 'middle'}
              dominantBaseline="middle"
              className="font-medium select-none"
              fontSize={fontPx}
              fill={isSelected ? '#38bdf8' : resolveColor(pr.st.stroke, '#0f172a')}
            >
              {segs.map((seg, sIdx) => (
                <tspan
                  key={sIdx}
                  x={hasVector ? segmentX(sIdx) : undefined}
                  textLength={hasVector ? widths[sIdx] : undefined}
                  lengthAdjust={hasVector ? 'spacingAndGlyphs' : undefined}
                  className={seg.math ? 'font-serif italic' : ''}
                  fontWeight={seg.bold ? 700 : undefined}
                  dy={baselineShift[seg.kind] - (sIdx > 0 ? baselineShift[segs[sIdx - 1].kind] : 0)}
                  fontSize={seg.kind === 'normal' ? fontPx : fontPx * 0.75}
                >
                  {seg.text}
                </tspan>
              ))}
            </text>
            {segs.map((seg,i) => seg.vector && <path key={`accent-${i}`} data-vector-accent="true"
              d={`M ${segmentX(i)} ${-fontPx*.65} h ${widths[i]} m ${-fontPx*.2} ${-fontPx*.15} l ${fontPx*.2} ${fontPx*.15} l ${-fontPx*.2} ${fontPx*.15}`}
              fill="none" stroke={isSelected ? '#38bdf8' : resolveColor(pr.st.stroke, '#0f172a')} strokeWidth={Math.max(.6,fontPx*.055)}/>)}
          </g>
        );
      }

      case 'image': {
        const [sx, sy] = view.toScreen(pr.p);
        const wPix = pr.w * view.k;
        const hPix = pr.h * view.k;
        return (
          <image
            key={idx}
            href={pr.src}
            x={sx - wPix / 2}
            y={sy - hPix / 2}
            width={wPix}
            height={hPix}
            opacity={pr.opacity}
          />
        );
      }
    }
  };

  const renderArrowHead = (tip: Vec, direction: Vec, symbol: MarkSym, filled: boolean, color: string, strokeWidth: number, size: {markLength?:number;markWidth?:number;markInset?:number} = {}) => {
    const scale = PX_PER_CM * viewport.zoom;
    const length = (size.markLength??.2) * scale;
    const width = (size.markWidth??.15) * scale;
    const at = (x: number, y: number) => add(tip, add(mul(direction, -x), mul(perp(direction), y)));
    const fill = filled ? color : 'none';
    if (symbol === '|') {
      const a = at(0, -width / 2), b = at(0, width / 2);
      return <line data-arrow-symbol={symbol} x1={a[0]} y1={a[1]} x2={b[0]} y2={b[1]} stroke={color} strokeWidth={strokeWidth} />;
    }
    if (symbol === 'o') {
      const center = at(length / 2, 0);
      return <ellipse data-arrow-symbol={symbol} cx={center[0]} cy={center[1]} rx={length / 2} ry={width / 2}
        transform={`rotate(${Math.atan2(direction[1], direction[0]) * 180 / Math.PI} ${center[0]} ${center[1]})`}
        fill={fill} stroke={color} strokeWidth={strokeWidth} />;
    }
    const points = [tip, at(length, width / 2)];
    if (symbol === 'stealth') points.push(at(length - Math.min(size.markInset??.05,size.markLength??.2) * scale, 0));
    points.push(at(length, -width / 2));
    return <polygon data-arrow-symbol={symbol} points={points.map(p => p.join(',')).join(' ')} fill={fill} stroke={color} strokeWidth={strokeWidth} strokeLinejoin="miter" />;
  };

  // Render Control Handles for selected shapes
  const renderHandles = () => {
    if (selectedIds.length !== 1 || activeTool !== 'select') return null;
    const s = shapes.find((x) => x.id === selectedIds[0]);
    if (!s) return null;
    const handles = controlHandles(s, ctx);

    return (
      <g className="pointer-events-none">
        {handles.map((h, i) => {
          const [hx, hy] = view.toScreen(h.p);
          return (
            <g key={i}>
              <circle
                cx={hx}
                cy={hy}
                r={5.5}
                fill="#ffffff"
                stroke="#0284c7"
                strokeWidth={2}
                className="cursor-move shadow-md"
              />
            </g>
          );
        })}
      </g>
    );
  };

  // Render Live WYSIWYG Preview while dragging
  const renderPreview = () => {
    // 1. Multi-point tools preview (Polyline, Catmull, Angle)
    if (clickBuffer.length > 0) {
      const curScr = view.toScreen(dragState.currentMath);
      const lastScr = view.toScreen(clickBuffer[clickBuffer.length - 1]);

      return (
        <g className="pointer-events-none">
          {/* Clicked points */}
          {clickBuffer.map((pt, i) => {
            const [bx, by] = view.toScreen(pt);
            return (
              <g key={i}>
                <circle cx={bx} cy={by} r={4.5} fill="#38bdf8" stroke="#ffffff" strokeWidth={1.5} />
                <text x={bx + 8} y={by - 8} fill="#38bdf8" fontSize="10px" fontWeight="bold">
                  {i + 1}
                </text>
              </g>
            );
          })}

          {/* Lines connecting existing points */}
          {clickBuffer.length >= 2 && (
            <path
              d={`M ${clickBuffer.map(view.toScreen).map((p) => `${p[0]},${p[1]}`).join(' L ')}`}
              fill="none"
              stroke="#38bdf8"
              strokeWidth={1.5}
            />
          )}

          {/* Rubberband line to mouse */}
          <line
            x1={lastScr[0]}
            y1={lastScr[1]}
            x2={curScr[0]}
            y2={curScr[1]}
            stroke="#38bdf8"
            strokeWidth={1.5}
            strokeDasharray="4 3"
          />
          <circle cx={curScr[0]} cy={curScr[1]} r={3} fill="#0284c7" />
        </g>
      );
    }

    if (dragState.mode !== 'draw') return null;
    const p1 = dragState.startMath;
    const p2 = dragState.currentMath;
    const s1 = view.toScreen(p1);
    const s2 = view.toScreen(p2);

    // Render actual preview shape based on active tool!
    if (activeTool === 'rect') {
      const x = Math.min(s1[0], s2[0]);
      const y = Math.min(s1[1], s2[1]);
      const w = Math.abs(s2[0] - s1[0]);
      const h = Math.abs(s2[1] - s1[1]);
      return (
        <g className="pointer-events-none">
          <rect x={x} y={y} width={w} height={h} fill="rgba(56, 189, 248, 0.1)" stroke="#38bdf8" strokeWidth={1.5} strokeDasharray="4 3" />
        </g>
      );
    }

    if (activeTool === 'circle') {
      const rPix = Math.hypot(s2[0] - s1[0], s2[1] - s1[1]);
      return (
        <g className="pointer-events-none">
          <circle cx={s1[0]} cy={s1[1]} r={rPix} fill="rgba(56, 189, 248, 0.1)" stroke="#38bdf8" strokeWidth={1.5} strokeDasharray="4 3" />
          <line x1={s1[0]} y1={s1[1]} x2={s2[0]} y2={s2[1]} stroke="#38bdf8" strokeWidth={1} strokeDasharray="2 2" />
        </g>
      );
    }

    return (
      <g className="pointer-events-none opacity-85">
        <line
          x1={s1[0]}
          y1={s1[1]}
          x2={s2[0]}
          y2={s2[1]}
          stroke="#38bdf8"
          strokeWidth={1.8}
          strokeDasharray="4 3"
        />
        <circle cx={s1[0]} cy={s1[1]} r={3.5} fill="#38bdf8" />
        <circle cx={s2[0]} cy={s2[1]} r={4.5} fill="#0284c7" stroke="#ffffff" strokeWidth={1.5} />
      </g>
    );
  };

  // Render Magnetic Snap Indicator & Guides
  const renderSnapIndicator = () => {
    if (!snap.snapped || !snap.guidePoint) return null;
    const [gx, gy] = view.toScreen(snap.guidePoint);

    // If Priority 3 (Grid Snap), show a clean, crisp target dot without distracting text badges
    if (snap.priority === 3) {
      return (
        <g className="pointer-events-none z-40">
          <circle
            cx={gx}
            cy={gy}
            r={3.5}
            fill="#38bdf8"
            stroke="#ffffff"
            strokeWidth={1.5}
            className="opacity-95"
          />
        </g>
      );
    }

    // Priority 1 (Key Points) & Priority 2 (Axis Snap): show glowing ring, guidelines, and badge
    return (
      <g className="pointer-events-none z-40">
        {/* Dashed guide lines */}
        {snap.guideLines.map(([pA, pB], i) => {
          const [ax, ay] = view.toScreen(pA);
          const [bx, by] = view.toScreen(pB);
          return (
            <line
              key={i}
              x1={ax}
              y1={ay}
              x2={bx}
              y2={by}
              stroke={snap.priority === 1 ? '#f59e0b' : '#38bdf8'}
              strokeWidth={1}
              strokeDasharray="3 3"
              className="opacity-75"
            />
          );
        })}

        {/* Glowing snap circle */}
        <circle
          cx={gx}
          cy={gy}
          r={7}
          fill="none"
          stroke={snap.priority === 1 ? '#f59e0b' : '#38bdf8'}
          strokeWidth={2}
          className="animate-pulse"
        />
        <circle
          cx={gx}
          cy={gy}
          r={2.5}
          fill={snap.priority === 1 ? '#f59e0b' : '#38bdf8'}
        />

        {/* Badge label */}
        {snap.label && (
          <g transform={`translate(${gx + 10}, ${gy - 10})`}>
            <rect
              x={0}
              y={-10}
              width={snap.label.length * 6.5 + 10}
              height={16}
              rx={3}
              fill="#0f172a"
              stroke={snap.priority === 1 ? '#f59e0b' : '#38bdf8'}
              strokeWidth={1}
              className="opacity-95 shadow-md"
            />
            <text
              x={5}
              y={2}
              fill={snap.priority === 1 ? '#fde68a' : '#bae6fd'}
              fontSize="10px"
              fontFamily="sans-serif"
              fontWeight="600"
            >
              {snap.label}
            </text>
          </g>
        )}
      </g>
    );
  };

  // Khung biến đổi quanh lựa chọn: khung đứt, 8 tay nắm vuông, tay nắm xoay tròn phía trên.
  const renderTransformBox = () => {
    if (!selBox || activeTool !== 'select' || dragState.mode === 'marquee') return null;
    const a = view.toScreen([selBox.x0, selBox.y1]), c = view.toScreen([selBox.x1, selBox.y0]);
    const x = Math.min(a[0], c[0]), y = Math.min(a[1], c[1]), w = Math.abs(c[0] - a[0]), h = Math.abs(c[1] - a[1]);
    const wide = w > 14 || h > 14, cx = x + w / 2;
    return (
      <g className="pointer-events-none" data-transform-box="true">
        <rect x={x - 3} y={y - 3} width={w + 6} height={h + 6} fill="none" stroke="#0ea5e9" strokeWidth={1} strokeDasharray="4 3" />
        <line x1={cx} y1={y - 3} x2={cx} y2={y - ROT_GAP + 5} stroke="#0ea5e9" strokeWidth={1} />
        <circle cx={cx} cy={y - ROT_GAP} r={5} fill="#ffffff" stroke="#0ea5e9" strokeWidth={1.5} />
        {wide && grips(selBox).map((g) => { const s = view.toScreen(g.p); return <rect key={g.key} x={s[0] - 4} y={s[1] - 4} width={8} height={8} fill="#ffffff" stroke="#0ea5e9" strokeWidth={1.3} />; })}
        {dragState.mode === 'transform' && dragState.grip === 'rot' && <text x={cx + 10} y={y - ROT_GAP - 8} fill="#0369a1" fontSize="11px" fontWeight="bold">{dragState.angle ?? 0}°</text>}
      </g>
    );
  };

  // Menu chuột phải: chọn vật nằm chồng tại chỗ bấm, nhóm, ghép hình, lật/xoay, thứ tự lớp, lưu mẫu.
  const renderMenu = () => {
    if (!menu) return null;
    const st = useStore.getState(), sel = selShapes, closed = sel.filter((s) => isClosedShape(s, ctx));
    const run = (f: () => void) => () => { f(); setMenu(null); };
    const item = (label: string, f: () => void, keys?: string, disabled?: boolean) => (
      <button key={label} disabled={disabled} onClick={run(f)} className="flex w-full justify-between gap-6 px-3 py-1 text-left hover:bg-sky-50 disabled:opacity-40 disabled:hover:bg-transparent cursor-pointer">
        <span>{label}</span>{keys && <span className="text-slate-400">{keys}</span>}
      </button>
    );
    const sep = (k: string) => <div key={k} className="my-1 border-t border-slate-200" />;
    const grouped = sel.some((s) => s.group);
    return (
      <div className="absolute z-40 min-w-[220px] max-h-[94%] overflow-y-auto rounded-lg border border-slate-300 bg-white py-1 text-xs text-slate-800 shadow-xl" style={{ left: Math.min(menu.x, (svgRef.current?.clientWidth ?? 800) - 230), top: menu.y }}
        // Menu dài: đẩy lên cho vừa khung vẽ (không bị cắt mép dưới), quá cao thì cuộn trong menu.
        ref={(el) => { const H = el?.parentElement?.clientHeight; if (el && H && menu.y + el.offsetHeight > H - 6) el.style.top = Math.max(6, H - el.offsetHeight - 6) + 'px'; }}
        onPointerDown={(e) => e.stopPropagation()} onContextMenu={(e) => e.preventDefault()}>
        {menu.hits.length > 1 && <>
          <div className="px-3 py-1 font-semibold text-slate-500">Các vật tại đây (Alt + bấm để đổi)</div>
          {menu.hits.map((h, i) => <button key={h.id} onClick={run(() => setSelectedIds(unitIds(h.id, true)))} className={'flex w-full gap-2 px-3 py-1 text-left hover:bg-sky-50 cursor-pointer ' + (selectedIds.includes(h.id) ? 'font-semibold text-sky-700' : '')}><span className="w-4 text-slate-400">{i + 1}</span>{shapeTitle(h)}{h.group && <span className="ml-auto text-slate-400">nhóm</span>}</button>)}
          {sep('s0')}
        </>}
        {sel.length > 0 ? <>
          {item('Nhóm', () => st.groupSelected(), 'Ctrl+G', sel.length < 2)}
          {item('Bỏ nhóm', () => st.ungroupSelected(), 'Ctrl+Shift+G', !grouped)}
          {sep('s1')}
          {BOOL_OPS.map(([op, label]) => item('Ghép: ' + label, () => st.combineSelected(op), undefined, op === 'union' ? closed.length < 1 : closed.length < 2))}
          {sep('s2')}
          {item('Lật ngang', () => st.transformSelected('flipH'))}
          {item('Lật dọc', () => st.transformSelected('flipV'))}
          {item('Xoay 90° ngược chiều kim đồng hồ', () => st.transformSelected('rotate', 90))}
          {item('Xoay 90° theo chiều kim đồng hồ', () => st.transformSelected('rotate', -90))}
          {sep('s3')}
          {item('Đưa lên trên cùng', () => st.reorderSelected('front'), 'Shift+]')}
          {item('Đưa xuống dưới cùng', () => st.reorderSelected('back'), 'Shift+[')}
          {sel.length > 1 && <>
            {sep('s4')}
            {item('Căn trái', () => st.alignSelected('left'))}{item('Căn giữa (ngang)', () => st.alignSelected('hcenter'))}{item('Căn phải', () => st.alignSelected('right'))}
            {item('Căn trên', () => st.alignSelected('top'))}{item('Căn giữa (dọc)', () => st.alignSelected('vcenter'))}{item('Căn dưới', () => st.alignSelected('bottom'))}
            {item('Phân bố đều theo chiều ngang', () => st.alignSelected('hspace'), undefined, sel.length < 3)}{item('Phân bố đều theo chiều dọc', () => st.alignSelected('vspace'), undefined, sel.length < 3)}
          </>}
          {sep('s5')}
          {item('Sao chép', () => { clipboard = sel; }, 'Ctrl+C')}
          {item('Nhân bản', () => st.duplicateSelected([st.canvasConfig.gridStep, -st.canvasConfig.gridStep]), 'Ctrl+D')}
          {item('Lưu vào Mẫu của tôi…', () => {
            askText('Tên mẫu (dùng lại ở Thư viện vật lý → Mẫu của tôi):', sel.length === 1 ? shapeTitle(sel[0]) : '', 'vd: Con lắc lò xo nằm ngang').then((name) => { if (name !== null) saveMyObject(name, sel, ctx); });
          })}
          {item('Xóa', () => st.deleteSelected(), 'Delete')}
        </> : <>
          {item('Dán', () => { const step = st.canvasConfig.gridStep; const copies = duplicateDrawing(clipboard, clipboard.map((s) => s.id), [step, -step]); st.insertShapes(copies); clipboard = copies; }, 'Ctrl+V', !clipboard.length)}
          {item('Chọn tất cả', () => st.selectAll(), 'Ctrl+A')}
        </>}
      </div>
    );
  };

  // Render Area / Marquee Selection Box (Select Tool)
  const renderMarqueeBox = () => {
    if (dragState.mode !== 'marquee') return null;
    const p1 = view.toScreen(dragState.startMath);
    const p2 = view.toScreen(dragState.currentMath);
    const x = Math.min(p1[0], p2[0]);
    const y = Math.min(p1[1], p2[1]);
    const w = Math.abs(p2[0] - p1[0]);
    const h = Math.abs(p2[1] - p1[1]);

    if (w < 2 && h < 2) return null;

    return (
      <g className="pointer-events-none select-none">
        <rect
          x={x}
          y={y}
          width={w}
          height={h}
          rx={2}
          fill={'rgba(2, 132, 199, 0.10)'}
          stroke={'#0284c7'}
          strokeWidth={1}
          strokeDasharray="4 3"
        />
        {w > 40 && h > 20 && (
          <text
            x={x + 6}
            y={y + 14}
            fill={'#0284c7'}
            fontSize="10px"
            fontFamily="monospace"
            fontWeight="bold"
          >
            {`${selectedIds.length} đã chọn`}
          </text>
        )}
      </g>
    );
  };

  return (
    <div className={"relative w-full h-full overflow-hidden select-none flex flex-col transition-colors duration-150 bg-slate-50 text-slate-900"}>
      <svg
        ref={svgRef}
        className={`w-full h-full ${activeTool === 'select' ? 'cursor-default' : 'cursor-crosshair'}`}
        style={cursor && activeTool === 'select' ? { cursor } : undefined}
        onContextMenu={(e) => {
          e.preventDefault();
          if (activeTool !== 'select') { useStore.getState().setActiveTool('select'); return; }
          const sPos = getScreenPos(e), m = view.toMath(sPos);
          const hits = [...drawingOrder].reverse().filter((s) => { try { return hitShape(s, ctx, m, 12 / view.k); } catch { return false; } });
          if (hits.length && !hits.some((h) => selectedIds.includes(h.id))) setSelectedIds(unitIds(hits[0].id));
          if (!hits.length) setSelectedIds([]);
          setMenu({ x: sPos[0], y: sPos[1], hits });
        }}
        onWheel={handleWheel}
        onPointerDown={handlePointerDown}
        onPointerMove={handlePointerMove}
        onPointerUp={handlePointerUp}
        onDoubleClick={finishMultiPointTool}
      >
        {/* 1. Background Grid */}
        {renderGrid()}

        {/* 2. Math Origin Crosshair */}
        {renderOriginAxes()}

        {/* 3. Shapes Render Layer */}
        {drawingOrder.map((s) => {
          const isSelected = selectedIds.includes(s.id);
          const prims = shapePrims(s, ctx);
          return (
            <g key={s.id} id={`shape-${s.id}`}>
              {prims.map((pr, idx) => renderPrimitive(pr, idx, isSelected && s.kind !== 'spatial'))}
            </g>
          );
        })}

        {/* 4. Interactive Preview while Drawing */}
        {renderPreview()}

        {/* 5. Transform Handles for Selected Shapes */}
        {renderTransformBox()}
        {renderHandles()}

        {/* 6. Magnetic Snap Guides & Indicator */}
        {renderSnapIndicator()}

        {/* 7. Marquee Area Selection Box */}
        {renderMarqueeBox()}
      </svg>

      {renderMenu()}

      {/* Floating Instructions Banner when multi-point drawing */}
      {clickBuffer.length > 0 && (
        <div className={"absolute top-4 left-1/2 -translate-x-1/2 text-xs px-4 py-2 rounded-xl shadow-2xl flex items-center gap-3 z-30 transition-colors bg-white/95 border border-sky-400 text-sky-950 shadow-lg"}>
          <span>
            {activeTool === 'right-angle'
              ? `Đang vẽ ký hiệu góc vuông (Điểm ${clickBuffer.length}/3: A -> Đỉnh O -> B)`
              : activeTool === 'angle'
              ? `Đang vẽ ký hiệu góc (Điểm ${clickBuffer.length}/3: A -> Đỉnh O -> B)`
              : `Đang vẽ đường (${clickBuffer.length} điểm đã chọn)`}
          </span>
          <button
            onClick={finishMultiPointTool}
            className="px-2.5 py-1 bg-sky-600 hover:bg-sky-500 text-white rounded font-medium transition cursor-pointer"
          >
            Hoàn tất (Enter)
          </button>
          <button
            onClick={() => {
              setClickBuffer([]);
              setDragState({ mode: 'none', startMath: [0, 0], currentMath: [0, 0] });
            }}
            className={"px-2 py-1 rounded transition cursor-pointer bg-slate-100 hover:bg-slate-200 text-slate-700 border border-slate-300"}
          >
            Hủy (Esc)
          </button>
        </div>
      )}

      {dragState.mode === 'draw' && dragState.armed && (
        <div role="status" className="absolute top-4 left-1/2 -translate-x-1/2 text-xs px-4 py-2 rounded-xl flex items-center gap-3 z-30 bg-white/95 border border-sky-400 text-sky-950 shadow-lg">
          <span>
            Đã đặt điểm đầu ({fs(dragState.startMath[0])}; {fs(dragState.startMath[1])}) — bấm điểm kết thúc
            <span className="ml-2 font-mono text-sky-700">
              dài {fs(dist(dragState.startMath, dragState.currentMath))} · góc {fs(Math.atan2(dragState.currentMath[1] - dragState.startMath[1], dragState.currentMath[0] - dragState.startMath[0]) * 180 / Math.PI)}°
            </span>
          </span>
          <button
            onClick={() => setDragState({ mode: 'none', startMath: [0, 0], currentMath: [0, 0] })}
            className="px-2 py-1 rounded transition cursor-pointer bg-slate-100 hover:bg-slate-200 text-slate-700 border border-slate-300"
          >
            Hủy (Esc)
          </button>
        </div>
      )}

      {/* Floating HUD: Realtime Mathematical Coordinates & Snap Status */}
      <div className={"absolute bottom-3 left-3 backdrop-blur-md border text-xs px-3 py-1.5 rounded-lg shadow-xl flex items-center gap-4 pointer-events-none transition-colors bg-white/95 border-slate-200 text-slate-700 shadow-md"}>
        <div className="flex items-center gap-1 font-mono">
          <span className={'text-slate-400 font-semibold'}>x:</span>
          <span className="text-sky-500 font-bold w-12">{fs(mathPos[0])}</span>
          <span className={"font-semibold ml-1 text-slate-400"}>y:</span>
          <span className="text-sky-500 font-bold w-12">{fs(mathPos[1])}</span>
        </div>

        <div className={"h-3 w-px bg-slate-300"} />

        <div className="flex items-center gap-1 text-[11px]">
          <span className={'text-slate-400'}>Zoom:</span>
          <span className={"font-semibold text-slate-800"}>
            {Math.round(viewport.zoom * 100)}%
          </span>
        </div>

        {snap.snapped && (
          <>
            <div className={"h-3 w-px bg-slate-300"} />
            <div className="flex items-center gap-1.5 text-[11px]">
              <div
                className={`w-2 h-2 rounded-full ${
                  snap.priority === 1 ? 'bg-amber-400' : 'bg-sky-400'
                } animate-pulse`}
              />
              <span
                className={`font-semibold ${
                  snap.priority === 1 ? 'text-amber-500' : 'text-sky-500'
                }`}
              >
                {snap.label}
              </span>
            </div>
          </>
        )}
      </div>

      {/* Quick instructions badge */}
      <div className={"absolute bottom-3 right-3 backdrop-blur-xs text-[11px] px-2.5 py-1 rounded border pointer-events-none hidden md:block transition-colors bg-white/90 text-slate-500 border-slate-200 shadow-2xs"}>
        {activeTool==='polygon'?'Bấm các đỉnh • Enter hoặc nhấp đúp để đóng đa giác':TWO_POINT_TOOLS.has(activeTool)?'Bấm điểm đầu rồi bấm điểm cuối (hoặc kéo) • Shift: góc 15° / hình vuông • Esc hủy điểm đầu':'Shift: giữ tỉ lệ, góc 15°, kéo thẳng • Alt+bấm: chọn vật bên dưới • Chuột phải: menu • Dịch khung: Space+kéo / chuột giữa'}
      </div>
    </div>
  );
};
