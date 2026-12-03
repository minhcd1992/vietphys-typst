import { useEffect, useRef, useState } from 'react';
import { MousePointer, Dot, Type, PenTool, ArrowRight, Minus, Spline, Activity, Circle, Compass, Square, Hexagon, Maximize2, Sparkles, TrendingUp, Crosshair, Layers, Box, Network, Zap, ChevronDown, Check } from 'lucide-react';
import type { LucideIcon } from 'lucide-react';
import type { SolidType, ToolId } from '../types';
import { useStore } from '../store/useStore';
import { SOLID_TITLES } from '../lib/solids';

interface ToolEntry { id: ToolId; label: string; icon: LucideIcon; shortcut?: string; solid?: SolidType }
interface ToolGroup { name: string; icon: LucideIcon; tools: ToolEntry[]; note?: string }
const quickTools: ToolEntry[] = [
  { id:'select',label:'Chọn',icon:MousePointer,shortcut:'V' },
  { id:'point',label:'Điểm',icon:Dot,shortcut:'P' },
  { id:'text',label:'Chữ',icon:Type,shortcut:'T' },
];
const groups: ToolGroup[] = [
  {name:'Đường',icon:PenTool,tools:[
    {id:'line',label:'Đường thẳng',icon:Minus,shortcut:'S'},
    {id:'polyline',label:'Đường gấp khúc',icon:PenTool,shortcut:'L'},
    {id:'arrow',label:'Mũi tên',icon:ArrowRight},
    {id:'bezier',label:'Bézier',icon:Spline,shortcut:'B'},
    {id:'catmull',label:'Đường cong qua điểm',icon:Spline,shortcut:'C'},
    {id:'wave',label:'Đường sóng',icon:Activity,shortcut:'W'},
  ]},
  {name:'Hình phẳng',icon:Square,tools:[
    {id:'circle',label:'Tròn / ellipse',icon:Circle,shortcut:'O'},
    {id:'arc',label:'Cung tròn',icon:Compass,shortcut:'A'},
    {id:'rect',label:'Chữ nhật',icon:Square,shortcut:'R'},
    {id:'ngon',label:'Đa giác đều',icon:Hexagon},
    {id:'polygon',label:'Đa giác tự do',icon:PenTool},
    {id:'boundary-region',label:'Tô miền theo biên',icon:Layers},
  ]},
  {name:'Chú thích',icon:Maximize2,tools:[
    {id:'dimension',label:'Kích thước',icon:Maximize2},
    {id:'angle',label:'Ký hiệu góc',icon:Compass},
    {id:'right-angle',label:'Ký hiệu góc vuông',icon:Square},
    {id:'brace',label:'Dấu ngoặc',icon:Sparkles},
    {id:'centroid',label:'Tâm có trọng số',icon:Crosshair},
  ]},
  {name:'Đồ thị',icon:TrendingUp,tools:[
    {id:'axes',label:'Hệ trục tọa độ',icon:Maximize2},
    {id:'plot',label:'Đồ thị f(x)',icon:TrendingUp,shortcut:'F'},
    {id:'parametric',label:'Đường tham số',icon:Spline},
    {id:'projection',label:'Phép chiếu',icon:Crosshair},
    {id:'area',label:'Tô diện tích',icon:Layers},
    {id:'field',label:'Trường & đường mức',icon:Crosshair},
  ]},
  {name:'Không gian',icon:Box,note:'Các khối dùng hình chiếu trên mặt phẳng. Oxyz cho phép nhập điểm và đổi góc nhìn.',tools:[
    ...Object.entries(SOLID_TITLES).map(([solid,label])=>({id:'solid' as const,solid:solid as SolidType,label,icon:Box})),
    {id:'spatial',label:'Trục & điểm Oxyz',icon:Network},
  ]},
  {name:'Ký hiệu & sơ đồ',icon:Zap,tools:[
    {id:'spring',label:'Lò xo',icon:Activity},
    {id:'zigzag',label:'Đường zigzag',icon:Zap},
    {id:'wall',label:'Mặt đất / tường',icon:Square},
    {id:'stencil',label:'Linh kiện',icon:Zap},
    {id:'node',label:'Nút sơ đồ',icon:Network},
    {id:'connector',label:'Đường nối / dây dẫn',icon:ArrowRight},
  ]},
];

