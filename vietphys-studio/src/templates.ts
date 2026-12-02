// Nội dung khởi đầu cho từng loại tài liệu của trình tạo preamble.
import G from './gen.ts';
import { exampleJSON, questionJSON } from './editor/nodes.tsx';
import { parseMathInput } from './math/convert.ts';
import type { GenState, PMNode } from './types.ts';

// Chữ có $công thức$ → các nút trong dòng.
export function inl(s: string): PMNode[] {
  return s.split(/(\$[^$]+\$)/).filter(Boolean).map((t): PMNode => (t[0] === '$' && t.length > 2 ? { type: 'mathInline', attrs: { ...parseMathInput(t.slice(1, -1)) } } : { type: 'text', text: t }));
}
export const p = (s = ''): PMNode => ({ type: 'paragraph', ...(s ? { content: inl(s) } : {}) });
const h = (level: number, s: string): PMNode => ({ type: 'heading', attrs: { level }, content: inl(s) });
const box = (kind: string, title: string, ...ps: PMNode[]): PMNode => ({ type: 'vpBox', attrs: { kind, title }, content: ps });
const instr = (s: string, reset = true): PMNode => ({ type: 'vpInstructions', attrs: { reset }, content: inl(s) });
const eq = (typst: string): PMNode => ({ type: 'mathBlock', attrs: { ...parseMathInput(typst) } });

export function question(qtype: string, o: { stem?: string; opts?: string[]; correct?: number; tf?: [string, string][]; ans?: string; sol?: string; level?: string; source?: string; lines?: number; fig?: any } = {}): PMNode {
  const q: any = questionJSON(qtype, { level: o.level || null, source: o.source || null, ans: o.ans || '', lines: o.lines ?? null, fig: o.fig || null });
  const content: PMNode[] = [{ type: 'qStem', content: [p(o.stem)] }];
  if (qtype === 'mcq') (o.opts || ['', '', '', '']).forEach((t, i) => content.push({ type: 'qOption', attrs: { correct: i === o.correct }, content: [p(t)] }));
  if (qtype === 'tf') (o.tf || [['', ''], ['', ''], ['', ''], ['', '']]).forEach(([t, v]) => content.push({ type: 'qStatement', attrs: { value: v }, content: [p(t)] }));
  content.push({ type: 'qSolution', content: (o.sol || '').split('\n').map((x) => p(x)) });
  return { ...q, content };
}

const Q = {
  mcq: () => question('mcq', { stem: 'Một vật dao động điều hòa với phương trình $x = 5 cos(4 pi t + pi/3)$ (cm). Chu kì dao động của vật bằng', opts: ['$0,5 "s"$.', '$2 "s"$.', '$4 "s"$.', '$0,25 "s"$.'], correct: 0, level: 'Nhận biết', sol: 'Tần số góc $omega = 4 pi "rad/s"$ nên $T = (2 pi)/omega = 0,5 "s"$.' }),
  tf: () => question('tf', { stem: 'Một con lắc lò xo gồm vật nặng khối lượng $m = 100 "g"$ và lò xo có độ cứng $k = 40 "N/m"$ dao động điều hòa theo phương ngang với biên độ $A = 5 "cm"$.', tf: [['Tần số góc của dao động là $20 "rad/s"$.', 'Đ'], ['Tốc độ cực đại của vật là $1 "m/s"$.', 'Đ'], ['Cơ năng của con lắc bằng $0,1 "J"$.', 'S'], ['Khi vật qua vị trí cân bằng, gia tốc của vật có độ lớn cực đại.', 'S']], level: 'Thông hiểu', sol: '$omega = sqrt(k/m) = sqrt(40/(0\\,1)) = 20 "rad/s"$; $v_max = omega A = 1 "m/s"$.\nCơ năng $W = 1/2 k A^2 = 0,05 "J"$. Ở vị trí cân bằng $a = 0$.' }),
  short: () => question('short', { stem: 'Một con lắc đơn dao động điều hòa ở nơi có $g = 9,8 thin "m/s"^2$ với chu kì $2 "s"$. Lấy $pi^2 = 9,8$. Chiều dài của con lắc là bao nhiêu mét?', ans: '1', level: 'Vận dụng', sol: '$T = 2 pi sqrt(l/g)$ suy ra $l = (g T^2)/(4 pi^2) = 1 "m"$.' }),
  essay: () => question('essay', { stem: 'Trình bày cách xác định gia tốc rơi tự do bằng con lắc đơn trong phòng thí nghiệm.', lines: 5 }),
};

