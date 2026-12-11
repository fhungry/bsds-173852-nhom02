# 02. Kiểm toán dữ liệu

> Ví dụ đã điền: [02_DATA_AUDIT_TEMPLATE.md](https://github.com/fossbk-spec/bsds-project-template/blob/example/docs/02_DATA_AUDIT_TEMPLATE.md)

| Mục đích | Đánh giá nguồn gốc, quyền sử dụng và chất lượng trước khi phân tích |
|---|---|
| Chuẩn đầu ra | CLO2 |
| Hạn | M2 (tuần 8) |

Thay mỗi `[ĐIỀN ...]` bằng nội dung. Mục không áp dụng ghi `Không áp dụng — <lý do>`.

## Danh mục và nguồn gốc

**Danh mục dữ liệu** (tệp, định dạng, dung lượng, số bản ghi, số biến)

Bài PDF mô tả 6.058 hồ sơ, tám chỉ số sinh lý và một nhãn ba mức rủi ro. Repo hiện chưa có tệp dữ liệu, kích thước tệp, tên cột gốc hoặc bản kê chính thức; các thông tin này phải lấy từ nguồn dữ liệu thật trước khi phân tích.

**Nguồn gốc** (nơi thu thập, thời gian, cách lấy)

Bài PDF nêu dữ liệu thứ cấp từ hệ thống IoT tại 9 cơ sở chăm sóc sức khỏe đô thị/bán đô thị ở Bangladesh, các phép đo cách nhau khoảng 30 phút. Không nêu rõ thời gian thu thập, liên kết tải, đơn vị thu thập hay quy trình lấy mẫu. Đối chiếu với nguồn gốc được trích là tài liệu [8] trong PDF.

**Giấy phép và quyền phân phối lại** (giấy phép, DUA; khai cả trong data/manifest.yml)

[ĐIỀN M2: kiểm tra trang nguồn và điều khoản sử dụng; PDF không nêu giấy phép hay quyền phân phối lại]

**Tình trạng ẩn danh** (đã loại định danh nào, ai xác nhận)

Bài PDF nói hai cột định danh Patient ID và Name đã bị loại bỏ. Việc bỏ hai cột này không đủ chứng minh dữ liệu đã ẩn danh; chưa có xác nhận về các biến gián tiếp nhận diện, người thực hiện, chấp thuận đạo đức hay quyền truy cập. Không đưa dữ liệu gốc lên GitHub trước khi xác minh.

## FAIR

**Findable** (định danh, DOI, mô tả)

Bài PDF dẫn tài liệu nguồn [8], nhưng không có DOI, URL dữ liệu hay định danh bộ dữ liệu. Cần xác minh thông tin đó và bổ sung tại đây.

**Accessible** (cách truy cập, điều kiện)

[ĐIỀN M2: ghi URL và điều kiện truy cập sau khi kiểm tra giấy phép/DUA; hiện chưa có dữ liệu hoặc URL trong repo]

**Interoperable** (định dạng mở, đơn vị, từ điển biến)

Các biến được mô tả gồm tuổi, nhiệt độ, HR, SBP, DBP, BMI, HbA1c, FBG và nhãn Status. Bảng đơn vị trong PDF có vẻ lệch hàng; phải đối chiếu tên cột, đơn vị, mã hóa và khoảng hợp lệ với tệp gốc trước khi lập từ điển dữ liệu.

**Reusable** (siêu dữ liệu, điều kiện tái sử dụng)

[ĐIỀN M2: chưa đủ thông tin về giấy phép, siêu dữ liệu, quy trình thu thập và điều kiện tái sử dụng]

## Chất lượng

**Dữ liệu thiếu** (tỷ lệ theo biến, cơ chế MCAR, MAR, MNAR và căn cứ)

Bài PDF nói không xóa dòng nào trong bước tiền xử lý, nhưng không báo cáo tỷ lệ thiếu theo biến hoặc cơ chế MCAR/MAR/MNAR. Cần tính trên tệp gốc; không được diễn giải “không xóa dòng” thành “không có dữ liệu thiếu”.

**Ngoại lai và lỗi thiết bị** (cách phát hiện và quyết định xử lý)

Bài PDF mô tả khoảng giá trị của các biến nhưng không nêu cách kiểm tra ngoại lai hoặc lỗi cảm biến. Cần đối chiếu phạm vi hợp lệ với tài liệu thiết bị/nguồn và ghi quyết định xử lý.

**Nhật ký làm sạch** (mỗi quy tắc, số bản ghi bị ảnh hưởng)

Bài PDF nói đã bỏ Patient ID và Name, không xóa dòng; mã làm sạch và nhật ký số dòng bị ảnh hưởng chưa có trong repo. Cần tái lập bằng script và ghi kết quả thực tế.

## Tiêu chí đạt

- Mọi quyết định làm sạch truy vết được tới mã.
- Từ điển dữ liệu khớp tên cột.

## Lỗi thường gặp

- Xoá ngoại lai không ghi lý do.
- Coi dữ liệu tải được là dữ liệu được phép phân phối lại.
