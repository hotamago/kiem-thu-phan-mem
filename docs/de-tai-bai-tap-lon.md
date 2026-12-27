# Bài tập lớn – 3 hướng đề tài của giảng viên; nhóm đã chốt Hướng 3

Nguồn: `docs/org/Dinh_huong_{1,2,3}_*.pdf` (chỉ có ở máy, không đưa lên git). Đây là bản tóm tắt
để nhóm làm việc – chi tiết và thang điểm đầy đủ xem PDF gốc.

> **Quyết định ngày 27/12/2026:** Nhóm 8 chốt **Hướng 3 – Agentic Software Testing**. Nhóm **chưa
> chọn hướng con** trong 8 hướng con, chưa phân công người, chưa chọn ứng dụng đối tượng và LLM –
> các mục đó là đề xuất, chờ nhóm chốt (xem `bai-tap-lon/README.md`). **Chưa xác nhận** với giảng
> viên là form đăng ký đề tài đã ghi nhận nhóm 8.

Yêu cầu chung cả 3 hướng: có **thực nghiệm thật + số liệu đo**, có **phương pháp đối chứng
(baseline)**, giải thích được kết quả, tái lập được từ mã nguồn; không chấm cao chỉ vì "gọi được
API LLM"; không dùng số liệu giả lập.

## Hướng 1 – LLM-based Test Generation (sinh test bằng LLM để tăng độ bao phủ)

- **Bài toán:** dùng LLM sinh test case chất lượng cao (coverage lớn, phát hiện lỗi).
- **Đối tượng kiểm thử:** tự chọn 1 chương trình Java/Python có 3–5 hàm, có if/else, vòng lặp,
  ngoại lệ (vd. quản lý tài khoản, giỏ hàng, GPA, ngân hàng, đặt vé).
- **Tối thiểu 2 chiến lược:** (1) Direct LLM generation; (2) **Coverage-guided** – chạy test, đo
  coverage, đưa nhánh chưa phủ cho LLM sinh thêm, lặp lại.
- **Đo:** statement, branch, function coverage (JaCoCo / coverage.py); **mutation score** (PIT /
  mutmut); số test, thời gian sinh/chạy, chi phí LLM.
- **So sánh 4 phương pháp:** P1 thủ công, P2 random, P3 direct LLM, P4 coverage-guided LLM; chạy
  nhiều lần để tính đến tính ngẫu nhiên.
- **RQ1–RQ6:** mức coverage của LLM; coverage-guided có hơn direct không; LLM có phát hiện lỗi tốt
  hơn random không; phản hồi nhánh chưa phủ có giúp không; quan hệ số test – coverage – mutation
  score; chi phí có xứng đáng không.
- **Nộp:** source, prompts, test suite sinh ra, kết quả chạy, coverage report, mutation report,
  bảng so sánh, script tái lập, báo cáo khoa học. Demo trực tiếp vòng lặp coverage-guided.
- **Điểm (10):** tổng quan 1 · thiết kế phương pháp 2 · công cụ + thực nghiệm 2 · coverage &
  mutation 2 · so sánh/thảo luận 2 · báo cáo/tái lập 1.
- Gần nhất với nội dung bài tập trên lớp (test case, coverage). Phạm vi rõ, dễ đo.

## Hướng 2 – AI-assisted Model Checking (AI hỗ trợ kiểm chứng mô hình)

- **Bài toán:** tích hợp LLM vào quy trình model checking; kết luận cuối cùng **phải do model
  checker xác nhận** (SPIN/Promela khuyến nghị; NuSMV, TLA+/TLC…).
- **Chọn 1 hoặc kết hợp các hướng con:** (1) LLM sinh mô hình từ mô tả (≥ 3 hệ thống);
  (2) LLM sinh thuộc tính LTL/CTL (≥ 20 yêu cầu); (3) **LLM phân tích counterexample** và đề xuất
  sửa (≥ 10 counterexample) – *GV khuyến nghị*; (4) giảm state space; (5) workflow tích hợp.
- **Bài toán mẫu:** producer–consumer, mutual exclusion, đèn giao thông, dining philosophers,
  lập lịch real-time.
- **So sánh:** Manual vs AI-direct vs AI-iterative vs AI+Human (tối thiểu 1 AI + 1 baseline);
  chọn ≥ 3 RQ; phải phân tích ít nhất 1 trường hợp AI thất bại.
- **Điểm (10):** tổng quan 1,5 · bài toán & phương pháp 1,5 · mô hình + tích hợp AI 2 ·
  thực nghiệm 2 · phân tích 2 · báo cáo/mã/demo 1.
