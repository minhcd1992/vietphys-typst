// "Mẫu của tôi": lưu một nhóm hình tự vẽ (vd con lắc lò xo ghép từ vật nặng + lò xo + tường) để chèn lại
// bằng một cú bấm. Lưu trong bộ nhớ của trình duyệt/app (localStorage), mỗi mẫu là danh sách hình đã đưa
// tâm khung bao về gốc tọa độ.
import type { Shape, Vec } from '../types';
import { duplicateDrawing } from './duplicateDrawing';
import { selectionBox } from './transform';
import { uid } from './math';
import type { Ctx } from './geometry';

export interface MyObject { id: string; name: string; shapes: Shape[]; created: number }
const KEY = 'drawcetz-my-objects';

export function listMyObjects(): MyObject[] {
  try { const v = JSON.parse(localStorage.getItem(KEY) || '[]'); return Array.isArray(v) ? v : []; } catch { return []; }
}
const store = (list: MyObject[]) => { try { localStorage.setItem(KEY, JSON.stringify(list)); return true; } catch { return false; } };

/** Lưu các hình đang chọn thành một mẫu; trả về false nếu không lưu được (bộ nhớ đầy). */
export function saveMyObject(name: string, shapes: Shape[], ctx: Ctx): boolean {
  if (!shapes.length) return false;
  const b = selectionBox(shapes, ctx);
  const c: Vec = b ? [(b.x0 + b.x1) / 2, (b.y0 + b.y1) / 2] : [0, 0];
  const centered = duplicateDrawing(shapes, shapes.map((s) => s.id), [-c[0], -c[1]]);
  return store([{ id: uid('mau'), name: name.trim() || 'Mẫu ' + new Date().toLocaleDateString('vi-VN'), shapes: centered, created: Date.now() }, ...listMyObjects()]);
}
export const deleteMyObject = (id: string) => store(listMyObjects().filter((o) => o.id !== id));
export const renameMyObject = (id: string, name: string) => store(listMyObjects().map((o) => (o.id === id ? { ...o, name } : o)));

/** Bản sao của mẫu đặt tâm tại `at`, gom thành một nhóm để kéo/biến đổi cùng nhau. */
export function placeMyObject(o: MyObject, at: Vec): Shape[] {
  const copies = duplicateDrawing(o.shapes, o.shapes.map((s) => s.id), at);
  if (copies.length < 2) return copies;
  const g = uid('nhom');
  return copies.map((s) => ({ ...s, group: g }));
}
