---
name: next-step
description: Đọc trạng thái dự án và nói bước kế tiếp cần làm, kèm đúng lệnh phải gõ. Dùng khi người dùng hỏi "giờ làm gì tiếp", "đang ở đâu rồi", "tiếp tục", hoặc mở phiên mới mà không nêu việc cụ thể.
argument-hint: "[slug, tùy chọn]"
allowed-tools: Read, Glob, Grep, Bash(git status*), Bash(git branch*), Bash(git log*), Bash(gh api *)
---

# Bước kế tiếp

Phạm vi người dùng nêu (nếu có): `$ARGUMENTS`

Skill này chỉ đọc và trả lời. Không sửa tệp, không chạy chặng nào.

1. Đọc [pipeline.md](pipeline.md) để nắm các chặng.
2. Đọc `product/STATE.md`. Nếu chưa có: nói dự án chưa bắt đầu và đề xuất `/spec <ý tưởng>`.
3. Đối chiếu với thực tế, vì STATE.md có thể cũ:
   - nhánh hiện tại, thay đổi chưa commit, vài commit gần nhất;
   - PR đang mở của các nhánh `feature/*` và `quality/*` (đã merge chưa, kiểm tra tự động xanh hay đỏ);
   - `reports/quality-review/STATUS.md` nếu có lượt `/quality-loop` dở dang.
4. Trả lời ngắn, theo thứ tự:
   - **Đang chờ bạn**: những việc chỉ người dùng làm được (duyệt spec, chọn mockup, merge PR), việc cũ nhất trước.
   - **Làm tiếp được ngay**: mỗi việc một dòng, kèm đúng lệnh, ví dụ `/build dang-nhap-otp`.
   - **Bị chặn**: việc nào, vì sao, cần gì để gỡ.
5. Nếu STATE.md lệch với thực tế (ví dụ PR đã merge mà bảng vẫn ghi "chờ merge"), nêu rõ chỗ lệch. Skill chạy chặng kế tiếp sẽ cập nhật lại.

Nếu có nhiều việc làm được, đề xuất đúng một việc nên làm trước và nói vì sao.
