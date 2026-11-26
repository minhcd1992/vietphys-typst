export interface PMNode {
  type: string;
  attrs?: Record<string, any>;
  content?: PMNode[];
  text?: string;
  marks?: { type: string; attrs?: Record<string, any> }[];
}

export interface Figure {
  kind: 'image' | 'cetz' | 'typst' | 'draw';
  asset?: string | null;
  code?: string | null;
  width?: number;
  scale?: number;
  shapes?: any[] | null; // bản vẽ DrawCetz, để mở lại sửa
  config?: any;
  natural?: boolean; // giữ kích thước gốc của ảnh
}

export type GenState = any; // trạng thái của preamble-builder/generator.js

export interface DocFile {
  app: 'vietphys-studio';
  version: 1;
  state: GenState;
  doc: PMNode;
  assets: Record<string, string>; // tên tệp -> base64
}

export interface Diagnostic { level: 'error' | 'warning'; message: string; lines: number[]; hints: string[] }

export interface Settings {
  recent: string[]; libraryDir: string; mathInput?: 'auto' | 'latex' | 'typst'; viewMode?: 'real' | 'split'; previewOpen?: boolean; navOpen?: boolean;
  author?: string; previewWidth?: number; zoom?: number;
}

export interface Bridge {
  init(): Promise<{ settings: Settings; openPath: string | null; version: string; typst: string | null; fonts: string[] }>;
  close(): void; newWindow(): void; titleColor(color: string, symbol: string): void;
  onCloseRequest(fn: () => void): void;
  setSettings(patch: Partial<Settings>): Promise<{ ok: boolean; error?: string }>;
  openDialog(o: { filters?: { name: string; extensions: string[] }[]; multi?: boolean; dir?: boolean }): Promise<any>;
  saveDialog(o: { defaultPath?: string; filters?: { name: string; extensions: string[] }[] }): Promise<string | null>;
  readFile(file: string, encoding?: string): Promise<string>;
  writeFile(file: string, data: string, encoding?: string): Promise<{ ok: boolean; error?: string }>;
  addRecent(file: string): Promise<string[]>;
  showInFolder(file: string): void; openExternal(file: string): void;
  message(o: { type?: string; title?: string; message: string; detail?: string; buttons?: string[]; defaultId?: number; cancelId?: number }): Promise<number>;
  library: { list(kind: 'templates' | 'figures'): Promise<any[]>; save(kind: string, item: any, shared: boolean): Promise<string>; remove(kind: string, id: string): Promise<void> };
  recovery: { save(d: any): Promise<void>; clear(name?: string): Promise<void>; list(): Promise<any[]> };
  typst: {
    preview(o: { source: string; assets: Record<string, string>; inputs: Record<string, string> }): Promise<{ ok: boolean; pdf: Uint8Array | null; marks: { blocks: [number, number, number][]; chapters: [number, number][]; lessons: [number, number][] } | null; diagnostics: Diagnostic[]; ms: number }>;
    exportPdf(o: { source: string; assets: Record<string, string>; inputs: Record<string, string>; out: string }): Promise<{ ok: boolean; diagnostics: Diagnostic[] }>;
    exportProject(o: { source: string; assets: Record<string, string>; out: string }): Promise<{ ok: boolean }>;
    fragments(o: { file: string; preamble: string; codes: string[] }): Promise<(string | null)[]>;
    thumb(o: { source: string; assets: Record<string, string> }): Promise<string | null>;
    snippet(o: { code: string; format?: 'svg' | 'png'; ppi?: number; assets?: Record<string, string> }): Promise<{ ok: boolean; data?: string; error?: string }>;
  };
  pathOf(file: File): string;
}

declare global { interface Window { vps: Bridge } }
