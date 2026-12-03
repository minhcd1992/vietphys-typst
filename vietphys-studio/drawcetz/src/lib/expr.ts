import { parse } from 'mathjs';
import { fnum } from './math';
import type { Vec } from '../types';

/* ------------------------------------------------------------------
 *  f(x) engine: mathjs parses & evaluates in the browser, and the same
 *  AST is printed as Typst `calc.*` code for the CeTZ transpiler.
 * ------------------------------------------------------------------ */

export interface CompiledExpr {
  ok: true;
  f: (x: number) => number;
  typst: string;
  /** typst source with the variable name replaced (e.g. inline use) */
}
export interface ExprError {
  ok: false;
  error: string;
}
export type ExprResult = CompiledExpr | ExprError;

// mathjs node shapes (kept loose on purpose: we only read a handful of fields)
interface MNode {
  type: string;
  op?: string;
  fn?: string | MNode;
  name?: string;
  value?: unknown;
  args?: MNode[];
  content?: MNode;
  implicit?: boolean;
  compile: () => { evaluate: (scope: Record<string, number>) => unknown };
}

const PREC = { add: 1, mul: 2, unary: 3, atom: 5 } as const;

interface Printed {
  s: string;
  p: number;
}

const FUNC_1: Record<string, string> = {
  sin: 'calc.sin',
  cos: 'calc.cos',
  tan: 'calc.tan',
  sinh: 'calc.sinh',
  cosh: 'calc.cosh',
  tanh: 'calc.tanh',
  exp: 'calc.exp',
  sqrt: 'calc.sqrt',
  abs: 'calc.abs',
  floor: 'calc.floor',
  ceil: 'calc.ceil',
  round: 'calc.round',
  log10: 'calc.log',
};
// inverse trig in Typst returns an angle → convert back to float radians
const FUNC_ANGLE: Record<string, string> = {
  asin: 'calc.asin',
  acos: 'calc.acos',
  atan: 'calc.atan',
};

const SYMBOLS: Record<string, string> = {
  x: 'x',
  pi: 'calc.pi',
  PI: 'calc.pi',
  e: 'calc.e',
  E: 'calc.e',
  tau: 'calc.tau',
};

function fnName(n: MNode): string {
  if (typeof n.fn === 'string') return n.fn;
  if (n.fn && typeof n.fn === 'object') return (n.fn as MNode).name ?? '';
  return n.name ?? '';
}

function wrap(c: Printed, minPrec: number, strict = false): string {
  return c.p < minPrec || (strict && c.p === minPrec) ? `(${c.s})` : c.s;
}
/** right-hand operand: also parenthesise a leading unary minus */
function rhs(c: Printed, minPrec: number, strict = false): string {
  return c.p === PREC.unary ? `(${c.s})` : wrap(c, minPrec, strict);
}

