# Phân tích các yếu tố sinh lý liên quan đến rủi ro thai kỳ bằng hồi quy logistic

> **Bản nháp tổng hợp từ PDF do người dùng cung cấp; chưa được xác minh bằng dữ liệu hoặc mã phân tích gốc.** Các đơn vị, nguồn dữ liệu, quyền sử dụng và tài liệu tham khảo cần được nhóm kiểm tra trước khi nộp.

## Tóm tắt

Nghiên cứu khảo sát mối liên hệ giữa tám chỉ số sinh lý và nhãn rủi ro thai kỳ trên 6.058 hồ sơ sản phụ. Bài PDF mô tả dữ liệu được thu thập qua hệ thống IoT tại chín cơ sở y tế ở Bangladesh, với ba lớp gần cân bằng: 1.999 low, 2.043 mid và 2.016 high. Kiểm định Brant không ủng hộ giả định proportional odds; do đó bài báo cáo hai mô hình logistic nhị phân riêng, high vs mid và low vs mid. AUC kiểm định chéo 10-fold được báo cáo lần lượt là 0,9582 và 0,9878. Huyết áp tâm thu được nêu là yếu tố quan trọng nhất ở cả hai mô hình. Vì chưa có dữ liệu, mã, quyền truy cập hoặc kiểm chứng ngoài mẫu trong repo, đây là bản tóm tắt kết quả được báo cáo, không phải kết quả đã tái lập.

## Đặt vấn đề

Các biến chứng thai kỳ có thể ảnh hưởng nghiêm trọng đến sức khỏe người mẹ và thai nhi [1, 2, 8]. Bài PDF đặt câu hỏi liệu tuổi, nhiệt độ cơ thể, nhịp tim, huyết áp tâm thu và tâm trương, BMI, HbA1c, glucose máu lúc đói có liên quan như thế nào với ba nhãn rủi ro thai kỳ. Phân tích là quan sát trên dữ liệu thứ cấp; mục tiêu là mô tả liên hệ và khả năng phân biệt các nhãn trong bộ dữ liệu, không ước lượng tác động nhân quả và không đưa ra hướng dẫn lâm sàng.

## Phương pháp

Bài PDF mô tả 6.058 hồ sơ từ chín cơ sở chăm sóc sức khỏe đô thị/bán đô thị ở Bangladesh, dẫn bài báo về bộ dữ liệu [3]; các phép đo được ghi theo chu kỳ khoảng 30 phút. Tám biến giải thích là tuổi, nhiệt độ, HR, SBP, DBP, BMI, HbA1c và FBG; kết cục là Status (low, mid, high). Bài báo nói Patient ID và Name bị loại bỏ, không có dòng bị xóa. Repo hiện không có tệp dữ liệu để kiểm tra các bước này, tình trạng thiếu dữ liệu, đơn vị đo, số người duy nhất hay tính độc lập của hồ sơ.

Mô hình logistic thứ bậc được xem xét trước. Kiểm định Brant cho kết quả χ² = 473,61, df = 8, p < 0,001 nên giả định proportional odds bị bác bỏ. Bài báo cáo kiểm tra đa cộng tuyến bằng tương quan Spearman và VIF, và kiểm tra tuyến tính với logit bằng Box–Tidwell. Do cả 16 kiểm định Box–Tidwell có p < 0,001 (thấp hơn ngưỡng Bonferroni 0,05/16), các biến được phân nhóm. Sau đó, hai logistic nhị phân được ước lượng riêng với mid làm nhóm tham chiếu: high vs mid và low vs mid. Bài báo cáo OR, KTC Wald 95%, p-value, hậu kiểm và kiểm định chéo 10-fold.

Các ngưỡng phân nhóm trong PDF là: tuổi (<20, 20–30, 30–38, ≥38; tham chiếu 20–30); HR (<60, 60–90, ≥90; tham chiếu 60–90); SBP (<119, 119–140, 140–160, ≥160; tham chiếu 119–140); DBP (<80, 80–90, 90–100, ≥100; tham chiếu 80–90); BMI (<17, 17–25, ≥25; tham chiếu 17–25); HbA1c (<32, 32–42, 42–47, ≥47; tham chiếu 32–42); nhiệt độ (<97,5, 97,5–99, ≥99; tham chiếu 97,5–99); FBG (<5,9, 5,9–6,7, ≥6,7; tham chiếu 5,9–6,7). Đơn vị không ghi ở đây vì bảng đơn vị trong PDF có dấu hiệu lệch hàng; phải đối chiếu với bộ dữ liệu gốc.

## Kết quả

