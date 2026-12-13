# 04. Kế hoạch tái lập

> Ví dụ đã điền: [04_REPRODUCIBILITY_PLAN_TEMPLATE.md](https://github.com/fossbk-spec/bsds-project-template/blob/example/docs/04_REPRODUCIBILITY_PLAN_TEMPLATE.md)

| Mục đích | Bảo đảm người khác chạy lại được từ dữ liệu thô |
|---|---|
| Chuẩn đầu ra | CLO6 |
| Hạn | Kế hoạch M2; cập nhật M3 |


## Quản lý
Chúng tôi sử dụng GitHub để lưu dữ liệu đã bỏ định danh, mã nguồn và báo cáo. Quy ước theo CONTRIBUTING.md. Công cụ phân tích chính: R; MASS, car, ggplot2, brant, corrplot, readxl. Phiên bản thư viện ghi qua sessionInfo khi chạy; chưa khóa phiên bản. Python chỉ hỗ trợ kiểm tra kho mã và notebook bổ sung.
## Thực thi
Từ thư mục gốc, chạy `Rscript scripts/setup_r.R`, sau đó `Rscript src/analysis.R`. Dữ liệu ở `data/processed/data_final_da_lam_sach.csv`, từ điển ở `data/data_dictionary.csv`. Kết quả ở `reports/r_results/`. Seed 2026; CV phân tầng 10-fold. Đối chiếu bảng II–X và hình ROC với báo cáo. Hình 1 được cung cấp dưới dạng ảnh; mã tạo chính xác hình này chưa có. Chưa có xác nhận chạy lại trên máy sạch bởi thành viên thứ hai.

## Quy ước quản lý phiên bản theo sổ tay
Áp dụng cho cả hai thành viên: tạo Issue, gán milestone và người phụ trách; nhánh `analysis/<issue>-<mo-ta>` hoặc `docs/<issue>-<mo-ta>`; commit nhỏ, thông điệp rõ; mở PR và thành viên còn lại review trước hợp nhất. Kanban: To Do / In Progress / Review / Done. Tạo tag và GitHub Release v1.0.0 khi hoàn tất. Đây là quy trình cần thực hiện, không phải xác nhận lịch sử GitHub. Nếu hướng dẫn mẫu có ngoại lệ nhóm nhỏ, ưu tiên sổ tay học phần.

## Môi trường và đầu ra
Cài R, kiểm tra `Rscript --version`, chạy `Rscript scripts/setup_r.R` rồi `Rscript src/analysis.R` từ thư mục gốc. Các gói chính MASS, car, ggplot2, brant, corrplot; readxl chỉ cần nếu dùng Excel. Không cần Excel cho pipeline CSV. Môi trường phân tích bổ sung do thành viên xác nhận: R 4.6.1 (ucrt), Windows 11 x64 (build 26300), LAPACK 3.12.1; ggplot2 4.0.3, readxl 1.6.0, pROC 1.19.1 và dplyr 1.2.1 xuất hiện trong sessionInfo. MASS, car, brant, corrplot không xuất hiện trong phiên này; chưa xác nhận phiên bản của chúng. Đây là bản ghi môi trường, chưa phải lockfile hoặc bằng chứng chạy lại toàn bộ pipeline trên máy sạch. Xem [sessionInfo](../reports/r_supplement/sessionInfo.txt). Dùng môi trường thư viện R riêng hoặc renv khi khóa phiên bản.

| Bước | Đầu vào / đầu ra |
|---|---|
| Kiểm tra dữ liệu | CSV, 6.058 dòng, 9 cột; từ điển trong data/ |
| Giả định | ket_qua/brant.csv, vif.csv, box_tidwell.csv; anh/ma_tran_tuong_quan.png |
| Phân nhóm và ước lượng | ket_qua/bang_dem_nhom.csv, bang_OR.csv |
| Hậu kiểm | ket_qua/hau_kiem_trong_mau.csv, hau_kiem_cv.csv; anh/roc.png |
| Độ quan trọng | ket_qua/do_quan_trong_high_vs_mid.csv, do_quan_trong_low_vs_mid.csv; anh/do_quan_trong.png |

Các đường dẫn đầu ra tính từ reports/r_results/. Tên biến CSV và tên R được ánh xạ trong mục 02; từ điển ghi đơn vị, phạm vi và ý nghĩa. Notebook Python hiện có là bổ sung, không thay thế pipeline R. Đối chiếu kết quả với Bảng II–X; xác minh trên máy sạch và lưu log thực thi. Hình phân phối được lưu tại reports/figures/kde_phan_phoi.webp, chưa có mã tái tạo chính xác.

## Tiêu chí đạt

- Chạy lại được trên môi trường mới; nhóm từ 2 người thì do người không viết mã thực hiện.

## Lỗi thường gặp

- Sửa dữ liệu bằng tay ngoài mã.
- Đường dẫn tuyệt đối trên máy cá nhân.

## Phân tích bổ sung
Chạy `Rscript src/analysis_supplement.R`; kết quả người thực hiện cung cấp tại [reports/r_supplement](../reports/r_supplement/README.md). Đã có ảnh phân phối tái tạo tương tự (không đồng nhất ảnh gốc). Đã có sessionInfo của phiên phân tích bổ sung; chưa kiểm thử toàn bộ trên máy sạch.
