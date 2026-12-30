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

Bạn điều phối sub-agent, kiểm soát chất lượng, và tự làm từ đầu đến cuối. Không chờ xác nhận giữa các vòng.

## Ba luật

1. **Mỗi vòng một nhánh và một PR.** Làm trên `quality/round-NN`, push nhánh đó, mở hoặc cập nhật PR. Người dùng merge.
2. **Lỗi P0/P1 đã sửa phải kèm một test tái hiện đúng lỗi đó.** Không có test thì trạng thái là `Fixed`, chưa phải `Verified`.
3. **Dừng sớm.** Một vòng không còn lỗi P0-P2 hợp lệ thì kết thúc; không chạy cho đủ số vòng, không tạo thay đổi cho có.

## Chuẩn bị (một lần, trước vòng 1)

- Đã có `reports/quality-review/STATUS.md`: làm tiếp từ đó cùng `ISSUE-TRACKER.md`, không bắt đầu lại.
- Đọc AGENTS.md, CLAUDE.md, tài liệu sản phẩm, nghiệp vụ, triết lý UX, Design System.
- Có `.claude/skills/verify-app/SKILL.md`: dùng nó để khởi động và lái app. Chưa có: đọc `.claude/skills/verify-setup/SKILL.md` và làm theo nó trước.
- Chạy build, lint, test và ghi lại lỗi có sẵn trước khi sửa bất cứ thứ gì.
- Nếu môi trường đang chạy nối tới dữ liệu thật: không kiểm thử thao tác ghi, xóa; ghi blocker.
- Tạo thư mục báo cáo theo [report-format.md](report-format.md).

Thiếu tài liệu thiết kế thì dựa vào quy chuẩn UX phổ biến và sự nhất quán của sản phẩm hiện tại; không tự đặt ra yêu cầu nghiệp vụ.

## Mỗi vòng

Trọng tâm từng vòng: xem [rounds.md](rounds.md).

**A. Kiểm thử.** Gọi 3 sub-agent với context mới: `desktop-reviewer`, `mobile-reviewer`, `functional-qa`.
Giao cho mỗi agent: địa chỉ app đang chạy, tài khoản thử, trọng tâm của vòng, phạm vi người dùng nêu,
và đường dẫn tuyệt đối của tệp báo cáo. Không đưa kết luận của vòng trước cho họ ở bước này;
sau khi họ khám phá xong mới gửi danh sách lỗi cần kiểm hồi quy.

**B. Tổng hợp.** Gom 3 báo cáo và các lỗi còn mở, bỏ trùng, đối chiếu tài liệu, tìm nguyên nhân gốc, xếp ưu tiên,
cập nhật `ISSUE-TRACKER.md`, ghi `consolidated-report.md`. Không còn lỗi P0-P2 hợp lệ: áp dụng luật 3.

**C. Sửa.** Gọi sub-agent `quality-fixer` (mỗi lúc một agent sửa code), giao danh sách lỗi đã xác nhận và tên nhánh.

**D. Xác minh.** Tự bạn kiểm, không dựa vào lời agent sửa: đọc git diff; chạy build, lint, type check, test;
lái lại từng lỗi đã sửa trên Desktop và Mobile; kiểm hồi quy phần liên quan; xem console và network.
Còn lỗi thì quay lại bước C trong cùng vòng (không tính là vòng mới).

**E. Tích hợp.** Commit, đồng bộ với main mới nhất, chạy lại kiểm tra, push nhánh, mở hoặc cập nhật PR,
ghi commit hash và link PR vào báo cáo. Có `product/STATE.md` thì cập nhật dòng của tính năng liên quan
(chặng `quality`, trạng thái `chờ merge`, số PR). Tắt browser, dev server, worktree tạm do bạn tạo; không đụng thứ không thuộc nhiệm vụ này.

**F. Báo cáo ngắn** cho người dùng (số lỗi phát hiện, hợp lệ, trùng, đã sửa, đã xác minh, còn lại; kết quả build và test;
commit và PR), cập nhật `STATUS.md`, rồi sang vòng tiếp theo.

## Tài nguyên máy

Xem RAM trước khi gọi tester. Dưới 70%: tối đa 3 tester song song. 70-85%: giảm dần về chạy tuần tự. Trên 85%: giải phóng trước.
Dùng chung một dev server, mỗi tester một browser context riêng.

## Kết thúc

Kết thúc khi hết số vòng hoặc theo luật 3. Viết `FINAL-REPORT.md` theo [report-format.md](report-format.md).
Nếu cùng một loại lỗi xuất hiện ở từ hai vòng, ghi vào báo cáo cuối và đề xuất chạy `/correct` cho loại đó.
Gặp việc cần người dùng quyết: ghi blocker, làm tiếp phần không phụ thuộc.
