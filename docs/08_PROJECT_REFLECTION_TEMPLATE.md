# 08. Tổng kết và bài học

> Ví dụ đã điền: [08_PROJECT_REFLECTION_TEMPLATE.md](https://github.com/fossbk-spec/bsds-project-template/blob/example/docs/08_PROJECT_REFLECTION_TEMPLATE.md)

| Mục đích | Nhìn lại quá trình |
|---|---|
| Chuẩn đầu ra | CLO6, CLO7 |
| Hạn | M4 (tuần 15) |


## Phản tư
Chúng tôi nhận thấy việc kiểm tra giả định quyết định lựa chọn mô hình: Brant loại mô hình thứ bậc, Box–Tidwell dẫn đến phân nhóm. Phân nhóm giúp diễn giải nhưng tạo ô thưa và phân tách, nên không diễn giải các OR không đáng tin. Bài học là cần kết hợp cỡ hiệu ứng, KTC và hiệu năng ngoài mẫu, tránh đồng nhất liên hệ với nhân quả. Hướng phát triển: spline, mô hình đa thức đồng thời, kiểm chứng ở cơ sở khác, calibration và phân tích độ nhạy. Hai thành viên đóng góp ngang nhau (50% mỗi người). Nội dung phản tư tổng hợp từ hạn chế và hướng phát triển trong báo cáo; chưa có nhật ký khó khăn cá nhân.

## Thách thức và bài học cụ thể
- Mô hình thứ bậc được xét trước nhưng Brant bác bỏ giả định odds tỷ lệ. Chúng tôi chuyển sang hai hồi quy nhị phân với mid tham chiếu, chấp nhận không dự đoán ba lớp đồng thời.
- Box–Tidwell cho thấy tuyến tính logit không phù hợp; phân nhóm làm dễ diễn giải nhưng tạo nhiều ô rỗng. Chúng tôi đánh dấu các ước lượng không đáng tin thay vì diễn giải OR rất lớn hoặc rất nhỏ do phân tách.
- Hai mô hình có AUC cao nhưng không thể đồng nhất khả năng phân biệt nhãn với dự báo biến chứng tương lai. Cần xem lại cách tạo nhãn, đánh giá ngoài mẫu và bất định.

## Hướng cải tiến và trách nhiệm
Ưu tiên spline, mô hình đa thức đồng thời, kiểm chứng độc lập theo cơ sở, calibration và phân tích độ nhạy ngưỡng như mục IV.C báo cáo. Nhóm hai thành viên đóng góp 50/50 theo xác nhận của thành viên phụ trách; không tự gán đầu việc hoặc lịch sử họp chưa được cung cấp. Lịch sử AI và xác nhận kiểm chứng lưu trong prompts/ và docs/. Bản tổng kết này dựa trên diễn biến phương pháp trong báo cáo, không phải nhật ký cá nhân.

## Tiêu chí đạt

- Nêu ít nhất một sai lầm thật và cách sửa.

## Lỗi thường gặp

- Viết chung chung.
