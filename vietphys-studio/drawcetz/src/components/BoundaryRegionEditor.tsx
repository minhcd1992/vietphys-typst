import { useEffect, useState } from 'react';
import type { BoundaryRegionShape, Shape } from '../types';
import { useStore, DEFAULT_STYLE } from '../store/useStore';
import { uid } from '../lib/math';
import { boundaryRegionGeometry, boundaryTitle, isBoundary, newBoundaryRegion } from '../lib/boundaryRegion';

function BoundaryChoices({shapes,ids,onChange}:{shapes:Shape[];ids:string[];onChange:(ids:string[])=>void}) {
  const sources=shapes.filter(isBoundary);
  if(!sources.length)return <p className="tool-note">Vẽ đường thẳng, Bézier, đường qua điểm, cung hoặc đường tham số trước, rồi chọn lại công cụ tô miền.</p>;
  return <details open><summary>Chọn đường biên ({ids.length})</summary>{sources.map((s,i)=><label key={s.id} className="tool-toggle">
    <input type="checkbox" aria-label={`Chọn biên ${i+1}`} checked={ids.includes(s.id)} disabled={!ids.includes(s.id)&&ids.length>=16} onChange={e=>onChange(e.target.checked?[...ids,s.id]:ids.filter(id=>id!==s.id))}/>{boundaryTitle(s,i)}
  </label>)}</details>;
}

function RegionOptions({s,patch}:{s:BoundaryRegionShape;patch:(p:Partial<BoundaryRegionShape>)=>void}) {
  return <>
    <label className="tool-field"><span>Cách ghép miền</span><select aria-label="Cách ghép miền" value={s.mode} onChange={e=>patch({mode:e.target.value as BoundaryRegionShape['mode']})}>
      <option value="between">Giữa hai đường — tự nối hai đầu</option><option value="loop">Các đường ghép thành vòng kín</option>
    </select></label>
    {s.mode==='between'&&<>
      <label className="tool-toggle"><input type="checkbox" checked={s.flipPairing} onChange={e=>patch({flipPairing:e.target.checked})}/>Đảo ghép hai đầu</label>
      <label className="tool-toggle"><input type="checkbox" checked={s.showCaps} onChange={e=>patch({showCaps:e.target.checked})}/>Vẽ hai đoạn nối</label>
      <label className="tool-toggle"><input type="checkbox" checked={!!s.splitCrossings} onChange={e=>patch({splitCrossings:e.target.checked})}/>Tách miền tại giao điểm</label>
    </>}
    <label className="tool-field"><span>Cách tô miền</span><select aria-label="Cách tô miền" value={s.pattern} onChange={e=>patch({pattern:e.target.value as BoundaryRegionShape['pattern']})}><option value="fill">Tô màu</option><option value="hatch">Gạch chéo</option></select></label>
  </>;
}

