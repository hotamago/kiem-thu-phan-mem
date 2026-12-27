# Kết quả kiểm tra SPIN – bài tập nhóm 27/12/2026 (hệ thống thang máy)

Ảnh chụp terminal dùng trong bài nộp: [`anh/`](anh). Nguồn số liệu: [`ket-qua.csv`](ket-qua.csv) (các cột `cau_hinh,thuoc_tinh,errors,trang_thai,do_sau`), chép từ log trong [`log/`](log). Công cụ: SPIN 6.5.2, gcc 15.2.0 ([`phien-ban.txt`](phien-ban.txt)). Cách chạy lại: `bash src/run.sh` (xem [`../task.md`](../task.md)).

Ba cấu hình:

| Cấu hình | Mô hình | Công bằng yếu |
|---|---|---|
| `chuan` | đúng, đủ quy tắc | có (`pan -f`) |
| `khong-cong-bang` | đúng, đủ quy tắc | không |
| `naive` | bỏ quy tắc 8 (`-DNAIVE`) | có (`pan -f`) |

Ô kết quả là số lỗi SPIN báo (`errors` trong `ket-qua.csv`): **0** = thuộc tính đúng trên mô hình, **1** = SPIN tìm được phản ví dụ. Cột "Trạng thái (chuan)" là số trạng thái ở cấu hình `chuan`.

## Bảng kết quả

| Thuộc tính | Mã LTL (như trong `src/elevator.pml`) | Nghĩa | chuan | khong-cong-bang | naive | Trạng thái (chuan) |
|---|---|---|---|---|---|---|
| p1 | `[] !(moving && door_open)` | Không bao giờ vừa di chuyển vừa mở cửa | 0 | 0 | 0 | 1192 |
| p2 | `[] (floor >= 1 && floor <= N)` | Tầng luôn trong khoảng 1..4 | 0 | 0 | 0 | 1192 |
| p3 | `[] (moving -> ANY)` | Đang di chuyển thì còn ít nhất một yêu cầu | 0 | 0 | 0 | 1192 |
| p4 | `[] (door_open -> !req[floor])` | Cửa mở thì yêu cầu tầng hiện tại đã được xóa | 0 | 0 | 0 | 1192 |
| p5_1 | `[] (req[1] -> <> (floor == 1 && door_open))` | Yêu cầu tầng 1 cuối cùng được phục vụ | 0 | 1 | 1 | 1926 |
| p5_2 | `[] (req[2] -> <> (floor == 2 && door_open))` | Yêu cầu tầng 2 cuối cùng được phục vụ | 0 | 1 | 1 | 1898 |
| p5_3 | `[] (req[3] -> <> (floor == 3 && door_open))` | Yêu cầu tầng 3 cuối cùng được phục vụ | 0 | 1 | 1 | 1898 |
| p5_4 | `[] (req[4] -> <> (floor == 4 && door_open))` | Yêu cầu tầng 4 cuối cùng được phục vụ | 0 | 1 | 1 | 1923 |
| p6 | `[] (door_open -> <> !door_open)` | Cửa mở rồi sẽ đóng lại | 0 | 1 | 0 | 1506 |
| p7 | `[] (moving -> <> !moving)` | Đang di chuyển rồi sẽ dừng | 0 | 1 | 0 | 1653 |
| b1_1 | `[] (req[1] -> (req[1] U (floor == 1 && door_open)))` | Yêu cầu tầng 1 được giữ tới khi cửa mở ở đúng tầng đó (quy tắc 3) | 0 | 1 | 1 | 1926 |
| b1_2 | `[] (req[2] -> (req[2] U (floor == 2 && door_open)))` | Yêu cầu tầng 2 được giữ tới khi cửa mở ở đúng tầng đó (quy tắc 3) | 0 | 1 | 1 | 1898 |
| b1_3 | `[] (req[3] -> (req[3] U (floor == 3 && door_open)))` | Yêu cầu tầng 3 được giữ tới khi cửa mở ở đúng tầng đó (quy tắc 3) | 0 | 1 | 1 | 1898 |
| b1_4 | `[] (req[4] -> (req[4] U (floor == 4 && door_open)))` | Yêu cầu tầng 4 được giữ tới khi cửa mở ở đúng tầng đó (quy tắc 3) | 0 | 1 | 1 | 1923 |
| b2 | `[] (moving -> ((up && ABOVE) \|\| (!up && BELOW)))` | Chạy lên thì phía trên còn yêu cầu; chạy xuống thì phía dưới còn yêu cầu (quy tắc 4) | 0 | 0 | 0 | 1192 |
| b3 | `[] (((up && ABOVE) -> (up W !ABOVE)) && ((!up && BELOW) -> (!up W !BELOW)))` | Chỉ đổi hướng khi phía trước hết yêu cầu (quy tắc 6) | 0 | 0 | 0 | 2048 |
| b4 | `[] ((served && !door_open && OTHER) -> (!door_open W !served))` | Đã phục vụ mà tầng khác còn chờ thì không mở cửa lại trước khi rời tầng (quy tắc 8) | 0 | 0 | 1 | 1837 |
| b5 | `(<>[] !ANY) -> (<>[] (!moving && !door_open))` | Hết yêu cầu mới thì cuối cùng thang đứng yên, đóng cửa (quy tắc 9) | 0 | 1 | 0 | 1318 |
| sai_t4 | `[] !(floor == 4 && door_open)` | Đối chứng cố ý sai: không bao giờ mở cửa ở tầng 4 | 1 | 1 | 1 | 160 |

