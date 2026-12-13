# 06. Đánh giá kết quả và mô hình

> Ví dụ đã điền: [06_MODEL_EVALUATION_TEMPLATE.md](https://github.com/fossbk-spec/bsds-project-template/blob/example/docs/06_MODEL_EVALUATION_TEMPLATE.md)

| Mục đích | Đánh giá hiệu năng, bất định và rủi ro lâm sàng. Phạm vi: đồng thuận phép đo, xét nghiệm chẩn đoán, hồi quy tuyến tính, logistic, sống còn; **không gồm học máy** |
|---|---|
| Chuẩn đầu ra | CLO4, CLO5 |
| Hạn | Nháp M3 (tuần 12); hoàn thiện M4 |


## Hiệu năng
| Mô hình | Accuracy trong mẫu / CV | AUC trong mẫu / CV |
|---|---|---|
| high vs mid | 0,9000 / 0,8980 | 0,9595 / 0,9582 |
| low vs mid | 0,9518 / 0,9468 | 0,9896 / 0,9878 |
Bảng VIII báo cáo toàn bộ chỉ số; ngưỡng 0,5. Brant p<0,001, VIF tối đa 1,19, Spearman tối đa 0,28; Box–Tidwell 16/16 p<0,001. OR có KTC Wald 95% tại Bảng VII; KTC hiệu năng CV được bổ sung bên dưới. Chưa chạy lại R trong môi trường mới.
## Rủi ro
FNR trong mẫu high vs mid 0,1513 (305 trường hợp high bị bỏ sót), low vs mid 0,0620. Đã đánh giá calibration nội bộ; chưa thẩm định độc lập. Phân nhóm gây mất thông tin, ô thưa và phân tách; cách tạo nhãn có thể góp phần vào hiệu năng cao. Hai mô hình không dự đoán trực tiếp ba lớp. Không dùng để quyết định lâm sàng.

## Bảng chỉ số đầy đủ (nguồn Bảng VIII)
| Chỉ số | High trong mẫu | High CV | Low trong mẫu | Low CV |
|---|---:|---:|---:|---:|
| n | 4059 | 4059 | 4042 | 4042 |
| TP | 1711 | 1710 | 1875 | 1879 |
| TN | 1942 | 1935 | 1972 | 1948 |
| FP | 101 | 108 | 71 | 95 |
| FN | 305 | 306 | 124 | 120 |
| Accuracy | 0,9000 | 0,8980 | 0,9518 | 0,9468 |
| Recall | 0,8487 | 0,8482 | 0,9380 | 0,9400 |
| Specificity | 0,9506 | 0,9471 | 0,9652 | 0,9535 |
| Precision | 0,9443 | 0,9406 | 0,9635 | 0,9519 |
| NPV | 0,8643 | 0,8635 | 0,9408 | 0,9420 |
| FPR | 0,0494 | 0,0529 | 0,0348 | 0,0465 |
| FNR | 0,1513 | 0,1518 | 0,0620 | 0,0600 |
| F1 | 0,8939 | 0,8920 | 0,9506 | 0,9459 |
| AUC | 0,9595 | 0,9582 | 0,9896 | 0,9878 |

## Bất định và hiệu chuẩn
Đã tính KTC percentile bootstrap phân tầng 2.000 lần trên dự đoán OOF cố định; chưa bao gồm bất định huấn luyện lại hoặc phụ thuộc theo cơ sở. AUC cao không bảo đảm xác suất được hiệu chuẩn. CV nội bộ không thay thế thẩm định độc lập.

## Diễn giải rủi ro lâm sàng
High vs mid: CV bỏ sót 306 hồ sơ high và gán nhầm 108 hồ sơ mid thành high. Nếu dùng lâm sàng, bỏ sót có thể trì hoãn đánh giá, còn báo động giả có thể tăng thăm khám không cần thiết. Low vs mid: 95 hồ sơ mid bị dự đoán low trong CV, có thể gây trấn an sai nếu áp dụng máy móc; 120 hồ sơ low bị dự đoán mid. Các mô hình chỉ phân biệt cặp lớp, không tạo công cụ phân loại ba lớp đã được xác nhận.

## Tiêu chí đạt

- Mọi chỉ số chính có khoảng tin cậy hoặc nêu lý do không có.

## Lỗi thường gặp

- Chỉ báo p-value.
- Đánh giá mô hình trên chính dữ liệu khớp mà không nói rõ.

## Kết quả bổ sung trên dự đoán CV

| Chỉ số | High vs mid: ước lượng (KTC 95%) | Low vs mid: ước lượng (KTC 95%) |
|---|---|---|
| Accuracy | 0.8980 (0.8889–0.9069) | 0.9468 (0.9401–0.9537) |
| Recall | 0.8482 (0.8323–0.8636) | 0.9400 (0.9295–0.9505) |
| Specificity | 0.9471 (0.9378–0.9569) | 0.9535 (0.9442–0.9623) |
| Precision | 0.9406 (0.9303–0.9510) | 0.9519 (0.9431–0.9605) |
| NPV | 0.8635 (0.8513–0.8756) | 0.9420 (0.9326–0.9515) |
| FPR | 0.0529 (0.0431–0.0622) | 0.0465 (0.0377–0.0558) |
| FNR | 0.1518 (0.1364–0.1677) | 0.0600 (0.0495–0.0705) |
| F1 | 0.8920 (0.8819–0.9017) | 0.9459 (0.9391–0.9529) |
| AUC | 0.9582 (0.9524–0.9638) | 0.9878 (0.9848–0.9905) |
| Brier | 0.0751 (0.0697–0.0807) | 0.0379 (0.0335–0.0422) |

Brier 0,0751 và 0,0379; intercept −0,000535 và 0,004056; slope 0,970363 và 0,934192. Hai mô hình hiệu chuẩn đã hội tụ sau sửa thuật toán. Đây là hiệu chuẩn nội bộ, chưa có kiểm chứng độc lập. [Bảng KTC](../reports/r_supplement/01_bootstrap_ci.csv) · [Hiệu chuẩn](../reports/r_supplement/02_calibration_summary_fixed.csv) · [Hình high](../reports/r_supplement/02_calibration_high.png) · [Hình low](../reports/r_supplement/02_calibration_low.png).

## Chẩn đoán ảnh hưởng (Cook's distance)
Trên mô hình high vs mid (n=4.059), Cook's distance lớn nhất là 0,02172307; 203 quan sát vượt 4/n (5,00%). Trên mô hình low vs mid (n=4.042), giá trị lớn nhất là 0,07107965; 183 quan sát vượt 4/n (4,53%). Cả hai mô hình hội tụ, không có giá trị không hữu hạn và không có quan sát vượt 1. Ngưỡng 4/n chỉ dùng để sàng lọc; chưa có căn cứ loại bỏ quan sát. Hiện tượng phân tách có thể ảnh hưởng chẩn đoán. [Bảng tổng hợp](../reports/r_supplement/07_cook_summary.csv) được chép từ Console do thành viên cung cấp, chưa có bảng từng quan sát hoặc sessionInfo để kiểm chứng độc lập.