export function exam2025(): PMNode[] {
  const out: PMNode[] = [];
  out.push({ type: 'vpSection', content: inl('PHẦN I. Câu trắc nghiệm nhiều phương án lựa chọn') });
  out.push(instr('Thí sinh trả lời từ câu 1 đến câu 18. Mỗi câu hỏi thí sinh chỉ chọn một phương án.'));
  for (let i = 0; i < 18; i++) out.push(question('mcq'));
  out.push({ type: 'vpSection', content: inl('PHẦN II. Câu trắc nghiệm đúng sai') });
  out.push(instr('Thí sinh trả lời từ câu 1 đến câu 4. Trong mỗi ý a), b), c), d) ở mỗi câu, thí sinh chọn đúng hoặc sai.'));
  for (let i = 0; i < 4; i++) out.push(question('tf'));
  out.push({ type: 'vpSection', content: inl('PHẦN III. Câu trắc nghiệm trả lời ngắn') });
  out.push(instr('Thí sinh trả lời từ câu 1 đến câu 6.'));
  for (let i = 0; i < 6; i++) out.push(question('short'));
  return out;
}

const examTitle = (): PMNode[] => [
  { type: 'columns', content: [
    { type: 'column', content: [{ type: 'paragraph', attrs: { textAlign: 'center' }, content: [{ type: 'text', text: 'SỞ GD&ĐT …' }] }, { type: 'paragraph', attrs: { textAlign: 'center' }, content: [{ type: 'text', text: 'TRƯỜNG THPT …', marks: [{ type: 'bold' }] }] }] },
    { type: 'column', content: [{ type: 'paragraph', attrs: { textAlign: 'center' }, content: [{ type: 'text', text: 'ĐỀ KIỂM TRA GIỮA KÌ I', marks: [{ type: 'bold' }] }] }, { type: 'paragraph', attrs: { textAlign: 'center' }, content: [{ type: 'text', text: 'Môn: Vật lí 12 – Thời gian: 50 phút' }] }] },
  ] },
  p('Họ và tên: ………………………………………………… Số báo danh: ………………'),
];

const BODY: Record<string, () => PMNode[]> = {
  'bai-hoc': () => [
    h(1, 'Phương trình dao động điều hòa'),
    p('Dao động điều hòa là dao động trong đó li độ của vật là một hàm côsin (hay sin) của thời gian.'),
    box('definition', 'Phương trình li độ', eq('x = A cos(omega t + phi)'), p('trong đó $A$ là biên độ, $omega$ là tần số góc và $phi$ là pha ban đầu.')),
    h(1, 'Vận tốc và gia tốc'),
    p('Vận tốc sớm pha $pi/2$ so với li độ; gia tốc ngược pha với li độ:'),
    eq('v = x\' = -omega A sin(omega t + phi), quad a = -omega^2 x'),
    box('warning', 'Lưu ý', p('Vật đổi chiều chuyển động ở biên, nơi $v = 0$ và $|a|$ cực đại.')),
    h(1, 'Vận dụng'), instr('Chọn phương án đúng.'), Q.mcq(),
  ],
  'de-kiem-tra': () => [
    ...examTitle(),
    { type: 'vpSection', content: inl('PHẦN I. Câu trắc nghiệm nhiều phương án lựa chọn') }, instr('Mỗi câu hỏi thí sinh chỉ chọn một phương án.'), Q.mcq(), question('mcq'),
    { type: 'vpSection', content: inl('PHẦN II. Câu trắc nghiệm đúng sai') }, instr('Trong mỗi ý a), b), c), d), thí sinh chọn đúng hoặc sai.'), Q.tf(),
    { type: 'vpSection', content: inl('PHẦN III. Câu trắc nghiệm trả lời ngắn') }, instr('Thí sinh ghi kết quả vào ô trả lời.'), Q.short(),
  ],
  'phieu-bai-tap': () => [h(1, 'Trắc nghiệm'), Q.mcq(), question('mcq'), h(1, 'Tự luận'), Q.essay()],
  'de-cuong': () => [
    h(1, 'Tóm tắt lí thuyết'), box('definition', 'Dao động điều hòa', p('Li độ: $x = A cos(omega t + phi)$.'), p('Vận tốc: $v = -omega A sin(omega t + phi)$.'), p('Gia tốc: $a = -omega^2 x$.')),
    box('sticky', 'Ghi nhớ', p('$T = (2 pi)/omega = 1/f$')),
    h(1, 'Luyện tập'), Q.mcq(), Q.tf(), Q.short(),
  ],
  'sach-bai-tap': () => [
    h(1, 'Phần I. Trắc nghiệm khách quan'), instr('Chọn một phương án đúng.'), Q.mcq(),
    h(1, 'Phần II. Trắc nghiệm Đúng/Sai'), instr('Đánh dấu đúng hoặc sai cho từng phát biểu.'), Q.tf(),
    h(1, 'Phần III. Trắc nghiệm trả lời ngắn'), instr('Ghi kết quả vào ô trả lời.'), Q.short(),
    h(1, 'Phần IV. Tự luận'), instr('Trình bày lập luận, công thức và kết luận.'), Q.essay(),
  ],
  'chuyen-de': () => [h(1, 'Cơ sở lí thuyết'), p('Nội dung lí thuyết của chuyên đề.'), box('theorem', 'Định lí', p('Nội dung định lí.')), h(1, 'Bài tập'), Q.mcq(), Q.essay()],
  'hoc-thuat': () => [h(1, 'Lí do chọn đề tài'), p('Nội dung.'), h(1, 'Cơ sở lí luận'), p('Nội dung.'), h(2, 'Các khái niệm'), p('Nội dung.'), h(1, 'Kết quả'), p('Nội dung.'), h(1, 'Kết luận'), p('Nội dung.')],
  'toi-gian': () => [p()],
};

