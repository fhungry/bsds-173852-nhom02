# 05. Kế hoạch phân tích thống kê (SAP)

> Ví dụ đã điền: [05_STATISTICAL_ANALYSIS_PLAN.md](https://github.com/fossbk-spec/bsds-project-template/blob/example/docs/05_STATISTICAL_ANALYSIS_PLAN.md)

| Mục đích | Định trước phân tích để tránh p-hacking |
|---|---|
| Chuẩn đầu ra | CLO3, CLO4, CLO5 |
| Hạn | M2 (tuần 8), **trước** phân tích chính thức; thay đổi ghi ở M3 |

Thay mỗi `[ĐIỀN ...]` bằng nội dung. Mục không áp dụng ghi `Không áp dụng — <lý do>`.

## Biến và phương pháp

**Biến kết cục** (tên cột, kiểu, đơn vị)

Status, biến phân loại có thứ tự gồm low, mid, high theo bài PDF. Cần kiểm tra nhãn và nguồn gán nhãn trong dữ liệu gốc.

**Biến giải thích và gây nhiễu** (lý do chọn)

Tám biến giải thích được bài PDF nêu: tuổi, nhiệt độ, HR, SBP, DBP, BMI, HbA1c, FBG. Lý do chọn được trình bày dựa trên tài liệu y văn trong PDF. Tập biến gây nhiễu, tiêu chí chọn biến và tên cột chính xác chưa được xác minh. Bài PDF sử dụng mid làm tham chiếu.

**Phương pháp chính** (kiểm định hoặc mô hình, cỡ hiệu ứng, khoảng tin cậy)

Bài PDF mô tả kiểm định Brant trước; do giả định proportional odds bị bác bỏ, dùng hai logistic nhị phân riêng (high vs mid; low vs mid), ước lượng MLE, báo cáo OR, KTC Wald 95% và p-value. Box–Tidwell được dùng để kiểm tra tuyến tính với logit; do cả tám biến không đạt, các biến được phân nhóm theo ngưỡng trong bài. Báo cáo thêm hậu kiểm và kiểm định chéo 10-fold. Đây là kế hoạch tái dựng từ bài đã có kết quả, không chứng minh SAP đã được chốt trước khi xem dữ liệu.

**Giả định và cách kiểm tra** (độc lập, phân phối, phương sai, tỷ lệ nguy cơ)

Bài PDF báo cáo kiểm định Brant (proportional odds), tương quan Spearman và VIF cho đa cộng tuyến, Box–Tidwell cho tuyến tính với logit, cùng kiểm tra ô thưa/phân tách. Không thấy đánh giá độc lập quan sát hay phụ thuộc theo cơ sở y tế; dữ liệu có phép đo cách nhau 30 phút nên phải xác định đơn vị phân tích và nguy cơ lặp theo người. Kết quả chẩn đoán cần tái tạo từ dữ liệu.

## Cỡ mẫu và dự phòng

**Cỡ mẫu và lực kiểm định** (alpha, lực, cỡ hiệu ứng và nguồn; hoặc độ rộng khoảng tin cậy mục tiêu)

Bài PDF báo cáo N = 6.058 (low 1.999, mid 2.043, high 2.016), nhưng không nêu tính cỡ mẫu/lực kiểm định tiên nghiệm. Không được thay bằng power hậu nghiệm; nhóm cần ghi rõ đây là mẫu sẵn có và giải thích độ chính xác dựa trên kết quả/CI nếu dữ liệu cho phép.

**Phân tích thay thế và độ nhạy** (phương án khi vi phạm giả định)

Bài PDF đề xuất spline để tránh mất thông tin do phân nhóm, hồi quy Firth cho ô thưa/phân tách, mô hình đa thức trực tiếp và kiểm chứng ở cơ sở khác. Chưa có kết quả các phân tích độ nhạy này; cần xác định phương án trước khi tái phân tích.

**Đa so sánh** (cách kiểm soát)

Bài PDF dùng ngưỡng Bonferroni 0,05/16 cho 16 kiểm định Box–Tidwell. Không nêu rõ kiểm soát đa so sánh cho các hệ số OR; nhóm cần nêu phương án và phân biệt kiểm định xác nhận với phân tích khám phá.

## Thay đổi so với kế hoạch

**Thay đổi và lý do** (ngày, nội dung, lý do; không sửa đè kế hoạch cũ)

Bài PDF cho biết mô hình ordinal bị loại sau khi kiểm định Brant (χ² = 473,61; df = 8; p < 0,001), và các biến liên tục được phân nhóm sau khi Box–Tidwell cho p < 0,001. Ngày thay đổi và SAP M2 gốc không có trong repo; cần xác nhận đây có phải thay đổi sau kế hoạch hay là mô tả hồi cứu.

## Tiêu chí đạt

- Phương pháp khớp thiết kế và kiểu dữ liệu.
- Thay đổi sau M2 được ghi riêng.

## Lỗi thường gặp

- Chọn kiểm định sau khi xem p-value.
- Tính lực kiểm định hậu nghiệm từ chính kết quả.