- Cần học thêm Promela/LTL; phù hợp nếu nhóm thích formal methods.

## Hướng 3 – Agentic Software Testing (AI Agent tự động kiểm thử) – **đã chốt**

- **Bài toán:** xây AI Agent (hoặc hệ multi-agent) chạy quy trình: phân tích yêu cầu → lập kế
  hoạch → sinh test case → sinh mã test → thực thi → phân tích kết quả → phát hiện lỗi → báo cáo
  và đề xuất test bổ sung.
- **Yêu cầu chung:** có ứng dụng đối tượng kiểm thử cụ thể, agent chạy được, cơ chế thực thi
  thật, log + báo cáo; không chỉ trình diễn chatbot sinh test mà không thực thi; cần **ground
  truth độc lập** và **tối thiểu 1 phương pháp đối chứng** (thủ công/chuyên gia, công cụ tự động
  truyền thống, hoặc AI agent).

### 8 hướng con

| # | Hướng con | Mục tiêu | Sản phẩm | Chỉ số đánh giá |
|---|---|---|---|---|
| 1 | Sinh test case từ SRS | Đọc tài liệu yêu cầu (PDF/DOCX/văn bản), trích yêu cầu chức năng & phi chức năng, sinh test case đúng/sai/biên, kiểm tra trùng lặp, liên kết yêu cầu–test case | Agent + 30–50 test case (mục tiêu gợi ý) + ma trận traceability (Excel/JSON) | Requirement Coverage, Test Case Coverage, Test Case Validity, Test Case Redundancy, thời gian sinh |
| 2 | Sinh mã test & thực thi | Chuyển test case/yêu cầu thành mã test (Selenium, Playwright, Pytest, JUnit), chạy trên phần mềm thật, phân tích Pass/Fail, phân biệt lỗi test với lỗi phần mềm, tự sửa mã test khi lỗi do test | Agent + mã test + kết quả chạy + báo cáo | Code Generation Success Rate, Test Execution Success Rate, Pass/Fail Accuracy, Execution Time, Human Intervention Rate |
| 3 | GUI testing | Quan sát giao diện (ảnh chụp, DOM), nhận diện thành phần, thao tác (click, nhập, cuộn), kiểm tra trạng thái sau thao tác, phát hiện lỗi GUI/chức năng | Agent + 3–5 kịch bản nghiệp vụ + ảnh chụp/log | Tỷ lệ hoàn thành kịch bản, tỷ lệ thao tác thành công, lỗi phát hiện, thời gian thực thi, khả năng phục hồi khi UI thay đổi |
| 4 | API testing | Đọc Swagger/OpenAPI, sinh request hợp lệ/không hợp lệ/biên, kiểm tra status code & cấu trúc JSON, phát hiện sai lệch so với đặc tả | Agent + 30–50 trường hợp (mục tiêu gợi ý) + log request/response + báo cáo | API Endpoint Coverage, Test Case Validity, Response Validation Accuracy, Defect Detection Rate, thời gian kiểm thử |
| 5 | Chẩn đoán lỗi từ log | Phân tích log, stack trace, exception; phân biệt lỗi phần mềm / lỗi test / lỗi môi trường / lỗi dữ liệu; nhóm lỗi cùng nguyên nhân, định vị và giả thuyết nguyên nhân, đề xuất khắc phục, viết bug report | Agent + báo cáo lỗi có bằng chứng và mức độ nghiêm trọng | Bug Classification Accuracy, Root Cause Localization Accuracy, Precision, Recall, F1, thời gian chẩn đoán |
| 6 | Multi-agent | Nhiều agent chuyên biệt phối hợp: phân tích yêu cầu, lập kế hoạch, thực thi, phân tích (có thể thêm reviewer, bug diagnosis, report); so sánh với single-agent | Kiến trúc multi-agent + cơ chế trao đổi + quy trình từ yêu cầu đến báo cáo | Task Completion Rate, Agent Collaboration Success Rate, Test Case Coverage, Defect Detection Rate, Execution Time, Token/API Cost |
| 7 | Regression test selection | Phân tích code diff, xác định module/chức năng bị ảnh hưởng, xếp hạng và chọn test cần chạy, giảm thời gian mà vẫn giữ khả năng phát hiện lỗi | Agent + bộ test được chọn + đánh giá | Test Selection Ratio, Regression Test Coverage, Fault Detection Rate, Test Execution Time Reduction, Missed Defect Rate |
| 8 | Đánh giá độ tin cậy của agent | Đánh giá chất lượng/độ tin cậy của AI agent kiểm thử (V&V thay vì xây agent mới): bộ dữ liệu chuẩn, lỗi cài đặt chủ đích, so sánh với thủ công/công cụ tự động, nhiều lần chạy, đề xuất quy trình thẩm định kết quả AI | Bộ tiêu chí + dữ liệu thực nghiệm + kết quả so sánh định lượng | Precision, Recall, F1, Defect Detection Rate, Test Coverage, False Positive Rate, chi phí/thời gian mỗi lỗi phát hiện |