Kiểm tra deadlock (bỏ các công thức LTL, bật invalid end states) ở cấu hình `chuan`: 0 lỗi, 1192 trạng thái, độ sâu 1387 ([`log/chuan-deadlock.txt`](log/chuan-deadlock.txt)).

## Giải thích

### Vì sao cần công bằng yếu (`-f`)

Các thuộc tính dạng "cuối cùng" (`<>`): `p5_*`, `p6`, `p7`, `b1_*`, `b5`. Chúng chỉ đúng khi một tiến trình luôn sẵn sàng chạy thì cuối cùng phải được chạy (công bằng yếu). Ở cấu hình `khong-cong-bang` (bỏ `-f`), SPIN tìm được phản ví dụ ngay trong những vòng lặp nhỏ – `p5_1` chỉ 4 trạng thái, độ sâu 10; `p6` 5 trạng thái; `b5` 15 trạng thái – trong đó Controller không được chọn chạy nữa, nên yêu cầu không được phục vụ, cửa không đóng, thang không dừng. Đó là lỗi lập lịch (starvation), không phải lỗi thiết kế. Các thuộc tính an toàn (`p1`–`p4`, `b2`, `b3`) không cần công bằng, đúng ở cả ba cấu hình; `b4` cũng là thuộc tính an toàn nhưng hỏng ở `naive` vì lỗi thiết kế (xem mục sau).

### Vì sao `naive` hỏng `p5_*`, `b1_*`, `b4`

`naive` bỏ `!served || !OTHER` trong `CAN_OPEN` (`CAN_OPEN = req[floor]`), tức là bỏ quy tắc 8. Hậu quả: sau khi đã phục vụ tầng hiện tại (`served = true`) mà tầng khác còn chờ (`OTHER`), Controller vẫn mở cửa lại ở tầng hiện tại nếu User đặt lại yêu cầu tầng đó. User đặt lại yêu cầu ngay sau mỗi lần cửa đóng, nên Controller cứ mở cửa ở tầng đó và yêu cầu tầng khác bị đói; công bằng yếu chỉ đòi hỏi tiến trình được chạy, không đòi hỏi mọi nhánh, nên phản ví dụ vẫn hợp lệ. Vì vậy `p5_*` (yêu cầu tầng i cuối cùng được phục vụ) và `b1_*` (yêu cầu được giữ tới khi phục vụ – `U` mạnh cũng đòi hỏi cuối cùng phục vụ) sai; `b4` (chính quy tắc 8) sai. Đây là lỗi thiết kế thật: `naive` chạy với `-f` vẫn lỗi (ví dụ `p5_1`: 226 trạng thái, độ sâu 197; `b4`: 75 trạng thái, độ sâu 128).

### Đối chứng `sai_t4`

`sai_t4` cố ý sai: thang máy 4 tầng phải mở được cửa ở tầng 4 khi có yêu cầu, nên "không bao giờ mở cửa ở tầng 4" là sai. SPIN báo lỗi ở cả ba cấu hình (1 lỗi, 160/160/166 trạng thái), đúng như mong đợi – chứng tỏ quy trình kiểm tra bắt được lỗi thật, không phải mọi thuộc tính đều "0 lỗi" một cách vô nghĩa.
