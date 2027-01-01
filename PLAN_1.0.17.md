# Plan 1.0.17 — chốt theo số liệu (soạn 2027-01-01)

**Chưa code.** Chờ số liệu của 1.0.15 (live 29/12) và 1.0.16 (iOS live 30/12, Android 1/1).

## 1. Việc trước khi chốt

- [ ] User: trả lời câu hỏi độ tuổi của Apple, hạn **15/1/2027**.
- [ ] User: chạy lại `supabase/admin_metrics_schema.sql` nếu chưa (kết quả phải có `first_steps`).
- [ ] User: khoảng **12/1**, chạy `select admin_metrics(90);` rồi gửi kết quả.
- [ ] User: đăng bài theo lịch trong `PROMO_POSTS.md`.
- [ ] Thử APK 1.0.16 trên máy Android thật: cài đè từ 1.0.15, save còn nguyên, xem được quảng cáo.

## 2. Chọn hướng

Mốc cũ: 33–38% người mới qua GĐ2, 14,1% quay lại hôm sau.

| Số liệu cho thấy | Nội dung 1.0.17 |
|---|---|
| Qua GĐ2 tăng, quay lại hôm sau tăng | Làm tiếp đoạn GĐ3–5 và lý do quay lại mỗi ngày |
| Qua GĐ2 tăng, quay lại hôm sau không tăng | Ngày đầu: thông báo, quà ngày 2, mục tiêu gần |
| Không đổi | Dùng `first_tap` / `first_buy` / `tutorial_done` tìm đúng bước bị bỏ, sửa bước đó |

Người mới khoảng 41 máy/tuần: chênh vài điểm % chưa kết luận được. Chưa đủ người thì chờ sau đợt bài Tết.

## 3. Làm dù số liệu thế nào

- [ ] Sửa lỗi phát hiện từ 1.0.16.
- [ ] Cấp VIP xác nhận ở server (hiện `set_vip_level` / `submit_vip_exp` tin số máy người chơi gửi lên).
- [ ] Ảnh store tiếng Tây Ban Nha cho es-MX, es-ES (đang mượn ảnh tiếng Việt).

## 4. Để sau

Nội dung sau GĐ18, tính năng Hội/PvP mới, nâng Flutter/Firebase bản lớn.
