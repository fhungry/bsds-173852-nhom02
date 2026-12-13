# Phân tích bổ sung bằng R

Chạy từ thư mục gốc project:

```bash
Rscript src/analysis_supplement.R
```

Không cần gói ngoài R cơ sở khi dùng CSV trong project. Với Excel cần readxl. Có thể mở file trong RStudio và bấm Source, chọn CSV/XLSX nếu được hỏi. Kết quả trong reports/r_supplement (hoặc r_supplement cạnh dữ liệu nếu chạy độc lập). Có thể chạy `Rscript src/analysis_supplement.R duong_dan_csv thu_muc_ket_qua` để chỉ định đường dẫn.

- 01: KTC percentile bootstrap 2.000 lần phân tầng trên xác suất out-of-fold cố định; không bao gồm bất định huấn luyện lại, không phải kiểm định ngoài mẫu.
- 02: Hiệu chuẩn OOF, Brier, intercept, slope; KTC nhị thức tại các bin chỉ có tính mô tả.
- 03: Hiệu năng theo tuổi; không tính nếu một lớp dưới 5 mẫu. Không chứng minh công bằng.
- 04: Power xấp xỉ Wald với các giả định OR, tỷ lệ phơi nhiễm, xác suất nền; không phải power của hồi quy đa biến hay tính cỡ mẫu trước nghiên cứu.
- 05: Độ nhạy với bốn thay đổi riêng SBP 140 → 135/145 và FBG 6,7 → 6,5/6,9, giữ fold; OR và KTC có ghi rõ khoảng nhóm và tham chiếu. Không diễn giải nhóm thưa hoặc ước lượng bất ổn. Các ngưỡng này không phải đề xuất lâm sàng.
- 06–07: VIF biến giả, hạng ma trận, Cook's distance.
- 08: Biểu đồ phân phối KDE và histogram nhiệt độ; không đảm bảo giống chính xác hình gốc.

Seed phân fold 2026, bootstrap 2027. Đối chiếu kết quả baseline với Bảng VIII trước khi sử dụng. Tách biệt hai bài toán nhị phân, không suy ra xác suất rủi ro ba lớp. Cảnh báo separation/hội tụ cần được xem xét. Không ghi đè báo cáo hoặc mã phân tích gốc. Người thực hiện đã cung cấp kết quả từng phần; chưa kiểm thử script hợp nhất trong môi trường soạn thảo. Đã có bảng tổng hợp Cook’s distance từ Console; chưa có tệp từng quan sát và sessionInfo.

