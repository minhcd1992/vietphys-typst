import { useState } from 'react';
import type { Anchor, CentroidShape, CircleShape, FieldShape, PathVectors, Shape, SolidShape, SpatialShape, StencilShape, Style, Vec, Vec3 } from '../types';
import { useStore } from '../store/useStore';
import { ANCHORS, uid } from '../lib/math';
import { compileExpr } from '../lib/expr';
import { compileParametric, weightedCenter } from '../lib/drawingTools';
import { regionGeometry } from '../lib/plotRegion';
import { STENCILS, STENCIL_LIST, stencilParams, stencilPorts, type ParamValue } from '../lib/stencils';
import { shapeBBox, connectorEnds } from '../lib/geometry';
import { fieldGeometry } from '../lib/fields';
import { waveError } from '../lib/waves';
import { defaultLensProfile, isLens, lensProfileError } from '../lib/lensProfile';
import { SOLID_TITLES } from '../lib/solids';
import { toolHint } from '../lib/toolHints';
import { BoundaryRegionCreator, BoundaryRegionEditor, LinkedBoundaryRegions } from './BoundaryRegionEditor';
import { defaultSphericalBand, isSpherical, sphericalBand, sphericalBounds, sphericalFrame } from '../lib/spherical';

function NumberField({label,value,onChange,min=-100000,max=100000}: {label:string;value:number;onChange:(n:number)=>void;min?:number;max?:number}) {
  const [draft,setDraft]=useState<string|null>(null);
  const formatted=String(Number(value.toPrecision(8)));
  return <label className="tool-field"><span>{label}</span><input aria-label={label} type="number" step="any" value={draft??formatted} min={min} max={max}
    onFocus={()=>setDraft(formatted)} onBlur={()=>setDraft(null)} onChange={e=>{setDraft(e.target.value);const n=e.target.valueAsNumber;if(Number.isFinite(n)&&n>=min&&n<=max)onChange(n);}} /></label>;
}
function TextField({label,value,onChange}: {label:string;value:string;onChange:(s:string)=>void}) {
  return <label className="tool-field"><span>{label}</span><input aria-label={label} value={value} onChange={e=>onChange(e.target.value)}/></label>;
}
function Check({label,value,onChange}: {label:string;value:boolean;onChange:(b:boolean)=>void}) {
  return <label className="tool-toggle"><input type="checkbox" checked={value} onChange={e=>onChange(e.target.checked)}/>{label}</label>;
}
function Choice({label,value,options,onChange}: {label:string;value:string;options:[string,string][];onChange:(v:string)=>void}) {
  return <label className="tool-field"><span>{label}</span><select aria-label={label} value={value} onChange={e=>onChange(e.target.value)}>{options.map(([id,name])=><option value={id} key={id}>{name}</option>)}</select></label>;
}
function Coordinates({label,value,onChange}: {label:string;value:Vec|Vec3;onChange:(v:number[])=>void}) {
  return <div className="tool-triple">{value.map((n,i)=><NumberField key={i} label={`${label} ${['x','y','z'][i]}`} value={n} onChange={n=>onChange(value.map((v,j)=>i===j?n:v))}/>)}</div>;
}

function SphericalEditor({s,patch}: {s:SolidShape;patch:(p:Partial<SolidShape>)=>void}) {
  const f=sphericalFrame(s),o=s.spherical??{},band=sphericalBand(s);
  const update=(p:Partial<NonNullable<SolidShape['spherical']>>)=>patch({spherical:{...o,...p}});
  const updateBand=(p:Partial<NonNullable<NonNullable<SolidShape['spherical']>['band']>>)=>update({band:{...(band??defaultSphericalBand()),...p}});
  return <>
    <Coordinates label="Tâm mặt cầu" value={f.center} onChange={c=>patch(sphericalBounds(c as Vec,f.radius))}/>
    <NumberField label="Bán kính mặt cầu" value={f.radius} min={.01} onChange={r=>patch(sphericalBounds(f.center,r))}/>
    <NumberField label="Góc nhìn mặt cầu (°)" value={f.elevation} min={0} max={90} onChange={elevation=>update({elevation})}/>
    <NumberField label="Góc xoay mặt cầu (°)" value={f.rotation} min={-360} max={360} onChange={rotation=>update({rotation})}/>
    <Check label="Hiện nửa sau nét đứt" value={o.showBack!==false} onChange={showBack=>update({showBack})}/>
    <Check label="Hiện đường xích đạo / đáy" value={o.showEquator!==false} onChange={showEquator=>update({showEquator})}/>
    <Check label="Hiện trục đối xứng" value={o.showAxis??false} onChange={showAxis=>update({showAxis})}/>
    <Check label="Dải trên mặt cầu" value={!!band} onChange={enabled=>update({band:enabled?defaultSphericalBand():undefined})}/>
    {band&&<fieldset className="tool-track"><legend>Dải giữa hai vĩ tuyến</legend>
      <NumberField label="Góc cực θ (°)" value={band.theta} min={0} max={s.solid==='hemisphere'?90:180} onChange={theta=>updateBand({theta})}/>
      <NumberField label="Bề rộng góc Δθ (°)" value={band.width} min={.1} max={s.solid==='hemisphere'?90:180} onChange={width=>updateBand({width})}/>
      <label className="tool-field"><span>Màu dải</span><input aria-label="Màu dải" type="color" value={band.color} onChange={e=>updateBand({color:e.target.value})}/></label>
      <NumberField label="Độ đậm dải (%)" value={band.opacity*100} min={0} max={100} onChange={opacity=>updateBand({opacity:opacity/100})}/>
      <TextField label="Nhãn dải" value={band.label} onChange={label=>updateBand({label})}/>
      <Check label="Bán kính và góc cực" value={band.showRadii} onChange={showRadii=>updateBand({showRadii})}/>
      <p className="tool-note">Góc cực đo từ trục z. Dải dừng tại cực hoặc mép bán cầu khi bề rộng vượt giới hạn.</p>
    </fieldset>}
    <p className="tool-note">Góc nhìn 0°: nhìn ngang; 90°: nhìn từ trên. Nửa sau dùng nét đứt theo quy ước hình minh họa. Chữ và mũi tên đặt riêng không tự bám theo mặt cầu.</p>
  </>;
}

