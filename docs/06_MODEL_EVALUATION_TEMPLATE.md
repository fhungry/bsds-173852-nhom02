# 06. Đánh giá kết quả và mô hình

> Ví dụ đã điền: [06_MODEL_EVALUATION_TEMPLATE.md](https://github.com/fossbk-spec/bsds-project-template/blob/example/docs/06_MODEL_EVALUATION_TEMPLATE.md)

| Mục đích | Đánh giá hiệu năng, bất định và rủi ro lâm sàng. Phạm vi: đồng thuận phép đo, xét nghiệm chẩn đoán, hồi quy tuyến tính, logistic, sống còn; **không gồm học máy** |
|---|---|
| Chuẩn đầu ra | CLO4, CLO5 |
| Hạn | Nháp M3 (tuần 12); hoàn thiện M4 |

Thay mỗi `[ĐIỀN ...]` bằng nội dung. Mục không áp dụng ghi `Không áp dụng — <lý do>`.

## Hiệu năng

**Chỉ số phù hợp** (ví dụ độ chệch và giới hạn đồng thuận; Se, Sp, PPV, NPV, AUC; RMSE, R²; tỷ số nguy cơ)

Bài PDF báo cáo accuracy và AUC cho hai mô hình. High vs mid: accuracy 0,9000 trong mẫu / 0,8980 CV; AUC 0,9595 / 0,9582. Low vs mid: accuracy 0,9518 / 0,9468; AUC 0,9896 / 0,9878. Cần tái tạo các con số từ mã và dữ liệu trước khi coi là kết quả đã xác minh.

**Bất định** (khoảng tin cậy 95% cho mỗi chỉ số, cách tính)

Bài PDF có KTC Wald 95% cho một số OR, nhưng không báo cáo KTC cho accuracy/AUC hoặc cách tính bất định của các chỉ số này. Cần tính từ dự đoán ngoài mẫu hoặc ghi rõ giới hạn nếu không thể.

**Chẩn đoán giả định** (đồ thị, kiểm tra và kết luận)

Bài PDF báo cáo Brant χ² = 473,61, df = 8, p < 0,001; VIF lớn nhất 1,189; tương quan Spearman lớn nhất 0,28; cả 16 kiểm định Box–Tidwell có p < 0,001. Chưa có biểu đồ/mã tái tạo trong repo. Bài viết mô tả nhiều ô trống/ít mẫu và OR không ổn định.

## Rủi ro

**Hiệu chuẩn** (với mô hình dự báo xác suất; nếu không có, ghi Không áp dụng và lý do)

Bài PDF không báo cáo hiệu chuẩn xác suất. AUC/accuracy không thay thế đánh giá calibration; cần bổ sung nếu diễn giải xác suất dự đoán, hoặc ghi rõ không đánh giá.

**Hệ quả của sai lầm** (âm tính giả, dương tính giả hoặc sai số đo trong bối cảnh lâm sàng)

Bỏ sót trường hợp high có thể nghiêm trọng nếu mô hình bị dùng lâm sàng, nhưng nghiên cứu hiện chỉ là phân tích học thuật và chưa có thẩm định triển khai. Bài PDF báo cáo FNR trong mẫu là 0,1513 (high vs mid) và 0,0620 (low vs mid); phải xác minh bằng mã/dữ liệu và không dùng như bằng chứng an toàn lâm sàng.

**Giới hạn** (phạm vi không được suy rộng)

Dữ liệu từ một bộ hồ sơ ở Bangladesh; không có kiểm chứng ngoài mẫu/cơ sở độc lập. Phân nhóm gây mất thông tin; có ô trống và ước lượng không ổn định; hai mô hình riêng không so sánh trực tiếp high với low; khả năng nhãn được tạo từ chính các đặc trưng chưa được loại trừ. Không suy rộng hay dùng để ra quyết định chăm sóc cá nhân.

## Tiêu chí đạt

- Mọi chỉ số chính có khoảng tin cậy hoặc nêu lý do không có.

## Lỗi thường gặp

- Chỉ báo p-value.
- Đánh giá mô hình trên chính dữ liệu khớp mà không nói rõ.
