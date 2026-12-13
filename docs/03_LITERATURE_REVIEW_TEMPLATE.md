# 03. Tổng quan y văn

> Ví dụ đã điền: [03_LITERATURE_REVIEW_TEMPLATE.md](https://github.com/fossbk-spec/bsds-project-template/blob/example/docs/03_LITERATURE_REVIEW_TEMPLATE.md)

| Mục đích | Tổng hợp bằng chứng với trích dẫn đã kiểm chứng |
|---|---|
| Chuẩn đầu ra | CLO1, CLO7 |
| Hạn | M2 (tuần 8) |


## Tìm kiếm
Chúng tôi sử dụng AI hỗ trợ tìm kiếm tài liệu và viết. Các chủ đề tìm kiếm gồm maternal health risk, pregnancy hypertension, gestational diabetes, maternal age, BMI và logistic regression. Đây là các chủ đề tổng hợp từ báo cáo, không phải nhật ký truy vấn đã thực hiện. Ngày tìm và cơ sở dữ liệu thực tế chưa được xác nhận; lịch sử AI được lưu tại prompts/.
## Bằng chứng
| Tài liệu trong báo cáo | Nội dung liên quan |
|---|---|
| [1–2] WHO; Cresswell và cộng sự (2025) | Bối cảnh tử vong mẹ và biến chứng thai kỳ |
| [3] Anh và cộng sự (2024) | Rối loạn huyết áp thai kỳ tại Việt Nam |
| [4] Young và cộng sự (2023) | Hemoglobin và kết cục mẹ, trẻ |
| [5] Dodd và cộng sự (2024) | BMI và kết cục thai kỳ |
| [6] Khan và cộng sự (2025) | Tử vong liên quan rối loạn huyết áp |
| [7] Hossain và cộng sự (2026) | Nguồn dataset; DOI 10.1186/s12911-026-03343-1 |
| [8–13] | Hướng dẫn chăm sóc thai kỳ, tuổi mẹ, tim mạch và đái tháo đường |

Danh mục đầy đủ tại mục References của báo cáo cuối. Chưa xác minh độc lập toàn bộ thiết kế, cỡ mẫu và kết quả từng bài; không tự điền những thông tin đó. Khoảng trống của dự án là định lượng liên hệ riêng của tám biến với hai so sánh mức rủi ro trong bộ dữ liệu cụ thể.

## Chiến lược tìm kiếm có thể tái lập
Các truy vấn đề xuất để tái lập tìm kiếm (không phải nhật ký truy vấn lịch sử):
- PubMed / Google Scholar: `(pregnancy OR maternal) AND (hypertension OR blood pressure OR preeclampsia) AND risk`
- PubMed / Google Scholar: `(gestational diabetes OR HbA1c OR fasting glucose) AND pregnancy`
- IEEE Xplore / Google Scholar: `("maternal health risk" AND (IoT OR logistic regression))`
- WHO: maternal mortality, antenatal care, adolescent pregnancy.
Tiêu chí lựa chọn: nguồn liên quan trực tiếp tới thai kỳ, chỉ số sinh lý, phương pháp hoặc nguồn dữ liệu; ưu tiên bài công bố và hướng dẫn chuyên môn. Không tuyên bố đây là tổng quan hệ thống hay có lưu đồ PRISMA.

## Ma trận bằng chứng
Các số [1]–[13] trỏ đến References của [báo cáo cuối](../reports/final_report.pdf#page=8). Nội dung dưới đây giới hạn ở những gì báo cáo và danh mục trích dẫn thể hiện; KXĐ = không xác định từ báo cáo, không tự điền số liệu.

| Tác giả/năm | Thiết kế / loại tài liệu | Cỡ mẫu | Phương pháp | Kết quả hoặc vai trò trong nghiên cứu | Hạn chế khi sử dụng |
|---|---|---|---|---|---|
| WHO (2025) [1] | Thông tin WHO | KXĐ | KXĐ | Bối cảnh biến chứng thai kỳ | Không phải ước lượng OR của nhóm |
| Cresswell et al. (2025) [2] | Phân tích hệ thống WHO | KXĐ | Phân tích nguyên nhân tử vong | Bối cảnh tử vong mẹ | Không trực tiếp đánh giá mô hình của nhóm |
| Anh et al. (2024) [3] | Nghiên cứu tại bệnh viện Việt Nam | KXĐ | KXĐ | Huyết áp và kết cục mẹ, trẻ | Khác quần thể Bangladesh |
| Young et al. (2023) [4] | Nghiên cứu mối liên hệ dài hạn | KXĐ | KXĐ | Hemoglobin và kết cục mẹ, trẻ | Hemoglobin không đồng nhất HbA1c |
| Dodd et al. (2024) [5] | Bài về giả định nhân quả | KXĐ | KXĐ | BMI và kết cục thai kỳ | Không suy ra nhân quả từ dữ liệu nhóm |
| Khan et al. (2025) [6] | Tổng quan hồi cứu bốn năm tại trung tâm chuyên sâu | KXĐ | KXĐ | Tử vong liên quan rối loạn huyết áp | Khác thiết kế và kết cục |
| Hossain et al. (2026) [7] | Công bố dataset IoT | 6.058 hồ sơ sử dụng | KXĐ | Nguồn tám chỉ số và nhãn | Không phải thẩm định ngoài mẫu cho mô hình nhóm |
| WHO (2016) [8] | Hướng dẫn chăm sóc thai kỳ | Không áp dụng | Hướng dẫn | Bối cảnh lựa chọn biến | Không trực tiếp xác nhận ngưỡng nhóm |
| Hosaain et al. (2024) [9] | Bài hội nghị IEEE | KXĐ | Tiếp cận AI | Nguy cơ sức khỏe bà mẹ | Không suy ra hiệu năng của nghiên cứu hiện tại |
| Blum và Gates (2015) [10] | Báo cáo UNFPA | KXĐ | KXĐ | Thai kỳ vị thành niên | Không xác nhận OR trong dataset |
| Regitz-Zagrosek et al. (2018) [11] | Hướng dẫn ESC | Không áp dụng | Hướng dẫn | Tim mạch thai kỳ | Không phải dữ liệu kiểm định mô hình |
| WHO (2019) [12] | Báo cáo ước tính tử vong mẹ | KXĐ | Ước tính | Bối cảnh rối loạn huyết áp | Không đánh giá mô hình của nhóm |
| ADA (2020) [13] | Tiêu chuẩn chăm sóc | Không áp dụng | Hướng dẫn | Đái tháo đường thai kỳ | Không xác nhận ngưỡng phân nhóm riêng |

## Kiểm chứng
Thành viên phụ trách xác nhận đã kiểm chứng tài liệu tham khảo và đầu ra AI. Đây là xác nhận của nhóm, không phải kiểm toán độc lập; nhật ký chi tiết từng truy vấn và số liệu từng bài chưa được cung cấp. Xem [khai báo AI](AI_USAGE_DECLARATION.md) và [lịch sử](../prompts/PROMPT_LOG.md).

## Tiêu chí đạt

- 100% trích dẫn đã mở nguồn gốc để kiểm tra.
- Có DOI khi tài liệu có DOI.

## Lỗi thường gặp

- Chép trích dẫn do AI sinh ra.
- Trích số liệu từ tóm tắt mà không đọc bài.
