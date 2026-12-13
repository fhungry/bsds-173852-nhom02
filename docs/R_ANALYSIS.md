# Tái lập phân tích R

- Mã gốc: `src/analysis_original.R` (nguyên văn code do nhóm cung cấp).
- Mã chạy trong repo: `src/analysis.R`. Chỉ điều chỉnh đường dẫn, nhãn Status, kiểm tra dữ liệu, yêu cầu gói và ghi thông tin môi trường; giữ thuật toán, ngưỡng phân nhóm và seed 2026.
- Đầu vào: `data/processed/data_final_da_lam_sach.csv` (6.058 dòng, 9 cột, đã bỏ định danh).
- Lệnh: `Rscript scripts/setup_r.R` rồi `Rscript src/analysis.R` từ thư mục gốc.
- Đầu ra: `reports/r_results/ket_qua/` và `reports/r_results/anh/`.
- Đối chiếu báo cáo: Brant (II), VIF (III), bảng đếm (V), OR (VII), hậu kiểm (VIII), độ quan trọng (IX–X), tương quan (hình 2), ROC (hình 3). Kiểm tra cả số liệu CV và phiên bản gói.
- Code cung cấp không sinh hình phân phối 8 biến (hình 1); cần mã EDA gốc nếu muốn tái lập hình đó chính xác. Cook's distance hiện chỉ in ra console. Mã chưa được chạy trong môi trường R ở lần tích hợp này; không coi kết quả PDF là kết quả chạy mới.
- Các OR có ít hơn 5 mẫu hoặc ước lượng không ổn định phải được đánh dấu và không diễn giải. Kiểm tra cảnh báo hội tụ trước khi công bố.

Hình 1 do nhóm cung cấp: [Phân phối 8 biến](../reports/figures/kde_phan_phoi.webp). Chưa có mã tạo chính xác hình này.

## Môi trường đã ghi nhận

Môi trường phân tích bổ sung do thành viên xác nhận: R 4.6.1 (ucrt), Windows 11 x64 (build 26300), LAPACK 3.12.1; ggplot2 4.0.3, readxl 1.6.0, pROC 1.19.1 và dplyr 1.2.1 xuất hiện trong sessionInfo. MASS, car, brant, corrplot không xuất hiện trong phiên này; chưa xác nhận phiên bản của chúng. Đây là bản ghi môi trường, chưa phải lockfile hoặc bằng chứng chạy lại toàn bộ pipeline trên máy sạch. Xem [sessionInfo](../reports/r_supplement/sessionInfo.txt).