function SpatialEditor({s,patch}: {s:SpatialShape;patch:(p:Partial<SpatialShape>)=>void}) {
  const [edgeDraft,setEdgeDraft]=useState<string|null>(null),[error,setError]=useState('');
  const text=s.edges.map(([a,b],i)=>`${a+1}-${b+1}${s.hiddenEdges?.includes(i)?'*':''}`).join(', ');
  const apply=()=>{
    const input=edgeDraft??text,edges:[number,number][]=[],hiddenEdges:number[]=[];
    if(input.trim())for(const part of input.split(',')) {
      const match=part.trim().match(/^(\d+)\s*-\s*(\d+)(\*)?$/);
      if(!match||Number(match[1])<1||Number(match[2])<1||Number(match[1])>s.points.length||Number(match[2])>s.points.length||Number(match[1])===Number(match[2])) {setError('Cạnh cần hai chỉ số điểm khác nhau và có trong danh sách.');return;}
      if(match[3])hiddenEdges.push(edges.length);
      edges.push([Number(match[1])-1,Number(match[2])-1]);
    }
    patch({edges,hiddenEdges});setEdgeDraft(null);setError('');
  };
  const remove=(i:number)=>{
    const edges:[number,number][]=[],hiddenEdges:number[]=[];
    s.edges.forEach(([a,b],j)=>{if(a!==i&&b!==i){if(s.hiddenEdges?.includes(j))hiddenEdges.push(edges.length);edges.push([a>i?a-1:a,b>i?b-1:b]);}});
    patch({points:s.points.filter((_,j)=>j!==i),labels:s.labels.filter((_,j)=>j!==i),edges,hiddenEdges});setEdgeDraft(null);
  };
  return <>
    <details open><summary>Góc nhìn & mặt phẳng</summary>
      <NumberField label="Góc phương vị (°)" value={s.azimuth} min={-180} max={180} onChange={azimuth=>patch({azimuth})}/>
      <NumberField label="Góc nâng (°)" value={s.elevation} min={-90} max={90} onChange={elevation=>patch({elevation})}/>
      <NumberField label="Tỉ lệ không gian" value={s.scale} min={.01} max={100} onChange={scale=>patch({scale})}/>
      <NumberField label="Chiều dài trục" value={s.extent} min={.1} max={1000} onChange={extent=>patch({extent})}/>
      <Check label="Hiện trục Oxyz" value={s.showAxes} onChange={showAxes=>patch({showAxes})}/>
      <Check label="Mặt phẳng Oxy" value={s.showGrid} onChange={showGrid=>patch({showGrid})}/>
      <Check label="Mặt phẳng Oxz" value={s.gridXZ??false} onChange={gridXZ=>patch({gridXZ})}/>
      <Check label="Mặt phẳng Oyz" value={s.gridYZ??false} onChange={gridYZ=>patch({gridYZ})}/>
      <Check label="Đường chiếu lên 3 trục Oxyz" value={s.showProjections} onChange={showProjections=>patch({showProjections})}/>
      {s.showProjections&&<>
        <Choice label="Kiểu đường chiếu" value={s.projectionMode??'box'} options={[['box','Hộp tọa độ 3D (3 mặt phẳng & 3 trục)'],['axes','Đường chiếu 3 trục (Ox, Oy, Oz)'],['xy','Chỉ mặt Oxy (2D)']]} onChange={projectionMode=>patch({projectionMode:projectionMode as typeof s.projectionMode})}/>
        <Check label="Hiện điểm chân chiếu trên trục" value={s.showProjectionDots??true} onChange={showProjectionDots=>patch({showProjectionDots})}/>
        <Check label="Hiện số tọa độ trên trục" value={s.showProjectionLabels??false} onChange={showProjectionLabels=>patch({showProjectionLabels})}/>
      </>}
      <div className="tool-actions"><button onClick={()=>patch({azimuth:45,elevation:35.2643897})}>Đẳng trục</button><button onClick={()=>patch({azimuth:0,elevation:0})}>Mặt Oxz</button><button onClick={()=>patch({azimuth:0,elevation:90})}>Nhìn từ trên</button></div>
    </details>
    <details open><summary>Điểm & cạnh tùy ý</summary>
      {s.points.map((p,i)=><fieldset className="tool-track" key={i}><legend>Điểm {i+1}</legend>
        <TextField label={`Nhãn điểm ${i+1}`} value={s.labels[i]??''} onChange={name=>patch({labels:s.points.map((_,j)=>i===j?name:s.labels[j]??'')})}/>
        <Coordinates label={`Điểm ${i+1}`} value={p} onChange={v=>patch({points:s.points.map((q,j)=>i===j?v as Vec3:q)})}/>
        <button onClick={()=>remove(i)}>Xóa điểm {i+1}</button>
      </fieldset>)}
      {s.points.length<50&&<button onClick={()=>patch({points:[...s.points,[2,2.5,3]],labels:[...s.labels,`P${s.points.length+1}`]})}>+ Thêm điểm 3D</button>}
      <TextField label="Cạnh nối" value={edgeDraft??text} onChange={setEdgeDraft}/>
      <p className="tool-note">Nhập 1-2, 2-3. Thêm * cho cạnh nét đứt, ví dụ 1-3*. Các chỉ số tương ứng danh sách điểm.</p>
      <button onClick={apply}>Áp dụng cạnh</button>{error&&<p role="alert" className="tool-warning">{error}</p>}
    </details>
  </>;
}


function CentroidEditor({s,patch}:{s:CentroidShape;patch:(p:Partial<CentroidShape>)=>void}) {
  const center=weightedCenter(s);
  return <details open><summary>Tập điểm có trọng số</summary>
    {s.points.map((q,i)=><fieldset className="tool-track" key={i}><legend>Điểm {i+1}</legend>
      <Coordinates label={`Vị trí điểm ${i+1}`} value={q.p} onChange={v=>patch({points:s.points.map((q,j)=>i===j?{...q,p:v as Vec}:q)})}/>
      <NumberField label={`Trọng số ${i+1}`} value={q.weight} min={0} onChange={weight=>patch({points:s.points.map((q,j)=>i===j?{...q,weight}:q)})}/>
      <TextField label={`Tên điểm ${i+1}`} value={q.label} onChange={label=>patch({points:s.points.map((q,j)=>i===j?{...q,label}:q)})}/>
      {s.points.length>1&&<button onClick={()=>patch({points:s.points.filter((_,j)=>j!==i)})}>Bỏ điểm {i+1}</button>}
    </fieldset>)}
    {s.points.length<50&&<button onClick={()=>patch({points:[...s.points,{p:[(s.points.at(-1)?.p[0]??0)+1,s.points.at(-1)?.p[1]??0],weight:1,label:'P'+(s.points.length+1)}]})}>Thêm điểm có trọng số</button>}
    <TextField label="Nhãn tâm" value={s.label} onChange={label=>patch({label})}/>
    <NumberField label="Bán kính dấu tâm" value={s.radius} min={.02} max={3} onChange={radius=>patch({radius})}/>
    <Check label="Hiện các điểm thành phần" value={s.showPoints} onChange={showPoints=>patch({showPoints})}/>
    <Check label="Nối điểm với tâm" value={s.showSpokes} onChange={showSpokes=>patch({showSpokes})}/>
    {center?<p className="tool-note">Tâm = ({center.map(v=>Number(v.toPrecision(5))).join('; ')}). Dùng khối lượng làm trọng số để xác định khối tâm; trọng số bằng nhau cho trọng tâm các điểm.</p>:<p role="alert" className="tool-warning">Cần ít nhất một trọng số lớn hơn 0.</p>}
  </details>;
}
function CircleGuides({s,patch}:{s:CircleShape;patch:(p:Partial<CircleShape>)=>void}) {
  const guide=s.guide;
  const edit=(p:Partial<NonNullable<CircleShape['guide']>>)=>{if(guide)patch({guide:{...guide,...p}});};
  return <details open><summary>Hướng & điểm trên đường tròn / ellipse</summary>
    <NumberField label="Góc ellipse (°)" value={s.rotation??0} min={-360} max={360} onChange={rotation=>patch({rotation})}/>
    <Check label="Điểm và các hướng tại điểm" value={!!guide} onChange={enabled=>patch({guide:enabled?{angle:0,showPoint:true,showRadius:false,tangentLength:0,radialLength:0,pointLabel:'',tangentLabel:'',radialLabel:''}:undefined})}/>
    {guide&&<>
      <NumberField label="Góc tham số điểm (°)" value={guide.angle} min={-720} max={720} onChange={angle=>edit({angle})}/>
      <Check label="Hiện dấu điểm trên đường" value={guide.showPoint} onChange={showPoint=>edit({showPoint})}/>
      <Check label="Nối tâm đến điểm" value={guide.showRadius} onChange={showRadius=>edit({showRadius})}/>
      <TextField label="Nhãn điểm trên đường" value={guide.pointLabel} onChange={pointLabel=>edit({pointLabel})}/>
      <NumberField label="Độ dài tiếp tuyến" value={guide.tangentLength} onChange={tangentLength=>edit({tangentLength})}/>
      <TextField label="Nhãn tiếp tuyến" value={guide.tangentLabel} onChange={tangentLabel=>edit({tangentLabel})}/>
      <NumberField label="Độ dài hướng bán kính" value={guide.radialLength} onChange={radialLength=>edit({radialLength})}/>
      <TextField label="Nhãn hướng bán kính" value={guide.radialLabel} onChange={radialLabel=>edit({radialLabel})}/>
      <p className="tool-note">Độ dài 0 để ẩn, âm để đảo chiều. Bán kính âm hướng vào tâm. Trên ellipse, tiếp tuyến không nhất thiết vuông góc với đoạn nối tâm.</p>
    </>}
  </details>;
}
function SegmentFields({a,b,onChange}:{a:Vec;b:Vec;onChange:(b:Vec)=>void}) {
  const length=Math.hypot(b[0]-a[0],b[1]-a[1]),angle=Math.atan2(b[1]-a[1],b[0]-a[0]);
  const end=(l:number,t:number):Vec=>[a[0]+l*Math.cos(t),a[1]+l*Math.sin(t)];
  return <>
    <NumberField label="Chiều dài hai đầu" value={length} min={.01} onChange={length=>onChange(end(length,angle))}/>
    <NumberField label="Góc hai đầu (°)" value={angle*180/Math.PI} min={-360} max={360} onChange={angle=>onChange(end(length,angle*Math.PI/180))}/>
  </>;
}