// Trạng thái + nội dung cho một mẫu có sẵn; banner chương/bài chuyển thành khối soạn thảo được.
export function fromPreset(id: string): { state: GenState; doc: PMNode } {
  const state = G.stateForPreset(id);
  const start: PMNode[] = [];
  const c = state.start.chapter, l = state.start.lesson;
  if (c.style !== 'none') start.push({ type: 'vpChapter', attrs: { num: c.num, title: c.title, style: c.style } });
  if (l.style !== 'none') start.push({ type: 'vpLesson', attrs: { num: l.num, title: l.title, subtitle: l.subtitle, style: l.style, tabText: l.tabText } });
  c.style = 'none'; l.style = 'none';
  return { state, doc: { type: 'doc', content: id === 'toi-gian' ? [p()] : [...start, ...(BODY[id] || BODY['toi-gian'])(), p()] } };
}

// ---------- Tài liệu ôn tập theo bài (theo cấu trúc du-an/bt-vat-ly-12/on-tap-tu-truong.typ) ----------
const badge = (text: string, color = '#C2410C'): PMNode => ({ type: 'text', text, marks: [{ type: 'badge', attrs: { color } }] });
const callout = (kind: string, title: string, ...c: PMNode[]): PMNode => ({ type: 'vpBox', attrs: { kind, title, color: null }, content: c });
const bullets = (...items: string[]): PMNode => ({ type: 'bulletList', content: items.map((x) => ({ type: 'listItem', content: [p(x)] })) });
const part = (t: string): PMNode => ({ type: 'vpSection', attrs: { variant: 'part', color: null }, content: inl(t) });
const example = (num: string, stem: string, sol: string[], adv = false): PMNode => {
  const e: any = exampleJSON(num);
  e.content[0].content = [p(stem)];
  if (adv) e.content[0].content[0].content.push({ type: 'text', text: ' ' }, badge('NÂNG CAO'));
  e.content[1].content = sol.map((x) => p(x));
  return e;
};
const themedTable = (head: string[], rows: string[][]): PMNode => ({ type: 'table', attrs: { center: false, look: 'theme' }, content: [
  { type: 'tableRow', content: head.map((h) => ({ type: 'tableHeader', attrs: { colspan: 1, rowspan: 1, colwidth: null }, content: [p(h)] })) },
  ...rows.map((r) => ({ type: 'tableRow', content: r.map((c) => ({ type: 'tableCell', attrs: { colspan: 1, rowspan: 1, colwidth: null }, content: [p(c)] })) })),
] });

// Một bài ôn tập đủ bốn phần; số bài dùng cho tên ví dụ (14.1, 14.2…).
export function reviewLesson(n: number | string, title: string, style = 'workbook'): PMNode[] {
  return [
    { type: 'vpLesson', attrs: { num: String(n), title, subtitle: '', style, tabText: style === 'workbook' ? 'BÀI' : 'BÀI HỌC' } },
    callout('require', 'Yêu cầu cần đạt.', bullets('Nêu được …', 'Vận dụng được …', 'Giải thích được …')),
    h(1, 'Kiến thức cơ bản'),
    p('Trình bày kiến thức trọng tâm của bài.'),
    themedTable(['Đại lượng', 'Công thức', 'Đơn vị'], [['…', '$…$', '…'], ['…', '$…$', '…']]),
    { type: 'heading', attrs: { level: 1 }, content: [...inl('Kiến thức nâng cao '), badge('NÂNG CAO')] },
    p('Mở rộng cho học sinh khá, giỏi.'),
    callout('remember', 'Ghi nhớ.', bullets('…', '…')),
    callout('mistake', 'Lỗi thường gặp.', bullets('…', '…')),
    h(1, 'Ví dụ minh họa'),
    example(`${n}.1`, 'Đề ví dụ cơ bản.', ['Lời giải từng bước.']),
    example(`${n}.2`, 'Đề ví dụ nâng cao.', ['Lời giải từng bước.'], true),
    h(1, 'Luyện tập'),
    part('Phần I. Trắc nghiệm nhiều phương án'),
    question('mcq'), question('mcq'),
    part('Phần II. Trắc nghiệm đúng/sai'),
    question('tf'),
    part('Phần III. Trắc nghiệm trả lời ngắn'),
    question('short'),
  ];
}

