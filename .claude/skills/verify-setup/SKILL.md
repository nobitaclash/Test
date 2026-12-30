---
name: verify-setup
description: Sinh ra skill xác minh riêng cho app của repo này (verify-app) - cách khởi động, cách lái app như người dùng, bằng chứng phải chụp, cách dọn - rồi tự chạy thử một lượt để chứng minh nó dùng được. Chạy một lần cho mỗi dự án, và chạy lại khi cách chạy app thay đổi.
argument-hint: "[update, tùy chọn: cập nhật skill verify-app đã có]"
disable-model-invocation: true
---

# Dựng skill xác minh cho app

Tham số: `$ARGUMENTS`

Kết quả là `.claude/skills/verify-app/` trong repo này. Người đọc nó là một agent khác, đọc giữa chừng công việc,
chưa từng thấy app. Viết cho người đọc đó: lệnh thật, đường dẫn thật, không để chỗ trống.

Nếu tham số là `update` và skill đã có: đọc nó, chạy lại bước 4, sửa những chỗ không còn đúng, bổ sung tính năng mới vào bản đồ.

## 1. Tìm hiểu từ repo, không hỏi người dùng thứ tự xem được

- **Bề mặt:** người dùng chạm vào cái gì (web, API, CLI). Nhiều bề mặt thì chọn cái chính, ghi chú các cái còn lại.
- **Chạy:** lệnh dev mà repo tự ghi (script trong package, Makefile, README). Cổng, biến môi trường, dữ liệu mẫu, tài khoản thử.
- **Lái:** công cụ sẵn có trước (bộ test Playwright hay Cypress, endpoint gọi được). Chưa có gì thì dùng Playwright cho web, HTTP thuần cho API.
- **Quan sát:** ảnh chụp, nội dung phản hồi, log, bản ghi trong cơ sở dữ liệu thử.
- **Cách ly:** hai bản chạy song song được không (cổng, thư mục dữ liệu). Không được thì ghi rõ trong skill.

App không build hay không khởi động được thì sửa trước, hoặc báo chính xác chỗ hỏng rồi dừng. Không viết skill dựa trên một nền đang hỏng.
Chỉ hỏi người dùng những thứ không quan sát được, ví dụ tài khoản thử lấy ở đâu.

## 2. Viết `.claude/skills/verify-app/SKILL.md`

Phần đầu tệp có `name: verify-app` và `description` nêu tên app, bề mặt, và khi nào dùng. Thân gồm đúng các mục sau:

- **Khởi động:** lệnh chính xác, và dấu hiệu sẵn sàng dùng được (không chỉ là tiến trình đã trả lời). Phải lên được từ thư mục dữ liệu trống, gồm cả migration và dữ liệu mẫu.
- **Kiểm nhanh:** một lệnh chỉ đọc trả lời "bản đang chạy này có đáng để lái không": đúng tiến trình, đúng bản build, cổng là của mình, đăng nhập thử còn hiệu lực.
- **Lái:** công thức với selector và lệnh thật của repo. Chọn phần tử theo vai trò và nhãn hiển thị, không theo tọa độ.
- **Bằng chứng:** chụp gì, lưu ở đâu. Chuẩn: đi đúng đường người dùng đi, không gọi tắt hàm nội bộ; ghi cả thao tác lẫn trạng thái sau thao tác; kiểm cả tác dụng phụ (bản ghi, tệp, thư gửi đi) chứ không chỉ màn hình cuối.
- **Dọn:** tắt đúng những gì lượt này đã bật, theo mã tiến trình, không tắt theo tên. Dọn không được xóa bằng chứng.
- **Script trợ giúp:** nếu có, phải chạy được và có ví dụ gọi ngay trong skill.

## 3. Lập bản đồ tính năng

Tạo `.claude/skills/verify-app/features/README.md` làm mục lục, và một tệp cho mỗi tính năng người dùng thấy (bắt đầu với 3 đến 5 tính năng chính, lấy từ route, menu, tài liệu).
Mỗi tệp trả lời, theo góc nhìn người dùng: tính năng là gì · đi tới nó thế nào · lái nó bằng công cụ đã chọn ra sao · trạng thái nào nhìn thấy được chứng minh nó chạy đúng · điểm dễ vấp.
Dữ liệu mẫu thiếu điều kiện cho một hành trình thì ghi là hỏng kèm lý do; không nới hành trình cho qua.

## 4. Chứng minh skill dùng được

Tự làm đúng theo skill vừa viết, một lượt trọn: khởi động, kiểm nhanh, lái **một** tính năng trong bản đồ, chụp bằng chứng, dọn.
Sau khi dọn, kiểm bằng chứng vẫn còn ở chỗ đã ghi. Hỏng chỗ nào sửa chỗ đó rồi chạy lại; mỗi lần hỏng cũng phải chạy bước dọn.
Skill chưa từng được chạy là bản nháp, chưa phải kết quả.

## 5. Bàn giao

Commit lên nhánh làm việc và mở PR. Báo người dùng: bề mặt đã chọn, lệnh khởi động, tính năng đã lái thử và bằng chứng ở đâu,
những tính năng đã có trong bản đồ nhưng chưa lái thử, và những gì phải hỏi người dùng mới biết.
