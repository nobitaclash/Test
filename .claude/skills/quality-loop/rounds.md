# Trọng tâm từng vòng

Vòng nào cũng chạy đủ quy trình; trọng tâm chỉ đổi cách nhìn để không lặp lại cùng một kiểu test.
Nếu số vòng tối đa nhỏ hơn 5, giữ vòng 1 và vòng cuối (Final), chọn các vòng giữa theo phạm vi người dùng nêu.

1. **Overall Audit**: tổng thể sản phẩm, lỗi rõ ràng, chức năng quan trọng nhất, báo cáo tồn đọng.
2. **Real User Experience**: đóng vai người mới dùng lần đầu; giao diện có tự hiểu được không, thao tác nào thừa.
3. **Business Workflow & Data Integrity**: luồng nghiệp vụ sâu, độ chính xác dữ liệu và phép tính,
   thao tác liên tiếp, liên kết giữa các module, ngoại lệ.
4. **Responsive & Edge Cases**: mọi kích thước màn hình; dữ liệu dài, lớn, trống; mạng chậm, API lỗi;
   thao tác nhanh hoặc lặp; accessibility và hiệu năng.
5. **Final Review**: nhìn lại toàn bộ với góc độc lập, kiểm hồi quy mọi lỗi đã sửa,
   tính nhất quán giữa các màn, đánh giá mức sẵn sàng phát hành.