function toTypst(node: MNode, varName: string, allowY = false): Printed {
  switch (node.type) {
    case 'ParenthesisNode':
      return toTypst(node.content as MNode, varName, allowY);
    case 'ConstantNode': {
      const v = Number(node.value);
      if (!Number.isFinite(v)) throw new Error(`Hằng số không hợp lệ: ${String(node.value)}`);
      return { s: fnum(v), p: v < 0 ? PREC.unary : PREC.atom };
    }
    case 'SymbolNode': {
      const name = node.name ?? '';
      if (name === 'x') return { s: varName, p: PREC.atom };
      if (name === 'y' && allowY) return { s: 'y', p: PREC.atom };
      const t = SYMBOLS[name];
      if (!t) throw new Error(`Biến không hỗ trợ: "${name}" (chỉ dùng x, ${allowY?'y, ':''}pi, e, tau)`);
      return { s: t, p: PREC.atom };
    }
    case 'OperatorNode': {
      const args = node.args ?? [];
      const fn = fnName(node);
      if (args.length === 1) {
        const a = toTypst(args[0], varName, allowY);
        if (fn === 'unaryMinus') return { s: `-${wrap(a, PREC.unary)}`, p: PREC.unary };
        if (fn === 'unaryPlus') return a;
        if (fn === 'factorial') return { s: `calc.fact(${a.s})`, p: PREC.atom };
        throw new Error(`Toán tử không hỗ trợ: ${node.op}`);
      }
      const [l, r] = args.map((a) => toTypst(a, varName, allowY));
      switch (fn) {
        case 'add':
          return { s: `${wrap(l, PREC.add)} + ${rhs(r, PREC.add)}`, p: PREC.add };
        case 'subtract':
          return { s: `${wrap(l, PREC.add)} - ${rhs(r, PREC.add, true)}`, p: PREC.add };
        case 'multiply':
          return { s: `${wrap(l, PREC.mul)} * ${rhs(r, PREC.mul)}`, p: PREC.mul };
        case 'divide':
          return { s: `${wrap(l, PREC.mul)} / ${rhs(r, PREC.mul, true)}`, p: PREC.mul };
        case 'mod':
          return { s: `calc.rem-euclid(${l.s}, ${r.s})`, p: PREC.atom };
        case 'pow': {
          const base = args[0].type === 'ParenthesisNode' ? (args[0].content as MNode) : args[0];
          if (base.type === 'SymbolNode' && (base.name === 'e' || base.name === 'E'))
            return { s: `calc.exp(${r.s})`, p: PREC.atom };
          return { s: `calc.pow(${l.s}, ${r.s})`, p: PREC.atom };
        }
        default:
          throw new Error(`Toán tử không hỗ trợ: ${node.op}`);
      }
    }
    case 'FunctionNode': {
      const name = fnName(node);
      const a = (node.args ?? []).map((x) => toTypst(x, varName, allowY).s);
      const need = (n: number) => {
        if (a.length !== n) throw new Error(`Hàm ${name}() cần ${n} đối số`);
      };
      if (FUNC_1[name]) {
        need(1);
        return { s: `${FUNC_1[name]}(${a[0]})`, p: PREC.atom };
      }
      if (FUNC_ANGLE[name]) {
        need(1);
        return { s: `${FUNC_ANGLE[name]}(${a[0]}).rad()`, p: PREC.atom };
      }
      switch (name) {
        case 'ln':
          need(1);
          return { s: `calc.ln(${a[0]})`, p: PREC.atom };
        case 'log':
          if (a.length === 1) return { s: `calc.ln(${a[0]})`, p: PREC.atom };
          need(2);
          return { s: `calc.log(${a[0]}, base: ${a[1]})`, p: PREC.atom };
        case 'log2':
          need(1);
          return { s: `calc.log(${a[0]}, base: 2)`, p: PREC.atom };
        case 'pow':
          need(2);
          return { s: `calc.pow(${a[0]}, ${a[1]})`, p: PREC.atom };
        case 'cbrt':
          need(1);
          return { s: `calc.root(${a[0]}, 3)`, p: PREC.atom };
        case 'nthRoot':
          need(2);
          return { s: `calc.root(${a[0]}, ${a[1]})`, p: PREC.atom };
        case 'atan2':
          need(2); // mathjs atan2(y, x)  →  Typst calc.atan2(x, y)
          return { s: `calc.atan2(${a[1]}, ${a[0]}).rad()`, p: PREC.atom };
        case 'sec':
          need(1);
          return { s: `1 / calc.cos(${a[0]})`, p: PREC.mul };
        case 'csc':
          need(1);
          return { s: `1 / calc.sin(${a[0]})`, p: PREC.mul };
        case 'cot':
          need(1);
          return { s: `1 / calc.tan(${a[0]})`, p: PREC.mul };
        case 'min':
        case 'max':
          if (a.length < 2) throw new Error(`Hàm ${name}() cần ít nhất 2 đối số`);
          return { s: `calc.${name}(${a.join(', ')})`, p: PREC.atom };
        default:
          throw new Error(`Hàm không hỗ trợ: ${name}()`);
      }
    }
    default:
      throw new Error(`Cú pháp không hỗ trợ (${node.type})`);
  }
}

const cache = new Map<string, ExprResult>();

type Expr2Result = { ok: true; f: (x:number,y:number)=>number } | ExprError;
const cache2 = new Map<string,Expr2Result>();
/** Same restricted expression grammar as f(x), with a second independent variable. */
export function compileExpr2(src:string):Expr2Result {
  const hit=cache2.get(src);if(hit)return hit;
  let result:Expr2Result;
  try {
    if(!src.trim())throw new Error('Biểu thức rỗng');
    const node=parse(src) as unknown as MNode;
    toTypst(node,'x',true); // validates all nodes; no assignments, accessors or unknown functions
    const code=node.compile();
    result={ok:true,f:(x,y)=>{try{const v=code.evaluate({x,y});return typeof v==='number'&&Number.isFinite(v)?v:NaN;}catch{return NaN;}}};
  }catch(e){result={ok:false,error:e instanceof Error?e.message:String(e)};}
  if(cache2.size>100)cache2.clear();cache2.set(src,result);return result;
}

