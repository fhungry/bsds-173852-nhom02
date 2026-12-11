# 07. Đánh giá đạo đức

> Ví dụ đã điền: [07_ETHICAL_REVIEW_TEMPLATE.md](https://github.com/fossbk-spec/bsds-project-template/blob/example/docs/07_ETHICAL_REVIEW_TEMPLATE.md)

| Mục đích | Sàng lọc sớm quyền dùng dữ liệu, rồi đánh giá đầy đủ |
|---|---|
| Chuẩn đầu ra | CLO7 |
| Hạn | Phần A: M2; phần B: M4 |

Thay mỗi `[ĐIỀN ...]` bằng nội dung. Mục không áp dụng ghi `Không áp dụng — <lý do>`.

## Phần A. Sàng lọc

**Có dữ liệu về người không** (loại dữ liệu)

Có: bài PDF mô tả dữ liệu sức khỏe của sản phụ, gồm các chỉ số sinh lý và nhãn rủi ro thai kỳ. Đây là dữ liệu nhạy cảm về sức khỏe.

**Quyền sử dụng và chấp thuận** (giấy phép, hội đồng đạo đức, chấp thuận tham gia)

Bài PDF không cung cấp đủ thông tin về giấy phép, thỏa thuận sử dụng, phê duyệt hội đồng đạo đức hay chấp thuận tham gia. Chưa xác nhận quyền sử dụng bộ dữ liệu; không phân tích hoặc chia sẻ dữ liệu gốc cho đến khi nhóm kiểm tra nguồn [8] và điều kiện liên quan.

**Nguy cơ định danh** (biến có thể tái định danh và cách xử lý)

Bài PDF nói đã loại Patient ID và Name, nhưng không có tệp dữ liệu hoặc đánh giá nguy cơ tái định danh. Cần kiểm tra biến gián tiếp nhận diện, dữ liệu lặp theo thời gian/cơ sở, quyền truy cập và xác nhận của người phụ trách dữ liệu. Không đưa dữ liệu thô lên repo.

## Phần B. Đánh giá đầy đủ

**Riêng tư và bảo mật** (biện pháp đã thực hiện theo quy định áp dụng)

[ĐIỀN M4: chưa có bằng chứng về quy trình lưu trữ, phân quyền, mã hóa, thời hạn lưu hoặc xử lý dữ liệu trong nhóm; ghi biện pháp thực tế sau khi xác minh]

**Công bằng và sai lệch** (kết quả theo phân nhóm, giới hạn cỡ mẫu phân nhóm)

Bộ dữ liệu được mô tả tại Bangladesh; bài PDF không báo cáo kết quả theo nhóm tuổi/cơ sở hay nhóm xã hội. Cỡ mẫu theo các tổ hợp biến có ô trống/ít mẫu và nhãn có thể phụ thuộc các chỉ số đầu vào. Cần đánh giá sai lệch trên dữ liệu được phép dùng; không thể kết luận mô hình công bằng từ kết quả hiện có.

**An toàn khi triển khai** (vai trò hỗ trợ, giám sát của người chuyên môn)

Bài PDF khuyến nghị kiểm chứng độc lập; chưa có đánh giá triển khai hay giám sát chuyên môn. Không dùng mô hình để chẩn đoán, phân tầng chăm sóc hoặc thay thế quyết định của nhân viên y tế.

## Tiêu chí đạt

- Phần A hoàn thành trước khi phân tích dữ liệu về người.

## Lỗi thường gặp

- Cho rằng bỏ tên là đã ẩn danh.
- Kết luận công bằng từ phân nhóm quá nhỏ.
