import type { Shape, Vec, WaveShape } from '../types';

export function waveError(s: WaveShape): string | null {
  if (![...s.p1,...s.p2,s.amplitude,s.wavelength,s.phase,s.particles??60,s.tickLength??.3].every(Number.isFinite)
    || s.wavelength<=0 || (s.tickLength??.3)<=0)
    return 'Bước sóng và chiều dài vạch phải dương; các giá trị phải hữu hạn.';
  if (s.envelope && (![s.envelope.center,s.envelope.width].every(Number.isFinite)||s.envelope.width<=0))
    return 'Độ rộng bao Gaussian phải dương.';
  return null;
}

/** Shared local geometry keeps canvas and CeTZ identical, including tilted waves. */
export function waveShapes(s: WaveShape): Shape[] {
  if (waveError(s)) return [];
  const dx=s.p2[0]-s.p1[0],dy=s.p2[1]-s.p1[1],length=Math.hypot(dx,dy);
  if (length<1e-9) return [];
  const u:Vec=[dx/length,dy/length],n:Vec=[-u[1],u[0]];
  const at=(x:number,y:number):Vec=>[s.p1[0]+u[0]*x+n[0]*y,s.p1[1]+u[1]*x+n[1]*y];
  const displacement=(t:number)=>{
    const envelope=s.envelope?Math.exp(-.5*((t-s.envelope.center)/s.envelope.width)**2):1;
    return s.amplitude*envelope*Math.sin(2*Math.PI*length*t/s.wavelength+s.phase*Math.PI/180);
  };
  const style={...s.style,fill:null};
  if (s.mode==='longitudinal') {
    const count=Math.max(2,Math.min(240,Math.round(s.particles??60))),half=(s.tickLength??.3)/2;
    return Array.from({length:count},(_,i)=>{
      const t=i/(count-1),x=length*t+displacement(t);
      return {id:s.id+'-particle-'+i,kind:'polyline',pts:[at(x,-half),at(x,half)],closed:false,
        style:{...style,markStart:null,markMid:null,markEnd:null}};
    });
  }
  const count=Math.min(2400,Math.max(80,Math.ceil(length/s.wavelength*40),s.envelope?Math.ceil(16/s.envelope.width):0));
  return [{id:s.id+'-wave',kind:'polyline',closed:false,style,
    pts:Array.from({length:count+1},(_,i)=>at(length*i/count,displacement(i/count)))}];
}
