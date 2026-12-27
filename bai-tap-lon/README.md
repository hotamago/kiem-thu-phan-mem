# Bài tập lớn – Hướng 3: Agentic Software Testing

**Trạng thái (27/12/2026):** nhóm đã chốt **Hướng 3 – Agentic Software Testing**. Nhóm **chưa
chọn hướng con** trong 8 hướng con, chưa phân công người, chưa chọn ứng dụng đối tượng và LLM –
các mục dưới đây là **đề xuất, chờ nhóm chốt**. **Chưa xác nhận** với giảng viên là form đăng ký
đề tài đã ghi nhận nhóm 8. Buổi báo cáo BTL: **10/01/2027**.

Chi tiết 8 hướng con, ba đề tài khuyến nghị, phạm vi thực nghiệm, thang điểm và sản phẩm phải
nộp: [`docs/de-tai-bai-tap-lon.md`](../docs/de-tai-bai-tap-lon.md). Việc cần làm: `docs/tasks.md`
(từ T12).

## Đề xuất phạm vi vừa sức 2 tuần cho 5 người

Bám theo phạm vi thực nghiệm gợi ý trong đề gốc, chọn mức nhỏ nhất còn đủ để đo và đối chứng:

- **Hướng con (đề xuất, chờ nhóm chốt):** chọn 1 trong 3 đề tài khuyến nghị của đề gốc – multi-agent
  tự động kiểm thử, API testing agent từ OpenAPI, hoặc self-reflective testing agent. Không làm
  nhiều hơn 1 hướng con.
- **Ứng dụng đối tượng (đề xuất):** hệ thống quản lý sinh viên nhỏ, 7 chức năng: đăng nhập; thêm
  sinh viên; sửa thông tin; xóa sinh viên; tìm kiếm; quản lý điểm; thống kê.
- **LLM (đề xuất):** một mô hình API phổ biến hoặc mô hình mã nguồn mở chạy cục bộ – chốt sau khi
  có hướng con.
- **Quy mô (theo đề gốc, mục tiêu thiết kế):** 40–60 test case; 10–15 lỗi cài đặt chủ đích; tối
  thiểu 3 lần chạy cho mỗi cấu hình; ground truth độc lập.
- **Cắt bớt để vừa 2 tuần:** 1 hướng con, 1 ứng dụng đối tượng, 1 baseline; không làm GUI testing
  nếu hướng con không cần; báo cáo + slide + video demo làm song song từ tuần 2.

## Câu hỏi nghiên cứu đề xuất (chờ nhóm chốt)

- **RQ1:** Agent sinh test case đạt độ bao phủ yêu cầu đến mức nào so với test case do người viết?
- **RQ2:** Agent tự thực thi và phân tích kết quả đến mức nào (tỷ lệ can thiệp của người)?
- **RQ3:** Agent phát hiện lỗi cài đặt chính xác đến đâu (precision/recall/F1) so với baseline?
- **RQ4:** Kết quả có ổn định qua ≥ 3 lần chạy mỗi cấu hình không?

## Baseline và chỉ số (đề xuất)

- **Baseline (tối thiểu 1):** test case do người viết thủ công, hoặc công cụ tự động truyền thống
  (vd. pytest/JUnit + coverage), hoặc single-agent nếu chọn hướng multi-agent.
- **Chỉ số:** độ bao phủ (requirement/test case coverage hoặc API endpoint coverage – tùy hướng
  con); chất lượng phát hiện lỗi (precision, recall, F1, defect detection rate, false positive
  rate); độ ổn định qua ≥ 3 lần chạy; chi phí (thời gian chạy, số lần can thiệp của người,
  token/API cost).

## Cấu trúc thư mục đề xuất

```
bai-tap-lon/
├── README.md       # file này
├── app/            # ứng dụng đối tượng kiểm thử (hệ thống quản lý sinh viên)
├── agent/          # mã AI agent theo hướng con đã chốt
├── data/           # test case, input, expected output, lỗi cài đặt + ground truth
├── experiments/    # script chạy thực nghiệm, cấu hình, log
├── results/        # số liệu, bảng, biểu đồ (commit bản nhẹ)
├── report/         # báo cáo LaTeX
└── slide/          # slide Beamer
```

## Mốc thời gian (27/12/2026 → 10/01/2027)

| Mốc | Việc |
|---|---|
| 27/12/2026 | Chốt Hướng 3 – Agentic Software Testing |
| 28/12 – 29/12 | Chốt hướng con, ứng dụng đối tượng, LLM, phạm vi, phân công; xác nhận đăng ký với GV |
| 30/12 – 03/01 | Dựng khung mã nguồn; xây ứng dụng, lỗi cài đặt chủ đích và ground truth; bản đầu của agent; viết báo cáo phần tổng quan và phương pháp (03/01 không có buổi học) |
| 04/01 – 07/01 | Hoàn thiện agent, chạy thực nghiệm ≥ 3 lần mỗi cấu hình, đối chứng baseline |
| 08/01 – 09/01 | Phân tích số liệu, hoàn thiện báo cáo, slide, video demo; chạy thử buổi trình bày |
| 10/01/2027 | Buổi báo cáo bài tập lớn |

## Việc cần nhóm chốt

- [ ] Xác nhận với giảng viên: form đăng ký đề tài đã ghi nhận nhóm 8 chưa (T12).
- [ ] Chọn hướng con trong 8 hướng con (T13).
- [ ] Chọn ứng dụng đối tượng và LLM (T14).
- [ ] Chốt phạm vi thực nghiệm, baseline và phân công 5 người (T15).
- [ ] Cập nhật file này và `docs/tasks.md` sau mỗi mục trên.

Báo cáo/slide tạo bằng:

```bash
python3 scripts/new_doc.py report bai-tap-lon/report --kind "BÁO CÁO BÀI TẬP LỚN" --title "..." --short "..." --toc
python3 scripts/new_doc.py slide  bai-tap-lon/slide  --title "..." --short "..."
```
