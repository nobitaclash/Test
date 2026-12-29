---
name: mockup
description: Dựng 2 mockup chạy được cho một spec đã duyệt, chụp ảnh Desktop và Mobile, rồi để người dùng chọn. Chặng 2 của dây chuyền làm sản phẩm web.
argument-hint: "<slug của spec>"
disable-model-invocation: true
---

# Chặng 2: Mockup

Spec cần dựng mockup: `$ARGUMENTS`

Đọc `.claude/skills/next-step/pipeline.md` trước (các chặng, STATE.md, luật chung).

## Điều kiện vào

- `product/specs/<slug>.md` có `Trạng thái: Đã duyệt`. Chưa duyệt thì dừng và bảo người dùng chạy `/spec`.
- Spec ghi `Mockup: không cần` thì dừng, chỉ sang `/build <slug>`.

## Việc cần làm

1. **Đọc** spec, Design System, và 2 đến 3 màn hình hiện có gần nhất với tính năng này để giữ nhất quán.
2. **Dựng đúng 2 phương án**, khác nhau ở cách giải quyết chứ không chỉ khác màu:
   ví dụ một trang so với nhiều bước, bảng so với thẻ, sửa tại chỗ so với hộp thoại.
   Ghi một câu cho mỗi phương án: nó đánh đổi cái gì lấy cái gì.
3. **Mockup phải chạy được**, bấm được qua các kịch bản nghiệm thu chính, dùng dữ liệu giả.
   - Dự án đã có giao diện: dựng bằng chính component và Design System của dự án, ở một route hoặc trang thử, không nối vào dữ liệu thật.
   - Dự án chưa có gì: một tệp HTML tự chứa cho mỗi phương án.
   - Lưu ở `product/mockups/<slug>/option-a/` và `option-b/`.
4. **Thể hiện đủ trạng thái** mà spec nhắc tới: trống, đang tải, lỗi, thành công, dữ liệu dài.
5. **Chụp ảnh bằng trình duyệt thật** ở 1440x900 và 390x844 cho mỗi phương án, lưu cùng thư mục.
   Tự xem ảnh: vỡ layout, tràn ngang, chữ bị cắt thì sửa trước khi đưa người dùng.
6. **Cập nhật `product/STATE.md`**: chặng `mockup`, trạng thái `chờ chọn`. Commit lên nhánh `feature/<slug>` và push.
7. **Đưa người dùng chọn.** Gửi ảnh của cả hai, nêu khác biệt chính, và hỏi: A, B, hay trộn (lấy gì của bên nào).
   - Khi đã chọn: ghi `product/mockups/<slug>/CHOSEN.md` (phương án, ngày, các điều chỉnh người dùng yêu cầu),
     cập nhật STATE.md thành `đã duyệt`, commit, và cho biết lệnh kế tiếp `/build <slug>`.
   - Nếu lựa chọn làm đổi một kịch bản nghiệm thu: sửa spec và nói rõ kịch bản nào đã đổi.

## Không làm ở chặng này

Không viết logic thật, không nối API thật, không tạo bảng dữ liệu. Không tự chọn thay người dùng.
Mockup là để chọn hướng; code mockup không mặc nhiên được giữ lại ở chặng build.
