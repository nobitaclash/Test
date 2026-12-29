# Báo cáo và trạng thái

Lưu ở thư mục gốc của repo (ngoài mọi worktree tạm):

```
reports/quality-review/
├── STATUS.md
├── ISSUE-TRACKER.md
├── round-01/ ... round-NN/
│   ├── desktop-review.md
│   ├── mobile-review.md
│   ├── functional-review.md
│   ├── consolidated-report.md
│   ├── implementation.md
│   ├── verification.md
│   └── screenshots/
└── FINAL-REPORT.md
```

## Mỗi vấn đề

Issue ID (xuyên suốt các vòng) · tên · màn hình hoặc chức năng · mức độ · bước tái hiện ·
kết quả thực tế · kết quả mong đợi · bằng chứng (ảnh, log) · ảnh hưởng tới người dùng · hướng xử lý đề xuất.

Mức độ:
- **P0**: mất hoặc sai dữ liệu nghiêm trọng, app không dùng được.
- **P1**: lỗi chức năng chính, cản trở nghiệp vụ.
- **P2**: khó dùng, dễ nhầm, lỗi responsive hoặc hiển thị đáng kể.
- **P3**: chi tiết giao diện, nhất quán, cải tiến nhỏ.

Phân biệt rõ bốn loại: lỗi đã xác nhận · vấn đề UX có bằng chứng · đề xuất chủ quan · chưa kiểm thử được.
Không tạo vấn đề để báo cáo trông dày.

## ISSUE-TRACKER.md

Trạng thái: Open · Confirmed · In Progress · Fixed · Verified · Reopened · Rejected · Deferred · Blocked.
`Verified` của P0/P1 phải ghi tên test tái hiện lỗi.

## STATUS.md (cập nhật sau mỗi giai đoạn)

Vòng và giai đoạn hiện tại · đã xong · đang làm · còn lại · nhánh và worktree đang dùng ·
commit gần nhất · PR · vấn đề chưa giải quyết.

## FINAL-REPORT.md

Chất lượng trước và sau · thống kê theo vòng và mức độ · lỗi đã sửa và xác minh ·
cải tiến chính trên Desktop, Mobile, chức năng · màn hình và chức năng đã test · phần chưa test được ·
tồn đọng và lý do · danh sách commit và PR · mức sẵn sàng phát hành · việc tiếp theo theo ưu tiên.
