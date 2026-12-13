# Phân tích yếu tố sinh lý liên quan đến rủi ro thai kỳ bằng hồi quy logistic

Chúng tôi thực hiện dự án này nhằm phân tích mối liên hệ giữa các yếu tố sinh lý và mức độ rủi ro thai kỳ bằng hồi quy logistic. Báo cáo đầy đủ: [Final Report (PDF)](reports/final_report.pdf).

> ### Mới bắt đầu? Đọc [QUICKSTART.md](QUICKSTART.md)
> Việc theo từng mốc: [M1](docs/milestones/M1.md) · [M2](docs/milestones/M2.md) · [M3](docs/milestones/M3.md) · [M4](docs/milestones/M4.md) | [Lỗi thường gặp](docs/FAQ.md) | [Dự án ví dụ](https://github.com/fossbk-spec/bsds-project-template/tree/example)

## 1. Mục tiêu dự án

Chúng tôi phân tích mối liên hệ giữa tám chỉ số sinh lý của sản phụ và nhãn rủi ro thai kỳ (thấp, trung bình, cao) bằng hồi quy logistic. Đây là phân tích liên hệ trên dữ liệu thứ cấp, không chứng minh quan hệ nhân quả và không phải công cụ chẩn đoán lâm sàng.

## 2. Mô tả dữ liệu

Chúng tôi sử dụng 6.058 hồ sơ sản phụ từ hệ thống IoT tại 9 cơ sở y tế ở Bangladesh: 1.999 low, 2.043 mid và 2.016 high. Tám biến gồm tuổi, nhiệt độ, nhịp tim, huyết áp tâm thu, huyết áp tâm trương, BMI, HbA1c và đường huyết lúc đói. Dữ liệu phân tích đã loại hai cột định danh; dataset được công bố theo [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

**Nguồn dữ liệu:** Hossain, M. M., Nayan, N. M. & Kashem, M. A. (2026). BMC Medical Informatics and Decision Making, 26, 79. [DOI bài báo](https://doi.org/10.1186/s12911-026-03343-1). Dataset: Hossain, M. M. (2025), *Maternal health risk data*, Mendeley Data, V1. [DOI dataset](https://doi.org/10.17632/ckhgtgdg4f.1), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

## 3. Quy trình làm việc

Chúng tôi làm sạch dữ liệu, phân tích khám phá, kiểm tra giả định Brant, Spearman, VIF và Box–Tidwell, phân nhóm các biến rồi xây dựng hai mô hình logistic nhị phân high vs mid và low vs mid. Hiệu năng được đánh giá bằng hậu kiểm và kiểm định chéo 10-fold. AUC kiểm định chéo trong báo cáo lần lượt là 0,9582 và 0,9878.

## 4. Cài đặt và thực thi

R là công cụ phân tích chính. Môi trường phân tích bổ sung: **R 4.6.1 (ucrt), Windows 11 x64**. Xem [sessionInfo](reports/r_supplement/sessionInfo.txt) và [hướng dẫn tái lập](docs/R_ANALYSIS.md).

Các gói chính: MASS, car, ggplot2, brant, corrplot. readxl cần khi đọc Excel; dữ liệu CSV trong kho không cần gói này. Phiên bản ggplot2 và readxl quan sát được lần lượt là 4.0.3 và 1.6.0; các gói chính còn lại chưa xác nhận phiên bản. Script cài đặt không khóa phiên bản.

Từ thư mục gốc kho mã, sau khi cài R và thêm Rscript vào PATH:

```bash
Rscript scripts/setup_r.R
Rscript src/analysis.R
Rscript src/analysis_supplement.R
```

Kết quả chính lưu trong `reports/r_results/`, kết quả bổ sung trong `reports/r_supplement/`. Seed chia fold là 2026. Mã gốc được lưu tại `src/analysis_original.R`. Xem [kết quả bổ sung](reports/r_supplement/README.md). Các kết quả bổ sung đã được thành viên chạy và cung cấp; chưa xác nhận chạy toàn bộ pipeline trên máy sạch.

Python 3.12 trở lên chỉ phục vụ bộ kiểm tra kho mã và notebook bổ sung của mẫu, không thay thế phân tích R:

```bash
python run.py setup
python run.py data
python run.py check M4
```

## 5. Giới hạn của nghiên cứu

Việc phân nhóm biến làm mất thông tin; một số tổ hợp có ô trống hoặc rất ít mẫu; chưa có kiểm chứng độc lập bên ngoài. Nhãn rủi ro có thể được tạo từ chính các chỉ số dự báo, nên AUC cao có thể phản ánh quy tắc gán nhãn thay vì khả năng dự báo nguy cơ thực tế. Không suy rộng kết quả sang quần thể khác hoặc dùng để quyết định chăm sóc cá nhân nếu chưa xác minh dữ liệu và thẩm định lâm sàng.

---

## Lộ trình nộp

| Mốc | Tuần | Biểu mẫu và sản phẩm |
|---|---|---|
| M1 | 4 | `01` bản ý tưởng |
| M2 | 8 | `01`, `02`, `03`, `05`, kế hoạch `04`, sàng lọc đạo đức `07` phần A |
| M3 | 12 | Cập nhật `04`, `05`; nháp `06` |
| M4 | 15 | `06`, `07` đầy đủ, `08`, khai báo AI, sổ tuyên bố |

Trường cần điền có dạng `[ĐIỀN Mx: ...]`, trong đó `Mx` là mốc phải hoàn thành. Mục không áp dụng ghi `Không áp dụng — <lý do>`.

Xem [CONTRIBUTING.md](CONTRIBUTING.md), [rubric](docs/RUBRIC.md) và [checklist nộp bài](docs/SUBMISSION_CHECKLIST.md).

## Chuyển dự án thành case study
Điền `reports/case_study/`, rồi chạy `python run.py export`. Script từ chối nếu thiếu: đồng ý công bố của mọi thành viên; dữ liệu được phép phân phối lại; `python run.py check M4` đạt toàn bộ; giảng viên duyệt. Dự án không bắt buộc trở thành case study.

Mã ghi hình và kết quả phải lấy đường dẫn từ `src/paths.py` (`FIGURES`, `REPORT`) để chạy được trong gói đã xuất.

## Giấy phép
Mã nguồn của mẫu: MIT (`LICENSE`). Biểu mẫu và tài liệu: CC BY 4.0 (`LICENSE-docs`). Chi tiết: [LICENSE_NOTES.md](LICENSE_NOTES.md).

## Kết quả phân tích bổ sung
Chúng tôi bổ sung [kết quả và phương pháp](reports/r_supplement/README.md): KTC bootstrap, hiệu chuẩn, đánh giá theo tuổi, power theo kịch bản, độ nhạy ngưỡng và VIF biến giả. Chạy `Rscript src/analysis_supplement.R`. Báo cáo LaTeX gốc được giữ nguyên. Đã có bảng tổng hợp Cook’s distance từ Console; chưa có tệp Cook từng quan sát; đã lưu sessionInfo của phiên phân tích bổ sung.
