# Dây chuyền làm sản phẩm web bằng Claude Code

Chép cả thư mục `.claude/` này vào repo sản phẩm rồi mở Claude Code ở thư mục gốc của repo đó.

## Lệnh

| Lệnh | Làm gì | Dừng ở đâu |
|---|---|---|
| `/spec <ý tưởng>` | Viết spec theo mẫu, có kịch bản nghiệm thu và nhãn rủi ro | Chờ bạn duyệt |
| `/mockup <slug>` | Dựng 2 mockup chạy được, chụp ảnh Desktop và Mobile | Chờ bạn chọn |
| `/build <slug>` | Viết test nghiệm thu trước và khóa, code cho qua, xác minh, mở PR | Chờ bạn merge |
| `/quality-loop [số vòng] [phạm vi]` | Các vòng kiểm thử và sửa lỗi UX/UI, chức năng | Mỗi vòng một PR chờ bạn merge |
| `/next-step` | Đọc trạng thái và nói việc kế tiếp, kèm lệnh | Chỉ trả lời, không sửa gì |

Trạng thái nằm ở `product/STATE.md`; spec ở `product/specs/`; mockup ở `product/mockups/`; báo cáo chất lượng ở `reports/quality-review/`.

## Những thứ máy chặn (không phụ thuộc lời dặn)

- `hooks/block-main-push.sh`: chặn push lên main/master và force push.
- `hooks/protect-acceptance-tests.sh`: agent `feature-builder` không ghi được vào thư mục test nghiệm thu.
  Hook này chỉ chặn công cụ sửa tệp; bước xác minh trong `/build` so `git diff` với commit khóa để bắt các đường khác.
- `settings.json`: cấm xóa đệ quy, `git reset --hard`, `git clean`, `sudo`, đọc và sửa tệp `.env`.
- `hooks/resume-status.sh`: đầu phiên, nạp trạng thái lượt `/quality-loop` đang dở.

Cần `bash` và `python3` trên máy để hook chạy.

## Sub-agent

`acceptance-test-writer`, `feature-builder` (dùng trong `/build`);
`desktop-reviewer`, `mobile-reviewer`, `functional-qa`, `quality-fixer` (dùng trong `/quality-loop`).
