# Bài tập nhóm 27/12/2026 – Hệ thống thang máy: đặc tả PROMELA và kiểm tra bằng SPIN

| | |
|---|---|
| **Ngày giao** | 27/12/2026 (bài tập nhóm trên lớp) |
| **Nhóm** | 8 – danh sách thành viên: [`docs/info.md`](../../docs/info.md) |
| **Mã nguồn** | [`src/elevator.pml`](src/elevator.pml) (mô hình PROMELA), [`src/run.sh`](src/run.sh) (chạy SPIN) |
| **Kết quả** | [`results/`](results) → [`ket-qua.csv`](results/ket-qua.csv), [`log/`](results/log), [`README.md`](results/README.md) |
| **Hình thức nộp** | Link Google Docs, bình luận dưới bài đăng của giảng viên trên Teams, dạng "Nhóm 8: link"; link nằm trong nhóm chat – không ghi vào repo công khai |

## Đề bài

Bài toán: **Hệ thống thang máy**.

1. Sinh đặc tả bằng ngôn ngữ tự nhiên (kết quả 1).
2. Chuyển đặc tả bằng ngôn ngữ tự nhiên sang PROMELA (kết quả 2).
3. Kiểm tra đặc tả trên: sinh thuộc tính.

**Nhiệm vụ:**

- ① **Nhóm:** kiểm tra trực tiếp các tính chất với hệ thống, ghi tính chất kèm kết quả SPIN (kết quả 3).
- ② **Từng thành viên:** bổ sung các thuộc tính, ghi kết quả kiểm tra của từng cá nhân (tên thành viên: thuộc tính, kết quả).

### Nội dung nộp

- Nhóm số
- Danh sách học viên tham gia
- Trả lời lần lượt các mục 1, 2, 3
- Kết quả kiểm tra: tính chất của nhóm kèm kết quả SPIN; thuộc tính bổ sung của từng thành viên kèm kết quả
- Hình thức: link Google Docs, bình luận dưới bài đăng của giảng viên trên Teams, dạng "Nhóm 8: link". Link nằm trong nhóm chat – **không ghi link vào repo công khai**.

### Đối chiếu đề bài ↔ file trong repo

| Mục | Nội dung | File / kết quả trong repo |
|---|---|---|
| 1 | Đặc tả bằng ngôn ngữ tự nhiên (kết quả 1) | [`dac-ta.md`](dac-ta.md) |
| 2 | Chuyển đặc tả sang PROMELA (kết quả 2) | [`src/elevator.pml`](src/elevator.pml) |
| 3 | Sinh thuộc tính và kiểm tra (kết quả 3) | [`results/ket-qua.csv`](results/ket-qua.csv), [`results/log/`](results/log), [`results/README.md`](results/README.md) |
| ① (nhóm) | Kiểm tra trực tiếp các tính chất, ghi kết quả SPIN | `p1`–`p7` trong `src/elevator.pml`; kết quả trong `results/README.md` |
| ② (thành viên) | Bổ sung thuộc tính, ghi kết quả từng thành viên | `b1`–`b5` trong `src/elevator.pml`; kết quả trong `results/ket-qua.csv`; tên thành viên ghi trong bài nộp |

## Ảnh đề của giảng viên

Ảnh gốc: [`assets/de-bai-thang-may.png`](assets/de-bai-thang-may.png).

![Đề bài viết tay: hệ thống thang máy, PROMELA, SPIN](assets/de-bai-thang-may.png)

## Cách chạy lại

```bash
bash src/run.sh
```

- Cần `spin` và `gcc` trong `PATH`. Nếu `spin` nằm ở chỗ khác: `SPIN=/đường/dẫn/spin bash src/run.sh`.
- Script chạy mọi thuộc tính `ltl` trong `src/elevator.pml` ở ba cấu hình – `chuan` (mô hình đúng, công bằng yếu `-f`), `khong-cong-bang` (bỏ `-f`), `naive` (`-DNAIVE`, bỏ quy tắc 8) – rồi kiểm tra deadlock; ghi `results/ket-qua.csv`, `results/log/<cấu-hình>-<thuộc-tính>.txt` và `results/phien-ban.txt`.
- Mỗi thuộc tính chạy `pan -a -m100000 -N <tên>`; nếu log báo "max search depth too small" thì tăng `-m` trong `src/run.sh`.
- Bảng tổng hợp kết quả và giải thích: [`results/README.md`](results/README.md).