function PathExtrasEditor({s,patch}:{s:Extract<Shape,{kind:'polyline'|'bezier'|'catmull'|'arc'}>;patch:(p:Partial<Shape>)=>void}) {
  const v=s.vectors;
  const edit=(p:Partial<PathVectors>)=>{if(v)patch({vectors:{...v,...p}});};
  return <>
    {s.kind!=='polyline'&&<details open><summary>Nhãn trên đường</summary>
      <TextField label="Nhãn đường" value={s.label??''} onChange={label=>patch({label})}/>
      <NumberField label="Vị trí nhãn (%)" value={(s.labelPosition??.5)*100} min={0} max={100} onChange={x=>patch({labelPosition:x/100})}/>
      <NumberField label="Độ lệch nhãn" value={s.labelOffset??.15} onChange={labelOffset=>patch({labelOffset})}/>
    </details>}
    <details open><summary>Dãy mũi tên</summary>
      <Check label="Rải mũi tên trên đường" value={!!v} onChange={enabled=>patch({vectors:enabled?{count:5,mode:'tangent',angle:0,startLength:.6,endLength:.6,anchor:'center',start:.1,end:.9,offset:0,hidePath:false}:undefined})}/>
      {v&&<>
        <Choice label="Hướng dãy mũi tên" value={v.mode} options={[['tangent','Dọc theo đường'],['normal','Vuông góc với đường'],['fixed','Góc cố định']]} onChange={mode=>edit({mode:mode as PathVectors['mode']})}/>
        {v.mode==='fixed'&&<NumberField label="Góc dãy mũi tên (°)" value={v.angle} min={-360} max={360} onChange={angle=>edit({angle})}/>}
        {v.mode!=='fixed'&&<NumberField label="Góc nghiêng thêm của dãy (°)" value={v.tilt??0} min={-180} max={180} onChange={tilt=>edit({tilt})}/>}
        <Check label="Hiện đầu nhọn của dãy" value={v.heads!==false} onChange={heads=>edit({heads})}/>
        <NumberField label="Số mũi tên" value={v.count} min={1} max={80} onChange={count=>edit({count:Math.round(count)})}/>
        <NumberField label="Độ dài mũi tên đầu" value={v.startLength} onChange={startLength=>edit({startLength})}/>
        <NumberField label="Độ dài mũi tên cuối" value={v.endLength} onChange={endLength=>edit({endLength})}/>
        <Choice label="Điểm bám mũi tên" value={v.anchor} options={[['tail','Gốc'],['center','Giữa'],['tip','Đầu nhọn']]} onChange={anchor=>edit({anchor:anchor as PathVectors['anchor']})}/>
        <NumberField label="Bắt đầu dãy (%)" value={v.start*100} min={0} max={v.end*100} onChange={x=>edit({start:x/100})}/>
        <NumberField label="Kết thúc dãy (%)" value={v.end*100} min={v.start*100} max={100} onChange={x=>edit({end:x/100})}/>
        <NumberField label="Độ lệch khỏi đường" value={v.offset} onChange={offset=>edit({offset})}/>
        <Check label="Ẩn nét đường dẫn" value={v.hidePath} onChange={hidePath=>edit({hidePath})}/>
        <p className="tool-note">Độ dài âm đảo chiều. Hướng vuông góc dương ở bên trái chiều vẽ. Tắt đầu nhọn và nghiêng dãy để gạch lưng gương hoặc mặt cong; chọn Gốc để nét bắt đầu trên bề mặt. Dãy chỉ minh họa, không tự tính đại lượng vật lý.</p>
      </>}
    </details>
    {s.kind==='polyline'&&s.closed&&<details open><summary>Gạch vùng đa giác</summary>
      <Check label="Gạch bên trong đa giác" value={!!s.hatch} onChange={enabled=>patch({hatch:enabled?{spacing:.2,angle:45,cross:false,color:'#94a3b8',thickness:.4}:undefined})}/>
      {s.hatch&&<>
        <NumberField label="Bước gạch vùng" value={s.hatch.spacing} min={.02} onChange={spacing=>patch({hatch:{...s.hatch!,spacing}})}/>
        <NumberField label="Góc gạch vùng (°)" value={s.hatch.angle} min={-360} max={360} onChange={angle=>patch({hatch:{...s.hatch!,angle}})}/>
        <NumberField label="Độ dày gạch (pt)" value={s.hatch.thickness} min={.1} max={5} onChange={thickness=>patch({hatch:{...s.hatch!,thickness}})}/>
        <label className="tool-field"><span>Màu gạch vùng</span><input type="color" aria-label="Màu gạch vùng" value={s.hatch.color} onChange={e=>patch({hatch:{...s.hatch!,color:e.target.value}})}/></label>
        <Check label="Gạch chéo hai hướng" value={s.hatch.cross} onChange={cross=>patch({hatch:{...s.hatch!,cross}})}/>
      </>}
    </details>}
  </>;
}

function LensEditor({s,patch}:{s:StencilShape;patch:(p:Partial<StencilShape>)=>void}) {
  const p=s.lensProfile;
  const edit=(data:Partial<NonNullable<StencilShape['lensProfile']>>)=>{if(p)patch({lensProfile:{...p,...data}});};
  const error=p?lensProfileError(p):undefined;
  return <details open><summary>Hình dạng thấu kính</summary>
    <Check label="Vẽ thân thấu kính bằng hai mặt" value={!!p} onChange={b=>patch({lensProfile:b?defaultLensProfile(s.type==='lens-div'):undefined})}/>
    {p&&<>
      <NumberField label="Chiều cao thân kính" value={p.height} min={.02} onChange={height=>edit({height})}/>
      <NumberField label="Độ dày mép kính" value={p.edge} min={0} onChange={edge=>edit({edge})}/>
      {(['left','right'] as const).map((key,i)=><div key={key}>
        <Choice label={i===0?'Mặt trái':'Mặt phải'} value={p[key]===0?'flat':p[key]>0?'convex':'concave'} options={[["flat","Phẳng"],["convex","Lồi ra ngoài"],["concave","Lõm vào trong"]]} onChange={v=>edit({[key]:v==='flat'?0:(v==='convex'?1:-1)*Math.min(p.height/2,Math.max(.15,Math.abs(p[key])))})}/>
        <NumberField label={i===0?'Độ võng mặt trái':'Độ võng mặt phải'} value={p[key]} min={-p.height/2} max={p.height/2} onChange={sag=>edit({[key]:sag})}/>
      </div>)}
      <button onClick={()=>edit({left:p.right,right:p.left})}>Đổi mặt trái / phải</button>
      {error?<p role="alert" className="tool-warning">{error}</p>:<p className="tool-note">Độ dày ở giữa: {Number((p.edge+p.left+p.right).toPrecision(5))} (trước khi nhân tỉ lệ).</p>}
      <p className="tool-note">Độ võng là khoảng lệch giữa mặt và dây cung: dương = lồi, âm = lõm, 0 = phẳng. Mặt cong là cung tròn; kích thước tính trước khi xoay/phóng. Màu tô chỉnh trên thanh thuộc tính. Biên dạng không tự quyết định tiêu cự hay bẻ tia; loại hội tụ/phân kỳ ở trên dùng cho ký hiệu mỏng.</p>
    </>}
  </details>;
}

/** Inputs generated from a parametric stencil's model ("mẫu tùy biến"). */
function StencilParamsEditor({s,patch}:{s:StencilShape;patch:(p:Partial<StencilShape>)=>void}) {
  const model=STENCILS[s.type].model;if(!model)return null;
  const v=stencilParams(model,s.params);
  const set=(key:string,value:ParamValue)=>patch({params:{...s.params,[key]:value}});
  return <details open><summary>Tham số mẫu</summary>
    {model.params.map(p=>p.kind==='number'?<NumberField key={p.key} label={p.label} value={v[p.key] as number} min={p.min} max={p.max} onChange={n=>set(p.key,n)}/>
      :p.kind==='text'?<TextField key={p.key} label={p.label} value={v[p.key] as string} onChange={t=>set(p.key,t)}/>
      :p.kind==='bool'?<Check key={p.key} label={p.label} value={v[p.key] as boolean} onChange={b=>set(p.key,b)}/>
      :p.kind==='color'?<label className="tool-field" key={p.key}><span>{p.label}</span><input type="color" aria-label={p.label} value={v[p.key] as string} onChange={e=>set(p.key,e.target.value)}/></label>
      :<Choice key={p.key} label={p.label} value={v[p.key] as string} options={p.options} onChange={c=>set(p.key,c)}/>)}
    {s.params&&<button onClick={()=>patch({params:undefined})}>Đặt lại tham số mặc định</button>}
    {model.note&&<p className="tool-note">{model.note}</p>}
    <p className="tool-note">Kéo các tay nắm tròn trên canvas để đổi kích thước trực tiếp. Kích thước tính trước khi xoay/phóng; chữ số và nhãn cực nhận công thức Typst dạng $…$.</p>
  </details>;
}

