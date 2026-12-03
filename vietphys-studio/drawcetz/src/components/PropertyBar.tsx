import React, { useRef } from 'react';
import { useStore } from '../store/useStore';
import type { Anchor, Dash, MarkSym, StencilType } from '../types';
import { STENCIL_LIST } from '../lib/stencils';
import { ANCHORS } from '../lib/math';
import { MARK_OPTIONS } from '../lib/marks';
import { BOOL_OPS, isClosedShape } from '../lib/boolean';
import { saveMyObject } from '../lib/myObjects';
import { askText } from '../lib/askText';
import type { AlignMode } from '../store/useStore';

// Ctx gần đúng cho thanh thuộc tính (khung bao, kiểm tra hình kín).
const ctxOf = (shapes: any[], length: number) => ({ byId: new Map(shapes.map((s) => [s.id, s])), unitsPerPt: 1 / (28.3465 * (length || 1)) });
const ALIGNS: [AlignMode, string][] = [['left', 'Căn trái'], ['hcenter', 'Căn giữa ngang'], ['right', 'Căn phải'], ['top', 'Căn trên'], ['vcenter', 'Căn giữa dọc'], ['bottom', 'Căn dưới'], ['hspace', 'Phân bố đều ngang'], ['vspace', 'Phân bố đều dọc']];

// Thanh luôn cao một dòng (dư thì cuộn ngang): bật/tắt nội dung không làm khung vẽ bên dưới xê dịch.
const BAR = "flex flex-nowrap items-center gap-3 px-4 h-11 shrink-0 overflow-x-auto overflow-y-hidden border-b text-xs select-none shadow-xs z-20 transition-colors bg-white border-slate-200 text-slate-700 [&>*]:shrink-0";

const COLOR_SWATCHES = [
  '#000000',
  '#ffffff',
  '#ef4444',
  '#f97316',
  '#f59e0b',
  '#10b981',
  '#06b6d4',
  '#0284c7',
  '#6366f1',
  '#8b5cf6',
  '#ec4899',
];