Bài PDF báo cáo tương quan Spearman lớn nhất là 0,28 và VIF lớn nhất là 1,189. Mô hình high vs mid dùng 4.059 hồ sơ và ước lượng 20 biến giả; mô hình low vs mid dùng 4.042 hồ sơ và ước lượng được 14 biến giả do một số tổ hợp không có quan sát. Tác giả mô tả có 8/20 OR không đáng tin ở mô hình high vs mid và 6/14 OR không đáng tin ở mô hình low vs mid.

| So sánh | Accuracy trong mẫu | Accuracy 10-fold CV | AUC trong mẫu | AUC 10-fold CV |
|---|---:|---:|---:|---:|
| High vs mid | 0,9000 | 0,8980 | 0,9595 | 0,9582 |
| Low vs mid | 0,9518 | 0,9468 | 0,9896 | 0,9878 |

Theo phần tóm tắt và diễn giải trong PDF, ở mô hình high vs mid, HR ≥90 có OR = 5,366 (KTC 95%: 4,059–7,095), còn FBG ≥6,7 có OR = 7,274 (KTC 95%: 5,271–10,036). Ở mô hình low vs mid, SBP 140–160 và HbA1c 42–47 được nêu với OR lần lượt 0,011 và 0,004. Cần đối chiếu các con số này với bảng gốc và đầu ra phân tích: một số bảng trong PDF khó xác định chính xác sự căn hàng giữa nhóm biến và OR.

## Bàn luận

Các chỉ số AUC được báo cáo cho thấy khả năng phân biệt cao giữa từng lớp với mid trong chính bộ dữ liệu và kiểm định chéo nội bộ. Tuy vậy, điều này không chứng minh mô hình dự báo tốt nguy cơ thực tế. Bài PDF lưu ý các ô trống/ít mẫu có thể gây ước lượng không ổn định; các ngưỡng phân nhóm làm mất thông tin; hai mô hình riêng không so sánh trực tiếp high với low; và chưa có kiểm chứng ở cơ sở độc lập. Nếu nhãn rủi ro được tạo từ chính các chỉ số sinh lý, hiệu năng cao có thể phản ánh quy tắc gán nhãn (rò rỉ mục tiêu) thay vì khả năng dự báo độc lập.

Bài PDF không báo cáo hiệu chuẩn xác suất, KTC cho accuracy/AUC, đánh giá theo nhóm xã hội, hoặc xác nhận độc lập về quyền sử dụng và phê duyệt đạo đức. Nguồn là dữ liệu sức khỏe sản phụ nên nhóm cần hoàn tất kiểm tra quyền truy cập, ẩn danh và bảo mật trước khi đưa dữ liệu vào repo. Không sử dụng các mô hình này để chẩn đoán hoặc ra quyết định chăm sóc cá nhân.

## Tài liệu tham khảo

Các mục dưới đây được ghi theo thông tin có trong PDF; cần mở nguồn gốc để xác minh metadata, DOI và nguồn dữ liệu trước khi nộp.

1. World Health Organization. “Many pregnancy-related complications going undetected and untreated.” 2025. https://www.who.int/news/item/08-03-2025-many-pregnancy-related-complications-going-undetected-and-untreated--who
2. J. A. Cresswell et al. “Global and regional causes of maternal deaths 2009–20: A WHO systematic analysis.” *The Lancet Global Health*, 13(4), e626–e634, 2025.
3. M. M. Hossain, N. M. Nayan, and M. A. Kashem. “A comprehensive maternal health risk prediction dataset from IoT-enabled medical cyber-physical systems in developing countries: Supporting machine learning and deep learning applications for clinical decision support.” *BMC Medical Informatics and Decision Making*, 26(1), 79, 2026. PDF không cung cấp DOI hoặc liên kết tải dữ liệu.
4. World Health Organization. *WHO recommendations on antenatal care for a positive pregnancy experience*. 2016. https://www.who.int/publications/i/item/9789241549912
5. American College of Obstetricians and Gynecologists. “Gestational hypertension and preeclampsia: ACOG Practice Bulletin, Number 222.” *Obstetrics & Gynecology*, 135(6), e237–e260, 2020. doi:10.1097/AOG.0000000000003891.
6. American College of Obstetricians and Gynecologists. “Practice Bulletin No. 156: Obesity in pregnancy.” *Obstetrics & Gynecology*, 126(6), e112–e126, 2015. doi:10.1097/AOG.0000000000001211.
7. V. Regitz-Zagrosek et al. “2018 ESC Guidelines for the management of cardiovascular diseases during pregnancy.” *European Heart Journal*, 39(34), 3165–3241, 2018. doi:10.1093/eurheartj/ehy340.
8. World Health Organization. *Trends in maternal mortality 2000 to 2017*. 2019. https://www.who.int/publications/i/item/9789241516488
9. American Diabetes Association. “14. Management of Diabetes in Pregnancy: Standards of Medical Care in Diabetes—2020.” *Diabetes Care*, 43(Supplement 1), S183–S192, 2019. doi:10.2337/dc20-S014.