function StreamlineEditor({s,patch}:{s:FieldShape;patch:(p:Partial<FieldShape>)=>void}) {
  const v=s.streamlines;
  const [seeds,setSeeds]=useState<string|null>(null),[stops,setStops]=useState<string|null>(null),[error,setError]=useState('');
  const [center,setCenter]=useState<Vec>([0,0]),[radius,setRadius]=useState(.4),[count,setCount]=useState(12),[angle,setAngle]=useState(0);
  const format=(ps:Vec[])=>ps.map(p=>p.map(x=>Number(x.toPrecision(5))).join(', ')).join('; ');
  const edit=(p:Partial<NonNullable<FieldShape['streamlines']>>)=>{if(v)patch({streamlines:{...v,...p}});};
  const apply=()=>{
    if(!v)return;
    const parse=(input:string):Vec[]=>input.trim()?input.split(';').map(pair=>pair.split(',').map(q=>q.trim()?Number(q):NaN) as Vec):[];
    const a=parse(seeds??format(v.seeds)),b=parse(stops??format(v.stops));
    if(!a.length||a.length>40||b.length>40||[...a,...b].some(p=>p.length!==2||!p.every(Number.isFinite))){setError('Mỗi điểm có dạng x,y; ngăn các điểm bằng dấu chấm phẩy. Cần 1–40 điểm xuất phát, tối đa 40 tâm dừng.');return;}
    edit({seeds:a,stops:b});setSeeds(null);setStops(null);setError('');
  };
  const ring=(append:boolean)=>{
    if(!v)return;
    const ps=Array.from({length:count},(_,i)=>{const a=(angle+i*360/count)*Math.PI/180;return [center[0]+radius*Math.cos(a),center[1]+radius*Math.sin(a)] as Vec;});
    const next=append?[...v.seeds,...ps]:ps;
    if(next.length>40){setError('Tối đa 40 điểm xuất phát.');return;}
    edit({seeds:next});setSeeds(null);setError('');
  };
  return <details open><summary>Đường sức / đường dòng</summary>
    <Check label="Vẽ đường theo trường vectơ" value={!!v} onChange={enabled=>patch({streamlines:enabled?{seeds:[[0,-1],[0,-.5],[0,0],[0,.5],[0,1]],step:.04,maxSteps:600,bothDirections:true,arrows:2,stops:[],stopRadius:.15}:undefined})}/>
    {v&&<>
      <TextField label="Điểm xuất phát x,y" value={seeds??format(v.seeds)} onChange={setSeeds}/>
      <TextField label="Tâm vùng dừng x,y" value={stops??format(v.stops)} onChange={setStops}/>
      <button onClick={apply}>Áp dụng điểm đường sức</button>
      <NumberField label="Bán kính vùng dừng" value={v.stopRadius} min={.005} onChange={stopRadius=>edit({stopRadius})}/>
      <NumberField label="Bước tích phân đường" value={v.step} min={.001} max={.5} onChange={step=>edit({step})}/>
      <NumberField label="Số bước tối đa mỗi chiều" value={v.maxSteps} min={20} max={2000} onChange={maxSteps=>edit({maxSteps:Math.round(maxSteps)})}/>
      <NumberField label="Số mũi tên mỗi đường" value={v.arrows} min={0} max={6} onChange={arrows=>edit({arrows:Math.round(arrows)})}/>
      <Check label="Tìm đường về cả hai phía" value={v.bothDirections} onChange={bothDirections=>edit({bothDirections})}/>
      <details><summary>Tạo điểm xuất phát trên vòng tròn</summary>
        <Coordinates label="Tâm vòng điểm" value={center} onChange={p=>setCenter(p as Vec)}/>
        <NumberField label="Bán kính vòng điểm" value={radius} min={.01} onChange={setRadius}/>
        <NumberField label="Số điểm trên vòng" value={count} min={1} max={40} onChange={n=>setCount(Math.round(n))}/>
        <NumberField label="Góc đầu vòng điểm (°)" value={angle} onChange={setAngle}/>
        <button onClick={()=>ring(false)}>Thay bằng vòng điểm</button><button onClick={()=>ring(true)}>Thêm vòng điểm</button>
      </details>
      {error&&<p role="alert" className="tool-warning">{error}</p>}
      <p className="tool-note">Ví dụ: 0,1; 0,2; 0,3. Điểm/tâm dừng dùng tọa độ cục bộ của trường. Đặt vùng dừng quanh điện tích hoặc chỗ công thức kỳ dị. Hai phía chỉ mở rộng đường; mũi tên luôn theo F. Đường khép kín dừng sau một vòng.</p>
    </>}
  </details>;
}

function FieldEditor({s,patch}:{s:FieldShape;patch:(p:Partial<FieldShape>)=>void}) {
  const [levels,setLevels]=useState<string|null>(null),[error,setError]=useState('');
  const data=fieldGeometry(s);
  return <>
    <details open><summary>Miền theo tọa độ cục bộ</summary>
      {(['xmin','xmax','ymin','ymax'] as const).map(key=><NumberField key={key} label={'Trường '+key} value={s[key]} onChange={value=>patch({[key]:value})}/>)}
      <NumberField label="Góc trường (°)" value={s.rotation} onChange={rotation=>patch({rotation})}/>
      <NumberField label="Tỉ lệ trường" value={s.scale} min={.01} max={100} onChange={scale=>patch({scale})}/>
    </details>
    <details open><summary>Trường vectơ</summary>
      <Check label="Hiện vectơ trường" value={s.showVectors} onChange={showVectors=>patch({showVectors})}/>
      <TextField label="F_x(x,y)" value={s.fx} onChange={fx=>patch({fx})}/><TextField label="F_y(x,y)" value={s.fy} onChange={fy=>patch({fy})}/>
      {s.showVectors&&<>
        <NumberField label="Số hàng/cột vectơ" value={s.density} min={2} max={25} onChange={density=>patch({density:Math.round(density)})}/>
        <Check label="Chuẩn hóa độ dài vectơ" value={s.normalize} onChange={normalize=>patch({normalize})}/>
        <NumberField label={s.normalize?'Độ dài vectơ trường':'Hệ số độ dài vectơ'} value={s.vectorScale} min={0} onChange={vectorScale=>patch({vectorScale})}/>
        <NumberField label="Giới hạn độ dài vectơ" value={s.maxLength} min={.01} onChange={maxLength=>patch({maxLength})}/>
      </>}
    </details>
    <StreamlineEditor s={s} patch={patch}/>
    <details open><summary>Bản đồ màu theo giá trị</summary>
      <Check label="Tô màu theo f(x,y)" value={!!s.heatmap} onChange={on=>patch({heatmap:on?{min:0,max:1,low:'#ffffff',high:'#0284c7',resolution:40}:undefined})}/>
      {(s.showContours||s.heatmap)&&<TextField label="f(x,y)" value={s.scalar} onChange={scalar=>patch({scalar})}/>}
      {s.heatmap&&<>
        <NumberField label="Giá trị màu thấp" value={s.heatmap.min} onChange={min=>patch({heatmap:{...s.heatmap!,min}})}/>
        <NumberField label="Giá trị màu cao" value={s.heatmap.max} onChange={max=>patch({heatmap:{...s.heatmap!,max}})}/>
        <NumberField label="Độ phân giải màu" value={s.heatmap.resolution} min={4} max={80} onChange={resolution=>patch({heatmap:{...s.heatmap!,resolution:Math.round(resolution)}})}/>
        {(['low','high'] as const).map(key=><label className="tool-field" key={key}><span>{key==='low'?'Màu thấp':'Màu cao'}</span><input type="color" aria-label={key==='low'?'Màu thấp':'Màu cao'} value={s.heatmap![key]} onChange={e=>patch({heatmap:{...s.heatmap!,[key]:e.target.value}})}/></label>)}
        <p className="tool-note">Màu nội suy tuyến tính giữa hai ngưỡng; ngoài khoảng dùng màu đầu/cuối. Dùng độ đậm màu tô để chỉnh độ trong suốt. Đường mức và màu dùng cùng f(x,y).</p>
      </>}
    </details>
    <details open><summary>Đường đẳng mức</summary>
      <Check label="Hiện đường mức" value={s.showContours} onChange={showContours=>patch({showContours})}/>
      {s.showContours&&<>
        <TextField label="Các mức f" value={levels??s.levels.join(', ')} onChange={setLevels}/>
        <button onClick={()=>{const parts=(levels??s.levels.join(',')).split(',');const values=parts.map(p=>p.trim()?Number(p):NaN);if(!values.length||values.length>12||!values.every(Number.isFinite)){setError('Nhập 1–12 số hữu hạn, ngăn cách bằng dấu phẩy.');return;}patch({levels:[...new Set(values)]});setLevels(null);setError('');}}>Áp dụng các mức</button>
        <NumberField label="Độ phân giải đường mức" value={s.resolution} min={8} max={80} onChange={resolution=>patch({resolution:Math.round(resolution)})}/>
        <Check label="Nhãn giá trị đường mức" value={s.contourLabels} onChange={contourLabels=>patch({contourLabels})}/>
        <label className="tool-field"><span>Màu đường mức</span><input type="color" aria-label="Màu đường mức" value={s.contourColor} onChange={e=>patch({contourColor:e.target.value})}/></label>
      </>}
    </details>
    {[...data.errors,...(error?[error]:[])].map((e,i)=><p role="alert" className="tool-warning" key={i}>{e}</p>)}
    {data.skipped>0&&<p role="alert" className="tool-warning">Bỏ qua {data.skipped} điểm lấy mẫu không xác định. Tránh đặt miền qua điểm kỳ dị.</p>}
    <p className="tool-note">x, y tính từ vị trí trường trước khi xoay/phóng. Đường mức lấy mẫu gần đúng; vectơ bị giới hạn để tránh chồng lên nhau. f và hai thành phần vectơ được nhập độc lập, không tự liên hệ bằng gradient.</p>
  </>;
}

