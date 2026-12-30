# Dây chuyền làm sản phẩm web và nơi lưu trạng thái

Bốn chặng, mỗi chặng một skill. Người dùng mở từng chặng; agent không tự nhảy chặng.

| Chặng | Skill | Đầu vào | Đầu ra | Ai chốt |
|---|---|---|---|---|
| 1. Spec | `/spec <ý tưởng>` | ý tưởng | `product/specs/<slug>.md` | người dùng duyệt |
| 2. Mockup | `/mockup <slug>` | spec đã duyệt | `product/mockups/<slug>/` (2 phương án) | người dùng chọn |
| 3. Build | `/build <slug>` | spec đã duyệt, mockup đã chọn | nhánh `feature/<slug>` và PR | máy chấm, người dùng merge |
| 4. Chất lượng | `/quality-loop` | bản đã merge hoặc nhánh đang làm | PR sửa lỗi theo vòng | máy chấm, người dùng merge |

Việc không có giao diện (API, script, sửa lỗi nền) được bỏ chặng 2: ghi `mockup: không cần` trong spec.

## Tệp trạng thái: `product/STATE.md`

Một tệp duy nhất, nằm trong Git, là bộ nhớ giữa các phiên. Mỗi skill đọc nó khi bắt đầu và cập nhật khi xong.

```markdown
# Trạng thái sản phẩm

acceptance_dir: tests/acceptance

| Slug | Chặng | Trạng thái | Rủi ro | Nhánh / PR | Cập nhật | Việc kế tiếp |
|---|---|---|---|---|---|---|
| dang-nhap-otp | build | chờ merge | cao | feature/dang-nhap-otp · PR #12 | 2026-01-05 | Người dùng xem và merge PR #12 |
```

- **Chặng**: spec · mockup · build · quality · xong.
- **Trạng thái**: đang làm · chờ duyệt · đã duyệt · chờ chọn · chờ merge · bị chặn (ghi lý do ở cột cuối).
- `acceptance_dir` là thư mục chứa test nghiệm thu đã khóa. Mặc định `tests/acceptance`; đổi cho khớp dự án ở lần `/build` đầu tiên.

## Luật chung cho mọi chặng

Những gì hook và `settings.json` đã chặn (xem `.claude/README.md`) không nhắc lại ở đây. Phần dưới là những phán đoán máy chưa chặn được.

1. Làm trên nhánh, mở PR, người dùng merge.
2. Thiếu thông tin nghiệp vụ thì hỏi ở chặng spec, không đoán ở chặng build.
3. Chỉ thao tác trên dữ liệu thử.
4. Cùng một lỗi tối đa 3 lần thử. Quá 3 lần: dừng, ghi `bị chặn` kèm bằng chứng vào STATE.md, báo người dùng.
5. Thay đổi cấu trúc dữ liệu luôn là rủi ro cao và phải chạy được với code cũ.
6. Kết quả kiểm tra phải là kết quả vừa chạy thật.
7. Có `.claude/skills/verify-app/SKILL.md` thì dùng nó để khởi động, lái app và chụp bằng chứng.
8. Phải nhắc agent cùng một điều lần thứ hai: chạy `/correct` để biến nó thành thứ máy bắt được.

## Lệnh phụ trợ

- `/verify-setup`: chạy một lần cho mỗi dự án, sinh ra skill `verify-app`.
- `/correct [mô tả lỗi]`: biến lỗi lặp lại thành lint, test hoặc hook.
- `/next-step`: xem đang ở đâu và làm gì tiếp.
