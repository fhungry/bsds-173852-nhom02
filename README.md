# Phân tích các yếu tố sinh lý liên quan đến rủi ro thai kỳ

**Bản nháp được tổng hợp từ bài PDF nhóm cung cấp.** Nguồn dữ liệu, quyền sử dụng, thư mục tham khảo và mã phân tích chưa được xác minh độc lập.

> ### Mới bắt đầu? Đọc [QUICKSTART.md](QUICKSTART.md)
> Việc theo từng mốc: [M1](docs/milestones/M1.md) · [M2](docs/milestones/M2.md) · [M3](docs/milestones/M3.md) · [M4](docs/milestones/M4.md) | [Lỗi thường gặp](docs/FAQ.md) | [Dự án ví dụ](https://github.com/fossbk-spec/bsds-project-template/tree/example)

## 1. Mục tiêu dự án

Mô tả mối liên hệ giữa tám chỉ số sinh lý của sản phụ và nhãn rủi ro thai kỳ (thấp, trung bình, cao) bằng hồi quy logistic. Đây là phân tích liên hệ trên dữ liệu thứ cấp, không chứng minh quan hệ nhân quả và không phải công cụ chẩn đoán lâm sàng.

## 2. Mô tả dữ liệu

Bài PDF báo cáo 6.058 hồ sơ sản phụ từ hệ thống IoT tại 9 cơ sở y tế ở khu vực đô thị/bán đô thị của Bangladesh; ba lớp có 1.999 hồ sơ rủi ro thấp, 2.043 trung bình và 2.016 cao. Tám biến được nêu là tuổi, nhiệt độ cơ thể, nhịp tim, huyết áp tâm thu, huyết áp tâm trương, BMI, HbA1c và glucose máu lúc đói. Bản dữ liệu, URL nguồn, thời gian thu thập, giấy phép và quyền phân phối chưa có trong repo; cần xác minh trước khi sử dụng hoặc đưa dữ liệu lên GitHub.

## 3. Quy trình làm việc

Quy trình dự kiến: dữ liệu được phép sử dụng → `data/scripts/` → `data/processed/` → `notebooks/01_cleaning.ipynb` → `02_eda.ipynb` → `03_inference.ipynb` → `reports/`. Bài PDF mô tả hai mô hình logistic nhị phân (high vs mid, low vs mid), nhưng dữ liệu và mã chạy lại chưa được cung cấp trong repo.

## 4. Cài đặt và thực thi
Cần Python 3.12 trở lên và Git (hoặc dùng GitHub Codespaces). Chạy được trên Windows, macOS, Linux.

```bash
python run.py setup       # cài đặt, chạy một lần
python run.py data        # lấy hoặc sinh dữ liệu
python run.py analysis    # chạy notebook theo thứ tự
python run.py check       # kiểm tra theo mốc trong project.yml; thêm M1..M4 để chọn mốc
python run.py report      # sinh báo cáo tiến độ
```

Kết quả mỗi mục kiểm tra là `ĐẠT`, `LỖI` hoặc `CHƯA KIỂM TRA`.

## 5. Giới hạn của nghiên cứu

Bằng chứng hiện có chỉ là mô tả trong bài PDF. Việc phân nhóm biến làm mất thông tin; một số tổ hợp có ô trống hoặc rất ít mẫu; chưa có kiểm chứng độc lập bên ngoài. Nhãn rủi ro có thể được tạo từ chính các chỉ số dự báo, nên AUC cao có thể phản ánh quy tắc gán nhãn thay vì khả năng dự báo nguy cơ thực tế. Không suy rộng kết quả sang quần thể khác hoặc dùng để quyết định chăm sóc cá nhân nếu chưa xác minh dữ liệu và thẩm định lâm sàng.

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
