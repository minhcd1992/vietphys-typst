// Kho ảnh của tài liệu (tên theo mã băm nội dung nên không trùng và không đổi).
let map: Record<string, string> = {};
// Chữ ngoài nội dung cũng dùng tệp trong kho (phần đầu của tài liệu nhập từ .typ độc lập).
let pinned = '';

export const assets = {
  all: () => map,
  pin: (text: string) => { pinned = text || ''; },
  // Tệp giữ đường dẫn gốc (tree/<đường dẫn>) cho tài liệu nhập từ .typ độc lập.
  put(name: string, b64: string) { map[name] = b64; },
  get: (name: string): string | undefined => map[name],
  reset: (m: Record<string, string>) => { map = { ...m }; },
  async add(b64: string, ext: string): Promise<string> {
    const digest = await crypto.subtle.digest('SHA-1', Uint8Array.from(atob(b64), (c) => c.charCodeAt(0)));
    const name = [...new Uint8Array(digest)].slice(0, 8).map((b) => b.toString(16).padStart(2, '0')).join('') + '.' + ext.toLowerCase().replace('jpeg', 'jpg');
    map[name] = b64;
    return name;
  },
  // Ảnh mang theo từ kho học liệu (tên theo mã băm nên không đụng ảnh khác).
  merge(m: Record<string, string>) { Object.assign(map, m); },
  // Chỉ giữ ảnh còn được dùng trong tài liệu khi lưu hoặc xuất.
  used(doc: unknown): Record<string, string> {
    const json = JSON.stringify(doc) + pinned;
    return Object.fromEntries(Object.entries(map).filter(([k]) => k.startsWith('tree/') || json.includes(k)));
  },
};