/** Parse f(x) with mathjs → evaluator + Typst calc.* source. */
export function compileExpr(src: string, varName = 'x'): ExprResult {
  const key = `${varName}|${src}`;
  const hit = cache.get(key);
  if (hit) return hit;
  let res: ExprResult;
  try {
    if (!src.trim()) throw new Error('Biểu thức rỗng');
    const node = parse(src) as unknown as MNode;
    const typst = toTypst(node, varName).s;
    const code = node.compile();
    const f = (x: number): number => {
      try {
        const v = code.evaluate({ x });
        return typeof v === 'number' ? v : NaN;
      } catch {
        return NaN;
      }
    };
    res = { ok: true, f, typst };
  } catch (e) {
    res = { ok: false, error: e instanceof Error ? e.message : String(e) };
  }
  if (cache.size > 300) cache.clear();
  cache.set(key, res);
  return res;
}

/** Sample y = f(x) on [a, b]; splits into separate runs at non-finite values. */
export function sampleFunction(f: (x: number) => number, a: number, b: number, n: number): Vec[][] {
  const runs: Vec[][] = [];
  let cur: Vec[] = [];
  const N = Math.max(2, Math.round(n));
  for (let i = 0; i <= N; i++) {
    const x = a + ((b - a) * i) / N;
    const y = f(x);
    if (Number.isFinite(y) && Math.abs(y) < 1e6) cur.push([x, y]);
    else if (cur.length) {
      runs.push(cur);
      cur = [];
    }
  }
  if (cur.length) runs.push(cur);
  return runs;
}

/** Returns x-values where f is not finite on the sampling grid (Typst would error there). */
export function findSingularities(f: (x: number) => number, a: number, b: number, n: number): number[] {
  const out: number[] = [];
  const N = Math.max(2, Math.round(n));
  for (let i = 0; i <= N; i++) {
    const x = a + ((b - a) * i) / N;
    if (!Number.isFinite(f(x))) out.push(x);
  }
  return out;
}

function bisect(g: (x: number) => number, lo: number, hi: number): number {
  let glo = g(lo);
  for (let i = 0; i < 60; i++) {
    const m = (lo + hi) / 2;
    const gm = g(m);
    if (!Number.isFinite(gm)) return m;
    if (Math.sign(gm) === Math.sign(glo)) {
      lo = m;
      glo = gm;
    } else hi = m;
  }
  return (lo + hi) / 2;
}

/** Roots of f on [a, b] (sign changes refined by bisection). */
export function findRoots(f: (x: number) => number, a: number, b: number, n = 400): number[] {
  const roots: number[] = [];
  let px = a;
  let py = f(a);
  if (Math.abs(py) < 1e-12) roots.push(a);
  for (let i = 1; i <= n; i++) {
    const x = a + ((b - a) * i) / n;
    const y = f(x);
    if (Number.isFinite(py) && Number.isFinite(y)) {
      if (Math.abs(y) < 1e-12) roots.push(x);
      else if (py * y < 0 && Math.abs(py - y) < 1e3) roots.push(bisect(f, px, x));
    }
    px = x;
    py = y;
  }
  return roots;
}

/** Local extrema of f on (a, b) refined via golden-section search. */
export function findExtrema(f: (x: number) => number, a: number, b: number, n = 400): Vec[] {
  const out: Vec[] = [];
  const h = (b - a) / n;
  for (let i = 1; i < n; i++) {
    const x0 = a + h * (i - 1),
      x1 = a + h * i,
      x2 = a + h * (i + 1);
    const y0 = f(x0),
      y1 = f(x1),
      y2 = f(x2);
    if (![y0, y1, y2].every(Number.isFinite)) continue;
    const isMax = y1 > y0 && y1 >= y2;
    const isMin = y1 < y0 && y1 <= y2;
    if (!isMax && !isMin) continue;
    const g = isMax ? (x: number) => -f(x) : f;
    let lo = x0,
      hi = x2;
    const R = (Math.sqrt(5) - 1) / 2;
    let c = hi - R * (hi - lo),
      d = lo + R * (hi - lo);
    for (let k = 0; k < 60; k++) {
      if (g(c) < g(d)) hi = d;
      else lo = c;
      c = hi - R * (hi - lo);
      d = lo + R * (hi - lo);
    }
    const xm = (lo + hi) / 2;
    out.push([xm, f(xm)]);
  }
  return out;
}
