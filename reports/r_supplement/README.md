# Kết quả phân tích bổ sung

Các tệp CSV và PNG do thành viên chạy R và gửi. Dùng `02_calibration_summary_fixed.csv` làm kết quả hiệu chuẩn; `02_calibration_summary_invalid_original.csv` chỉ lưu vết lỗi, không diễn giải.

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

[Phương pháp](../../docs/R_SUPPLEMENT.md). [SAP](../../docs/05_STATISTICAL_ANALYSIS_PLAN.md). [Đánh giá](../../docs/06_MODEL_EVALUATION_TEMPLATE.md). [Fairness](../../docs/07_ETHICAL_REVIEW_TEMPLATE.md). Đã có bảng tổng hợp Cook’s distance từ Console; chưa có tệp từng quan sát; đã có sessionInfo.

[Bảng tổng hợp Cook’s distance](07_cook_summary.csv): chép từ Console người thực hiện, chưa có dữ liệu từng quan sát. High: max 0,02172307, 203 vượt 4/n; low: max 0,07107965, 183 vượt 4/n; không có giá trị vượt 1.

## Môi trường thực thi

Môi trường phân tích bổ sung do thành viên xác nhận: R 4.6.1 (ucrt), Windows 11 x64 (build 26300), LAPACK 3.12.1; ggplot2 4.0.3, readxl 1.6.0, pROC 1.19.1 và dplyr 1.2.1 xuất hiện trong sessionInfo. MASS, car, brant, corrplot không xuất hiện trong phiên này; chưa xác nhận phiên bản của chúng. Đây là bản ghi môi trường, chưa phải lockfile hoặc bằng chứng chạy lại toàn bộ pipeline trên máy sạch. [Bản ghi do thành viên cung cấp](sessionInfo.txt).
