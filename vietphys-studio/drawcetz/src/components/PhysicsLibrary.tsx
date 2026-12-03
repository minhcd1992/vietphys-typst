import { useMemo, useRef, useState } from 'react';
import { STENCIL_LIST, type SPrim, type StencilDef } from '../lib/stencils';
import { importSvg, svgToTypst, SVG_MAX_BYTES } from '../lib/svgImport';
import { useStore } from '../store/useStore';
import { ASSEMBLIES, buildAssembly, type Assembly } from '../lib/assemblies';
import { shapePrims, type Prim } from '../lib/geometry';
import { PX_PER_CM } from '../lib/viewport';
import { listMyObjects, deleteMyObject, placeMyObject, type MyObject } from '../lib/myObjects';
import type { Shape } from '../types';
const MINE = 'Mẫu của tôi';

function category(d: StencilDef) {
  return d.category ?? (['pulley','mass'].includes(d.type)?'Cơ học':d.type.startsWith('lens-')?'Quang học':'Điện học');
}
const normalize = (s:string)=>s.toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g,'').replace(/đ/g,'d');
function Preview({def}:{def:StencilDef}) {
  const coords = def.prims.flatMap(p=>p.t==='line'?p.pts:p.t==='rect'?[p.a,p.b]:p.t==='text'?[p.p]:[[p.c[0]-p.r,p.c[1]-p.r],[p.c[0]+p.r,p.c[1]+p.r]]);
  const x0=Math.min(...coords.map(p=>p[0]))-.15,x1=Math.max(...coords.map(p=>p[0]))+.15,y0=Math.min(...coords.map(p=>p[1]))-.15,y1=Math.max(...coords.map(p=>p[1]))+.15;
  const prim = (p:SPrim,i:number)=>{
    const fill='fill' in p?p.fill==='gray'?'#cbd5e1':p.fill??'none':'none';
    if(p.t==='text')return <text key={i} x={p.p[0]} y={-p.p[1]} stroke="none" fill={p.color??'currentColor'} textAnchor="middle" dominantBaseline="central" fontSize={p.size?p.size*.026:.21}>{p.text.replaceAll('$','')}</text>;
    const pen={stroke:p.stroke,strokeWidth:p.w?p.w*.03:undefined};
    if(p.t==='line'){const pts=p.fill&&p.pts.length>2?[...p.pts,p.pts[0]]:p.pts;return <polyline key={i} points={pts.map(([x,y])=>`${x},${-y}`).join(' ')} fill={fill} {...pen}/>;}
    if(p.t==='rect')return <rect key={i} x={Math.min(p.a[0],p.b[0])} y={-Math.max(p.a[1],p.b[1])} width={Math.abs(p.a[0]-p.b[0])} height={Math.abs(p.a[1]-p.b[1])} fill={fill} {...pen}/>;
    if(p.t==='circle')return <circle key={i} cx={p.c[0]} cy={-p.c[1]} r={p.r} fill={fill} {...pen}/>;
    return <polyline key={i} points={Array.from({length:49},(_,j)=>{const a=(p.start+(p.stop-p.start)*j/48)*Math.PI/180;return `${p.c[0]+p.r*Math.cos(a)},${-p.c[1]-p.r*Math.sin(a)}`;}).join(' ')} fill="none" {...pen}/>;
  };
  return <svg aria-hidden="true" viewBox={`${x0} ${-y1} ${x1-x0} ${y1-y0}`} className="h-20 w-full" stroke="currentColor" strokeWidth=".025" strokeLinejoin="round">{def.prims.map(prim)}</svg>;
}
/** Thumbnail of an assembly, drawn from the same primitives as the canvas. */
function AssemblyPreview({assembly}:{assembly:Assembly}) {
  const shapes=useMemo(()=>buildAssembly(assembly.id),[assembly]);
  return <ShapesPreview shapes={shapes}/>;
}
/** Hình thu nhỏ của một danh sách hình (bộ thí nghiệm, mẫu của tôi). */
function ShapesPreview({shapes,small}:{shapes:Shape[];small?:boolean}) {
  const prims=useMemo(()=>{
    const ctx={byId:new Map(shapes.map(s=>[s.id,s])),unitsPerPt:1/28.3465};
    return shapes.flatMap(s=>{try{return shapePrims(s,ctx);}catch{return [];}});
  },[shapes]);
  const pts=prims.flatMap(p=>p.t==='path'?p.pts:p.t==='image'?[]:[p.p]);
  const x0=Math.min(...pts.map(p=>p[0]))-.3,x1=Math.max(...pts.map(p=>p[0]))+.3,y0=Math.min(...pts.map(p=>p[1]))-.3,y1=Math.max(...pts.map(p=>p[1]))+.3;
  const draw=(p:Prim,i:number)=>{
    if(p.t==='path')return <path key={i} d={'M '+p.pts.map(([x,y])=>`${x} ${-y}`).join(' L ')+(p.closed?' Z':'')+(p.holes??[]).map(h=>' M '+h.map(([x,y])=>`${x} ${-y}`).join(' L ')+' Z').join('')} fillRule="evenodd" fill={p.st.fill??'none'} stroke={p.st.stroke??'none'} strokeWidth={p.st.width/28.3465}/>;
    if(p.t==='text')return <text key={i} x={p.p[0]} y={-p.p[1]} fill={p.st.stroke??'currentColor'} textAnchor={p.anchor.includes('west')?'start':p.anchor.includes('east')?'end':'middle'} dominantBaseline="central" fontSize={(p.st.fontSize??8)/28.3465}>{p.text.replace(/\$|arrow\(|\)|"|thin/g,'')}</text>;
    return null;
  };
  if(!pts.length)return <div className={small?'h-20':'h-40'}/>;
  return <svg aria-hidden="true" viewBox={`${x0} ${-y1} ${x1-x0} ${y1-y0}`} className={(small?'h-20':'h-40')+' w-full'} strokeLinejoin="round" strokeLinecap="round">{prims.map(draw)}</svg>;
}
/** Chèn một mẫu của tôi vào giữa khung nhìn, cả cụm là một nhóm đang được chọn. */
function insertMine(o:MyObject) {
  const {viewport,canvasConfig,insertShapes,setActiveTool}=useStore.getState();
  const box=document.querySelector('section[aria-label="Interactive Canvas"]')?.getBoundingClientRect(),k=PX_PER_CM*canvasConfig.length*viewport.zoom;
  const at:[number,number]=box?[Number(((box.width/2-viewport.ox)/k).toFixed(1)),Number(((viewport.oy-box.height/2)/k).toFixed(1))]:[0,0];
  setActiveTool('select');insertShapes(placeMyObject(o,at));
}
/** Insert an assembly at the centre of the visible canvas; all parts stay selected for dragging. */
function insertAssembly(id:string) {
  const {viewport,canvasConfig,insertShapes,setActiveTool}=useStore.getState();
  const box=document.querySelector('section[aria-label="Interactive Canvas"]')?.getBoundingClientRect(),k=PX_PER_CM*canvasConfig.length*viewport.zoom;
  const at:[number,number]=box?[Number(((box.width/2-viewport.ox)/k).toFixed(1)),Number(((viewport.oy-box.height/2)/k).toFixed(1))]:[0,0];
  setActiveTool('select');insertShapes(buildAssembly(id,at));
}

export function PhysicsLibrary() {
  const [tab,setTab]=useState<'library'|'svg'>('library');
  const [query,setQuery]=useState(''),[group,setGroup]=useState('Tất cả');
  const [mine,setMine]=useState<MyObject[]>(()=>listMyObjects());
  const myList=mine.filter(o=>(group==='Tất cả'||group===MINE)&&normalize(o.name+' mẫu của tôi').includes(normalize(query)));
  const [raw,setRaw]=useState(''),[width,setWidth]=useState(8),[cetz,setCetz]=useState(false),[status,setStatus]=useState('');
  const dialog=useRef<HTMLDialogElement>(null);
  const result=useMemo(()=>{if(!raw.trim())return {svg:null,code:'',error:''};try{const svg=importSvg(raw);return {svg,code:svgToTypst(svg,width,cetz),error:''};}catch(e){return {svg:null,code:'',error:(e as Error).message};}},[raw,width,cetz]);
  const preview=useMemo(()=>result.svg?'data:image/svg+xml;charset=utf-8,'+encodeURIComponent(result.svg.source):'',[result.svg]);
  const defs=group===MINE?[]:STENCIL_LIST.filter(d=>(group==='Tất cả'||category(d)===group)&&normalize(d.title+' '+d.type+' '+category(d)).includes(normalize(query)));
  const sets=group==='Tất cả'?ASSEMBLIES.filter(a=>normalize(a.title+' '+a.note+' bộ thí nghiệm').includes(normalize(query))):[];
  const close=()=>dialog.current?.close();
  const download=()=>{const url=URL.createObjectURL(new Blob([result.code],{type:'text/plain;charset=utf-8'}));const a=document.createElement('a');a.href=url;a.download='hinh-svg.typ';a.click();setTimeout(()=>URL.revokeObjectURL(url),1000);};
  return <>
    <button className="px-2 py-1 text-xs rounded border border-sky-300 text-sky-800 bg-sky-50 cursor-pointer" onClick={()=>{setTab('library');setMine(listMyObjects());dialog.current?.showModal();}}>Thư viện vật lý</button>
    <button className="px-2 py-1 text-xs rounded border border-slate-300 cursor-pointer" onClick={()=>{setTab('svg');dialog.current?.showModal();}}>SVG → Typst</button>
    <dialog ref={dialog} aria-labelledby="physics-library-title" className="m-auto w-[960px] max-w-[95vw] max-h-[90vh] rounded-xl border border-slate-300 bg-white text-slate-800 p-5 shadow-xl backdrop:bg-slate-900/40" onKeyDown={e=>e.stopPropagation()}>
      <div className="flex justify-between items-center gap-3 mb-4"><h2 id="physics-library-title" className="font-semibold">{tab==='library'?`Thư viện ${STENCIL_LIST.length} mẫu vật lý`:'Nhập SVG → mã Typst'}</h2><button aria-label="Đóng thư viện" onClick={close} className="px-3 py-1 border rounded cursor-pointer">Đóng</button></div>
      {tab==='library'?<>
        <p className="text-sm mb-3">Chọn mẫu rồi bấm lên canvas để đặt. Có thể di chuyển, xoay, đổi kích thước và nhãn. Mẫu ghi <b>Tùy biến</b> có tham số riêng (kích thước, số hiển thị, góc lệch, màu…) trong bảng thuộc tính và tay nắm kéo trên canvas.</p>
        <div className="flex gap-3 mb-4"><input autoFocus aria-label="Tìm mẫu vật lý" placeholder="Tìm xe, nam châm, LED, nguyên tử…" value={query} onChange={e=>setQuery(e.target.value)} className="border rounded p-2 flex-1 min-w-0"/><select aria-label="Chủ đề vật lý" value={group} onChange={e=>setGroup(e.target.value)} className="border rounded p-2">{['Tất cả',MINE,...new Set(STENCIL_LIST.map(category))].map(c=><option key={c}>{c}</option>)}</select></div>
        <p className="text-xs mb-2">{defs.length} mẫu{sets.length>0&&` · ${sets.length} bộ thí nghiệm`}</p>
        <div className="overflow-y-auto max-h-[58vh]">
          {(myList.length>0||group===MINE)&&<section aria-label={MINE} className="mb-4">
            <h3 className="text-sm font-semibold mb-2">{MINE} — hình tự ghép đã lưu (chọn các hình → ★ Lưu mẫu hoặc chuột phải → Lưu vào Mẫu của tôi)</h3>
            {!myList.length&&<p className="text-sm text-slate-500 p-3 border border-dashed rounded">Chưa có mẫu nào. Vẽ và ghép các hình (vd vật nặng + lò xo + tường), chọn cả cụm rồi bấm <b>★ Lưu mẫu</b> trên thanh thuộc tính.</p>}
            <div className="grid grid-cols-2 sm:grid-cols-4 lg:grid-cols-5 gap-2">{myList.map(o=><div key={o.id} className="relative border border-emerald-300 bg-emerald-50/40 rounded-lg hover:bg-emerald-50 hover:border-emerald-500">
              <button title={'Chèn '+o.name} className="w-full p-3 text-sm cursor-pointer" onClick={()=>{insertMine(o);close();}}><ShapesPreview shapes={o.shapes} small/><span>{o.name}</span><small className="block text-slate-500 mt-1">{o.shapes.length} hình</small></button>
              <button aria-label={'Xóa mẫu '+o.name} title="Xóa mẫu này" className="absolute top-1 right-1 w-6 h-6 rounded text-slate-500 hover:bg-red-100 hover:text-red-700 cursor-pointer" onClick={()=>{deleteMyObject(o.id);setMine(listMyObjects());}}>×</button>
            </div>)}</div>
          </section>}
          {sets.length>0&&<section aria-label="Bộ thí nghiệm dựng sẵn" className="mb-4">
            <h3 className="text-sm font-semibold mb-2">Bộ thí nghiệm dựng sẵn — chèn thành các hình rời, sửa từng phần</h3>
            <div className="grid sm:grid-cols-3 gap-2">{sets.map(a=><button key={a.id} title={a.note} className="border border-amber-300 bg-amber-50/40 rounded-lg p-3 hover:bg-amber-50 hover:border-amber-500 cursor-pointer text-sm" onClick={()=>{insertAssembly(a.id);close();}}><AssemblyPreview assembly={a}/><span>{a.title}</span><small className="block text-slate-500 mt-1">{a.note}</small></button>)}</div>
          </section>}
          <div aria-label="Danh sách mẫu" className="grid grid-cols-2 sm:grid-cols-4 lg:grid-cols-5 gap-2">{defs.map(d=><button key={d.type} title={d.title} className="border border-slate-200 rounded-lg p-3 hover:bg-sky-50 hover:border-sky-400 cursor-pointer text-sm" onClick={()=>{useStore.getState().setToolOptions({stencilType:d.type});useStore.getState().setActiveTool('stencil');close();}}><Preview def={d}/><span>{d.title}</span><small className="block text-slate-500 mt-1">{category(d)}{d.model&&<b className="ml-1 text-amber-700">· Tùy biến</b>}</small></button>)}</div>
        </div>
        {!defs.length&&!sets.length&&<p className="p-6 text-center">Không có mẫu phù hợp. Hãy thử từ khóa hoặc chủ đề khác.</p>}
      </>:<>
        <p className="text-sm mb-3">Nhúng SVG vector vào mã Typst tự chứa, không cần kèm tệp ảnh. Giữ đường cong, màu, gradient và nhóm của SVG; không tách thành các nét CeTZ chỉnh sửa độc lập.</p>
        <label className="block text-sm mb-3">Chọn tệp SVG (tối đa 2 MB)<input aria-label="Chọn tệp SVG" type="file" accept=".svg,image/svg+xml" className="block mt-1" onChange={async e=>{const f=e.target.files?.[0];if(!f)return;setStatus('');if(f.size>SVG_MAX_BYTES){setRaw('');setStatus('SVG vượt quá giới hạn 2 MB.');return;}try{setRaw(await f.text());}catch{setStatus('Không đọc được tệp SVG.');}e.target.value='';}}/></label>
        <textarea aria-label="Mã SVG nguồn" placeholder="Hoặc dán <svg …>…</svg> ở đây" value={raw} onChange={e=>{setRaw(e.target.value);setStatus('');}} className="w-full h-32 font-mono text-xs border rounded p-2" spellCheck={false}/>
        <div className="flex flex-wrap gap-4 items-center my-3"><label className="text-sm">Rộng (cm) <input aria-label="Chiều rộng SVG" type="number" min="0.1" max="100" step="0.5" value={width} onChange={e=>setWidth(Number(e.target.value))} className="w-20 border rounded p-1"/></label><label className="text-sm"><input type="checkbox" checked={cetz} onChange={e=>setCetz(e.target.checked)}/> Đặt trong canvas CeTZ</label></div>
        {result.error&&<p role="alert" className="text-red-700 text-sm">{result.error}</p>}
        {result.svg?.warnings.map(w=><p key={w} className="text-amber-800 text-sm mb-2">{w}</p>)}
        {result.code&&<><div className="grid sm:grid-cols-2 gap-3"><div className="border rounded p-3 h-48 flex justify-center items-center">{preview&&<img src={preview} alt="Xem trước SVG đã nhập" className="max-w-full max-h-full" onError={()=>setStatus('Trình duyệt không hiển thị được SVG này. Hãy kiểm tra tệp nguồn và biên dịch mã bằng Typst.')}/>}</div><textarea aria-label="Mã Typst từ SVG" readOnly value={result.code} className="border rounded p-2 h-48 font-mono text-xs"/></div><div className="flex gap-2 mt-3"><button className="border rounded px-3 py-2 cursor-pointer" onClick={async()=>{try{await navigator.clipboard.writeText(result.code);setStatus('Đã sao chép mã Typst.');}catch{setStatus('Không truy cập được clipboard. Hãy chọn mã và sao chép thủ công.');}}}>Sao chép mã Typst</button><button className="bg-sky-700 text-white rounded px-3 py-2 cursor-pointer" onClick={download}>Tải tệp .typ</button></div></>}
        {status&&<p role="status" className="text-sm mt-2">{status}</p>}
      </>}
    </dialog>
  </>;
}
