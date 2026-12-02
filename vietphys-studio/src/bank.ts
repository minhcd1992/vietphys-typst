// Kho học liệu phía giao diện: nạp, lưu, tìm kiếm (có dấu và không dấu), phát hiện câu gần trùng.
import { useSyncExternalStore } from 'react';
import type { BankItem, BankMeta, PMNode } from './types.ts';

let items: BankItem[] = [];
let loaded = false;
const subs = new Set<() => void>();
const emit = () => { items = [...items]; subs.forEach((f) => f()); };

export const bank = {
  all: () => items,
  get: (id?: string | null) => (id ? items.find((x) => x.id === id) : undefined),
  async load() { items = await window.vps.bank.list(); loaded = true; emit(); },
  ensure() { if (!loaded) { loaded = true; bank.load(); } },
  async save(item: Partial<BankItem> & { bumpRev?: boolean }, shared = false): Promise<BankItem> {
    const saved = await window.vps.bank.save(item, shared);
    items = [saved, ...items.filter((x) => x.id !== saved.id)];
    emit();
    return saved;
  },
  async remove(id: string) { await window.vps.bank.remove(id); items = items.filter((x) => x.id !== id); emit(); },
  async used(ids: string[], doc: string | null) { if (ids.length) { await window.vps.bank.used(ids, doc); await bank.load(); } },
};
export function useBank(): BankItem[] {
  bank.ensure();
  return useSyncExternalStore((f) => { subs.add(f); return () => { subs.delete(f); }; }, () => items);
}

// Chữ thường, bỏ dấu, để tìm "tu dien" ra "tụ điện".
export const fold = (s: string) => s.normalize('NFD').replace(/[̀-ͯ]/g, '').replace(/đ/gi, 'd').toLowerCase();
// Nội dung chữ của một khối, gồm cả công thức (để tìm và so trùng).
export function plainText(n: PMNode): string {
  if (n.type === 'text') return n.text || '';
  if (n.type === 'mathInline' || n.type === 'mathBlock') return ' ' + (n.attrs?.typst ?? n.attrs?.latex ?? '') + ' ';
  return (n.content || []).map(plainText).join(n.type === 'paragraph' ? '' : ' ');
}
export const stemText = (n: PMNode) => plainText((n.content || []).find((c) => c.type === 'qStem' || c.type === 'exStem') || n).replace(/\s+/g, ' ').trim();

// Độ giống nhau theo tập từ (0..1), đủ để báo "có câu gần trùng" trước khi lưu.
export function similarity(a: string, b: string): number {
  const words = (s: string) => new Set(fold(s).replace(/[^\p{L}\p{N}]+/gu, ' ').split(' ').filter((w) => w.length > 1));
  const A = words(a), B = words(b);
  if (!A.size || !B.size) return 0;
  let common = 0;
  A.forEach((w) => { if (B.has(w)) common++; });
  return common / (A.size + B.size - common);
}

export const STATUS: Record<string, string> = { nhap: 'Bản nháp', duyet: 'Đã duyệt', 'can-sua': 'Cần sửa' };
export const KIND_LABEL: Record<string, string> = { vpQuestion: 'Câu hỏi', vpExample: 'Ví dụ', vpBox: 'Khối nội dung', vpGroup: 'Nhóm câu' };
export const QTYPE_LABEL: Record<string, string> = { mcq: 'Trắc nghiệm', tf: 'Đúng/Sai', short: 'Trả lời ngắn', essay: 'Tự luận' };
export const emptyMeta = (): BankMeta => ({ topic: '', grade: '', lesson: '', level: null, status: 'nhap', source: '', note: '', points: '' });

// Bỏ liên kết kho trước khi lưu khối vào kho (khối trong kho không tự trỏ tới chính nó).
export function detach(n: PMNode): PMNode {
  const { bankId, bankRev, ...attrs } = (n.attrs || {}) as any;
  void bankId; void bankRev;
  return { ...n, attrs };
}
