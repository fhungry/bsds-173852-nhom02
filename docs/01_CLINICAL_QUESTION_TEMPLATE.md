# 01. Câu hỏi lâm sàng

> Ví dụ đã điền: [01_CLINICAL_QUESTION_TEMPLATE.md](https://github.com/fossbk-spec/bsds-project-template/blob/example/docs/01_CLINICAL_QUESTION_TEMPLATE.md)

| Mục đích | Chuyển vấn đề y sinh thành câu hỏi trả lời được |
|---|---|
| Chuẩn đầu ra | CLO1 |
| Hạn | Ý tưởng M1 (tuần 4); hoàn thiện M2 (tuần 8) |

Thay mỗi `[ĐIỀN ...]` bằng nội dung. Mục không áp dụng ghi `Không áp dụng — <lý do>`.

## Bối cảnh

**Bối cảnh** (thực trạng y tế hoặc kỹ thuật và khoảng trống tri thức)

Nguy cơ sức khỏe trong thai kỳ có thể liên quan đến nhiều chỉ số sinh lý của người mẹ. Bài PDF cung cấp một phân tích thứ cấp về mối liên hệ giữa các chỉ số này và nhãn rủi ro thai kỳ; thiết kế quan sát không đủ để kết luận quan hệ nhân quả. Nguồn và các trích dẫn trong bài cần được nhóm kiểm chứng.

**Các bên liên quan** (ai hưởng lợi hoặc chịu tác động)

Sản phụ, nhân viên y tế và người nghiên cứu về sức khỏe bà mẹ có thể quan tâm. Kết quả chỉ mang tính học thuật, không dùng để chẩn đoán hay hướng dẫn điều trị.

## Câu hỏi

**Quần thể** (đối tượng và tiêu chí chọn, loại)

6.058 hồ sơ sản phụ được bài PDF mô tả là thu thập tại 9 cơ sở y tế ở khu vực đô thị và bán đô thị của Bangladesh. Tiêu chí tuyển chọn, thời gian thu thập và tính độc lập giữa các hồ sơ chưa được cung cấp; cần đối chiếu với bộ dữ liệu gốc.

**Can thiệp hoặc phơi nhiễm** (PICO hoặc PECO; phép đo mới nếu là nghiên cứu đo lường)

Tám chỉ số sinh lý: tuổi, nhiệt độ cơ thể, nhịp tim, huyết áp tâm thu (SBP), huyết áp tâm trương (DBP), BMI, HbA1c và glucose máu lúc đói (FBG). Bài báo mô tả các lần đo cách nhau khoảng 30 phút; đơn vị và cách chọn một giá trị trên mỗi hồ sơ cần xác minh từ dữ liệu gốc.

**So sánh** (nhóm hoặc phương pháp tham chiếu)

Nhãn rủi ro thấp, trung bình và cao; phân tích trong bài so sánh high với mid và low với mid, dùng mid làm nhóm tham chiếu. Không có so sánh trực tiếp high với low.

**Kết cục** (biến đo, đơn vị, thời điểm)

Nhãn mức rủi ro thai kỳ (low, mid, high) trong bộ dữ liệu. Bài PDF nói nhãn có mức phù hợp khoảng 98,2% với đánh giá chuyên gia, nhưng repo chưa có nguồn để kiểm chứng thông tin này.

**Câu hỏi nghiên cứu** (một câu hỏi chính)

Trong 6.058 hồ sơ sản phụ được mô tả, tám chỉ số sinh lý liên quan như thế nào với nhãn rủi ro thai kỳ thấp, trung bình và cao, khi so sánh riêng nhóm cao với trung bình và nhóm thấp với trung bình?

## Giả thuyết và tác động

**Giả thuyết H0 và Ha** (nếu câu hỏi là ước lượng, nêu đại lượng cần ước lượng và ngưỡng chấp nhận)

H0: trong mỗi so sánh (high vs mid; low vs mid), các nhóm của cả tám chỉ số có odds thuộc nhóm kết cục như nhau so với nhóm tham chiếu tương ứng (OR = 1). Ha: có ít nhất một nhóm chỉ số có OR khác 1. Đây là giả thuyết liên hệ, không phải nhân quả; cần xác nhận đây là kế hoạch phân tích đã định trước hay mô tả hồi cứu từ bài PDF.

**Tác động kỳ vọng** (kết quả giúp cải thiện điều gì, trong giới hạn nào)

Mô tả các yếu tố liên quan trong bộ dữ liệu và chỉ ra giới hạn cần kiểm chứng thêm. Không suy ra hiệu quả can thiệp hoặc khuyến nghị lâm sàng.

## Tiêu chí đạt

- Câu hỏi có đủ quần thể, phép đo, so sánh, kết cục.
- Giả thuyết hoặc đại lượng ước lượng kiểm tra được.

## Lỗi thường gặp

- Câu hỏi quá rộng.
- Dùng ngôn ngữ nhân quả cho thiết kế quan sát.