export function DrawingToolbar() {
  const {activeTool,toolOptions,setActiveTool,setToolOptions}=useStore();
  const [open,setOpen]=useState<string|null>(null);
  const [alignRight,setAlignRight]=useState(false);
  const navRef=useRef<HTMLElement>(null);
  const isActive=(tool:ToolEntry)=>{
    if(tool.id==='angle')return activeTool==='angle'&&toolOptions.angleType==='angle';
    if(tool.id==='right-angle')return activeTool==='right-angle'||(activeTool==='angle'&&toolOptions.angleType==='right');
    return activeTool===tool.id&&(!tool.solid||tool.solid===toolOptions.solidType);
  };
  const choose=(tool:ToolEntry)=>{
    if(tool.solid)setToolOptions({solidType:tool.solid});
    if(tool.id==='right-angle')setToolOptions({angleType:'right'});
    if(tool.id==='angle')setToolOptions({angleType:'angle'});
    setActiveTool(tool.id);setOpen(null);
  };
  useEffect(()=>{
    const outside=(e:PointerEvent)=>{if(!navRef.current?.contains(e.target as Node))setOpen(null);};
    const escape=(e:KeyboardEvent)=>{
      if(e.key==='Escape'&&open){
        setOpen(null);
        navRef.current?.querySelector<HTMLButtonElement>('[aria-expanded="true"]')?.focus();
      }
    };
    document.addEventListener('pointerdown',outside);document.addEventListener('keydown',escape);
    return()=>{document.removeEventListener('pointerdown',outside);document.removeEventListener('keydown',escape);};
  },[open]);
  const buttonClass=(active:boolean)=>'flex items-center gap-1.5 px-2.5 py-1.5 rounded-md text-xs font-medium whitespace-nowrap border transition cursor-pointer '+(active?'bg-sky-600 border-sky-600 text-white':'bg-white border-slate-200 text-slate-700 hover:bg-slate-100');
  return <nav ref={navRef} aria-label="Công cụ vẽ" className="flex flex-wrap items-center gap-1.5 px-4 py-2 bg-white">
    {quickTools.map(tool=><button key={tool.id} onClick={()=>choose(tool)} className={buttonClass(isActive(tool))} aria-pressed={isActive(tool)} title={tool.label+' ('+tool.shortcut+')'}><tool.icon className="w-4 h-4"/>{tool.label}</button>)}
    <span className="h-5 w-px bg-slate-200 mx-1" aria-hidden="true"/>
    {groups.map((group,index)=>{
      const active=group.tools.find(isActive),expanded=open===group.name;
      return <div key={group.name} className="relative">
        <button onClick={e=>{setAlignRight(e.currentTarget.getBoundingClientRect().left+256>window.innerWidth-16);setOpen(expanded?null:group.name);}} className={buttonClass(!!active)} aria-expanded={expanded} aria-controls={'tool-menu-'+index} aria-label={group.name} title={active?group.name+': '+active.label:group.name}>
          <group.icon className="w-4 h-4"/><span>{group.name}</span><ChevronDown className="w-3 h-3"/>
        </button>
        {expanded&&<div id={'tool-menu-'+index} role="group" aria-label={'Công cụ '+group.name} className={'absolute top-full mt-1 z-50 w-64 max-w-[calc(100vw-2rem)] rounded-lg border border-slate-200 bg-white p-1.5 shadow-lg '+(alignRight?'right-0':'left-0')}>
          {group.tools.map(tool=><button key={tool.solid??tool.id} onClick={()=>choose(tool)} aria-pressed={isActive(tool)} className={'w-full flex items-center gap-2 px-2.5 py-2 text-xs rounded-md text-left cursor-pointer '+(isActive(tool)?'bg-sky-50 text-sky-700':'text-slate-700 hover:bg-slate-100')} title={tool.shortcut?tool.label+' ('+tool.shortcut+')':tool.label}>
            <tool.icon className="w-4 h-4 shrink-0"/><span className="flex-1">{tool.label}</span>{tool.shortcut&&<kbd className="text-[10px] text-slate-400">{tool.shortcut}</kbd>}{isActive(tool)&&<Check className="w-3.5 h-3.5"/>}
          </button>)}
          {group.note&&<p className="px-2.5 pt-2 pb-1 text-[11px] leading-relaxed text-slate-500 border-t border-slate-100 mt-1">{group.note}</p>}
        </div>}
      </div>;
    })}
  </nav>;
}