function InspectorFields({s}: {s:Shape}) {
  const {updateShape,canvasConfig,shapes,addShape}=useStore();
  const region=s.kind==='area'?regionGeometry(s,shapes):null;
  const addRegion=()=>{
    if(s.kind!=='plot')return;
    const id=uid('area');
    addShape({id,kind:'area',plotId:s.id,lowerId:null,a:s.a,b:s.b,pattern:'fill',style:{...s.style,fill:s.style.stroke??'#0284c7',fillOpacity:.2}});
    useStore.getState().setActiveTool('select');useStore.getState().setSelectedIds([id]);
  };
  const radius=s.kind==='point'?(s.radius??(['dot','hollow'].includes(s.marker)?1.5/(28.3465*canvasConfig.length):.15)):.1;
  const patch=(p:Partial<Shape>)=>updateShape(s.id,(s.kind==='point'?{radius,...p}:p) as Partial<Shape>);
  const style=(p:Partial<Style>)=>patch({style:{...s.style,...p}});
  const n=(label:string,value:number,onChange:(n:number)=>void,min=-100000,max=100000)=><NumberField label={label} value={value} onChange={onChange} min={min} max={max}/>;
  const txt=(label:string,value:string,onChange:(v:string)=>void)=><TextField label={label} value={value} onChange={onChange}/>;
  const supportsMarks=['field','connector','polyline','bezier','catmull','axes','parametric','dimension','spatial'].includes(s.kind)||(s.kind==='arc'&&s.mode==='OPEN')||(s.kind==='circle'&&!!s.guide);
  return <>
    {'p' in s&&s.kind!=='axes'&&s.p&&<Coordinates label="Vị trí" value={s.p} onChange={p=>patch({p:p as Vec})}/>}
    {s.kind==='boundary-region'&&<BoundaryRegionEditor s={s} shapes={shapes} patch={patch}/>}
    {'p1' in s&&'p2' in s&&<details open><summary>Hai đầu mút</summary><Coordinates label="Đầu" value={s.p1} onChange={p1=>patch({p1:p1 as Vec})}/><Coordinates label="Cuối" value={s.p2} onChange={p2=>patch({p2:p2 as Vec})}/></details>}
    {'p1' in s&&'p2' in s&&<SegmentFields a={s.p1} b={s.p2} onChange={p2=>patch({p2})}/>}
    {s.kind==='point'&&<details open><summary>Điểm & ký hiệu</summary>
      <Choice label="Kiểu điểm" value={s.marker} options={[['dot','Đặc'],['hollow','Rỗng'],['odot','Chấm trong vòng'],['otimes','Chéo trong vòng'],['cross','Dấu chéo']]} onChange={marker=>patch({marker:marker as typeof s.marker})}/>
      {n('Bán kính điểm',radius,radius=>patch({radius}),.005,20)}
      {txt('Ký hiệu trong điểm',s.symbol??'',symbol=>patch({symbol}))}
      {txt('Nhãn điểm',s.label,label=>patch({label}))}
      <Choice label="Neo nhãn điểm" value={s.labelAnchor} options={ANCHORS.map(a=>[a,a])} onChange={labelAnchor=>patch({labelAnchor:labelAnchor as Anchor})}/>
      <Coordinates label="Dịch nhãn" value={s.labelOffset??[0,0]} onChange={labelOffset=>patch({labelOffset:labelOffset as Vec})}/>
      {n('Khoảng cách nhãn (pt)',s.labelPadding??4,labelPadding=>patch({labelPadding}),0,100)}
      <p className="tool-note">Nhãn và ký hiệu nhận công thức Typst, ví dụ $q_1$ hoặc $+$.</p>
      <Check label="Lặp điểm thành lưới" value={!!s.repeat} onChange={enabled=>patch({repeat:enabled?{rows:3,columns:4,dx:.7,dy:.7,rotation:0}:undefined})}/>
      {s.repeat&&<>
        {n('Số hàng điểm',s.repeat.rows,rows=>patch({repeat:{...s.repeat!,rows:Math.round(rows)}}),1,20)}
        {n('Số cột điểm',s.repeat.columns,columns=>patch({repeat:{...s.repeat!,columns:Math.round(columns)}}),1,20)}
        {n('Bước cột điểm',s.repeat.dx,dx=>patch({repeat:{...s.repeat!,dx}}),.01)}
        {n('Bước hàng điểm',s.repeat.dy,dy=>patch({repeat:{...s.repeat!,dy}}),.01)}
        {n('Góc lưới điểm (°)',s.repeat.rotation,rotation=>patch({repeat:{...s.repeat!,rotation}}),-360,360)}
        <p className="tool-note">Chấm trong vòng: hướng ra khỏi trang. Chéo trong vòng: hướng vào trang. Nhãn chỉ gắn ở điểm đầu; kiểu điểm và ký hiệu được lặp.</p>
      </>}
    </details>}
    {s.kind==='field'&&<FieldEditor s={s} patch={patch}/>}
    {s.kind==='polyline'&&<details open><summary>Đường, mũi tên & nhãn</summary>
      {s.pts.length===2&&<>
        {n('Chiều dài đoạn',Math.hypot(s.pts[1][0]-s.pts[0][0],s.pts[1][1]-s.pts[0][1]),len=>{const a=Math.atan2(s.pts[1][1]-s.pts[0][1],s.pts[1][0]-s.pts[0][0]);patch({pts:[s.pts[0],[s.pts[0][0]+len*Math.cos(a),s.pts[0][1]+len*Math.sin(a)]]});},0)}
        {n('Góc đoạn (°)',Math.atan2(s.pts[1][1]-s.pts[0][1],s.pts[1][0]-s.pts[0][0])*180/Math.PI,a=>{const len=Math.hypot(s.pts[1][0]-s.pts[0][0],s.pts[1][1]-s.pts[0][1]);patch({pts:[s.pts[0],[s.pts[0][0]+len*Math.cos(a*Math.PI/180),s.pts[0][1]+len*Math.sin(a*Math.PI/180)]]});},-360,360)}
        <Check label="Phân tích theo hai phương vuông góc" value={s.components??false} onChange={components=>patch({components})}/>
        {s.components&&<>{n('Góc phương phân tích (°)',s.componentAngle??0,componentAngle=>patch({componentAngle}),-360,360)}
          {txt('Nhãn thành phần 1',s.componentLabels?.[0]??'',v=>patch({componentLabels:[v,s.componentLabels?.[1]??'']}))}
          {txt('Nhãn thành phần 2',s.componentLabels?.[1]??'',v=>patch({componentLabels:[s.componentLabels?.[0]??'',v]}))}
        </>}
      </>}
      {txt('Nhãn đường',s.label??'',label=>patch({label}))}
      {n('Vị trí nhãn (%)',(s.labelPosition??.5)*100,v=>patch({labelPosition:v/100}),0,100)}
      {n('Độ lệch nhãn',s.labelOffset??.15,labelOffset=>patch({labelOffset}))}
      {n('Số điểm chia đều',s.pointCount??0,v=>patch({pointCount:Math.round(v)}),0,100)}
      <Check label="Đóng đường" value={s.closed} onChange={closed=>patch({closed})}/>
      <button onClick={()=>patch({pts:[...s.pts].reverse()})}>Đảo chiều đường</button>
    </details>}
    {(s.kind==='polyline'||s.kind==='bezier'||s.kind==='catmull'||s.kind==='arc')&&<PathExtrasEditor s={s} patch={patch}/>}
    {'pts' in s&&<details><summary>{s.kind==='bezier'?'Điểm điều khiển Bézier':'Tọa độ các điểm'}</summary>
      {s.pts.map((p,i)=><Coordinates key={i} label={`Điểm ${i+1}`} value={p} onChange={v=>patch({pts:s.pts.map((q,j)=>i===j?v as Vec:q)})}/>)}
      {s.kind==='bezier'&&<p className="tool-note">Thứ tự: đầu, cuối, điều khiển 1, điều khiển 2 (nếu có).</p>}
      {s.kind==='catmull'&&<>{n('Độ căng',s.tension,tension=>patch({tension}),0,1)}<Check label="Đóng đường cong" value={s.closed} onChange={closed=>patch({closed})}/></>}
    </details>}
    {s.kind==='dimension'&&<details open><summary>Đường kích thước</summary>
      {txt('Nhãn kích thước',s.label,label=>patch({label}))}
      <Choice label="Phương đo" value={s.mode??'aligned'} options={[['aligned','Theo hai điểm'],['horizontal','Ngang'],['vertical','Dọc']]} onChange={mode=>patch({mode:mode as typeof s.mode})}/>
      {n('Độ lệch đường đo',s.offset,offset=>patch({offset}))}
      {n('Độ lệch nhãn đo',s.labelOffset??.14,labelOffset=>patch({labelOffset}))}
      <Check label="Hiện đường dóng" value={s.extensions!==false} onChange={extensions=>patch({extensions})}/>
    </details>}
    {s.kind==='axes'&&<details open><summary>Hệ trục tọa độ</summary>
      <Coordinates label="Gốc trục" value={s.p??[0,0]} onChange={p=>patch({p:p as Vec})}/>
      <Check label="Hiện trục ngang" value={s.showX!==false} onChange={showX=>patch({showX})}/>
      <Check label="Hiện trục dọc" value={s.showY!==false} onChange={showY=>patch({showY})}/>
      {txt('Nhãn trục ngang',s.xlabel,xlabel=>patch({xlabel}))}{txt('Nhãn trục dọc',s.ylabel,ylabel=>patch({ylabel}))}
      <div className="tool-triple">{n('x nhỏ nhất',s.xmin,xmin=>patch({xmin}),-100000,s.xmax-.01)}{n('x lớn nhất',s.xmax,xmax=>patch({xmax}),s.xmin+.01)}</div>
      <div className="tool-triple">{n('y nhỏ nhất',s.ymin,ymin=>patch({ymin}),-100000,s.ymax-.01)}{n('y lớn nhất',s.ymax,ymax=>patch({ymax}),s.ymin+.01)}</div>
      {n('Tỉ lệ trục x',s.xscale??1,xscale=>patch({xscale}),.001,100)}{n('Tỉ lệ trục y',s.yscale??1,yscale=>patch({yscale}),.001,100)}
      {n('Góc xoay hệ trục (°)',s.rotation??0,rotation=>patch({rotation}),-360,360)}
      {n('Bước chia x',s.xstep??s.tickStep,xstep=>patch({xstep}),.001)}{n('Bước chia y',s.ystep??s.tickStep,ystep=>patch({ystep}),.001)}
      <Check label="Vạch chia" value={s.ticks} onChange={ticks=>patch({ticks})}/><Check label="Số trên trục" value={s.tickLabels} onChange={tickLabels=>patch({tickLabels})}/><Check label="Nhãn gốc O" value={s.origin} onChange={origin=>patch({origin})}/><Check label="Lưới trong hệ trục" value={s.grid} onChange={grid=>patch({grid})}/>
      <p className="tool-note">Ẩn một trục để tạo trục một chiều. Tỉ lệ chỉ áp dụng cho hệ trục này; các hình khác được đặt độc lập.</p>
    </details>}
    {s.kind==='plot'&&<details open><summary>Đồ thị hàm số</summary>
      <button onClick={addRegion}>Tô miền dưới đồ thị</button>
      {txt('Hàm f(x)',s.expr,expr=>patch({expr}))}
      {n('Cận a',s.a,a=>patch({a}),-100000,s.b-.001)}{n('Cận b',s.b,b=>patch({b}),s.a+.001)}
      {n('Số mẫu đồ thị',s.samples,v=>patch({samples:Math.round(v)}),10,1000)}
      {!compileExpr(s.expr).ok&&<p role="alert" className="tool-warning">Biểu thức chưa hợp lệ. Dùng biến x; các hàm sin, cos, sqrt…</p>}
    </details>}
    {s.kind==='parametric'&&<details open><summary>Đường cong tham số</summary>
      {txt('x(t)',s.xExpr,xExpr=>patch({xExpr}))}{txt('y(t)',s.yExpr,yExpr=>patch({yExpr}))}
      {n('t bắt đầu',s.tmin,tmin=>patch({tmin}),-100000,s.tmax-.001)}{n('t kết thúc',s.tmax,tmax=>patch({tmax}),s.tmin+.001)}
      {n('Tỉ lệ đường cong',s.scale,scale=>patch({scale}),.001,100)}{n('Góc xoay đường cong (°)',s.rotation??0,rotation=>patch({rotation}),-360,360)}
      {n('Số mẫu đường cong',s.samples,v=>patch({samples:Math.round(v)}),8,1000)}{n('Số điểm theo tham số',s.pointCount,v=>patch({pointCount:Math.round(v)}),0,100)}
      <Check label="Nhãn giá trị tham số" value={s.showLabels} onChange={showLabels=>patch({showLabels})}/>
      {compileParametric(s).error&&<p role="alert" className="tool-warning">{compileParametric(s).error}</p>}
      <p className="tool-note">Nhập biểu thức bất kỳ theo t. Các điểm cách đều giá trị t, không nhất thiết cách đều trên đường.</p>
    </details>}
    {s.kind==='spatial'&&<SpatialEditor s={s} patch={patch}/>}
    {s.kind==='centroid'&&<CentroidEditor s={s} patch={patch}/>}
    {s.kind==='circle'&&<><CircleGuides s={s} patch={patch}/>
      <details open><summary>Lặp vòng tròn / ellipse</summary>
        <Check label="Lặp các vòng" value={!!s.repeat} onChange={on=>patch({repeat:on?{count:5,step:[0,0],radiusStep:.4}:undefined})}/>
        {s.repeat&&<>
          {n('Số vòng',s.repeat.count,count=>patch({repeat:{...s.repeat!,count:Math.round(count)}}),1,40)}
          {n('Bước tăng bán kính',s.repeat.radiusStep,radiusStep=>patch({repeat:{...s.repeat!,radiusStep}}))}
          <Coordinates label="Dịch tâm mỗi vòng" value={s.repeat.step} onChange={step=>patch({repeat:{...s.repeat!,step:step as Vec}})}/>
          <p className="tool-note">Bước dịch theo trục cục bộ của ellipse, cùng xoay với hình. Bước bán kính tăng cả hai bán trục; vòng có bán kính không dương bị bỏ qua. Dùng tâm lệch để dựng mặt sóng của nguồn chuyển động.</p>
        </>}
      </details></>}
    {s.kind==='area'&&<details open><summary>Miền giữa các đường</summary>
      <Choice label="Đồ thị thứ nhất" value={s.plotId} options={shapes.filter(p=>p.kind==='plot').map(p=>[p.id,p.expr])} onChange={plotId=>patch({plotId})}/>
      <Choice label="Đường giới hạn thứ hai" value={s.lowerId??''} options={[["","Đường ngang y = h"],...shapes.filter(p=>p.kind==='plot').filter(p=>p.id!==s.plotId).map(p=>[p.id,p.expr] as [string,string])]} onChange={v=>patch({lowerId:v||null})}/>
      {!s.lowerId&&n('Mức h',s.baseline??0,baseline=>patch({baseline}))}
      {n('Cận trái miền tô',s.a,a=>patch({a}),-100000,s.b-.001)}{n('Cận phải miền tô',s.b,b=>patch({b}),s.a+.001)}
      <Choice label="Kiểu tô miền" value={s.pattern} options={[["fill","Màu"],["lines","Gạch dọc"],["hatch","Gạch chéo"]]} onChange={pattern=>patch({pattern:pattern as typeof s.pattern})}/>
      {region?.error&&<p role="alert" className="tool-warning">{region.error}</p>}
      {region?.signedArea!=null&&<p className="tool-note">Tích phân có dấu ≈ {region.signedArea.toPrecision(5)}. Diện tích hình học ≈ {region.absoluteArea!.toPrecision(5)}. Tính gần đúng theo tọa độ đồ thị.</p>}
    </details>}
    {s.kind==='stencil'&&<details open><summary>Ký hiệu / linh kiện</summary>
      <Choice label="Loại ký hiệu" value={s.type} options={STENCIL_LIST.map(d=>[d.type,d.title])} onChange={type=>patch({type:type as typeof s.type,params:undefined})}/>
      {txt('Nhãn ký hiệu',s.label,label=>patch({label}))}{n('Góc ký hiệu (°)',s.rot,rot=>patch({rot}),-360,360)}{n('Tỉ lệ ký hiệu',s.scale,scale=>patch({scale}),.05,100)}
      {s.type==='switch'&&<Check label="Đóng công tắc" value={s.switchClosed??false} onChange={switchClosed=>patch({switchClosed})}/>}
      {isLens(s)&&<LensEditor s={s} patch={patch}/>}
      <StencilParamsEditor s={s} patch={patch}/>
      {stencilPorts(s).length>0&&<p className="tool-note">Đường nối / dây dẫn: bấm lần lượt hai chân linh kiện hoặc điểm nút. Dây bám theo chân khi di chuyển/xoay linh kiện.</p>}
    </details>}
    {s.kind==='connector'&&<details open><summary>Đường nối bám theo đối tượng</summary>
      {(['from','to'] as const).map((key,i)=>{
        const target=shapes.find(q=>q.id===s[key]||q.kind==='node'&&q.name===s[key]),portKey=i===0?'fromPort':'toPort';
        const options:[string,string][]=shapes.filter(q=>q.kind==='node'||q.kind==='point'||q.kind==='stencil'&&stencilPorts(q).length>0).map(q=>[q.id,q.kind==='node'?q.text+' ('+q.name+')':q.kind==='stencil'?STENCIL_LIST.find(d=>d.type===q.type)!.title+' '+q.label+' ['+q.id.slice(-5)+']':q.kind==='point'?'Điểm '+q.label+' ['+q.id.slice(-5)+']':q.id]);
        return <div key={key}><Choice label={i===0?'Đối tượng đầu dây':'Đối tượng cuối dây'} value={target?.id??s[key]} options={options} onChange={id=>patch({[key]:id,[portKey]:0})}/>
          {target?.kind==='stencil'&&<Choice label={i===0?'Chân đầu dây':'Chân cuối dây'} value={String(s[portKey]??0)} options={stencilPorts(target).map((_,j)=>[String(j),'Chân '+(j+1)])} onChange={v=>patch({[portKey]:Number(v)})}/>}</div>;
      })}
      <Choice label="Kiểu đi dây" value={s.route??'straight'} options={[["straight","Thẳng"],["hv","Ngang → dọc"],["vh","Dọc → ngang"],["hvh","Ngang → dọc → ngang"],["vhv","Dọc → ngang → dọc"]]} onChange={route=>patch({route:route as typeof s.route})}/>
      {(s.route==='hvh'||s.route==='vhv')&&n('Vị trí gấp dây (%)',(s.bend??.5)*100,v=>patch({bend:v/100}),0,100)}
      {txt('Nhãn dây',s.label,label=>patch({label}))}
      {!connectorEnds(s,{byId:new Map(shapes.map(s=>[s.id,s])),unitsPerPt:1/(28.3465*canvasConfig.length)})&&<p role="alert" className="tool-warning">Thiếu đối tượng hoặc chân nối. Chọn lại hai đầu dây.</p>}
      <p className="tool-note">Đường giao nhau không tự tạo nút điện. Dùng một Điểm đặc làm nút chung; công tắc chỉ đổi ký hiệu, app không mô phỏng dòng điện.</p>
    </details>}
    {s.kind==='solid'&&<details open><summary>Khối không gian</summary>
      <Choice label="Loại khối" value={s.solid} options={Object.entries(SOLID_TITLES)} onChange={solid=>patch({solid:solid as typeof s.solid})}/>
      {isSpherical(s)?<SphericalEditor s={s} patch={patch}/>:<>
        <Coordinates label="Góc khung 1" value={s.a} onChange={a=>patch({a:a as Vec})}/>
        <Coordinates label="Góc khung 2" value={s.b} onChange={b=>patch({b:b as Vec})}/>
      </>}
      <Check label="Nhãn đỉnh / tâm" value={s.labels} onChange={labels=>patch({labels})}/>
      {!isSpherical(s)&&<p className="tool-note">Khối được biểu diễn bằng hình chiếu trên mặt phẳng. Dùng Trục & điểm Oxyz nếu cần dựng điểm và thay đổi góc nhìn.</p>}
    </details>}
    {s.kind==='circle'&&<details open><summary>Tròn / ellipse</summary><Coordinates label="Tâm" value={s.c} onChange={c=>patch({c:c as Vec})}/>{n('Bán kính x',s.rx,rx=>patch({rx}),.01)}{n('Bán kính y',s.ry,ry=>patch({ry}),.01)}<button onClick={()=>patch({ry:s.rx})}>Cho hai bán kính bằng nhau</button></details>}
    {s.kind==='arc'&&<details open><summary>Cung tròn</summary><Coordinates label="Tâm cung" value={s.c} onChange={c=>patch({c:c as Vec})}/>{n('Bán kính cung',s.r,r=>patch({r}),.01)}{n('Góc đầu cung (°)',s.start,start=>patch({start}),-720,720)}{n('Góc cuối cung (°)',s.stop,stop=>patch({stop}),-720,720)}<Choice label="Kiểu cung" value={s.mode} options={[['OPEN','Mở'],['CLOSE','Dây cung'],['PIE','Hình quạt']]} onChange={mode=>patch({mode:mode as typeof s.mode})}/></details>}
    {s.kind==='angle'&&<details open><summary>Ký hiệu góc</summary>
      {txt('Nhãn góc',s.label,label=>patch({label}))}
      {n('Bán kính ký hiệu góc',s.radius,radius=>patch({radius}),.01)}
      <Choice label="Loại góc" value={s.type} options={[['angle','Cung góc'],['right','Góc vuông']]} onChange={type=>patch({type:type as typeof s.type})}/>
      {s.type==='right'&&<Check label="Chấm tròn tâm góc vuông" value={s.dot??false} onChange={dot=>patch({dot})}/>}
      {s.type==='right'&&<p className="tool-note">Góc vuông tự động méo theo phối cảnh không gian thành hình bình hành bám theo hai cạnh đã chọn.</p>}
    </details>}
    {s.kind==='wall'&&<details open><summary>Gạch mặt phẳng</summary>{n('Khoảng cách gạch',s.spacing,spacing=>patch({spacing}),.02)}{n('Chiều dài gạch',s.len,len=>patch({len}),.01)}<Check label="Đảo phía gạch" value={s.side===-1} onChange={b=>patch({side:b?-1:1})}/></details>}
    {s.kind==='wave'&&<details open><summary>Đường sóng</summary>
      <Choice label="Biểu diễn sóng" value={s.mode??'transverse'} options={[['transverse','Sóng ngang'],['longitudinal','Sóng dọc — vạch phần tử']]} onChange={mode=>patch({mode:mode as typeof s.mode})}/>
      {n('Biên độ sóng',s.amplitude,amplitude=>patch({amplitude}))}{n('Bước sóng',s.wavelength,wavelength=>patch({wavelength}),.01)}{n('Pha sóng (°)',s.phase,phase=>patch({phase}),-360,360)}
      {s.mode==='longitudinal'&&<>
        {n('Số phần tử',s.particles??60,particles=>patch({particles:Math.round(particles)}),2,240)}
        {n('Chiều dài vạch',s.tickLength??.3,tickLength=>patch({tickLength}),.01)}
        <p className="tool-note">Các vạch lệch dọc theo trục sóng, biểu diễn một thời điểm. Biên độ nhỏ hơn λ/(2π) giúp các phần tử không vượt nhau khi không có bao.</p>
      </>}
      <Check label="Bao Gaussian (bó sóng)" value={!!s.envelope} onChange={on=>patch({envelope:on?{center:.5,width:.18}:undefined})}/>
      {s.envelope&&<>{n('Tâm bao (%)',s.envelope.center*100,v=>patch({envelope:{...s.envelope!,center:v/100}}),0,100)}
        {n('Độ rộng bao σ (%)',s.envelope.width*100,v=>patch({envelope:{...s.envelope!,width:v/100}}),.1,100)}
      </>}
      {waveError(s)&&<p role="alert" className="tool-warning">{waveError(s)}</p>}
    </details>}
    {(s.kind==='spring'||s.kind==='zigzag')&&<details open><summary>Lò xo / đường zíc zắc</summary>
      {n('Bề rộng uốn',s.amplitude,amplitude=>patch({amplitude}),0,20)}
      {n('Số vòng / nhịp',s.segments,segments=>patch({segments:Math.round(segments)}),1,100)}
      {n('Đoạn thẳng đầu',s.leadStart??0,leadStart=>patch({leadStart}),0)}
      {n('Đoạn thẳng cuối',s.leadEnd??0,leadEnd=>patch({leadEnd}),0)}
      <p className="tool-note">Hai đoạn thẳng tự co theo tỉ lệ nếu vượt 90% chiều dài. Bề rộng uốn là tham số hình vẽ, không phải biên độ dao động của vật.</p>
    </details>}
    {s.kind==='brace'&&<details open><summary>Dấu ngoặc</summary>{txt('Nhãn dấu ngoặc',s.label,label=>patch({label}))}{n('Độ cong ngoặc',s.amplitude,amplitude=>patch({amplitude}),.01)}<Check label="Đảo phía ngoặc" value={s.flip} onChange={flip=>patch({flip})}/></details>}
    {s.kind==='projection'&&<details open><summary>Phép chiếu</summary><Coordinates label="Gốc chiếu" value={s.origin??[0,0]} onChange={origin=>patch({origin:origin as Vec})}/><Check label="Điểm tại chân chiếu" value={s.footDots} onChange={footDots=>patch({footDots})}/><Check label="Điểm nguồn" value={s.dot} onChange={dot=>patch({dot})}/></details>}
    {supportsMarks&&<details open><summary>Đầu mũi tên & dấu trên đường</summary>
      {n('Dài đầu mũi tên (cm)',s.style.markLength??.2,markLength=>style({markLength}),.01,2)}
      {n('Rộng đầu mũi tên (cm)',s.style.markWidth??.15,markWidth=>style({markWidth}),.01,2)}
      {n('Độ lõm đầu mũi tên (cm)',s.style.markInset??.05,markInset=>style({markInset}),0,s.style.markLength??.2)}
      {n('Vị trí dấu giữa (%)',(s.style.markPosition??.5)*100,v=>style({markPosition:v/100}),0,100)}
      <p className="tool-note">Chọn dấu đầu, giữa, cuối ở thanh thuộc tính phía trên. Cùng các thuộc tính này dùng cho cả đường thẳng và đường cong.</p>
    </details>}
    <details><summary>Kiểu nét & chữ</summary>{n('Độ dày nét (pt)',s.style.thickness,thickness=>style({thickness}),.1,10)}{n('Độ đậm màu tô (%)',s.style.fillOpacity*100,v=>style({fillOpacity:v/100}),0,100)}
      {['field','connector','point','text','polyline','bezier','catmull','arc','dimension','axes','spatial','parametric','centroid','circle'].includes(s.kind)&&n('Cỡ chữ (pt)',s.style.fontSize??8,fontSize=>style({fontSize}),4,48)}
      <Check label="Ẩn nét viền" value={s.style.stroke===null} onChange={b=>style({stroke:b?null:'#000000'})}/>
    </details>
  </>;
}

