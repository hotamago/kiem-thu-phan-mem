# Đặc tả hệ thống thang máy

Một thang máy phục vụ tòa nhà 4 tầng. Ban đầu thang đứng yên ở tầng 1, cửa đóng, chưa có yêu cầu nào.

1. **Gọi thang:** hành khách có thể yêu cầu thang dừng ở bất kỳ tầng nào, vào bất kỳ lúc nào. Nút ngoài sảnh và nút trong cabin được xem là cùng một loại yêu cầu.
2. **Bỏ qua yêu cầu thừa:** khi cửa đang mở ở một tầng, yêu cầu mới tại chính tầng đó bị bỏ qua.
3. **Ghi nhớ:** yêu cầu được giữ cho đến khi thang mở cửa ở tầng tương ứng.
4. **Điều kiện chạy:** thang chỉ di chuyển khi cửa đã đóng và còn yêu cầu ở tầng khác.
5. **Bước đi:** mỗi bước, thang đi đúng một tầng và không vượt ra ngoài tầng 1 đến tầng 4.
6. **Giữ hướng:** thang chỉ đổi hướng khi phía trước không còn yêu cầu.
7. **Phục vụ:** khi đến tầng có yêu cầu, thang dừng, mở cửa, xóa yêu cầu của tầng đó rồi đóng cửa.
8. **Nhường tầng khác:** sau khi đã phục vụ một tầng, nếu tầng khác đang chờ thì thang phải rời đi trước khi phục vụ lại tầng đó.
9. **Nghỉ:** khi không có yêu cầu, thang đứng yên và đóng cửa.

Mô hình không xét tải trọng, vật cản cửa, mất điện và thời gian thực.
