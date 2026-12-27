# Bảng task (nguồn sự thật về "ai đang làm gì")

Mọi thành viên/agent **đọc file này trước khi làm**, nhận task theo quy trình ở `AGENTS.md` §0.
Chỉ sửa dòng task của mình (và thêm dòng mới ở cuối bảng). Ngày theo định dạng `DD/MM HH:MM`.

**Trạng thái:** `todo` (trống, ai cũng nhận được) · `doing` (đã có người nhận, **không đụng vào**) ·
`blocked` (ghi lý do) · `done` (ghi 1 dòng kết quả + file liên quan).

**Người nhận:** `Kiên`, `Nam`, `Sơn`, `Tri`, `Trung`, có thể kèm agent, vd. `Sơn/Claude`.

## Đang mở

| ID | Task | Người nhận | Trạng thái | Phụ thuộc | Cập nhật / kết quả |
|---|---|---|---|---|---|
| T02 | BT 22/11 – Mục 1: chọn đoạn mã có câu lệnh điều kiện (không quá đơn giản), đưa vào `bai-tap-nhom/22-11/src/` | | todo | – | |
| T03 | BT 22/11 – Mục 2: thiết kế test case (nêu rõ tool dùng nếu có) | | todo | T02 | |
| T04 | BT 22/11 – Mục 3: đánh giá độ bao phủ của bộ test (statement/branch/condition…) | | todo | T03 | |
| T05 | BT 22/11 – Mục 4: so sánh khả năng sinh test của các công cụ / tiêu chí khác nhau | | todo | T02 | |
| T06 | BT 22/11 – Mục 5: kiểm tra lại bằng phân tích trực tiếp, tổng hợp ý kiến nhóm | | todo | T03, T04 | |
| T07 | BT 22/11 – Hoàn thiện báo cáo `bai-tap-nhom/22-11/report/`, build PDF, nộp | | todo | T02–T06 | |
| T12 | BTL – Xác nhận với giảng viên: form đăng ký đề tài đã ghi nhận nhóm 8 chưa; nếu chưa thì hỏi cách đăng ký | | todo | – | |
| T13 | BTL – Chốt hướng con trong 8 hướng con của Hướng 3 (`docs/de-tai-bai-tap-lon.md`) | | todo | – | |
| T14 | BTL – Chốt ứng dụng đối tượng kiểm thử và LLM sử dụng | | todo | T13 | |
| T15 | BTL – Chốt phạm vi thực nghiệm (số test case, lỗi cài đặt chủ đích, số lần chạy, baseline) và phân công 5 người; cập nhật `bai-tap-lon/README.md` | | todo | T13, T14 | |
| T16 | BTL – Dựng khung mã nguồn `bai-tap-lon/` theo cấu trúc đã chốt | | todo | T14, T15 | Xong trước 30/12 |
| T17 | BTL – Xây ứng dụng đối tượng + lỗi cài đặt chủ đích + ground truth (theo phạm vi T15) | | todo | T16 | |
| T18 | BTL – Xây agent theo hướng con đã chốt | | todo | T16 | |
| T19 | BTL – Chạy thực nghiệm ≥ 3 lần mỗi cấu hình, thu số liệu và đối chứng baseline | | todo | T17, T18 | |
| T20 | BTL – Viết báo cáo + slide + video demo, build PDF (chương 1–4 viết song song ngay sau T15; chương kết quả chờ T19) | | todo | T15, T19 | |
| T21 | BTL – Buổi báo cáo 10/01/2027: chuẩn bị demo và trả lời câu hỏi | | todo | T20 | |

## Đã xong

| ID | Task | Người làm | Kết quả |
|---|---|---|---|
| T01 | Setup repo: cấu trúc thư mục, AGENTS.md, README, template LaTeX báo cáo/slide, script | Sơn/Claude | Template build được bằng tectonic (XeLaTeX); `scripts/`, `templates/` |
| T10 | BTL – Đọc 3 hướng đề tài (`docs/de-tai-bai-tap-lon.md`), mỗi người đề xuất 1 hướng + lý do | Nhóm | Đóng cùng T11: nhóm đã chốt Hướng 3 |
| T11 | BTL – Chốt đề tài, đăng ký với GV, cập nhật `bai-tap-lon/README.md` | Nhóm | Chốt Hướng 3 – Agentic Software Testing ngày 27/12/2026; cập nhật `bai-tap-lon/README.md`, `docs/de-tai-bai-tap-lon.md`; xác nhận đăng ký với GV → T12 |
| T22 | BT 27/12 – Kiểm tra mô hình thang máy bằng SPIN (`bai-tap-nhom/27-12/`) | Sơn | Đã nộp link bài cho GV lúc 11:25 ngày 27/12/2026; mô hình, log và ảnh ở `bai-tap-nhom/27-12/` |
