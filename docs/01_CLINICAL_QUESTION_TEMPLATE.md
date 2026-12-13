# 01. Câu hỏi lâm sàng

> Ví dụ đã điền: [01_CLINICAL_QUESTION_TEMPLATE.md](https://github.com/fossbk-spec/bsds-project-template/blob/example/docs/01_CLINICAL_QUESTION_TEMPLATE.md)

| Mục đích | Chuyển vấn đề y sinh thành câu hỏi trả lời được |
|---|---|
| Chuẩn đầu ra | CLO1 |
| Hạn | Ý tưởng M1 (tuần 4); hoàn thiện M2 (tuần 8) |


## Bối cảnh
Chúng tôi nghiên cứu các chỉ số sinh lý liên quan đến rủi ro thai kỳ nhằm cung cấp cơ sở định lượng cho nghiên cứu sức khỏe bà mẹ. Đối tượng hưởng lợi tiềm năng là sản phụ và nhân viên y tế; chưa phải công cụ chẩn đoán.
## Câu hỏi
- Quần thể: 6.058 hồ sơ sản phụ tại 9 cơ sở y tế ở Bangladesh; nghiên cứu thứ cấp, không can thiệp.
- Phơi nhiễm: tuổi, nhiệt độ, HR, SBP, DBP, BMI, HbA1c, FBG.
- So sánh: high với mid và low với mid; mid là lớp tham chiếu.
- Kết cục: Status (low, mid, high).
- Câu hỏi: Tám yếu tố sinh lý liên quan như thế nào đến mức rủi ro thai kỳ khi hiệu chỉnh đồng thời các yếu tố còn lại?
## Giả thuyết và tác động
H0: OR của nhóm chỉ số so với nhóm tham chiếu bằng 1; H1: OR khác 1. Báo cáo OR, KTC 95% và p-value ở mức ý nghĩa 5%. Chúng tôi chỉ diễn giải liên hệ thống kê, không kết luận nhân quả. Nguồn: báo cáo cuối, mục I–II.

## Các bên liên quan và khoảng trống tri thức
Bác sĩ sản khoa và nhân viên chăm sóc thai kỳ có thể tham khảo mối liên hệ giữa chỉ số sinh lý và nhãn rủi ro; sản phụ là đối tượng hưởng lợi tiềm năng; nhà nghiên cứu và kỹ sư y sinh có thể sử dụng quy trình để kiểm tra dữ liệu. Nghiên cứu trước đề cập các chỉ số riêng lẻ; chúng tôi đánh giá đồng thời tám biến trên bộ dữ liệu cụ thể, không đặt mục tiêu chứng minh hiệu quả điều trị.

## Đại lượng ước lượng
Với mỗi nhóm chỉ số, OR là tỷ số odds thuộc high (hoặc low) so với mid khi chuyển từ nhóm tham chiếu của chỉ số sang nhóm đang xét và giữ các biến khác không đổi. H0 tổng thể cho mỗi mô hình: mọi hệ số dốc bằng 0; Ha: ít nhất một hệ số khác 0. Tác động kỳ vọng là cung cấp bằng chứng định lượng cho nghiên cứu sàng lọc; cần thẩm định độc lập trước áp dụng.

## Tiêu chí đạt

- Câu hỏi có đủ quần thể, phép đo, so sánh, kết cục.
- Giả thuyết hoặc đại lượng ước lượng kiểm tra được.

## Lỗi thường gặp

- Câu hỏi quá rộng.
- Dùng ngôn ngữ nhân quả cho thiết kế quan sát.
