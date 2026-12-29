---
name: spec
description: Biến một ý tưởng thành spec theo mẫu cố định, kèm kịch bản nghiệm thu và nhãn rủi ro, rồi xin người dùng duyệt. Chặng 1 của dây chuyền làm sản phẩm web.
argument-hint: "<ý tưởng hoặc tính năng cần làm>"
disable-model-invocation: true
---

# Chặng 1: Spec

Ý tưởng của người dùng: `$ARGUMENTS`

Đọc `.claude/skills/next-step/pipeline.md` trước (các chặng, STATE.md, luật chung).

## Việc cần làm

1. **Hiểu bối cảnh.** Đọc AGENTS.md, CLAUDE.md, tài liệu sản phẩm, các spec đã có trong `product/specs/`,
   và phần code liên quan. Nếu ý tưởng trùng hoặc mâu thuẫn với spec cũ, nói ngay.
2. **Hỏi những gì chỉ người dùng biết**, gom vào một lượt, tối đa 5 câu, mỗi câu có sẵn phương án để chọn.
   Không hỏi thứ đọc code hay tài liệu là biết. Nếu ý tưởng đã đủ rõ thì không hỏi.
3. **Viết spec** vào `product/specs/<slug>.md` theo [template.md](template.md).
   Slug: chữ thường không dấu, nối bằng gạch ngang, 2 đến 4 từ.
4. **Tự soát trước khi đưa duyệt:**
   - Mỗi kịch bản nghiệm thu kiểm được bằng máy hoặc bằng mắt, không dùng từ mơ hồ ("nhanh", "đẹp", "dễ dùng").
   - Có kịch bản cho đường lỗi và dữ liệu biên, không chỉ đường thuận.
   - Mục "Không làm" có ít nhất một dòng.
   - Nhãn rủi ro đúng luật: đụng tiền, đăng nhập, phân quyền, xóa dữ liệu, hoặc đổi cấu trúc dữ liệu thì là **cao**; không rõ thì cũng là **cao**.
5. **Cập nhật `product/STATE.md`** (tạo nếu chưa có): chặng `spec`, trạng thái `chờ duyệt`.
6. **Xin duyệt.** Tóm tắt spec trong 5 đến 8 dòng, liệt kê các kịch bản nghiệm thu, rồi hỏi người dùng: duyệt, sửa, hay bỏ.
   - Duyệt: đổi dòng `Trạng thái` trong spec thành `Đã duyệt` kèm ngày, cập nhật STATE.md thành `đã duyệt`,
     commit lên nhánh `feature/<slug>`, và cho biết lệnh kế tiếp (`/mockup <slug>`, hoặc `/build <slug>` nếu không cần mockup).
   - Sửa: sửa theo ý rồi hỏi lại.
   - Bỏ: ghi `Đã bỏ` và lý do, không xóa tệp.

## Không làm ở chặng này

Không viết code sản phẩm, không dựng mockup, không chọn thư viện mới khi dự án đã có stack.
Người dùng chưa trả lời thì spec vẫn là `chờ duyệt`; không tự coi là đã duyệt.
