import type { Shape, Vec } from '../types';
import { uid } from './math';
import { mapShape } from './geometry';

/** Copy a selection and the sources needed by its plots/connectors, with new identities. */
export function duplicateDrawing(shapes:Shape[],selectedIds:string[],offset:Vec):Shape[] {
  const selected=new Set(selectedIds);
  let added=true;
  while(added) {
    added=false;
    for(const s of shapes.filter(s=>selected.has(s.id))) {
      const deps=s.kind==='boundary-region'?s.boundaryIds:s.kind==='area'?[s.plotId,s.lowerId]:s.kind==='connector'?shapes.filter(q=>q.id===s.from||q.id===s.to||q.kind==='node'&&(q.name===s.from||q.name===s.to)).map(q=>q.id):[];
      for(const id of deps)if(id&&!selected.has(id)&&shapes.some(q=>q.id===id)){selected.add(id);added=true;}
    }
  }
  const ids=new Map(shapes.filter(s=>selected.has(s.id)).map(s=>[s.id,uid('copy')]));
  const names=new Map(shapes.filter(s=>s.kind==='node').filter(s=>selected.has(s.id)).map(s=>[s.name,uid('node')]));
  // Bản sao của một nhóm là một nhóm mới.
  const groups=new Map(shapes.filter(s=>selected.has(s.id)&&s.group).map(s=>[s.group!,uid('nhom')]));
  return shapes.filter(s=>selected.has(s.id)).map(original=>{
    const s=structuredClone(original),id=ids.get(s.id)!;
    if(s.group)s.group=groups.get(s.group);
    const move=(p:Vec):Vec=>[p[0]+offset[0],p[1]+offset[1]];
    switch(s.kind) {
      case 'boundary-region':return {...s,id,boundaryIds:s.boundaryIds.map(id=>ids.get(id)??id)};
      case 'plot':return {...s,id,a:s.a+offset[0],b:s.b+offset[0],expr:'('+s.expr.replace(/\bx\b/g,'(x - ('+offset[0]+'))')+') + ('+offset[1]+')'};
      case 'area':return {...s,id,plotId:ids.get(s.plotId)??s.plotId,lowerId:s.lowerId?ids.get(s.lowerId)??s.lowerId:null,a:s.a+offset[0],b:s.b+offset[0],baseline:(s.baseline??0)+offset[1]};
      case 'node':return {...s,id,p:move(s.p),name:names.get(s.name)!};
      case 'connector':return {...s,id,from:ids.get(s.from)??names.get(s.from)??s.from,to:ids.get(s.to)??names.get(s.to)??s.to};
      case 'projection':return {...s,id,p:move(s.p),origin:move(s.origin??[0,0])};
      default:return {...mapShape(s,move,1,0),id};
    }
  });
}