export function BoundaryRegionCreator() {
  const {shapes,selectedIds,setSelectedIds,setActiveTool,addShape}=useStore();
  const [options,setOptions]=useState<Partial<BoundaryRegionShape>>({});
  const ids=selectedIds.filter(id=>shapes.some(s=>s.id===id&&isBoundary(s)));
  const candidate={...newBoundaryRegion('preview-boundary-region',ids,shapes,DEFAULT_STYLE),...options};
  const {error}=boundaryRegionGeometry(candidate,shapes);
  const create=()=>{if(error)return;const s={...candidate,id:uid('region')};addShape(s);setActiveTool('select');setSelectedIds([s.id]);};
  useEffect(()=>{
    const handle=(e:KeyboardEvent)=>{if(e.key!=='Enter'||e.target instanceof HTMLInputElement||e.target instanceof HTMLSelectElement||e.target instanceof HTMLTextAreaElement||e.target instanceof HTMLButtonElement)return;e.preventDefault();create();};
    window.addEventListener('keydown',handle);return()=>window.removeEventListener('keydown',handle);
  });
  const existing=shapes.filter(s=>s.kind==='boundary-region');
  return <aside aria-label="Thuộc tính đối tượng" className="tool-panel">
    <div className="tool-title"><strong>Tô miền theo biên</strong></div>
    <p className="tool-note">Bấm các đường trên hình để chọn hoặc bỏ chọn. Hai đường hở được nối hai đầu; từ ba đường trở lên cần ghép kín. Một đường kín cũng tô được.</p>
    <BoundaryChoices shapes={shapes} ids={ids} onChange={setSelectedIds}/>
    <RegionOptions s={candidate} patch={p=>setOptions({...options,...p})}/>
    <label className="tool-field"><span>Màu miền tô</span><input aria-label="Màu miền tô" type="color" value={candidate.style.fill??'#0284c7'} onChange={e=>setOptions({...options,style:{...candidate.style,fill:e.target.value}})}/></label>
    <label className="tool-field"><span>Độ đậm miền tô (%)</span><input aria-label="Độ đậm miền tô (%)" type="number" min={0} max={100} value={Math.round(candidate.style.fillOpacity*100)} onChange={e=>{if(e.target.value!=='')setOptions({...options,style:{...candidate.style,fillOpacity:Math.max(0,Math.min(100,Number(e.target.value)))/100}});}}/></label>
    {shapes.some(s=>ids.includes(s.id)&&s.style.fill)&&<div><p className="tool-note">Đường biên đang có màu tô riêng, có thể che miền mới.</p><button onClick={()=>useStore.getState().updateSelectedStyle({fill:null})}>Xóa màu tô riêng của các biên</button></div>}
    {error&&<p className="tool-note" role="status">{error}</p>}
    <div className="tool-actions"><button disabled={!!error} onClick={create}>Tạo miền tô</button><button onClick={()=>{setSelectedIds([]);setOptions({});}}>Bỏ chọn biên</button></div>
    <p className="tool-note">Màu ở đây chỉ áp dụng cho miền mới. Nếu hai đường cắt nhau, bật Tách miền tại giao điểm. Nhấn Enter hoặc bấm Tạo miền tô.</p>
    {!!existing.length&&<details><summary>Miền đã tạo</summary>{existing.map((s,i)=><button key={s.id} onClick={()=>{setActiveTool('select');setSelectedIds([s.id]);}}>Chỉnh miền tô {i+1}</button>)}</details>}
  </aside>;
}

export function BoundaryRegionEditor({s,shapes,patch}:{s:BoundaryRegionShape;shapes:Shape[];patch:(p:Partial<BoundaryRegionShape>)=>void}) {
  const {error}=boundaryRegionGeometry(s,shapes);
  const edit=(id:string)=>{useStore.getState().setActiveTool('select');useStore.getState().setSelectedIds([id]);};
  return <details open><summary>Miền theo đường biên</summary>
    <RegionOptions s={s} patch={patch}/>
    <BoundaryChoices shapes={shapes} ids={s.boundaryIds} onChange={boundaryIds=>patch({boundaryIds})}/>
    <div className="tool-actions">{s.boundaryIds.map((id,i)=><button key={id} onClick={()=>edit(id)}>Chỉnh biên {i+1}</button>)}</div>
    {error&&<p className="tool-warning" role="alert">{error}</p>}
    <p className="tool-note">Miền tự cập nhật theo đường biên. Chỉnh hoặc di chuyển đường biên để đổi hình dạng. Sao chép miền sẽ mang theo các đường biên.</p>
  </details>;
}

export function LinkedBoundaryRegions({source,shapes}:{source:Shape;shapes:Shape[]}) {
  const regions=shapes.filter(s=>s.kind==='boundary-region'&&s.boundaryIds.includes(source.id));
  if(!regions.length)return null;
  return <details open><summary>Miền tô dùng đường này</summary>{regions.map((s,i)=><button key={s.id} onClick={()=>useStore.getState().setSelectedIds([s.id])}>Chỉnh miền tô {i+1}</button>)}</details>;
}
