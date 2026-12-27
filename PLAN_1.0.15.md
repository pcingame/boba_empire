# Plan 1.0.15 — "Dễ vào hơn" (soạn 2026-12-28)

**Mục tiêu:** người mới không bị ngợp, người cũ có lý do quay lại dịp Tết.
**Không làm:** hệ thống mới, tiền tệ mới, nội dung mới.

**Mốc:** nộp App Store chậm nhất **18/1/2027**, live trước khi sự kiện Tết trong game mở (30/1). Tết 6/2.
Trễ mốc thì cắt mục 3 trước, giữ mục 1 và 2.

---

## 0. Lấy số liệu (chủ dự án làm, trước mục 1)

- [ ] Chạy `supabase/admin_metrics_schema.sql` trong Supabase SQL Editor.
- [ ] Mở `tools/admin.html` → tab "📊 Số liệu" → chọn 90 ngày → gửi bảng giữ chân, phễu, độ phủ.

Đọc số thế nào:
- Nhiều người bỏ ở GĐ1–2 → mục 1 là việc chính, giữ nguyên plan.
- Bỏ dồn ở một giai đoạn sau (GĐ4 trở đi) → vấn đề là nhịp tiến độ: chỉnh số trước, mục 1 làm sau.
- Số máy mới gần bằng 0 → game không có người vào; sửa trong app không đủ, phải làm mục "Kéo người" bên dưới trước.
- Dưới khoảng 30 máy mới → số quá ít, chỉ dùng làm gợi ý.

## 1. Mở tính năng dần

**Hiện tại:** thanh dưới và 3 chip (Nhiệm vụ, Sưu tập, Cộng đồng) hiện đủ từ phiên đầu, không xét giai đoạn.

**Điều kiện mở:** `stage >= mốc` HOẶC đã từng nhượng quyền (`prestigeStars > 0 || ascensionCount > 0`).
Bắt buộc có vế sau: nhượng quyền đưa giai đoạn về 1, chỉ xét `stage` thì tính năng bị khoá lại.
Không cần thêm trường save. Cần test riêng: người chơi cũ đã nhượng quyền không mất gì.

| Mốc | Hiện ra | Ghi chú |
|---|---|---|
| GĐ1 | Cốc, nguồn thu, thanh nhiệm vụ, Shop, Cài đặt | Shop luôn mở để không giấu mục mua hàng/khôi phục |
| GĐ2 | Chip Nhiệm vụ & Quà, nút Trò chơi (Chi nhánh, Trân Châu Rơi, Pha chế) | Chi nhánh đầu tiên (Sài Gòn) vốn mở ở GĐ2 |
| GĐ3 | Chip Sưu tập, Quán của tôi, nút Nhượng quyền | |
| GĐ4 | Thi đấu, Cộng đồng | Phần lớn cần liên kết email |

⚠️ Mốc trên là **đề xuất tạm**, chốt lại sau mục 0.

- [ ] Hàm thuần `featureUnlocked(...)` trong `lib/core/`, dùng chung cho thanh dưới, chip, menu Trò chơi.
- [ ] Mục chưa mở: ẩn hẳn, không để ổ khoá xám. Mục mới mở: chấm "mới" cho tới lần bấm đầu.
- [ ] Mốc chỉnh được qua Remote Config (`lib/data/remote_balance.dart`) để không phải nộp bản mới khi vặn số.
- [ ] Rà các lối vào khác tới tính năng đang ẩn: nhiệm vụ ngày/tuần (có pha chế, Trân Châu Rơi, Chợ), banner Chợ, popup, thông báo. Nhiệm vụ không được đòi thứ chưa mở.

**Xong khi:** save mới chỉ thấy đúng mục của GĐ1; save cũ thấy đủ như 1.0.14; test cho từng mốc và cho người đã nhượng quyền.

## 2. Thẻ "Việc nên làm"

**Hiện tại:** chấm đỏ nằm rải ở nhiều nơi (nhiệm vụ, chi nhánh, sưu tập, Hội, Bạn bè, Boss, thưởng bảng xếp hạng).

- [ ] Một dòng trên màn chính, hiện **một** việc đáng làm nhất, bấm là tới đúng chỗ. Hết việc thì ẩn.
- [ ] Thứ tự: quà sắp mất (thưởng tuần, Thẻ Mùa cuối mùa) → quà nhận ngay → chi nhánh chờ thu → việc hằng ngày.
- [ ] Chỉ đọc các provider có sẵn (`branchReadyProvider`, `guildAlertProvider`, `lbRewardAlertProvider`, `dailyClaimableCount`…). Không thêm bộ đếm mới, không gọi mạng thêm.
- [ ] Dùng chung hàng với thanh nhiệm vụ (`_QuestBar`) nếu được, để không bóp cảnh quán ở màn thấp.
- [ ] Không gợi ý tính năng chưa mở (mục 1).

**Xong khi:** test thứ tự ưu tiên; `home_layout_budget_test` vẫn xanh ở màn 320px, đủ 7 ngôn ngữ.

## 3. Hướng dẫn pha chế rõ hơn

Có người chơi 5★ hỏi cách làm đơn.

- [ ] Đơn đầu tiên: chỉ tay từng bước (chọn nguyên liệu → rót → giao), tái dùng kiểu lớp phủ ở `tutorial_overlay.dart`.
- [ ] Nút "Cách chơi" luôn thấy được trên màn pha theo đơn.

**Xong khi:** một người chưa chơi bao giờ tự làm xong đơn đầu mà không cần hỏi.

## 4. Đã xong, đi kèm bản này

- [x] Bỏ mã quà dành cho reviewer (bản cũ vẫn nhận mã cho tới khi người chơi cập nhật).
- [x] Test chia sẻ ảnh chập chờn: chờ theo điều kiện thay vì chờ cứng 300 ms.
- [x] Boss ngày không trừ lượt quảng cáo (`5ec2e5f`) — Android đã có, iOS nhận ở bản này.

## 5. Phát hành

- [ ] `pubspec.yaml` → `1.0.15+30`; `whatsNewVersion` + chuỗi `whatsNew*` đủ 7 ngôn ngữ.
- [ ] Release notes + `assets/store/whatsnew_1.0.15/` (không emoji, ASC từ chối).
- [ ] Chạy full test + chơi tay trên máy thật: save mới, save cũ, save đã nhượng quyền.
- [ ] iOS: nộp chậm nhất 18/1.
- [ ] Android: tag có chú thích `android-v1.0.15` (nội dung tag = ghi chú bản mới). Workflow đã chạy thử thành công 8/11.
- [ ] Sau khi live 2 tuần: so D1/D7 với bảng ở mục 0.

## Ngoài app — cần quyết định

1. **Repo riêng tư.** Trang web (GitHub Pages), `appcast.xml` và link tải APK đang phụ thuộc repo công khai.
   Cách gọn nhất: tạo repo công khai riêng chỉ chứa `docs/` + Releases, trỏ domain sang, rồi mới khoá repo chính.
   Phải làm trước khi khoá, nếu không trang tải và hộp cập nhật Android hỏng. Bản APK 1.0.14 đọc `bobaempiregame.com/appcast.xml` nên giữ domain là đủ.
2. **Kéo người.** Bài đăng dịp Tết (`PROMO_POSTS.md`), thông báo đẩy cho người chơi cũ khi sự kiện mở.
3. **Android trên Google Play** hay tiếp tục APK tự tải.

## Để bản sau

Lịch lễ hội trống 10/3–8/9/2027 và sau Trung thu; cấp VIP xác nhận phía server; nâng cấp gói phụ thuộc (Firebase bản lớn).