// Mẫu "Ôn tập chương": sách bài tập, đầu trang ba vùng, mục lục, đáp án cuối tài liệu.
export function reviewChapter(): { state: GenState; doc: PMNode } {
  const state = G.stateForPreset('sach-bai-tap');
  state.docType = 'on-tap-chuong';
  state.wbTitle = 'Ôn tập Chương III. Từ trường'; state.wbSubtitle = 'VẬT LÍ 12';
  state.theme = { mode: 'color', preset: 'ocean', color: '#124874' };
  state.header.kind = 'simple';
  Object.assign(state.header.vals.simple, { 'left-text': 'text', 'left-text__text': 'Vật lí 12 — CT GDPT 2018', 'center-text': 'text', 'center-text__text': 'CHƯƠNG III. TỪ TRƯỜNG', 'right-text': 'page-total', color: '#52636B', 'line-width': '0.4pt' });
  state.start.outline = true; state.start.outlineSubtitle = 'ÔN TẬP CHƯƠNG III';
  state.start.chapter.style = 'none'; state.start.lesson.style = 'none';
  state.end.keys = true; state.end.solutions = false;
  return { state, doc: { type: 'doc', content: [
    { type: 'vpChapter', attrs: { num: 'III', title: 'TỪ TRƯỜNG', style: 'workbook' } },
    callout('callout', 'Cách dùng tài liệu.', { type: 'paragraph', content: [...inl('Mỗi bài gồm: yêu cầu cần đạt, kiến thức cơ bản, phần nâng cao gắn nhãn '), badge('NÂNG CAO'), ...inl(', ghi nhớ, lỗi thường gặp, ví dụ có lời giải và luyện tập ba phần.')] }, p('Bản học sinh ẩn lời giải câu hỏi; bản giáo viên hiện đầy đủ.')),
    ...reviewLesson(14, 'Từ trường'),
    ...reviewLesson(15, 'Lực từ tác dụng lên dây dẫn mang dòng điện'),
    p(),
  ] } };
}

// ---------- Khung dạy học: hoạt động, thực hành, tiêu chí đánh giá ----------
const field = (label: string, rest = '…'): PMNode => ({ type: 'paragraph', content: [{ type: 'text', text: label, marks: [{ type: 'bold' }] }, ...(rest ? [{ type: 'text', text: ' ' + rest }] : [])] });
// Khối hoạt động học: mục tiêu, nhiệm vụ, tổ chức, thời lượng, sản phẩm, đánh giá.
export function activityFrame(n: number | string = 1): PMNode {
  return callout('activity', `Hoạt động ${n}. Tên hoạt động`,
    field('Mục tiêu:'), field('Nhiệm vụ của học sinh:'), field('Tổ chức thực hiện:'),
    field('Thời lượng:', '… phút'), field('Sản phẩm học tập:'), field('Đánh giá:'));
}
// Phiếu thực hành Vật lí: dụng cụ, bố trí, dự đoán, tiến hành, số liệu, xử lý, kết luận.
export function practiceFrame(): PMNode {
  return callout('experiment', 'Thực hành: Tên thí nghiệm',
    field('Mục đích:'), field('Dụng cụ:', ''), bullets('…', '…'),
    field('Sơ đồ bố trí:', '(chèn hình)'), field('Dự đoán:'),
    field('Tiến hành:', ''), { type: 'orderedList', content: ['…', '…'].map((x) => ({ type: 'listItem', content: [p(x)] })) },
    field('Bảng số liệu:', ''), themedTable(['Lần đo', 'Đại lượng 1', 'Đại lượng 2', 'Kết quả'], [['1', '', '', ''], ['2', '', '', ''], ['3', '', '', '']]),
    field('Xử lý số liệu:'), field('Kết luận:'));
}
// Bảng tiêu chí đánh giá (rubric).
export function rubricTable(): PMNode[] {
  return [h(2, 'Tiêu chí đánh giá'), themedTable(['Tiêu chí', 'Mức 1', 'Mức 2', 'Mức 3', 'Điểm'], [['…', '…', '…', '…', ''], ['…', '…', '…', '…', ''], ['…', '…', '…', '…', '']])];
}