export const PropertyBar: React.FC = () => {
  const {
    shapes,
    selectedIds,
    activeTool,
    setActiveTool,
    toolOptions,
    setToolOptions,
    updateSelectedStyle,
    updateShape,
    busy,
  } = useStore();
  // Trong lúc kéo: giữ nguyên thanh (đổi nội dung làm thanh cao/thấp, đẩy khung vẽ xê dịch dưới con trỏ).
  const frozen = useRef<React.ReactElement | null>(null);
  if (busy && frozen.current) return frozen.current;

  const selectedShape = selectedIds.length === 1 ? shapes.find((s) => s.id === selectedIds[0]) : null;
  const currentStyle = selectedShape?.style;

  const groupCardCls = 'flex items-center gap-1 bg-slate-100 p-1 rounded-md border border-slate-200/90';

  const labelCls = 'text-slate-600 font-medium px-1';

  const btnInactiveCls = 'hover:bg-slate-200 text-slate-700';

  const inputCls = 'bg-white border border-slate-300 rounded px-1.5 py-0.5 text-slate-800 shadow-2xs';
  const showMarks=shapes.some(s=>selectedIds.includes(s.id)&&(['connector','polyline','bezier','catmull','axes','parametric','dimension','spatial'].includes(s.kind)||(s.kind==='arc'&&s.mode==='OPEN')));
  if(activeTool==='boundary-region')return (frozen.current=<div className={BAR} data-empty-bar="true"><span className="text-slate-400">Chọn hình để chỉnh nét, màu, sắp xếp • Shift: giữ tỉ lệ / góc 15° • Alt+bấm: chọn vật bên dưới • Chuột phải: thêm lệnh</span></div>);
  if(selectedIds.length===0&&activeTool!=='plot'&&activeTool!=='stencil'&&activeTool!=='angle'&&activeTool!=='right-angle')return (frozen.current=<div className={BAR} data-empty-bar="true"><span className="text-slate-400">Chọn hình để chỉnh nét, màu, sắp xếp • Shift: giữ tỉ lệ / góc 15° • Alt+bấm: chọn vật bên dưới • Chuột phải: thêm lệnh</span></div>);

  return (frozen.current = (
    <div
      className={BAR}
    >
      {/* 0. Sắp xếp: nhóm, ghép hình, lật/xoay, căn hàng, lưu mẫu */}
      {selectedIds.length>0&&(()=>{
        const st=useStore.getState(),sel=shapes.filter(s=>selectedIds.includes(s.id)),ctx=ctxOf(shapes,st.canvasConfig.length);
        const closed=sel.filter(s=>{try{return isClosedShape(s,ctx);}catch{return false;}}).length,grouped=sel.some(s=>s.group);
        const b=(label:string,title:string,run:()=>void,disabled=false)=><button key={label} title={title} disabled={disabled} onClick={run} className={`px-1.5 py-0.5 rounded transition cursor-pointer disabled:opacity-35 disabled:cursor-default ${btnInactiveCls}`}>{label}</button>;
        const compound=selectedShape?.kind==='compound'?selectedShape:null;
        return <div className={groupCardCls} data-arrange="true">
          <span className={labelCls}>Sắp xếp:</span>
          {b('Nhóm','Nhóm các hình đang chọn (Ctrl+G)',()=>st.groupSelected(),sel.length<2)}
          {b('Bỏ nhóm','Bỏ nhóm (Ctrl+Shift+G)',()=>st.ungroupSelected(),!grouped)}
          <span className="w-px h-4 bg-slate-300 mx-0.5"/>
          {BOOL_OPS.map(([op,label,title])=>b(label,'Ghép hình kín: '+title,()=>st.combineSelected(op),op==='union'?closed<1:closed<2))}
          <span className="w-px h-4 bg-slate-300 mx-0.5"/>
          {b('⇋','Lật ngang',()=>st.transformSelected('flipH'))}
          {b('⇵','Lật dọc',()=>st.transformSelected('flipV'))}
          {b('↺90°','Xoay 90° ngược chiều kim đồng hồ',()=>st.transformSelected('rotate',90))}
          {sel.length>1&&<select aria-label="Căn hàng" value="" onChange={e=>{if(e.target.value)st.alignSelected(e.target.value as AlignMode);}} className={inputCls}><option value="">Căn…</option>{ALIGNS.map(([k,l])=><option key={k} value={k} disabled={(k==='hspace'||k==='vspace')&&sel.length<3}>{l}</option>)}</select>}
          {b('★ Lưu mẫu','Lưu các hình đang chọn vào Thư viện → Mẫu của tôi để dùng lại',()=>{askText('Tên mẫu (dùng lại ở Thư viện vật lý → Mẫu của tôi):','','vd: Con lắc lò xo nằm ngang').then(name=>{if(name!==null)saveMyObject(name,sel,ctx);});})}
          {compound&&<label className="flex items-center gap-1 ml-1" title="Gạch chéo bên trong hình ghép (mặt cắt, mặt đất, vật liệu)"><input type="checkbox" checked={!!compound.hatch} onChange={e=>updateShape(compound.id,{hatch:e.target.checked?{spacing:.2,angle:45,cross:false,color:'#334155',thickness:.4}:undefined} as any)}/>Gạch chéo</label>}
          {compound?.hatch&&<><input aria-label="Khoảng gạch" type="number" step="0.05" min="0.05" value={compound.hatch.spacing} onChange={e=>updateShape(compound.id,{hatch:{...compound.hatch!,spacing:Math.max(.05,Number(e.target.value)||.2)}} as any)} className={inputCls+' w-14'}/><input aria-label="Góc gạch" type="number" step="15" value={compound.hatch.angle} onChange={e=>updateShape(compound.id,{hatch:{...compound.hatch!,angle:Number(e.target.value)||0}} as any)} className={inputCls+' w-14'}/><label className="flex items-center gap-1"><input type="checkbox" checked={compound.hatch.cross} onChange={e=>updateShape(compound.id,{hatch:{...compound.hatch!,cross:e.target.checked}} as any)}/>Lưới</label></>}
        </div>;
      })()}

      {/* 1. Stroke Thickness Presets */}
      {selectedIds.length>0&&<>
      <div className={groupCardCls}>
        <span className={labelCls}>Nét:</span>
        {[
          { label: '0.4pt (Mảnh)', val: 0.4 },
          { label: '0.8pt (Chuẩn)', val: 0.8 },
          { label: '1.2pt (Đậm)', val: 1.2 },
          { label: '1.6pt', val: 1.6 },
        ].map((item) => {
          const active = currentStyle?.thickness === item.val;
          return (
            <button
              key={item.val}
              onClick={() => updateSelectedStyle({ thickness: item.val })}
              className={`px-2 py-0.5 rounded transition cursor-pointer ${
                active
                  ? 'bg-sky-600 text-white font-semibold shadow-xs'
                  : btnInactiveCls
              }`}
              title={item.label}
            >
              {item.val}pt
            </button>
          );
        })}
      </div>

      {/* 2. Stroke Style (Solid, Dashed, Dotted) */}
      <div className={groupCardCls}>
        <span className={labelCls}>Kiểu:</span>
        {(['solid', 'dashed', 'dotted'] as Dash[]).map((d) => (
          <button
            key={d}
            onClick={() => updateSelectedStyle({ dash: d })}
            className={`px-2 py-0.5 rounded capitalize transition cursor-pointer ${
              currentStyle?.dash === d
                ? 'bg-sky-600 text-white font-semibold shadow-xs'
                : btnInactiveCls
            }`}
          >
            {d === 'solid' ? 'Liền' : d === 'dashed' ? 'Nét đứt' : 'Chấm'}
          </button>
        ))}
      </div>

      {/* 3. Arrow Marks (Start, End, Mid) */}
      {showMarks&&<div className={groupCardCls}>
        <span className={labelCls}>Mũi tên:</span>
        {selectedShape?.kind === 'axes' ? (
          <label>Đầu trục <select aria-label="Mũi tên trục" className={inputCls}
            value={selectedShape.axisMark === undefined ? 'stealth' : selectedShape.axisMark ?? ''}
            onChange={(e) => updateShape(selectedShape.id, { axisMark: (e.target.value || null) as MarkSym | null })}>
            <option value="">Không</option>
            {MARK_OPTIONS.map(o => <option key={o.value} value={o.value}>{o.label}</option>)}
          </select></label>
        ) : (['markStart', 'markMid', 'markEnd'] as const).map((key) => {
          const label = key === 'markStart' ? 'Đầu' : key === 'markMid' ? 'Giữa' : 'Cuối';
          return <label key={key}>{label} <select aria-label={`Mũi tên ${label.toLowerCase()}`} className={`${inputCls} max-w-36`}
            value={currentStyle?.[key] ?? ''} onChange={(e) => updateSelectedStyle({ [key]: (e.target.value || null) as MarkSym | null })}>
            <option value="">Không</option>
            {MARK_OPTIONS.map(o => <option key={o.value} value={o.value}>{o.label}</option>)}
          </select></label>;
        })}
        <label className="whitespace-nowrap"><input aria-label="Tô đặc mũi tên" type="checkbox" checked={currentStyle?.markFill !== false}
          onChange={(e) => updateSelectedStyle({ markFill: e.target.checked })} /> Tô đặc</label>
      </div>}
      {/* 4. Colors (Stroke & Fill) */}
      <div className={groupCardCls}>
        <div className="flex items-center gap-1">
          <span className={labelCls}>Nét:</span>
          <input
            type="color"
            value={currentStyle?.stroke || '#000000'}
            aria-label="Màu nét"
            onChange={(e) => updateSelectedStyle({ stroke: e.target.value })}
            className="w-5 h-5 rounded cursor-pointer border-0 p-0 bg-transparent"
          />
        </div>
        <div className="flex items-center gap-1">
          <span className={labelCls}>Tô:</span>
          <input
            type="color"
            value={currentStyle?.fill || '#0284c7'}
            aria-label="Màu tô đối tượng"
            onChange={(e) => updateSelectedStyle({ fill: e.target.value })}
            className="w-5 h-5 rounded cursor-pointer border-0 p-0 bg-transparent"
          />
          {currentStyle?.fill && (
            <button
              onClick={() => updateSelectedStyle({ fill: null })}
              className="text-red-500 hover:text-red-400 text-[10px] px-1 cursor-pointer"
              title="Xóa màu tô"
            >
              ✕
            </button>
          )}
        </div>
        {/* Quick swatches */}
        <div className="flex items-center gap-0.5 ml-1">
          {COLOR_SWATCHES.slice(0, 6).map((c) => (
            <button
              key={c}
              onClick={() => updateSelectedStyle({ stroke: c })}
              style={{ backgroundColor: c }}
              className={"w-3.5 h-3.5 rounded-full border cursor-pointer hover:scale-110 transition border-slate-300"}
            />
          ))}
        </div>
      </div>

      {/* 5. Contextual tool options when active */}
      </>}
      {activeTool === 'plot' && selectedIds.length===0 && (
        <div
          className={"flex items-center gap-2 px-2.5 py-1 rounded-md border bg-sky-50 text-sky-900 border-sky-200 shadow-2xs"}
        >
          <span className={"font-semibold text-sky-700"}>f(x) =</span>
          <input
            type="text"
            value={toolOptions.plotExpr}
            onChange={(e) => setToolOptions({ plotExpr: e.target.value })}
            placeholder="1.6 * cos(pi/2 * x)"
            className={`${inputCls} font-mono w-44 focus:outline-hidden focus:ring-1 focus:ring-sky-400`}
          />
          <span>[a, b]:</span>
          <input
            type="number"
            value={toolOptions.plotA}
            onChange={(e) => setToolOptions({ plotA: parseFloat(e.target.value) || 0 })}
            className={`${inputCls} w-12 text-center`}
          />
          <span>→</span>
          <input
            type="number"
            value={toolOptions.plotB}
            onChange={(e) => setToolOptions({ plotB: parseFloat(e.target.value) || 6 })}
            className={`${inputCls} w-12 text-center`}
          />
        </div>
      )}

      {activeTool === 'stencil' && selectedIds.length===0 && (
        <div className={groupCardCls}>
          <span className={labelCls}>Linh kiện:</span>
          <select
            value={toolOptions.stencilType}
            onChange={(e) => setToolOptions({ stencilType: e.target.value as StencilType })}
            className={`${inputCls} cursor-pointer focus:outline-hidden`}
          >
            {STENCIL_LIST.map((s) => (
              <option key={s.type} value={s.type} className={'bg-white text-slate-900'}>
                {s.title}
              </option>
            ))}
          </select>
        </div>
      )}

      {selectedShape?.kind === 'text' && (
        <div className={groupCardCls}>
          <span className={labelCls}>Nội dung:</span>
          <input
            type="text"
            value={selectedShape.text}
            onChange={(e) => updateShape(selectedShape.id, { text: e.target.value })}
            className={`${inputCls} font-mono w-40`}
          />
          <span className={labelCls}>Khung:</span>
          <select
            value={selectedShape.frame}
            onChange={(e) => updateShape(selectedShape.id, { frame: e.target.value as any })}
            className={`${inputCls} cursor-pointer`}
          >
            <option value="none" className={'bg-white text-slate-900'}>Không</option>
            <option value="rect" className={'bg-white text-slate-900'}>Hình chữ nhật</option>
            <option value="circle" className={'bg-white text-slate-900'}>Tròn</option>
            <option value="oval" className={'bg-white text-slate-900'}>Oval</option>
          </select>
          <label>Anchor <select aria-label="Anchor chữ" className={inputCls} value={selectedShape.anchor}
            onChange={(e) => updateShape(selectedShape.id, { anchor: e.target.value as Anchor })}>
            {ANCHORS.map((a) => <option key={a} value={a}>{a}</option>)}
          </select></label>
          <label>Padding (pt) <input aria-label="Padding chữ" className={`${inputCls} w-16`} type="number" min="0" step="0.5"
            value={selectedShape.padding} onChange={(e) => {
              const value = e.target.valueAsNumber;
              if (Number.isFinite(value) && value >= 0) updateShape(selectedShape.id, { padding: value });
            }} /></label>
        </div>
      )}

      {selectedShape?.kind === 'projection' && (['X', 'Y'] as const).map((axis) => {
        const textKey = axis === 'X' ? 'labelX' : 'labelY';
        const anchorKey = axis === 'X' ? 'labelXAnchor' : 'labelYAnchor';
        const paddingKey = axis === 'X' ? 'labelXPadding' : 'labelYPadding';
        const showKey = axis === 'X' ? 'showX' : 'showY';
        return <div key={axis} className={groupCardCls}>
          <label><input type="checkbox" checked={selectedShape[showKey]}
            onChange={(e) => updateShape(selectedShape.id, { [showKey]: e.target.checked })} /> Chiếu {axis}</label>
          <label>Nhãn {axis} <input aria-label={`Nhãn chiếu ${axis}`} className={`${inputCls} w-36 font-mono`}
            value={selectedShape[textKey]} onChange={(e) => updateShape(selectedShape.id, { [textKey]: e.target.value })} /></label>
          <label>Anchor <select aria-label={`Anchor nhãn ${axis}`} className={inputCls} value={selectedShape[anchorKey] ?? 'auto'}
            onChange={(e) => updateShape(selectedShape.id, { [anchorKey]: e.target.value === 'auto' ? undefined : e.target.value as Anchor })}>
            <option value="auto">Tự động</option>
            {ANCHORS.map((a) => <option key={a} value={a}>{a}</option>)}
          </select></label>
          <label>Padding (pt) <input aria-label={`Padding nhãn ${axis}`} className={`${inputCls} w-16`} type="number" min="0" step="0.5"
            value={selectedShape[paddingKey] ?? 3} onChange={(e) => {
              const value = e.target.valueAsNumber;
              if (Number.isFinite(value) && value >= 0) updateShape(selectedShape.id, { [paddingKey]: value });
            }} /></label>
        </div>;
      })}

      {selectedShape?.kind === 'angle' && (
        <div className={groupCardCls}>
          <span className={labelCls}>Loại góc:</span>
          <button
            onClick={() => updateShape(selectedShape.id, { type: 'angle' } as any)}
            className={`px-2 py-0.5 rounded transition cursor-pointer ${
              selectedShape.type === 'angle'
                ? 'bg-sky-600 text-white font-semibold shadow-xs'
                : btnInactiveCls
            }`}
          >
            Cung góc
          </button>
          <button
            onClick={() => updateShape(selectedShape.id, { type: 'right' } as any)}
            className={`px-2 py-0.5 rounded transition cursor-pointer ${
              selectedShape.type === 'right'
                ? 'bg-sky-600 text-white font-semibold shadow-xs'
                : btnInactiveCls
            }`}
          >
            Góc vuông
          </button>
          {selectedShape.type === 'right' && (
            <button
              onClick={() => updateShape(selectedShape.id, { dot: !selectedShape.dot } as any)}
              className={`px-2 py-0.5 rounded transition cursor-pointer ${
                selectedShape.dot
                  ? 'bg-sky-600 text-white font-semibold shadow-xs'
                  : btnInactiveCls
              }`}
              title="Thêm chấm tròn vào tâm góc vuông"
            >
              {selectedShape.dot ? '• Chấm tâm' : 'Không chấm'}
            </button>
          )}
        </div>
      )}

      {selectedIds.length === 0 && (activeTool === 'angle' || activeTool === 'right-angle') && (
        <div className={groupCardCls}>
          <span className={labelCls}>Ký hiệu góc:</span>
          <button
            onClick={() => {
              setToolOptions({ angleType: 'angle' });
              setActiveTool('angle');
            }}
            className={`px-2 py-0.5 rounded transition cursor-pointer ${
              toolOptions.angleType === 'angle' && activeTool !== 'right-angle'
                ? 'bg-sky-600 text-white font-semibold shadow-xs'
                : btnInactiveCls
            }`}
          >
            Cung góc
          </button>
          <button
            onClick={() => {
              setToolOptions({ angleType: 'right' });
              setActiveTool('right-angle');
            }}
            className={`px-2 py-0.5 rounded transition cursor-pointer ${
              toolOptions.angleType === 'right' || activeTool === 'right-angle'
                ? 'bg-sky-600 text-white font-semibold shadow-xs'
                : btnInactiveCls
            }`}
          >
            Góc vuông
          </button>
        </div>
      )}

    </div>
  ));
};
