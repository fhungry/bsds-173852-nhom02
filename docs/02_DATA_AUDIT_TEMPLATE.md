# 02. Kiểm toán dữ liệu

> Ví dụ đã điền: [02_DATA_AUDIT_TEMPLATE.md](https://github.com/fossbk-spec/bsds-project-template/blob/example/docs/02_DATA_AUDIT_TEMPLATE.md)

| Mục đích | Đánh giá nguồn gốc, quyền sử dụng và chất lượng trước khi phân tích |
|---|---|
| Chuẩn đầu ra | CLO2 |
| Hạn | M2 (tuần 8) |


## Danh mục và nguồn gốc
Dữ liệu thứ cấp thu qua IoT tại 9 cơ sở y tế Bangladesh. Nguồn [bài công bố](https://doi.org/10.1186/s12911-026-03343-1), [Mendeley Data](https://doi.org/10.17632/ckhgtgdg4f.1). Giấy phép dataset theo manifest: CC BY 4.0. Chúng tôi loại Patient ID và Name, không công bố tệp có định danh.
## FAIR
- Findable: DOI như trên; metadata trong `data/manifest.yml`.
- Accessible: CSV trong `data/processed/`; nguồn gốc có liên kết DOI.
- Interoperable: CSV UTF-8, từ điển `data/data_dictionary.csv`; FBG ghi mmol/L theo báo cáo, không chuyển đổi giá trị.
- Reusable: ghi công nguồn và mô tả thay đổi trong manifest.
## Chất lượng
6.058 dòng, 8 biến giải thích và Status; low 1.999, mid 2.043, high 2.016. Không có ô thiếu trong CSV. Hai cột định danh bị loại, không xóa dòng trong bước này. Khoảng giá trị theo Bảng I; phân phối theo Hình 1. Cơ chế thiếu trước khi nhận dữ liệu và sai số thiết bị chưa xác định. Các ô thưa sau phân nhóm được đánh dấu khi diễn giải OR. Chưa xác nhận ẩn danh hoàn toàn.

## Kiểm toán trực tiếp tệp CSV trong kho
Tệp `data/processed/data_final_da_lam_sach.csv`: 233.029 byte, CSV UTF-8, N=6.058, p=9 (8 biến giải thích và 1 kết cục). Tệp Excel có định danh không được đưa vào kho. Thư mục raw chưa chứa dữ liệu thô; DOI nguồn cho phép truy cập bản công bố, không đồng nghĩa có pipeline tải tự động.

| Cột | Khoảng quan sát | NA | Tỷ lệ NA | Số giá trị ngoài hàng rào IQR 1,5 lần |
|---|---|---:|---:|---:|
| Age | 15–48 | 0 | 0% | 79 |
| Temperature | 95–104 | 0 | 0% | 1720 |
| HR | 45–150 | 0 | 0% | 733 |
| SBP | 90–169 | 0 | 0% | 0 |
| DBP | 57–142 | 0 | 0% | 137 |
| BMI | 14.9–27.9 | 0 | 0% | 0 |
| HbA1c | 30–50 | 0 | 0% | 0 |
| FBG | 3.5–8.9 | 0 | 0% | 27 |
| Status | low, mid, high | 0 | 0% | Không áp dụng |

Kiểm toán bổ sung trên CSV cho thấy một dòng trùng hoàn toàn với dòng khác sau khi bỏ định danh. Chúng tôi giữ nguyên để không thay đổi mẫu báo cáo; không thể kết luận đó là cùng một người. Hàng rào IQR chỉ là dấu hiệu khảo sát, không phải bằng chứng lỗi thiết bị; nhiệt độ có nhiều giá trị tập trung tại 98,6°F nên IQR hẹp. Không loại thêm hồ sơ. Không thể phân loại MCAR/MAR/MNAR cho quá trình thu thập gốc từ CSV không thiếu. Không có biến cơ sở y tế hoặc thông tin thời điểm để kiểm tra phụ thuộc cụm. Từ điển dùng Temperature và FBG; mã R đổi tương ứng thành Temp và Glu, Status chuyển thành nhãn có hậu tố risk. FAIR: có DOI và định dạng mở; khả năng tái sử dụng còn phụ thuộc xác nhận quyền truy cập, metadata và tái lập.

## Tiêu chí đạt

- Mọi quyết định làm sạch truy vết được tới mã.
- Từ điển dữ liệu khớp tên cột.

## Lỗi thường gặp

- Xoá ngoại lai không ghi lý do.
- Coi dữ liệu tải được là dữ liệu được phép phân phối lại.
