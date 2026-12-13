# 05. Kế hoạch phân tích thống kê (SAP)

> Ví dụ đã điền: [05_STATISTICAL_ANALYSIS_PLAN.md](https://github.com/fossbk-spec/bsds-project-template/blob/example/docs/05_STATISTICAL_ANALYSIS_PLAN.md)

| Mục đích | Định trước phân tích để tránh p-hacking |
|---|---|
| Chuẩn đầu ra | CLO3, CLO4, CLO5 |
| Hạn | M2 (tuần 8), **trước** phân tích chính thức; thay đổi ghi ở M3 |


## Biến và phương pháp
Status gồm low, mid, high; tám biến giải thích tuổi, Temp, HR, SBP, DBP, BMI, HbA1c, FBG. Chọn mid làm tham chiếu. Kiểm định Brant, Spearman, VIF và Box–Tidwell; phân nhóm theo Bảng IV, khoảng trái đóng phải mở. Ước lượng MLE bằng glm trong R cho high vs mid và low vs mid. Báo cáo beta, SE, OR, KTC Wald 95%, p; nhóm có dưới 5 mẫu ở một lớp hoặc phân tách không diễn giải. Đánh giá accuracy, recall, specificity, precision, NPV, FPR, FNR, F1, AUC trong mẫu và CV 10-fold; độ quan trọng theo LR/df và giảm AUC ngoài mẫu. Code có kiểm tra Cook's distance; độc lập giữa hồ sơ chưa xác minh.
## Cỡ mẫu và dự phòng
Sử dụng toàn bộ 6.058 hồ sơ sẵn có; không có tính cỡ mẫu tiên nghiệm được ghi nhận. Alpha 0,05; Bonferroni 0,05/16 cho Box–Tidwell. Không ghi nhận hiệu chỉnh đa so sánh cho OR. Đề xuất spline và logistic đa thức đồng thời, kiểm chứng ngoài cơ sở; chưa thực hiện.
## Thay đổi so với kế hoạch
Brant bác bỏ odds tỷ lệ (χ²=473,61; df=8; p<0,001); Box–Tidwell bác bỏ tuyến tính với logit ở cả 16 kiểm định. Vì vậy chọn hai mô hình nhị phân và phân nhóm. Đây là bản mô tả hồi cứu theo báo cáo, không phải SAP đăng ký trước; ngày thay đổi chưa xác nhận.

## Định nghĩa biến và ngưỡng
| Biến | Nhóm (trái đóng, phải mở) | Tham chiếu |
|---|---|---|
| Age | <20; 20–30; 30–38; ≥38 | 20–30 |
| Temp | <97,5; 97,5–99; ≥99 | 97,5–99 |
| HR | <60; 60–90; ≥90 | 60–90 |
| SBP | <119; 119–140; 140–160; ≥160 | 119–140 |
| DBP | <80; 80–90; 90–100; ≥100 | 80–90 |
| BMI | <17; 17–25; ≥25 | 17–25 |
| HbA1c | <32; 32–42; 42–47; ≥47 | 32–42 |
| Glu | <5,9; 5,9–6,7; ≥6,7 | 5,9–6,7 |

Status là kết cục; tám biến được hiệu chỉnh đồng thời, không có bộ biến gây nhiễu xác định theo mô hình nhân quả. Tiền sử bệnh, tuổi thai, cơ sở và điều trị có thể liên quan nhưng không có trong dữ liệu; không suy luận nhân quả.

## Cỡ mẫu, lực kiểm định và phân tích độ nhạy
N cố định 6.058; high vs mid N=4.059, low vs mid N=4.042. Mức alpha 0,05; lực kiểm định mục tiêu tham khảo 0,80 theo sổ tay. Chưa xác định OR tối thiểu có ý nghĩa lâm sàng, tỷ lệ phơi nhiễm và cấu trúc phụ thuộc cần cho tính power; chưa tính cỡ mẫu tiên nghiệm; đã tính power theo kịch bản giả định. Cỡ mẫu lớn không giải quyết phân tách. Đề xuất phân tích độ nhạy theo OR tối thiểu và tỷ lệ nhóm giả định, không sử dụng OR quan sát để tuyên bố power hậu nghiệm.

## Giả định và phương án dự phòng
Brant kiểm tra odds tỷ lệ; Spearman và VIF kiểm tra đa cộng tuyến trên biến gốc; Box–Tidwell kiểm tra tuyến tính logit; Cook's distance kiểm tra ảnh hưởng. Độc lập quan sát chưa xác minh; VIF sau phân nhóm đã được tính. Khi phân tách, đánh dấu OR không đáng tin; phương án bổ sung đề xuất gồm Firth/ước lượng giảm thiên lệch, spline (chưa thực hiện) và thay đổi ngưỡng SBP/FBG (đã thực hiện). Không báo cáo kết quả giả định như đã chạy. SAP được tổng hợp hồi cứu, không thay thế kế hoạch đăng ký trước.

## Tiêu chí đạt

- Phương pháp khớp thiết kế và kiểu dữ liệu.
- Thay đổi sau M2 được ghi riêng.

## Lỗi thường gặp

- Chọn kiểm định sau khi xem p-value.
- Tính lực kiểm định hậu nghiệm từ chính kết quả.

## Phân tích bổ sung thực hiện sau báo cáo
Power xấp xỉ Wald với OR 1,2 / 1,5 / 2, tỷ lệ phơi nhiễm 0,1 / 0,25 / 0,5 và xác suất nền 0,2 / 0,4 / 0,5; alpha 0,05. Power tương ứng 30,79–82,59%, 92,56–100%, và gần 100%. Đây không phải power của hồi quy đa biến hoặc tính cỡ mẫu tiên nghiệm. [Kết quả](../reports/r_supplement/04_power_scenarios.csv).

Độ nhạy: giữ fold, thay SBP 140 thành 135 hoặc 145 và FBG 6,7 thành 6,5 hoặc 6,9, mỗi lần một ngưỡng. AUC high 0,9563–0,9627; low 0,9620–0,9887. Low nhạy hơn với SBP trong các kịch bản xét. Không lựa chọn lại ngưỡng theo AUC. OR có khoảng nhóm/tham chiếu thay đổi không so sánh trực tiếp; OR SBP dưới 119 ở high đổi từ 0,894 sang 1,039 khi FBG tăng ngưỡng, nên không khẳng định mọi chiều hiệu ứng ổn định. [Hiệu năng](../reports/r_supplement/05_threshold_sensitivity.csv), [OR](../reports/r_supplement/05_sensitivity_OR.csv).

VIF biến giả tối đa 1,8720 (high), 1,8033 (low); sáu cột low hằng bằng 0, không tính VIF. Không phát hiện đa cộng tuyến đáng kể ở các cột có phương sai. Đã có bảng tổng hợp Cook’s distance từ Console; chưa có tệp từng quan sát và sessionInfo.

Xem kết quả Cook’s distance tại [biểu mẫu 06](06_MODEL_EVALUATION_TEMPLATE.md) và [bảng tổng hợp](../reports/r_supplement/07_cook_summary.csv).