const titles:Partial<Record<Shape['kind'],string>>={field:'Trường & đường mức',connector:'Đường nối / dây dẫn',centroid:'Tâm có trọng số',area:'Miền đồ thị',stencil:'Ký hiệu / linh kiện',point:'Điểm',polyline:'Đường / mũi tên',bezier:'Bézier',catmull:'Đường cong qua điểm',axes:'Hệ trục',plot:'Đồ thị',parametric:'Đường tham số',spatial:'Không gian Oxyz',solid:'Khối không gian',dimension:'Kích thước',circle:'Tròn / ellipse',arc:'Cung tròn',angle:'Góc'};
function LayerOrder() {
  const reorder=useStore(s=>s.reorderSelected);
  return <details><summary>Thứ tự lớp</summary>
    <div className="tool-actions"><button onClick={()=>reorder('front')}>Lên trên cùng</button><button onClick={()=>reorder('forward')}>Lên một lớp</button><button onClick={()=>reorder('backward')}>Xuống một lớp</button><button onClick={()=>reorder('back')}>Xuống dưới cùng</button></div>
    <p className="tool-note">Hình vẽ sau che hình vẽ trước, trên canvas và trong mã CeTZ. Phím tắt: ] lên, [ xuống; giữ Shift để lên trên cùng / xuống dưới cùng.</p>
  </details>;
}
function CopySelection() {
  const [offset,setOffset]=useState<Vec>([5,0]);
  const duplicateSelected=useStore(s=>s.duplicateSelected);
  return <details><summary>Sao chép hình đang chọn</summary>
    <Coordinates label="Dịch bản sao" value={offset} onChange={v=>setOffset(v as Vec)}/>
    <button onClick={()=>duplicateSelected(offset)}>Tạo bản sao</button>
    <p className="tool-note">Các hình được sao chép cùng nhau, giữ khoảng cách tương đối. Nguồn của miền tô và nút của đường nối cũng được sao chép. Ctrl+D nhân bản nhanh, lệch một bước lưới.</p>
  </details>;
}
export function ToolInspector() {
  const {shapes,selectedIds,canvasConfig,setViewport,activeTool}=useStore();
  const s=selectedIds.length===1?shapes.find(s=>s.id===selectedIds[0]):undefined;
  if(activeTool==='boundary-region')return <BoundaryRegionCreator/>;
  if(!s){
    if(selectedIds.length>1)return <aside aria-label="Thuộc tính đối tượng" className="tool-panel"><div className="tool-title"><strong>{selectedIds.length} hình đang chọn</strong></div><LayerOrder/><CopySelection/></aside>;
    if(activeTool==='area')return <aside aria-label="Thuộc tính đối tượng" className="tool-panel"><strong>Tô miền đồ thị</strong><p className="tool-note">Vẽ đồ thị f(x), sau đó bấm vào đồ thị muốn tô. Trong bảng thuộc tính, chọn hai cận và đường giới hạn thứ hai.</p></aside>;
    if(activeTool==='connector')return <aside aria-label="Thuộc tính đối tượng" className="tool-panel"><strong>Đường nối / dây dẫn</strong><p className="tool-note">Bấm chân linh kiện, điểm nút hoặc nút sơ đồ đầu tiên, rồi bấm đầu còn lại. Dây tự bám theo hai đối tượng. Esc để hủy.</p></aside>;
    const hint=toolHint(activeTool);
    if(hint)return <aside aria-label="Thuộc tính đối tượng" className="tool-panel"><div className="tool-title"><strong>{hint.title}</strong><span>Đang vẽ</span></div><p className="tool-note">{hint.text}</p><p className="tool-note">Vẽ xong, hình mới được chọn và bảng thuộc tính hiện ở đây để chỉnh tọa độ, nhãn, kiểu nét. Nhấn V hoặc Esc để về công cụ Chọn.</p></aside>;
    // Không chọn gì: vẫn giữ bảng (cùng bề rộng) để khung vẽ không xô ngang khi bắt đầu chọn hình.
    return <aside aria-label="Thuộc tính đối tượng" className="tool-panel" data-empty-panel="true"><div className="tool-title"><strong>Thuộc tính</strong><span>Chưa chọn hình</span></div><p className="tool-note">Bấm một hình để chỉnh tọa độ, nhãn, kiểu nét. Kéo khung quanh nhiều hình để chọn cùng lúc; Shift+bấm thêm/bớt; Alt+bấm chọn vật nằm bên dưới; Ctrl+bấm chọn riêng một hình trong nhóm.</p><p className="tool-note">Khung chọn: kéo ô vuông để co giãn (Shift giữ tỉ lệ, Alt co giãn từ tâm), kéo nút tròn phía trên để xoay (Shift: bước 15°). Mũi tên dịch 0,1; Shift+mũi tên dịch 1.</p></aside>;
  }
  const fit=()=>{
    const box=shapeBBox(s,{byId:new Map(shapes.map(s=>[s.id,s])),unitsPerPt:1/(28.3465*canvasConfig.length)});
    const canvas=document.querySelector('section[aria-label="Interactive Canvas"]');if(!box||!canvas)return;
    const {width,height}=canvas.getBoundingClientRect(),k=40*canvasConfig.length;
    const zoom=Math.max(.25,Math.min(2,(width-100)/((box.x1-box.x0||1)*k),(height-100)/((box.y1-box.y0||1)*k)));
    setViewport({zoom,ox:width/2-(box.x0+box.x1)/2*k*zoom,oy:height/2+(box.y0+box.y1)/2*k*zoom});
  };
  return <aside aria-label="Thuộc tính đối tượng" className={"tool-panel "}><div className="tool-title"><strong>{s.kind==='boundary-region'?'Miền theo đường biên':titles[s.kind]??'Thuộc tính đối tượng'}</strong><span>Chỉnh hình đang chọn</span></div><button onClick={fit}>Vừa khung hình chọn</button><InspectorFields key={s.id} s={s}/><LinkedBoundaryRegions source={s} shapes={shapes}/><LayerOrder/><CopySelection/></aside>;
}
