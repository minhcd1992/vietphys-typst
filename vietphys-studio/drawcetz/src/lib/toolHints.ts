import type { ToolId } from '../types';

/** Tools defined by a start and an end point: click the start, then the end (or drag). */
export const TWO_POINT_TOOLS: ReadonlySet<ToolId> = new Set<ToolId>(['line','arrow','dimension','rect','circle','arc','ngon','axes','plot','wave','solid','spring','zigzag','wall','brace','bezier']);

const TWO_POINT_HINTS: Partial<Record<ToolId,[string,string]>> = {
  line:['Đường thẳng','Bấm điểm đầu, rồi bấm điểm cuối của đoạn.'],
  arrow:['Mũi tên','Bấm gốc mũi tên, rồi bấm đầu nhọn.'],
  dimension:['Kích thước','Bấm hai đầu mút cần đo.'],
  rect:['Chữ nhật','Bấm một góc, rồi bấm góc đối diện.'],
  circle:['Tròn / ellipse','Bấm tâm, rồi bấm một điểm trên đường tròn (bán kính).'],
  arc:['Cung tròn','Bấm tâm, rồi bấm điểm đầu cung; cung mặc định quét 90°, chỉnh góc trong bảng thuộc tính.'],
  ngon:['Đa giác đều','Bấm tâm, rồi bấm một đỉnh.'],
  axes:['Hệ trục tọa độ','Bấm góc dưới trái, rồi góc trên phải của vùng trục.'],
  plot:['Đồ thị f(x)','Bấm hai điểm để chọn khoảng x của đồ thị; nhập biểu thức trong bảng thuộc tính.'],
  wave:['Đường sóng','Bấm điểm đầu, rồi điểm cuối của trục sóng.'],
  solid:['Khối không gian','Bấm một góc khung, rồi góc đối diện.'],
  spring:['Lò xo','Bấm hai đầu lò xo.'],
  zigzag:['Đường zigzag','Bấm hai đầu.'],
  wall:['Mặt đất / tường','Bấm hai đầu mặt; gạch nằm về một phía, đảo phía trong bảng thuộc tính.'],
  brace:['Dấu ngoặc','Bấm hai đầu dấu ngoặc.'],
  bezier:['Bézier','Bấm điểm đầu, rồi điểm cuối; kéo điểm điều khiển để uốn.'],
};
const OTHER_HINTS: Partial<Record<ToolId,[string,string]>> = {
  polyline:['Đường gấp khúc','Bấm lần lượt các đỉnh; Enter hoặc nhấp đúp để kết thúc.'],
  polygon:['Đa giác tự do','Bấm lần lượt các đỉnh; Enter hoặc nhấp đúp để đóng đa giác.'],
  catmull:['Đường cong qua điểm','Bấm lần lượt các điểm; Enter hoặc nhấp đúp để kết thúc.'],
  angle:['Ký hiệu góc','Bấm 3 điểm: điểm trên cạnh thứ nhất → đỉnh → điểm trên cạnh thứ hai.'],
  'right-angle':['Ký hiệu góc vuông','Bấm 3 điểm: điểm trên cạnh thứ nhất → đỉnh → điểm trên cạnh thứ hai.'],
  point:['Điểm','Bấm để đặt điểm.'],
  text:['Chữ','Bấm để đặt chữ; sửa nội dung trong bảng thuộc tính.'],
  stencil:['Linh kiện','Bấm để đặt ký hiệu đã chọn.'],
  node:['Nút sơ đồ','Bấm để đặt nút.'],
  projection:['Phép chiếu','Bấm điểm cần chiếu xuống hai trục.'],
  parametric:['Đường tham số','Bấm để đặt gốc đường cong.'],
  field:['Trường & đường mức','Bấm để đặt tâm vùng trường.'],
  centroid:['Tâm có trọng số','Bấm để đặt cụm điểm.'],
  spatial:['Trục & điểm Oxyz','Bấm để đặt gốc hệ trục không gian.'],
};

/** Title and short instruction for a drawing tool, shown while nothing is selected. */
export function toolHint(tool: ToolId): { title: string; text: string } | null {
  const h = TWO_POINT_HINTS[tool] ?? OTHER_HINTS[tool];
  if (!h) return null;
  return { title: h[0], text: TWO_POINT_TOOLS.has(tool) ? h[1] + ' Có thể kéo thả từ điểm đầu đến điểm cuối. Esc hủy điểm đầu đang chờ.' : h[1] };
}
