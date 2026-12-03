export const SVG_MAX_BYTES = 2 * 1024 * 1024;
export interface ImportedSvg { source: string; warnings: string[] }

/** Validate a self-contained static SVG before using it in an image or Typst. */
export function importSvg(raw: string): ImportedSvg {
  if (new TextEncoder().encode(raw).length > SVG_MAX_BYTES) throw new Error('SVG vượt quá giới hạn 2 MB.');
  if (/<!DOCTYPE|<!ENTITY|<\?xml-stylesheet/i.test(raw)) throw new Error('Hãy bỏ DOCTYPE, ENTITY và stylesheet bên ngoài khỏi SVG.');
  const doc = new DOMParser().parseFromString(raw, 'image/svg+xml');
  const root = doc.documentElement;
  if (doc.querySelector('parsererror') || root.localName !== 'svg' || (root.namespaceURI && root.namespaceURI !== 'http://www.w3.org/2000/svg')) throw new Error('Nội dung không phải SVG hợp lệ.');
  const forbidden = new Set(['script','foreignobject','iframe','object','embed','audio','video','animate','animatetransform','animatemotion','set']);
  for (const el of [root,...root.querySelectorAll('*')]) {
    if (forbidden.has(el.localName.toLowerCase())) throw new Error(`SVG chứa <${el.localName}>. Hãy xuất lại thành SVG tĩnh.`);
    for (const attr of [...el.attributes]) {
      const name = attr.localName.toLowerCase(), value = attr.value.trim();
      if (name.startsWith('on') || name === 'base') throw new Error('SVG chứa mã sự kiện hoặc đường dẫn cơ sở không được hỗ trợ.');
      if (name === 'href' && !value.startsWith('#') && !/^data:image\/(png|jpeg|webp);base64,[a-z0-9+/=\s]+$/i.test(value)) throw new Error('SVG phải tự chứa dữ liệu: hãy nhúng ảnh và bỏ liên kết bên ngoài.');
    }
  }
  // Check CSS references as well as presentation attributes (fill, mask, filter…).
  const css = [...root.querySelectorAll('style')].map(el=>el.textContent ?? '').join('\n') + '\n' + [...root.querySelectorAll('*'),root].flatMap(el=>[...el.attributes].map(a=>a.value)).join('\n');
  if (/@import|@font-face|\\|\/\*/i.test(css) || [...css.matchAll(/url\s*\(([^)]*)\)/gi)].some(m=>!/^['"]?#[\w:.-]+['"]?$/.test(m[1].trim()))) throw new Error('SVG có CSS hoặc tài nguyên ngoài chưa được hỗ trợ. Hãy nhúng tài nguyên hoặc chuyển chữ thành đường nét.');
  root.setAttribute('xmlns','http://www.w3.org/2000/svg');
  const warnings: string[] = [];
  if (root.querySelector('text')) warnings.push('SVG có chữ: phông chữ trong Typst có thể khác bản xem trước. Chuyển chữ thành path trong phần mềm nguồn nếu cần giữ nguyên.');
  if (root.querySelector('filter')) warnings.push('SVG có bộ lọc: kiểm tra lại hiệu ứng sau khi biên dịch Typst.');
  return { source: new XMLSerializer().serializeToString(root), warnings };
}

// Typst strings share these JSON escapes; explicitly encode control characters using Typst syntax.
export function typstString(value: string): string {
  // eslint-disable-next-line no-control-regex -- encode all control characters in a Typst string literal
  return '"' + value.replace(/["\\\u0000-\u001f]/g, c => c==='"'?'\\"':c==='\\'?'\\\\':c==='\n'?'\\n':c==='\r'?'\\r':c==='\t'?'\\t':`\\u{${c.charCodeAt(0).toString(16)}}`) + '"';
}
export function svgToTypst(svg: ImportedSvg, widthCm: number, cetz = false): string {
  if (!Number.isFinite(widthCm) || widthCm <= 0 || widthCm > 100) throw new Error('Chiều rộng phải lớn hơn 0 và không vượt quá 100 cm.');
  const data = `#let imported-svg = bytes(${typstString(svg.source)})`;
  if (cetz) return `#import "@preview/cetz:0.5.1"\n${data}\n#cetz.canvas({\n  import cetz.draw: *\n  content((0, 0), image(imported-svg, format: "svg", width: ${widthCm}cm))\n})\n`;
  return `#set page(width: auto, height: auto, margin: 5mm)\n${data}\n#image(imported-svg, format: "svg", width: ${widthCm}cm)\n`;
}
