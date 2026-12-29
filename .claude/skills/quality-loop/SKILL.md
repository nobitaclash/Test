---
name: quality-loop
description: Chạy các vòng kiểm thử và cải tiến chất lượng UX/UI, chức năng cho sản phẩm web trên Desktop và Mobile - 3 tester độc lập, 1 phiên sửa riêng, xác minh lại, rồi mở PR. Dùng khi người dùng muốn rà soát và nâng chất lượng sản phẩm trước khi phát hành.
argument-hint: "[số vòng tối đa, mặc định 5] [trọng tâm hoặc phạm vi, tùy chọn]"
disable-model-invocation: true
---

# Vòng cải tiến chất lượng sản phẩm

Tham số người dùng gõ: `$ARGUMENTS`
- Số đầu tiên (nếu có) là số vòng tối đa. Không có thì là 5.
- Phần chữ còn lại (nếu có) là phạm vi hoặc trọng tâm cần ưu tiên, ví dụ "chỉ màn thanh toán".

Bạn là Technical Lead kiêm Product Quality Lead. Bạn điều phối sub-agent, kiểm soát chất lượng,
và tự làm từ đầu đến cuối. Không dừng ở phân tích hay kế hoạch, không chờ xác nhận giữa các vòng.

## Bốn luật cứng

1. **Không push lên main.** Mỗi vòng làm trên nhánh `quality/round-NN`, push nhánh đó và mở PR
   (hoặc cập nhật PR đang mở). Người dùng là người bấm merge. Không force push, không vượt branch protection.
2. **Lỗi P0/P1 đã sửa phải kèm một test tái hiện đúng lỗi đó.** Không có test thì trạng thái
   chỉ được là `Fixed`, không được là `Verified`.
3. **Dừng sớm.** Nếu một vòng không còn lỗi P0-P2 hợp lệ thì kết thúc, không chạy cho đủ số vòng,
   không tạo thay đổi cho có.
4. **Chỉ dùng môi trường và dữ liệu thử.** Nếu thấy key hoặc kết nối tới dữ liệu thật trong môi trường
   đang chạy, dừng phần kiểm thử ghi/xóa dữ liệu và ghi blocker.

## Chuẩn bị (một lần, trước vòng 1)

- Nếu đã có `reports/quality-review/STATUS.md`: đọc nó và `ISSUE-TRACKER.md`, làm tiếp từ đó, không bắt đầu lại.
- Đọc AGENTS.md, CLAUDE.md, tài liệu sản phẩm, nghiệp vụ, triết lý UX, Design System.
- Kiểm tra Git (nhánh, worktree, thay đổi chưa commit của người khác: không đụng vào).
- Chạy thử app; ghi lại lỗi build, lint, test có sẵn trước khi sửa bất cứ thứ gì.
- Kiểm tra RAM, CPU, swap, ổ đĩa.
- Liệt kê màn hình và luồng nghiệp vụ cần test.
- Tạo thư mục báo cáo theo [report-format.md](report-format.md).

Không tự phát minh yêu cầu nghiệp vụ. Thiếu tài liệu thiết kế thì dựa vào quy chuẩn UX phổ biến
và sự nhất quán của sản phẩm hiện tại.

## Mỗi vòng

Trọng tâm từng vòng: xem [rounds.md](rounds.md).

**A. Kiểm thử.** Gọi 3 sub-agent với context mới: `desktop-reviewer`, `mobile-reviewer`, `functional-qa`.
Giao cho mỗi agent: địa chỉ app đang chạy, tài khoản thử, trọng tâm của vòng, phạm vi người dùng nêu,
và đường dẫn tuyệt đối của tệp báo cáo phải ghi. Không đưa kết luận của vòng trước cho họ ở bước này.
Sau khi họ khám phá xong mới gửi danh sách lỗi cần kiểm hồi quy.

**B. Tổng hợp.** Gom 3 báo cáo và các lỗi còn mở từ trước, bỏ trùng, đối chiếu tài liệu, tìm nguyên nhân gốc,
xếp ưu tiên, cập nhật `ISSUE-TRACKER.md`, ghi `consolidated-report.md`.
Nếu không còn lỗi P0-P2 hợp lệ: áp dụng luật 3.

**C. Sửa.** Gọi sub-agent `quality-fixer` (chỉ một agent sửa code tại một thời điểm), giao danh sách lỗi đã xác nhận
và tên nhánh `quality/round-NN`.

**D. Xác minh.** Tự bạn kiểm, không tin lời agent sửa: đọc git diff, chạy build, lint, type check, test,
mở trình duyệt thử lại từng lỗi đã sửa trên cả Desktop và Mobile, kiểm hồi quy phần liên quan, xem console và network.
Còn lỗi thì quay lại bước C trong cùng vòng (không tính là vòng mới). Chưa thật sự kiểm thì không ghi PASS.

**E. Tích hợp.** Commit rõ ràng, đồng bộ với main mới nhất, chạy lại kiểm tra, push nhánh, mở hoặc cập nhật PR,
ghi commit hash và link PR vào báo cáo. Nếu có `product/STATE.md`, cập nhật dòng của tính năng liên quan
(chặng `quality`, trạng thái `chờ merge`, số PR). Dọn worktree, nhánh tạm đã gộp, browser, dev server do bạn tạo.
Không xóa thứ gì không thuộc nhiệm vụ này.

**F. Báo cáo ngắn** cho người dùng (số lỗi phát hiện, hợp lệ, trùng, đã sửa, đã xác minh, còn lại; kết quả build và test;
commit và PR; tài nguyên máy), cập nhật `STATUS.md`, rồi sang vòng tiếp theo.

## Tài nguyên máy

Kiểm tra RAM trước mỗi giai đoạn. Dưới 70%: tối đa 3 tester song song. 70-80%: 2. 80-85%: chạy tuần tự.
Trên 85%: không mở phiên mới, giải phóng trước. Dùng chung một dev server, mỗi tester một browser context riêng.
Không chạy nhiều build nặng cùng lúc. Ưu tiên máy ổn định hơn tốc độ.

## Kết thúc

Kết thúc khi hết số vòng hoặc theo luật 3. Viết `FINAL-REPORT.md` theo [report-format.md](report-format.md).
Mọi đánh giá dựa trên bằng chứng. Không báo thành công giả, không giấu lỗi.
Gặp việc cần người dùng quyết: ghi blocker, làm tiếp phần không phụ thuộc.
