# 07. Đánh giá đạo đức

> Ví dụ đã điền: [07_ETHICAL_REVIEW_TEMPLATE.md](https://github.com/fossbk-spec/bsds-project-template/blob/example/docs/07_ETHICAL_REVIEW_TEMPLATE.md)

| Mục đích | Sàng lọc sớm quyền dùng dữ liệu, rồi đánh giá đầy đủ |
|---|---|
| Chuẩn đầu ra | CLO7 |
| Hạn | Phần A: M2; phần B: M4 |


## Phần A. Sàng lọc
Dữ liệu sức khỏe sản phụ, sử dụng thứ cấp từ nguồn công bố. Giấy phép dataset theo manifest CC BY 4.0; không suy ra chấp thuận đạo đức riêng của nhóm từ giấy phép. Chưa xác minh chi tiết hội đồng đạo đức hoặc chấp thuận tham gia của nghiên cứu gốc. Chúng tôi loại hai cột Patient ID và Name khỏi CSV công bố; không coi đây là bảo đảm ẩn danh tuyệt đối.
## Phần B. Đánh giá đầy đủ
Chỉ đưa CSV đã loại định danh trực tiếp vào project; kiểm soát truy cập repo; trạng thái private/public thực tế chưa xác minh. Quy trình lưu trữ và thời hạn lưu thực tế chưa được xác nhận. Dữ liệu từ Bangladesh, chưa đánh giá công bằng theo cơ sở hoặc nhóm dân số; nhiều nhóm có ít mẫu. Không sử dụng mô hình trong chẩn đoán hay thay thế chuyên gia y tế. Đã đánh giá calibration nội bộ; cần kiểm chứng trên dữ liệu độc lập trước ứng dụng.

## Quyền riêng tư và kiểm soát rủi ro
CSV không chứa Patient ID hoặc Name; không đưa tệp Excel có định danh vào kho. Kiểm tra PII/PHI, thông tin tài khoản và API keys trong cả dữ liệu, log hội thoại và lịch sử Git trước công khai. Việc loại định danh trực tiếp không chứng minh tuân thủ toàn bộ HIPAA/GDPR; không xác nhận chấp thuận đạo đức gốc nếu chưa có hồ sơ.

## Fairness theo phân nhóm
Có thể khảo sát tuổi (<20, 20–30, 30–38, ≥38), báo N theo lớp, sensitivity/specificity, AUC và KTC nếu đủ hai lớp. Bảng V cho thấy nhóm ≥38 không có mid/low, nhóm <20 chỉ có 3 mid và 2 low; không thể ước lượng ổn định hiệu năng ở các nhóm này. Đã tính chỉ số theo tuổi trên dự đoán ngoài fold; không kết luận công bằng. Dataset chỉ gồm sản phụ và không có vùng miền/cơ sở ở cấp hồ sơ, do đó không đánh giá chênh lệch theo các thuộc tính này.

## An toàn và phạm vi triển khai
Nhãn có thể phụ thuộc vào các chỉ số đầu vào; mô hình chưa được thẩm định bên ngoài. Chỉ dùng nghiên cứu và học tập; nếu phát triển CDSS phải có giám sát bác sĩ, kiểm định độc lập, đánh giá sai số theo nhóm và quy trình xử lý sai lệch. Không sử dụng cho quyết định chăm sóc cá nhân.

## Tiêu chí đạt

- Phần A hoàn thành trước khi phân tích dữ liệu về người.

## Lỗi thường gặp

- Cho rằng bỏ tên là đã ẩn danh.
- Kết luận công bằng từ phân nhóm quá nhỏ.

## Kết quả theo tuổi
Recall high: 82,91% (20–29), 75,97% (30–37); recall low: 96,03% và 58,33%. Các nhóm <20 và ≥38 không đủ ít nhất 5 mẫu mỗi lớp, không diễn giải. Chênh lệch mang tính mô tả, chưa kiểm định hay điều chỉnh khác biệt phân bố. [Bảng fairness](../reports/r_supplement/03_fairness_age.csv).