### Ba đề tài khuyến nghị

| Ưu tiên | Đề tài | Nghiên cứu / độ khó | Sản phẩm | Giá trị |
|---|---|---|---|---|
| 1 | Multi-Agent tự động kiểm thử dựa trên yêu cầu (Multi-Agent-Based Autonomous Software Testing System) | Cao / cao | Hệ thống 4–5 agent phối hợp | Nghiên cứu hiệu quả phối hợp, chất lượng test case, tự động hóa toàn quy trình |
| 2 | API testing agent từ OpenAPI (LLM-based Autonomous API Testing Agent) | Khá cao / trung bình – cao | Agent đọc Swagger, sinh test, chạy API, báo cáo | Dễ tổ chức thực nghiệm, tạo dữ liệu đối chứng, đánh giá định lượng |
| 3 | Self-reflective testing agent (Self-Reflective and Self-Improving AI Testing Agent) | Cao / cao | Agent tự đánh giá test case, phát hiện test chưa hiệu quả, sinh test bổ sung | Nghiên cứu self-reflection, tự cải tiến, kiểm soát độ tin cậy |

### Phạm vi thực nghiệm đề xuất

Ứng dụng đối tượng gợi ý: hệ thống quản lý sinh viên nhỏ, 7 chức năng:

| # | Chức năng | Loại kiểm thử |
|---|---|---|
| 1 | Đăng nhập | Positive, Negative, Boundary |
| 2 | Thêm sinh viên | Functional, Validation |
| 3 | Sửa thông tin | Functional, Boundary |
| 4 | Xóa sinh viên | Functional, Security |
| 5 | Tìm kiếm | Functional, Input Validation |
| 6 | Quản lý điểm | Boundary, Equivalence Partitioning |
| 7 | Thống kê | Functional, Data Validation |

Quy mô (mục tiêu thiết kế, không phải kết quả bắt buộc): 40–60 test case; 10–15 lỗi cài đặt chủ
đích; tối thiểu 3 lần chạy cho mỗi cấu hình để đánh giá độ ổn định. Ground truth phải xác định
độc lập để đối chiếu (danh sách lỗi cài đặt, expected output).

### Thang điểm (100)

| Tiêu chí | Điểm |
|---|---|
| Tổng quan nghiên cứu, phân tích bài toán | 15 |
| Đề xuất phương pháp và kiến trúc AI Agent | 15 |
| Thiết kế và triển khai hệ thống | 25 |
| Thiết kế thực nghiệm và đối chứng | 15 |
| Phân tích kết quả định lượng | 15 |
| Đánh giá độ tin cậy, hạn chế và hướng phát triển | 10 |
| Báo cáo và trình bày demo | 5 |
| **Tổng cộng** | **100** |

Lưu ý của đề: tránh chỉ gọi API LLM mà không có phương pháp kiểm chứng; giá trị nghiên cứu nằm ở
giải pháp, cơ chế agent, quy trình kiểm thử và kết quả thực nghiệm.

### Sản phẩm phải nộp

1. Báo cáo khoa học (cơ sở lý thuyết, phương pháp, thực nghiệm).
2. Tài liệu thiết kế (kiến trúc, sơ đồ hoạt động, thiết kế agent).
3. Mã nguồn chạy được và tái lập được thực nghiệm.
4. Bộ dữ liệu kiểm thử (test case, input, expected output).
5. Báo cáo thực nghiệm (số liệu, biểu đồ, so sánh).
6. Video demo.
7. Hướng dẫn sử dụng (cài đặt, vận hành).

## Cấu trúc báo cáo chung (cả 3 hướng gần giống nhau)

1. Introduction (động lực, bài toán, mục tiêu, RQ, đóng góp)
2. Background & Related Work
3. Proposed Approach
4. Experimental Design (đối tượng, môi trường, baseline, chỉ số, quy trình)
5. Results & Discussion (trả lời từng RQ, threats to validity)
6. Conclusion & Future Work

Đề Hướng 3 có khung báo cáo 7 chương chi tiết hơn (từ giới thiệu đến kết luận, kèm phụ lục mã
nguồn/bộ test/kết quả) – xem PDF gốc.
