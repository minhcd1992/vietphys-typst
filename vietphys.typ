// Public entry point for Vietphys.

#import "themes/theme_colors.typ": *
#import "components/quantities.typ": *

#import "themes/default_theme.typ": *
#import "layout/page_setup.typ": *
#import "layout/workbook.typ": *
#import "layout/headers.typ": *
#import "layout/footers.typ": *
#import "components/hierarchy.typ": *
#import "components/book_contents.typ": *
#import "components/section.typ": vp-section
#import "components/knowledge_box.typ": *
#import "components/media.typ": *
#import "themes/heading_theme.typ": *
#import "themes/modern_headings.typ": *
#import "themes/academic_headings.typ": *
#import "themes/native_headings.typ": *

#import "components/question_bank.typ": *

// Thư viện hình vẽ CeTZ: dùng `import vp-draw: *` bên trong canvas.
#import "components/drawing/lib.typ" as vp-draw
#import "components/drawing/core.typ": vp-canvas, vp-figure

#import "layout/header_widgets.typ": *
#import "layout/graphics.typ": *
#import "components/boxes.typ": *
// Khối dạy học (hộp nhấn, ví dụ, tự luyện, bản GV/HS) và công cụ văn bản kiểu Word (bảng, ô đánh dấu, cột, chữ ký…).
#import "components/teaching.typ": *
#import "components/word.typ": *
