// Danh mục "Lệnh Typst": các lệnh Typst hay dùng, điền tham số bằng biểu mẫu kiểu Word, xem trước ngay,
// chèn vào tài liệu thành khối mã Typst (nhấp đúp để sửa lại). Người dùng không cần nhớ cú pháp.
import { useEffect, useMemo, useState } from 'react';
import { Search } from 'lucide-react';
import { Modal } from './Dialogs.tsx';

type PType = 'text' | 'area' | 'lines' | 'len' | 'num' | 'color' | 'sel' | 'bool' | 'str';
interface Param { k: string; l: string; t: PType; d: any; o?: [string, string][]; hint?: string }
interface Entry { id: string; cat: string; name: string; desc: string; p: Param[]; make: (v: Record<string, any>) => string }

// ---------- Chuyển giá trị biểu mẫu thành mã Typst ----------
// Chữ người dùng gõ là chữ thường: thoát các kí tự đặc biệt của Typst; xuống dòng = ngắt dòng.
export const esc = (s: string) => String(s ?? '')
  .replace(/[\\#$\[\]<>@`*_]/g, (m) => '\\' + m)
  .replace(/^(\s*)([-+=/])/gm, '$1\\$2')
  .replace(/\n/g, ' \\\n');
const C = (s: string) => `[${esc(s)}]`;
const len = (s: any, d = '0pt') => (/^-?\d+(\.\d+)?(cm|mm|pt|em|in|%|fr)$/.test(String(s).trim()) ? String(s).trim() : /^-?\d+(\.\d+)?$/.test(String(s).trim()) ? String(s).trim() + 'pt' : d);
const col = (s: string) => (/^#[0-9a-f]{6}$/i.test(s || '') ? `rgb("${s}")` : 'none');
const num = (s: any, d = 0) => (Number.isFinite(Number(s)) && String(s).trim() !== '' ? Number(s) : d);
const str = (s: string) => '"' + String(s ?? '').replace(/["\\]/g, (m) => '\\' + m) + '"';
const lines = (s: string) => String(s ?? '').split('\n').map((x) => x.trim()).filter(Boolean);
const stroke = (w: any, c: string, dash = 'solid') => (num(w) <= 0 || !/^#/.test(c || '#') ? 'none' : `(paint: ${col(c) === 'none' ? 'black' : col(c)}, thickness: ${num(w)}pt${dash && dash !== 'solid' ? `, dash: "${dash}"` : ''})`);
const opt = (k: string, v: string) => (v && v !== 'none' && v !== 'auto' ? `, ${k}: ${v}` : '');

const ALIGN: [string, string][] = [['left', 'Trái'], ['center', 'Giữa'], ['right', 'Phải']];
const DASH: [string, string][] = [['solid', 'Liền'], ['dashed', 'Gạch'], ['dotted', 'Chấm'], ['dash-dotted', 'Gạch chấm'], ['densely-dashed', 'Gạch dày']];
const BODY: Param = { k: 'body', l: 'Nội dung', t: 'area', d: 'Nội dung trong khung' };
const strokeP = (w = 0.8, c = '#1D3B7A'): Param[] => [{ k: 'sw', l: 'Độ dày viền (pt, 0 = không viền)', t: 'num', d: w }, { k: 'sc', l: 'Màu viền', t: 'color', d: c }, { k: 'dash', l: 'Kiểu nét', t: 'sel', d: 'solid', o: DASH }];

export const CATS: [string, string][] = [['layout', 'Bố cục'], ['shape', 'Hình khối'], ['text', 'Chữ'], ['para', 'Đoạn, danh sách'], ['field', 'Trường tự động'], ['math', 'Toán'], ['table', 'Bảng Typst']];

export const ENTRIES: Entry[] = [
  // ---- Bố cục ----
  { id: 'block', cat: 'layout', name: 'Khung chữ', desc: 'Khối có viền, nền, bo góc, khoảng đệm (block)', p: [BODY, { k: 'w', l: 'Bề rộng', t: 'len', d: '100%' }, { k: 'inset', l: 'Đệm trong', t: 'len', d: '8pt' }, { k: 'r', l: 'Bo góc', t: 'len', d: '4pt' }, ...strokeP(), { k: 'fill', l: 'Màu nền', t: 'color', d: '#EEF4FF' }, { k: 'brk', l: 'Cho phép tách qua trang', t: 'bool', d: true }],
    make: (v) => `#block(width: ${len(v.w, '100%')}, inset: ${len(v.inset)}, radius: ${len(v.r)}, stroke: ${stroke(v.sw, v.sc, v.dash)}, fill: ${col(v.fill)}, breakable: ${!!v.brk})${C(v.body)}` },
  { id: 'grid', cat: 'layout', name: 'Lưới nhiều ô', desc: 'Xếp nội dung thành lưới các cột bằng nhau (grid)', p: [{ k: 'cells', l: 'Các ô (mỗi dòng một ô)', t: 'lines', d: 'Ô 1\nÔ 2\nÔ 3\nÔ 4\nÔ 5\nÔ 6' }, { k: 'n', l: 'Số cột', t: 'num', d: 3 }, { k: 'gap', l: 'Khoảng cách', t: 'len', d: '8pt' }, { k: 'al', l: 'Căn trong ô', t: 'sel', d: 'center', o: ALIGN }, { k: 'line', l: 'Kẻ đường lưới', t: 'bool', d: false }],
    make: (v) => `#grid(columns: (1fr,) * ${Math.max(1, num(v.n, 2))}, gutter: ${len(v.gap)}, align: ${v.al}${v.line ? ', stroke: 0.5pt, inset: 6pt' : ''},\n  ${lines(v.cells).map(C).join(', ')},\n)` },
  { id: 'columns', cat: 'layout', name: 'Chia cột văn bản', desc: 'Chữ chảy từ cột này sang cột kia (columns)', p: [{ ...BODY, d: 'Đoạn văn dài sẽ chảy lần lượt qua các cột. Đoạn văn dài sẽ chảy lần lượt qua các cột. Đoạn văn dài sẽ chảy lần lượt qua các cột.' }, { k: 'n', l: 'Số cột', t: 'num', d: 2 }, { k: 'gap', l: 'Khoảng cách cột', t: 'len', d: '1cm' }, { k: 'h', l: 'Cao vùng (chữ đầy cột này mới sang cột sau)', t: 'len', d: '1.6cm' }],
    make: (v) => `#block(height: ${len(v.h, '3cm')}, columns(${Math.max(1, num(v.n, 2))}, gutter: ${len(v.gap, '1cm')})${C(v.body)})` },
  { id: 'align', cat: 'layout', name: 'Căn lề khối', desc: 'Đặt nội dung sang trái, giữa, phải (align)', p: [{ ...BODY, d: 'Nội dung căn giữa' }, { k: 'a', l: 'Căn', t: 'sel', d: 'center', o: ALIGN }],
    make: (v) => `#align(${v.a})${C(v.body)}` },
  { id: 'spread', cat: 'layout', name: 'Đẩy về hai bên', desc: 'Chữ bên trái, chữ bên phải trên cùng một dòng (h(1fr))', p: [{ k: 'l', l: 'Bên trái', t: 'text', d: 'Trường THPT …' }, { k: 'r', l: 'Bên phải', t: 'text', d: 'Năm học 2026 – 2027' }],
    make: (v) => `#par(first-line-indent: 0pt)[${esc(v.l)} #h(1fr) ${esc(v.r)}]` },
  { id: 'vspace', cat: 'layout', name: 'Khoảng trắng dọc', desc: 'Chừa trống một đoạn theo chiều dọc (v)', p: [{ k: 'h', l: 'Cao', t: 'len', d: '1cm' }], make: (v) => `#v(${len(v.h, '1cm')})` },
  { id: 'pad', cat: 'layout', name: 'Thụt vào bốn phía', desc: 'Lùi nội dung vào so với lề (pad)', p: [BODY, { k: 'l', l: 'Trái', t: 'len', d: '1cm' }, { k: 'r', l: 'Phải', t: 'len', d: '1cm' }, { k: 't', l: 'Trên', t: 'len', d: '0pt' }, { k: 'b', l: 'Dưới', t: 'len', d: '0pt' }],
    make: (v) => `#pad(left: ${len(v.l)}, right: ${len(v.r)}, top: ${len(v.t)}, bottom: ${len(v.b)})${C(v.body)}` },
  { id: 'place', cat: 'layout', name: 'Đặt tự do', desc: 'Đặt nội dung ở vị trí cố định, không chiếm chỗ của chữ (place)', p: [{ ...BODY, d: 'MẬT' }, { k: 'pos', l: 'Vị trí', t: 'sel', d: 'top + right', o: [['top + left', 'Trên trái'], ['top + center', 'Trên giữa'], ['top + right', 'Trên phải'], ['horizon + center', 'Chính giữa'], ['bottom + left', 'Dưới trái'], ['bottom + right', 'Dưới phải']] }, { k: 'dx', l: 'Dịch ngang', t: 'len', d: '0pt' }, { k: 'dy', l: 'Dịch dọc', t: 'len', d: '0pt' }],
    make: (v) => `#place(${v.pos}, dx: ${len(v.dx)}, dy: ${len(v.dy)})${C(v.body)}` },
  { id: 'rotate', cat: 'layout', name: 'Xoay', desc: 'Xoay chữ hoặc khối một góc (rotate)', p: [{ ...BODY, d: 'Chữ xoay' }, { k: 'a', l: 'Góc (độ)', t: 'num', d: 30 }, { k: 'reflow', l: 'Chiếm đúng chỗ sau khi xoay', t: 'bool', d: true }],
    make: (v) => `#rotate(${num(v.a)}deg, reflow: ${!!v.reflow})${C(v.body)}` },
  { id: 'scale', cat: 'layout', name: 'Phóng to, thu nhỏ', desc: 'Co giãn theo chiều ngang, dọc; số âm để lật (scale)', p: [{ ...BODY, d: 'Chữ co giãn' }, { k: 'x', l: 'Ngang (%)', t: 'num', d: 150 }, { k: 'y', l: 'Dọc (%)', t: 'num', d: 100 }],
    make: (v) => `#scale(x: ${num(v.x, 100)}%, y: ${num(v.y, 100)}%, reflow: true)${C(v.body)}` },
  { id: 'skew', cat: 'layout', name: 'Nghiêng hình', desc: 'Kéo xiên nội dung (skew)', p: [{ ...BODY, d: 'Chữ nghiêng' }, { k: 'a', l: 'Góc nghiêng (độ)', t: 'num', d: -15 }],
    make: (v) => `#skew(ax: ${num(v.a)}deg)${C(v.body)}` },
  { id: 'stack', cat: 'layout', name: 'Xếp chồng', desc: 'Xếp các mục liền nhau theo một hướng (stack)', p: [{ k: 'items', l: 'Các mục (mỗi dòng một mục)', t: 'lines', d: 'Thứ nhất\nThứ hai\nThứ ba' }, { k: 'dir', l: 'Hướng', t: 'sel', d: 'ltr', o: [['ltr', 'Trái → phải'], ['ttb', 'Trên → dưới'], ['rtl', 'Phải → trái'], ['btt', 'Dưới → trên']] }, { k: 'gap', l: 'Khoảng cách', t: 'len', d: '12pt' }],
    make: (v) => `#stack(dir: ${v.dir}, spacing: ${len(v.gap)}, ${lines(v.items).map(C).join(', ')})` },
  { id: 'keep', cat: 'layout', name: 'Giữ trên cùng trang', desc: 'Không để khối bị ngắt sang trang sau (block breakable: false)', p: [BODY], make: (v) => `#block(breakable: false)${C(v.body)}` },
  { id: 'hide', cat: 'layout', name: 'Ẩn nhưng giữ chỗ', desc: 'Chữ không hiện nhưng vẫn chiếm chỗ, dùng để chừa ô trống (hide)', p: [{ ...BODY, d: 'đáp án ẩn' }], make: (v) => `Điền vào: #hide${C(v.body)}.` },

  // ---- Hình khối ----
  { id: 'rect', cat: 'shape', name: 'Hình chữ nhật', desc: 'Có thể chứa chữ bên trong (rect)', p: [{ ...BODY, d: '' }, { k: 'w', l: 'Rộng', t: 'len', d: '4cm' }, { k: 'h', l: 'Cao', t: 'len', d: '2cm' }, { k: 'r', l: 'Bo góc', t: 'len', d: '0pt' }, { k: 'fill', l: 'Màu nền', t: 'color', d: '#CFE8FF' }, ...strokeP(1, '#000000')],
    make: (v) => `#rect(width: ${len(v.w, '4cm')}, height: ${len(v.h, '2cm')}, radius: ${len(v.r)}, fill: ${col(v.fill)}, stroke: ${stroke(v.sw, v.sc, v.dash)})${v.body ? C(v.body) : ''}` },
  { id: 'square', cat: 'shape', name: 'Hình vuông', desc: 'square', p: [{ ...BODY, d: '' }, { k: 's', l: 'Cạnh', t: 'len', d: '2cm' }, { k: 'fill', l: 'Màu nền', t: 'color', d: '#D0F4DE' }, ...strokeP(1, '#000000')],
    make: (v) => `#square(size: ${len(v.s, '2cm')}, fill: ${col(v.fill)}, stroke: ${stroke(v.sw, v.sc, v.dash)})${v.body ? C(v.body) : ''}` },
  { id: 'circle', cat: 'shape', name: 'Hình tròn', desc: 'circle', p: [{ ...BODY, d: 'O' }, { k: 'r', l: 'Bán kính', t: 'len', d: '1cm' }, { k: 'fill', l: 'Màu nền', t: 'color', d: '#FFF3A3' }, ...strokeP(1, '#000000')],
    make: (v) => `#circle(radius: ${len(v.r, '1cm')}, fill: ${col(v.fill)}, stroke: ${stroke(v.sw, v.sc, v.dash)})${v.body ? `[#set align(center + horizon)\n${esc(v.body)}]` : ''}` },
  { id: 'ellipse', cat: 'shape', name: 'Hình elip', desc: 'ellipse', p: [{ k: 'w', l: 'Rộng', t: 'len', d: '4cm' }, { k: 'h', l: 'Cao', t: 'len', d: '2cm' }, { k: 'fill', l: 'Màu nền', t: 'color', d: '#E4D9FF' }, ...strokeP(1, '#000000')],
    make: (v) => `#ellipse(width: ${len(v.w, '4cm')}, height: ${len(v.h, '2cm')}, fill: ${col(v.fill)}, stroke: ${stroke(v.sw, v.sc, v.dash)})` },
  { id: 'polygon', cat: 'shape', name: 'Đa giác đều', desc: 'Tam giác, lục giác… (polygon.regular)', p: [{ k: 'n', l: 'Số cạnh', t: 'num', d: 6 }, { k: 's', l: 'Cỡ', t: 'len', d: '2cm' }, { k: 'fill', l: 'Màu nền', t: 'color', d: '#FFE0B2' }, ...strokeP(1, '#000000')],
    make: (v) => `#polygon.regular(vertices: ${Math.max(3, num(v.n, 6))}, size: ${len(v.s, '2cm')}, fill: ${col(v.fill)}, stroke: ${stroke(v.sw, v.sc, v.dash)})` },
  { id: 'line', cat: 'shape', name: 'Đoạn thẳng', desc: 'Kẻ một đoạn theo độ dài và góc (line)', p: [{ k: 'l', l: 'Dài', t: 'len', d: '5cm' }, { k: 'a', l: 'Góc (độ)', t: 'num', d: 0 }, ...strokeP(1, '#000000')],
    make: (v) => `#line(length: ${len(v.l, '5cm')}, angle: ${num(v.a)}deg, stroke: ${stroke(v.sw, v.sc, v.dash)})` },
  { id: 'gradient', cat: 'shape', name: 'Nền chuyển màu', desc: 'Khối tô màu chuyển dần (gradient.linear)', p: [{ ...BODY, d: '' }, { k: 'w', l: 'Rộng', t: 'len', d: '100%' }, { k: 'h', l: 'Cao', t: 'len', d: '1.5cm' }, { k: 'c1', l: 'Màu đầu', t: 'color', d: '#1890FF' }, { k: 'c2', l: 'Màu cuối', t: 'color', d: '#8B5CF6' }, { k: 'a', l: 'Hướng (độ)', t: 'num', d: 0 }, { k: 'r', l: 'Bo góc', t: 'len', d: '6pt' }],
    make: (v) => `#rect(width: ${len(v.w, '100%')}, height: ${len(v.h, '1.5cm')}, radius: ${len(v.r)}, fill: gradient.linear(${col(v.c1)}, ${col(v.c2)}, angle: ${num(v.a)}deg))${v.body ? `[#set text(fill: white)\n${esc(v.body)}]` : ''}` },
  { id: 'hatch', cat: 'shape', name: 'Vùng gạch chéo', desc: 'Kí hiệu tường, mặt đất, giá đỡ trong hình Vật lí (tiling)', p: [{ k: 'w', l: 'Rộng', t: 'len', d: '5cm' }, { k: 'h', l: 'Cao', t: 'len', d: '0.4cm' }, { k: 'g', l: 'Khoảng gạch', t: 'len', d: '5pt' }, { k: 'top', l: 'Kẻ đậm cạnh trên', t: 'bool', d: true }],
    make: (v) => `#rect(width: ${len(v.w, '5cm')}, height: ${len(v.h, '0.4cm')}, stroke: ${v.top ? '(top: 1.2pt)' : 'none'}, fill: tiling(size: (${len(v.g, '5pt')}, ${len(v.g, '5pt')}))[#line(start: (0pt, 100%), end: (100%, 0pt), stroke: 0.5pt)])` },

  // ---- Chữ ----
  { id: 'text', cat: 'text', name: 'Định dạng chữ', desc: 'Font, cỡ, độ đậm, màu, giãn chữ (text)', p: [{ ...BODY, d: 'Chữ định dạng riêng' }, { k: 'font', l: 'Font (để trống = font tài liệu)', t: 'str', d: '' }, { k: 'size', l: 'Cỡ', t: 'len', d: '14pt' }, { k: 'w', l: 'Độ đậm', t: 'sel', d: 'regular', o: [['light', 'Mảnh'], ['regular', 'Thường'], ['medium', 'Vừa'], ['bold', 'Đậm'], ['black', 'Rất đậm']] }, { k: 'st', l: 'Kiểu', t: 'sel', d: 'normal', o: [['normal', 'Đứng'], ['italic', 'Nghiêng']] }, { k: 'fill', l: 'Màu chữ', t: 'color', d: '#1D3B7A' }, { k: 'tr', l: 'Giãn chữ', t: 'len', d: '0pt' }],
    make: (v) => `#text(${v.font ? `font: ${str(v.font)}, ` : ''}size: ${len(v.size, '12pt')}, weight: "${v.w}", style: "${v.st}"${opt('fill', col(v.fill))}${len(v.tr) !== '0pt' ? `, tracking: ${len(v.tr)}` : ''})${C(v.body)}` },
  { id: 'underline', cat: 'text', name: 'Gạch chân tùy chỉnh', desc: 'Chọn màu, độ dày, khoảng cách, kiểu nét (underline)', p: [{ ...BODY, d: 'Chữ gạch chân' }, ...strokeP(1, '#C00000'), { k: 'off', l: 'Cách chữ', t: 'len', d: '2pt' }],
    make: (v) => `#underline(stroke: ${stroke(v.sw, v.sc, v.dash)}, offset: ${len(v.off, '2pt')})${C(v.body)}` },
  { id: 'strike', cat: 'text', name: 'Gạch ngang tùy chỉnh', desc: 'strike', p: [{ ...BODY, d: 'Chữ bị gạch' }, ...strokeP(1, '#C00000')], make: (v) => `#strike(stroke: ${stroke(v.sw, v.sc, v.dash)})${C(v.body)}` },
  { id: 'overline', cat: 'text', name: 'Gạch trên', desc: 'overline', p: [{ ...BODY, d: 'Chữ gạch trên' }], make: (v) => `#overline${C(v.body)}` },
  { id: 'highlight', cat: 'text', name: 'Tô nền chữ', desc: 'Chọn màu tô bất kì (highlight)', p: [{ ...BODY, d: 'Chữ được tô' }, { k: 'fill', l: 'Màu tô', t: 'color', d: '#FFF3A3' }, { k: 'r', l: 'Bo góc', t: 'len', d: '2pt' }],
    make: (v) => `#highlight(fill: ${col(v.fill)}, radius: ${len(v.r)}, extent: 1pt)${C(v.body)}` },
  { id: 'case', cat: 'text', name: 'Viết hoa, viết thường', desc: 'upper / lower', p: [{ ...BODY, d: 'Đổi Kiểu Chữ' }, { k: 'm', l: 'Thành', t: 'sel', d: 'upper', o: [['upper', 'CHỮ HOA'], ['lower', 'chữ thường']] }], make: (v) => `#${v.m}${C(v.body)}` },
  { id: 'tag', cat: 'text', name: 'Nhãn bo tròn trong dòng', desc: 'Chữ có khung bo góc, nền màu (box)', p: [{ ...BODY, d: 'Mức 2' }, { k: 'fill', l: 'Màu nền', t: 'color', d: '#E8F1FF' }, ...strokeP(0.6, '#1890FF'), { k: 'r', l: 'Bo góc', t: 'len', d: '3pt' }],
    make: (v) => `#box(fill: ${col(v.fill)}, stroke: ${stroke(v.sw, v.sc, v.dash)}, radius: ${len(v.r)}, inset: (x: 4pt, y: 0pt), outset: (y: 3pt))${C(v.body)}` },
  { id: 'link', cat: 'text', name: 'Liên kết web', desc: 'Chữ bấm được mở trang web (link)', p: [{ k: 'url', l: 'Địa chỉ', t: 'str', d: 'https://typst.app' }, { k: 'txt', l: 'Chữ hiện', t: 'text', d: 'Trang chủ Typst' }],
    make: (v) => `#link(${str(v.url)})[#text(fill: rgb("#1D4ED8"))${C(v.txt || v.url)}]` },
  { id: 'dots', cat: 'text', name: 'Dòng chấm điền', desc: 'Dòng “Họ và tên: ……” kéo hết lề (repeat)', p: [{ k: 'labels', l: 'Các dòng (mỗi dòng một mục; để trống mục = dòng chấm trơn)', t: 'lines', d: 'Họ và tên:\nLớp:\nSố báo danh:' }, { k: 'ch', l: 'Kí tự', t: 'sel', d: '.', o: [['.', 'Chấm ….'], ['_', 'Gạch dưới ___'], ['-', 'Gạch ngang ---']] }, { k: 'n', l: 'Thêm dòng chấm trơn', t: 'num', d: 0 }, { k: 'gap', l: 'Khoảng cách dòng', t: 'len', d: '1.1em' }],
    make: (v) => `#par(first-line-indent: 0pt, leading: ${len(v.gap, '1.1em')})[\n` + [...lines(v.labels), ...Array(Math.max(0, num(v.n))).fill('')].map((l) => `${l ? esc(l) + ' ' : ''}#box(width: 1fr, repeat[${v.ch === '_' ? '\\_' : v.ch}])`).join(' \\\n') + '\n]' },
  { id: 'quote', cat: 'text', name: 'Trích dẫn khối', desc: 'Đoạn trích có tên tác giả (quote)', p: [{ ...BODY, d: 'Học, học nữa, học mãi.' }, { k: 'who', l: 'Tác giả', t: 'text', d: 'V. I. Lênin' }],
    make: (v) => `#quote(block: true${v.who ? `, attribution: ${C(v.who)}` : ''})${C(v.body)}` },
  { id: 'raw', cat: 'text', name: 'Mã nguồn', desc: 'Đoạn mã lập trình có tô màu cú pháp (raw)', p: [{ k: 'code', l: 'Mã', t: 'area', d: 'for i in range(10):\n    print(i * i)' }, { k: 'lang', l: 'Ngôn ngữ', t: 'sel', d: 'python', o: [['python', 'Python'], ['cpp', 'C++'], ['pascal', 'Pascal'], ['js', 'JavaScript'], ['typ', 'Typst'], ['', 'Không tô màu']] }],
    make: (v) => '```' + v.lang + '\n' + String(v.code || '').replace(/```/g, '`\u200b``') + '\n```' },

  // ---- Đoạn, danh sách ----
  { id: 'par', cat: 'para', name: 'Đoạn văn tùy chỉnh', desc: 'Giãn dòng, căn đều, thụt đầu dòng riêng (par)', p: [{ ...BODY, d: 'Đoạn văn có giãn dòng và thụt đầu dòng riêng, khác phần còn lại của tài liệu.' }, { k: 'lead', l: 'Khoảng cách dòng', t: 'len', d: '0.9em' }, { k: 'ind', l: 'Thụt đầu dòng', t: 'len', d: '1cm' }, { k: 'just', l: 'Căn đều hai bên', t: 'bool', d: true }],
    make: (v) => `#par(justify: ${!!v.just}, leading: ${len(v.lead, '0.65em')}, first-line-indent: (amount: ${len(v.ind)}, all: true))${C(v.body)}` },
  { id: 'enum', cat: 'para', name: 'Danh sách đánh số kiểu riêng', desc: 'a), (i), Bước 1:, bắt đầu từ số bất kì (enum)', p: [{ k: 'items', l: 'Các mục', t: 'lines', d: 'Đo chiều dài con lắc\nĐo thời gian 10 dao động\nTính chu kì' }, { k: 'fmt', l: 'Kiểu số', t: 'sel', d: 'a)', o: [['1.', '1.'], ['1)', '1)'], ['a)', 'a)'], ['A.', 'A.'], ['(i)', '(i)'], ['I.', 'I.'], ['Bước 1:', 'Bước 1:'], ['Câu 1.', 'Câu 1.']] }, { k: 'start', l: 'Bắt đầu từ', t: 'num', d: 1 }],
    make: (v) => `#enum(numbering: ${str(v.fmt)}, start: ${num(v.start, 1)},\n  ${lines(v.items).map(C).join(',\n  ')},\n)` },
  { id: 'list', cat: 'para', name: 'Danh sách kí hiệu riêng', desc: 'Đầu dòng →, ✓, ★… (list)', p: [{ k: 'items', l: 'Các mục', t: 'lines', d: 'Ý thứ nhất\nÝ thứ hai' }, { k: 'm', l: 'Kí hiệu', t: 'sel', d: '→', o: ['→', '✓', '★', '◆', '–', '▸', '❖', '☐'].map((x) => [x, x]) }],
    make: (v) => `#list(marker: [${v.m}],\n  ${lines(v.items).map(C).join(',\n  ')},\n)` },
  { id: 'terms', cat: 'para', name: 'Danh sách thuật ngữ', desc: 'Thuật ngữ in đậm kèm giải thích (terms)', p: [{ k: 'items', l: 'Mỗi dòng "Thuật ngữ: giải thích"', t: 'lines', d: 'Chu kì: thời gian thực hiện một dao động toàn phần\nTần số: số dao động trong một giây' }],
    make: (v) => `#terms(\n  ${lines(v.items).map((l) => { const i = l.indexOf(':'); return `terms.item([${esc(i > 0 ? l.slice(0, i) : l)}], [${esc(i > 0 ? l.slice(i + 1).trim() : '')}])`; }).join(',\n  ')},\n)` },
  { id: 'hr', cat: 'para', name: 'Đường kẻ ngang tùy chỉnh', desc: 'Kẻ hết bề ngang, chọn độ dày, màu, nét (line)', p: [{ k: 'w', l: 'Dài', t: 'len', d: '100%' }, ...strokeP(1, '#1D3B7A')],
    make: (v) => `#line(length: ${len(v.w, '100%')}, stroke: ${stroke(v.sw, v.sc, v.dash)})` },

  // ---- Trường tự động ----
  { id: 'page', cat: 'field', name: 'Số trang', desc: 'Số của trang hiện tại', p: [{ k: 'f', l: 'Dạng', t: 'sel', d: 'x', o: [['x', '3'], ['xy', 'Trang 3/12'], ['y', 'Tổng số trang: 12']] }],
    make: (v) => (v.f === 'x' ? '#context counter(page).display()' : v.f === 'y' ? 'Tổng số trang: #context counter(page).final().first()' : 'Trang #context counter(page).display()/#context counter(page).final().first()') },
  { id: 'date', cat: 'field', name: 'Ngày hôm nay', desc: 'Ngày lúc xuất bản (datetime.today)', p: [{ k: 'f', l: 'Dạng', t: 'sel', d: 'long', o: [['short', '01/12/2026'], ['long', 'ngày 01 tháng 12 năm 2026'], ['year', 'Năm 2026']] }],
    make: (v) => `#datetime.today().display(${str(v.f === 'short' ? '[day]/[month]/[year]' : v.f === 'year' ? 'Năm [year]' : 'ngày [day] tháng [month] năm [year]')})` },
  { id: 'count', cat: 'field', name: 'Tổng số hình, bảng', desc: 'Đếm tự động các hình, bảng có chú thích trong tài liệu', p: [{ k: 'k', l: 'Đếm', t: 'sel', d: 'image', o: [['image', 'Hình'], ['table', 'Bảng']] }],
    make: (v) => `Tài liệu có #context counter(figure.where(kind: ${v.k})).final().first() ${v.k === 'image' ? 'hình' : 'bảng'}.` },
  { id: 'icon', cat: 'field', name: 'Biểu tượng', desc: 'Biểu tượng Font Awesome: điện thoại, thư, sách, bóng đèn… (fa-icon)', p: [{ k: 'n', l: 'Biểu tượng', t: 'sel', d: 'lightbulb', o: [['lightbulb', 'Bóng đèn'], ['book', 'Sách'], ['pen', 'Bút'], ['flask', 'Bình thí nghiệm'], ['atom', 'Nguyên tử'], ['magnet', 'Nam châm'], ['bolt', 'Tia sét'], ['star', 'Ngôi sao'], ['circle-check', 'Đúng'], ['circle-xmark', 'Sai'], ['triangle-exclamation', 'Cảnh báo'], ['phone', 'Điện thoại'], ['envelope', 'Thư'], ['clock', 'Đồng hồ'], ['users', 'Nhóm']] }, { k: 'fill', l: 'Màu', t: 'color', d: '#1D3B7A' }, { k: 's', l: 'Cỡ', t: 'len', d: '14pt' }],
    make: (v) => `#import "@preview/fontawesome:0.6.2": fa-icon\n#text(size: ${len(v.s, '14pt')}, fill: ${col(v.fill) === 'none' ? 'black' : col(v.fill)}, fa-icon(${str(v.n)}, solid: true))` },

  // ---- Toán ----
  { id: 'mat', cat: 'math', name: 'Ma trận, định thức', desc: 'Mỗi dòng một hàng, các phần tử cách nhau bằng dấu phẩy (mat)', p: [{ k: 'rows', l: 'Các hàng', t: 'lines', d: '1, 2, 3\n4, 5, 6\n7, 8, 9' }, { k: 'd', l: 'Ngoặc', t: 'sel', d: '(', o: [['(', '( )'], ['[', '[ ]'], ['|', '| | định thức'], ['{', '{ }'], ['||', '‖ ‖']] }],
    make: (v) => `$ mat(delim: ${str(v.d)}, ${lines(v.rows).join('; ')}) $` },
  { id: 'cases', cat: 'math', name: 'Hệ phương trình', desc: 'Dấu ngoặc nhọn, mỗi dòng một phương trình (cases)', p: [{ k: 'rows', l: 'Các phương trình (viết kiểu Typst: x^2, a/b, sqrt(x))', t: 'lines', d: 'x + y = 5\n2x - y = 1' }, { k: 'rev', l: 'Ngoặc bên phải', t: 'bool', d: false }],
    make: (v) => `$ cases(${v.rev ? 'reverse: true, ' : ''}${lines(v.rows).join(', ')}) $` },
  { id: 'align-eq', cat: 'math', name: 'Biến đổi nhiều dòng', desc: 'Các dòng thẳng hàng theo dấu "=" (& ... \\)', p: [{ k: 'rows', l: 'Các dòng (dòng đầu có vế trái)', t: 'lines', d: 'F = m a\n= 2 dot 3\n= 6 "N"' }],
    make: (v) => `$ ${lines(v.rows).map((l, i) => (i === 0 ? l.replace(/=/, '&=') : '&' + l)).join(' \\\n  ')} $` },
  { id: 'eqnum', cat: 'math', name: 'Công thức đánh số', desc: 'Công thức riêng dòng có số (1), (2) ở lề phải', p: [{ k: 'm', l: 'Công thức (viết kiểu Typst)', t: 'str', d: 'T = 2 pi sqrt(l/g)' }],
    make: (v) => `#math.equation(block: true, numbering: "(1)", $ ${v.m} $)` },

  // ---- Bảng Typst ----
  { id: 'zebra', cat: 'table', name: 'Bảng sọc màu xen kẽ', desc: 'Hàng tiêu đề tô đậm, các hàng tô xen kẽ (table)', p: [{ k: 'rows', l: 'Mỗi dòng một hàng, các ô cách nhau bằng dấu |', t: 'lines', d: 'Đại lượng | Kí hiệu | Đơn vị\nVận tốc | v | m/s\nGia tốc | a | m/s²\nLực | F | N' }, { k: 'h', l: 'Màu tiêu đề', t: 'color', d: '#1D3B7A' }, { k: 'z', l: 'Màu sọc', t: 'color', d: '#EEF4FF' }, { k: 'al', l: 'Căn ô', t: 'sel', d: 'center', o: ALIGN }],
    make: (v) => { const rs = lines(v.rows).map((r) => r.split('|').map((x) => x.trim())); const n = Math.max(1, ...rs.map((r) => r.length)); const cell = (x: string) => C(x);
      return `#table(columns: ${n}, align: ${v.al} + horizon, inset: 6pt, stroke: 0.5pt + luma(180),\n  fill: (x, y) => if y == 0 { ${col(v.h)} } else if calc.even(y) { ${col(v.z)} },\n  table.header(${(rs[0] || []).map((x) => `text(fill: white, weight: "bold")${cell(x)}`).join(', ')}),\n${rs.slice(1).map((r) => '  ' + [...r, ...Array(n - r.length).fill('')].map(cell).join(', ') + ',').join('\n')}\n)`; } },
  { id: 'tablefull', cat: 'table', name: 'Bảng kẻ ba đường', desc: 'Kiểu bảng sách, bài báo: chỉ kẻ trên, dưới tiêu đề và cuối bảng', p: [{ k: 'rows', l: 'Mỗi dòng một hàng, các ô cách nhau bằng dấu |', t: 'lines', d: 'Lần đo | t (s) | T (s)\n1 | 15,2 | 1,52\n2 | 15,4 | 1,54' }],
    make: (v) => { const rs = lines(v.rows).map((r) => r.split('|').map((x) => x.trim())); const n = Math.max(1, ...rs.map((r) => r.length));
      return `#table(columns: ${n}, align: center + horizon, inset: (x: 10pt, y: 5pt), stroke: none,\n  table.hline(stroke: 1pt),\n  table.header(${(rs[0] || []).map((x) => `[*${esc(x)}*]`).join(', ')}),\n  table.hline(stroke: 0.5pt),\n${rs.slice(1).map((r) => '  ' + [...r, ...Array(n - r.length).fill('')].map(C).join(', ') + ',').join('\n')}\n  table.hline(stroke: 1pt),\n)`; } },
];

const defaults = (e: Entry) => Object.fromEntries(e.p.map((p) => [p.k, p.d]));
const bare = (s: string) => s.normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/đ/g, 'd').toLowerCase();

function Field({ p, v, set }: { p: Param; v: any; set: (x: any) => void }) {
  const full = p.t === 'area' || p.t === 'lines';
  return <div className={'field' + (full ? ' full' : '')}>
    {p.t !== 'bool' && <label>{p.l}</label>}
    {p.t === 'area' || p.t === 'lines' ? <textarea rows={p.t === 'lines' ? 4 : 3} value={v} onChange={(e) => set(e.target.value)} />
      : p.t === 'sel' ? <select value={v} onChange={(e) => set(e.target.value)}>{p.o!.map(([k, l]) => <option key={k} value={k}>{l}</option>)}</select>
      : p.t === 'bool' ? <label className="check-row"><input type="checkbox" checked={!!v} onChange={(e) => set(e.target.checked)} />{p.l}</label>
      : p.t === 'color' ? <span className="tc-color"><input type="color" value={/^#[0-9a-f]{6}$/i.test(v) ? v : '#ffffff'} onChange={(e) => set(e.target.value)} /><button className={!v ? 'on' : ''} onClick={() => set('')}>Không màu</button></span>
      : <input value={v} type={p.t === 'num' ? 'number' : 'text'} onChange={(e) => set(p.t === 'num' ? e.target.value : e.target.value)} />}
  </div>;
}

export function TypstCatalog({ onInsert, onClose }: { onInsert: (code: string) => void; onClose: () => void }) {
  const [q, setQ] = useState('');
  const [cat, setCat] = useState('');
  const [id, setId] = useState(ENTRIES[0].id);
  const entry = ENTRIES.find((e) => e.id === id)!;
  const [vals, setVals] = useState<Record<string, any>>(() => defaults(entry));
  const [custom, setCustom] = useState<string | null>(null); // mã người dùng sửa tay
  const code = custom ?? entry.make(vals);
  const [pv, setPv] = useState<{ svg?: string; error?: string; busy?: boolean }>({});
  const list = useMemo(() => ENTRIES.filter((e) => (!cat || e.cat === cat) && (!q || bare(e.name + ' ' + e.desc).includes(bare(q)))), [q, cat]);
  const pick = (e: Entry) => { setId(e.id); setVals(defaults(e)); setCustom(null); };
  useEffect(() => {
    setPv((o) => ({ ...o, busy: true }));
    let alive = true;
    const t = setTimeout(async () => {
      const r = await window.vps.typst.snippet({ code: `#block(width: 13cm)[\n${code}\n]` });
      if (alive) setPv(r.ok ? { svg: 'data:image/svg+xml;utf8,' + encodeURIComponent(r.data!) } : { error: r.error || 'Lỗi' });
    }, 300);
    return () => { alive = false; clearTimeout(t); };
  }, [code]);
  return <Modal title="Lệnh Typst" cls="tc-dialog" onClose={onClose}
    footer={<><span className="note">Chèn thành khối mã Typst; nhấp đúp vào khối để sửa lại.</span><button onClick={onClose}>Hủy</button><button className="primary" disabled={!!pv.error} onClick={() => onInsert(code)}>Chèn</button></>}>
    <div className="tc">
      <aside>
        <label className="tc-search"><Search size={14} /><input autoFocus placeholder="Tìm lệnh…" value={q} onChange={(e) => setQ(e.target.value)} /></label>
        <div className="tc-cats"><button className={!cat ? 'on' : ''} onClick={() => setCat('')}>Tất cả</button>{CATS.map(([k, l]) => <button key={k} className={cat === k ? 'on' : ''} onClick={() => setCat(k)}>{l}</button>)}</div>
        <div className="tc-list">{list.map((e) => <button key={e.id} className={e.id === id ? 'on' : ''} onClick={() => pick(e)} onDoubleClick={() => { pick(e); }}><b>{e.name}</b><small>{e.desc}</small></button>)}
          {!list.length && <p className="note">Không có lệnh nào khớp.</p>}</div>
      </aside>
      <section className="tc-form">
        <h4>{entry.name}</h4><p className="note">{entry.desc}</p>
        <div className="fields">{entry.p.map((p) => <Field key={entry.id + p.k} p={p} v={vals[p.k]} set={(x) => { setVals((o) => ({ ...o, [p.k]: x })); setCustom(null); }} />)}</div>
        <div className="tc-code"><label>Mã Typst {custom != null && <button onClick={() => setCustom(null)}>Tạo lại từ biểu mẫu</button>}</label>
          <textarea className="mono" spellCheck={false} value={code} onChange={(e) => setCustom(e.target.value)} rows={Math.min(10, code.split('\n').length + 1)} /></div>
      </section>
      <section className="tc-preview">
        <label>Xem trước {pv.busy && <small>đang dựng…</small>}</label>
        <div className="tc-pv">{pv.error ? <div className="fig-error">{pv.error}</div> : pv.svg ? <img src={pv.svg} alt="" /> : null}</div>
      </section>
    </div>
  </Modal>;
}
