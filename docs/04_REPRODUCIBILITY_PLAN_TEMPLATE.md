# 04. Kế hoạch tái lập

> Ví dụ đã điền: [04_REPRODUCIBILITY_PLAN_TEMPLATE.md](https://github.com/fossbk-spec/bsds-project-template/blob/example/docs/04_REPRODUCIBILITY_PLAN_TEMPLATE.md)

| Mục đích | Bảo đảm người khác chạy lại được từ dữ liệu thô |
|---|---|
| Chuẩn đầu ra | CLO6 |
| Hạn | Kế hoạch M2; cập nhật M3 |

Thay mỗi `[ĐIỀN ...]` bằng nội dung. Mục không áp dụng ghi `Không áp dụng — <lý do>`.

## Quản lý

**Quy ước nhánh và commit** (theo CONTRIBUTING hoặc quy ước riêng)

Theo CONTRIBUTING.md: nhóm 1–2 người có thể commit trực tiếp lên main; nhóm từ 3 người tạo nhánh theo issue, mở PR và nhờ thành viên khác review. Sĩ số thực tế cần nhóm xác nhận.

**Môi trường** (phiên bản Python, tệp khoá phiên bản)

Repo yêu cầu Python 3.12 trở lên và khóa phiên bản trong requirements.txt. Bài PDF mô tả phân tích bằng R (glm, polr, gói brant) nhưng không nêu phiên bản R/gói hay cung cấp mã; nhóm phải xác nhận sẽ tái tạo bằng R hay chuyển sang pipeline của repo và ghi phiên bản thực tế.

**Từ điển dữ liệu** (vị trí và người cập nhật; xem data/data_dictionary.csv)

Tệp dự kiến là data/data_dictionary.csv; cập nhật sau khi có dữ liệu gốc để dùng đúng tên cột, kiểu, đơn vị và miền giá trị. Hiện chưa có tệp dữ liệu để lập hoặc kiểm tra từ điển.

## Thực thi

**Trình tự chạy** (lệnh và notebook theo thứ tự)

Quy trình của repo: python run.py setup → python run.py data → python run.py analysis → python run.py check M2. Chưa xác nhận các lệnh data/analysis tái tạo được phân tích trong PDF; hiện không có dữ liệu hoặc mã gốc trong repo.

**Hạt giống ngẫu nhiên** (mặc định 42)

[ĐIỀN M2: PDF không nêu seed; kiểm tra mã phân tích gốc và ghi seed thực tế nếu có]

**Kết quả chạy lại trên máy sạch** (ai chạy, ngày, kết quả, khác biệt)

[ĐIỀN M3: chưa có lần chạy lại trên máy sạch; ghi người chạy, ngày, log và khác biệt sau khi có dữ liệu/mã]

## Tiêu chí đạt

- Chạy lại được trên môi trường mới; nhóm từ 2 người thì do người không viết mã thực hiện.

## Lỗi thường gặp

- Sửa dữ liệu bằng tay ngoài mã.
- Đường dẫn tuyệt đối trên máy cá nhân.
