---
name: build
description: Làm ra tính năng từ spec đã duyệt - viết test nghiệm thu trước rồi khóa lại, một agent khác code cho qua test, xác minh độc lập, mở PR. Chặng 3 của dây chuyền làm sản phẩm web.
argument-hint: "<slug của spec>"
disable-model-invocation: true
---

# Chặng 3: Build

Spec cần làm: `$ARGUMENTS`

Đọc `.claude/skills/next-step/pipeline.md` trước (các chặng, STATE.md, luật chung).
Bạn là người điều phối: giao việc cho sub-agent, tự xác minh, không tin lời tự báo của agent nào.

## Điều kiện vào

- `product/specs/<slug>.md` có `Trạng thái: Đã duyệt` và không còn câu hỏi mở ảnh hưởng tới kịch bản nghiệm thu.
- Có `product/mockups/<slug>/CHOSEN.md`, hoặc spec ghi `Mockup: không cần`.
- Thiếu điều kiện nào thì dừng và chỉ đúng lệnh cần chạy trước.

## A. Chuẩn bị

- Làm trên nhánh `feature/<slug>`, đồng bộ với main mới nhất.
- Có `.claude/skills/verify-app/SKILL.md`: dùng nó để khởi động và lái app ở bước D. Chưa có: nói với người dùng rằng nên chạy `/verify-setup` trước, rồi vẫn làm tiếp.
- Chạy build, lint, type check, test hiện có và ghi lại kết quả ban đầu. Lỗi có sẵn thì ghi rõ là có sẵn.
- Xác định `acceptance_dir` trong `product/STATE.md`. Lần đầu: chọn thư mục khớp cách tổ chức test của dự án và ghi vào đó.

## B. Viết test nghiệm thu trước, rồi khóa

Gọi sub-agent `acceptance-test-writer`. Giao: đường dẫn spec, `CHOSEN.md` nếu có, `acceptance_dir`, và công cụ test dự án đang dùng.

Khi agent trả kết quả, tự bạn kiểm:
- Mỗi mã `AC-n` trong spec có ít nhất một test mang đúng mã đó trong tên. Thiếu mã nào thì trả lại.
- Chạy test: phải **hỏng vì tính năng chưa có**, không phải hỏng vì lỗi cú pháp hay cấu hình.
- Test kiểm hành vi người dùng thấy, không kiểm chi tiết cài đặt.

Commit riêng với nội dung `test(<slug>): acceptance tests`. Ghi mã commit này vào STATE.md ở cột "Việc kế tiếp" dưới dạng `khóa test: <hash>`.
Từ đây `acceptance_dir` là vùng khóa.

## C. Code

Gọi sub-agent `feature-builder` (mỗi lúc chỉ một agent sửa code). Giao: spec, mockup đã chọn, `acceptance_dir`, và danh sách test đang hỏng.

Hook chặn agent này ghi vào vùng khóa. Khi nó báo một test sai, bạn đối chiếu với spec:
- Test sai so với spec: bạn sửa test, commit riêng, ghi lý do và mã khóa mới vào STATE.md.
- Spec mơ hồ hoặc cần đổi kịch bản: dừng, hỏi người dùng. Không tự đổi hợp đồng.

## D. Xác minh độc lập

Tự bạn làm, sau khi agent code báo xong:

1. `git diff <hash khóa> -- <acceptance_dir>` phải trống, trừ những commit sửa test do chính bạn ghi lại ở bước C.
   Có thay đổi ngoài sổ: coi như trượt, quay lại bước C.
2. Build, lint, type check, toàn bộ test. So với kết quả ban đầu: không có lỗi mới.
3. Mở trình duyệt thật, đi qua từng kịch bản `AC-n` ở 1440x900 và 390x844; xem console và network.
4. Đọc git diff: không có thay đổi ngoài phạm vi spec, không có key hay bí mật, không thêm dependency không cần.
5. Nếu spec ghi rủi ro cao hoặc có đổi cấu trúc dữ liệu: kiểm bản code cũ vẫn chạy được với dữ liệu mới, và ghi cách lùi lại.

Trượt thì quay lại bước C. Cùng một lỗi trượt 3 lần: dừng, ghi `bị chặn` kèm bằng chứng, báo người dùng.

## E. Mở PR

- Push nhánh `feature/<slug>`, mở PR vào main. Người dùng merge.
- Mô tả PR: liên kết spec; bảng từng `AC-n` với tên test và kết quả; kết quả build, lint, test; ảnh Desktop và Mobile;
  mức rủi ro; cách lùi lại; những gì chưa kiểm được.
- Cập nhật STATE.md: chặng `build`, trạng thái `chờ merge`, số PR.
- Dừng dev server, browser, worktree tạm do bạn tạo.
- Báo người dùng trong vài dòng, và gợi ý `/quality-loop` sau khi merge nếu tính năng có giao diện.

## Không làm ở chặng này

Không thêm tính năng ngoài spec. Không refactor lớn không liên quan. Không xóa, bỏ qua hay nới test để cho qua.
