---
name: correct
description: Biến một lỗi agent hay lặp lại thành thứ máy bắt được (cấu trúc code, kiểu dữ liệu, lint, test, hook) thay vì thêm lời dặn. Dùng khi người dùng phải nhắc lại cùng một điều lần thứ hai, hoặc khi gõ /correct kèm mô tả lỗi.
argument-hint: "[mô tả lỗi vừa phải nhắc lại; bỏ trống để tự rà lịch sử]"
---

# Sửa lỗi lặp lại bằng cấu trúc

Lỗi người dùng nêu: `$ARGUMENTS`

Giả định về người làm sau: một agent chỉ thấy những tệp nó mở, chép theo ví dụ gần nhất, và đi đường ngắn nhất mà chạy được.
Mục tiêu là sửa repo để agent đó không thể mắc lại lỗi này, chứ không phải dặn nó đừng mắc.

## 1. Xác định loại lỗi

- Có mô tả: tìm bằng chứng trong repo cho lỗi đó (commit, revert, nhận xét PR, `reports/quality-review/ISSUE-TRACKER.md`).
- Không có mô tả: đọc các nguồn trên và gom lỗi thành từng loại. Một loại chỉ tính khi đã xảy ra từ hai lần.

Nêu mỗi loại trong một câu, kèm hai bằng chứng.

## 2. Sửa ở tầng cao nhất còn làm được

Thử theo đúng thứ tự này, và chỉ xuống tầng dưới khi nêu được vì sao tầng trên không làm được:

1. **Cấu trúc.** Mỗi dữ liệu một chủ, mỗi việc một cách làm được hỗ trợ. Giấu phần nội bộ để import sai thì hỏng. Xóa cách cũ và code chết mà agent có thể chép theo.
2. **Kiểu dữ liệu, lint, kiểm tra trong CI, hook.** Trạng thái sai không viết ra được; hoặc có một kiểm tra báo lỗi và thông báo lỗi nêu đúng thứ phải dùng thay thế.
   Mẫu sai đã có nhiều trong repo thì chỉ báo lỗi khi một thay đổi thêm mới.
3. **Test hành vi.** Sửa hoặc xóa test vẫn qua khi hành vi nó kiểm đã hỏng, hoặc hỏng khi chỉ phần bên trong thay đổi.
4. **Lời dặn cho agent, sau cùng**, chỉ cho những phán đoán không mã hóa được. Lời dặn bị bỏ qua thì không có gì báo lỗi.

Nếu đã sửa bằng tầng 1 đến 3 thì xóa lời dặn tương ứng; không để lời dặn nằm cạnh cái kiểm tra.

## 3. Chứng minh

Mỗi loại lỗi một commit. Với mỗi kiểm tra mới: cho nó chạy trên đúng lỗi cũ (tái tạo lại thay đổi sai) và thấy nó báo lỗi; rồi chạy trên code đúng và thấy nó qua.
Cùng một lệnh chạy được ở máy và trong CI. Ngoại lệ ghi ngay tại dòng vi phạm, kèm lý do và ngày hết hạn, và phải được người dùng đồng ý.

## 4. Giữ bảng luật

Trong `CLAUDE.md` của repo (tạo nếu chưa có), giữ một bảng:

| Luật | Cái gì chặn | Thêm ngày |
|---|---|---|

- Thêm dòng cho mỗi luật vừa mã hóa. Luật chỉ còn là lời dặn thì cột giữa ghi "lời dặn".
- Người dùng nhắc lại một luật đang ghi "lời dặn": đó là lần lặp lại, phải nâng nó lên tầng cao hơn ngay trong lần này.
- Bỏ dòng khi lỗi đó không còn có thể xảy ra.

Commit lên nhánh làm việc và mở PR.

**Trả lời người dùng:** từng loại lỗi với bằng chứng, tầng đã chọn, vì sao tầng cao hơn không làm được, và kết quả chạy thử của kiểm tra mới.
