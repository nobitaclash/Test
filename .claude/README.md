# Dây chuyền làm sản phẩm web bằng Claude Code

Chép cả thư mục `.claude/` này vào repo sản phẩm rồi mở Claude Code ở thư mục gốc của repo đó.
Việc đầu tiên nên làm ở repo mới: `/verify-setup`.

## Lệnh

| Lệnh | Làm gì | Dừng ở đâu |
|---|---|---|
| `/verify-setup` | Sinh skill `verify-app`: cách khởi động, lái app, chụp bằng chứng, dọn; tự chạy thử một lượt | Mở PR |
| `/spec <ý tưởng>` | Viết spec theo mẫu, có kịch bản nghiệm thu và nhãn rủi ro | Chờ bạn duyệt |
| `/mockup <slug>` | Dựng 2 mockup chạy được, chụp ảnh Desktop và Mobile | Chờ bạn chọn |
| `/build <slug>` | Viết test nghiệm thu trước và khóa, code cho qua, xác minh, mở PR | Chờ bạn merge |
| `/quality-loop [số vòng] [phạm vi]` | Các vòng kiểm thử và sửa lỗi UX/UI, chức năng | Mỗi vòng một PR chờ bạn merge |
| `/correct [mô tả lỗi]` | Biến lỗi agent hay lặp lại thành lint, test hoặc hook | Mở PR |
| `/next-step` | Đọc trạng thái và nói việc kế tiếp, kèm lệnh | Chỉ trả lời, không sửa gì |

Trạng thái nằm ở `product/STATE.md`; spec ở `product/specs/`; mockup ở `product/mockups/`; báo cáo chất lượng ở `reports/quality-review/`.

## Bảng luật: cái gì chặn

Luật có máy chặn thì không nhắc lại trong các skill. `/correct` thêm dòng vào bảng tương tự trong `CLAUDE.md` của repo sản phẩm.

| Luật | Cái gì chặn | Chặn tới đâu |
|---|---|---|
| Không push lên main/master, không force push | `hooks/block-main-push.sh` | Mọi lệnh `git push` của agent |
| Agent code không sửa test nghiệm thu | `hooks/protect-acceptance-tests.sh` (gắn vào `feature-builder`) | Công cụ sửa tệp. Lệnh shell do bước xác minh của `/build` bắt bằng `git diff` với commit khóa |
| Tester không sửa source | `hooks/reports-only-write.sh` (gắn vào 3 tester) | Công cụ ghi tệp, chỉ cho ghi trong `reports/quality-review/`. Lệnh shell chưa chặn |
| Không xóa đệ quy, `git reset --hard`, `git clean`, `sudo` | `settings.json` (deny) | Mọi agent |
| Không đọc, sửa tệp `.env` | `settings.json` (deny) | Mọi agent |
| Phiên mới biết lượt `/quality-loop` đang dở | `hooks/resume-status.sh` | Tự nạp `STATUS.md` đầu phiên |

Cần `bash` và `python3` trên máy để hook chạy.

## Sub-agent

`acceptance-test-writer`, `feature-builder` (dùng trong `/build`);
`desktop-reviewer`, `mobile-reviewer`, `functional-qa`, `quality-fixer` (dùng trong `/quality-loop`).

## Nguồn tham khảo

Cách tổ chức skill, sub-agent, hook: Claude Code Game Studios. Thứ tự ưu tiên "máy chặn trước, lời dặn sau",
skill xác minh riêng cho từng app, và `/correct`: bộ pstack của Lauren Tan (`cursor/plugins`, giấy phép MIT). Nội dung ở đây viết lại cho web và cho một người làm.
