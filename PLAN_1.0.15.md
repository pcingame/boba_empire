# Plan 1.0.15 — "Dễ vào hơn" (soạn 2026-12-28)

**Mục tiêu:** người mới không bị ngợp, người cũ có lý do quay lại dịp Tết.
**Không làm:** hệ thống mới, tiền tệ mới, nội dung mới.

**Mốc:** nộp App Store chậm nhất **18/1/2027**, live trước khi sự kiện Tết trong game mở (30/1). Tết 6/2.
Trễ mốc thì cắt mục 3, rồi mục 2. Giữ mục 0b, 0c và 1.

---

## 0. Số liệu ✅ (90 ngày, xem 2026-12-28)

- Phần lớn người mới dừng ở GĐ1, chưa từng mở được GĐ2. Đây là chỗ rơi lớn nhất, lớn hơn mọi giai đoạn sau cộng lại.
- Tỉ lệ quay lại hôm sau gần như đứng yên qua các bản 1.0.6 → 1.0.14: thêm tính năng không kéo được số này lên.
- Hội, đột kích, phó bản, đấu giá, trao đổi: rất ít người chạm tới. Không đầu tư thêm.
- Nhóm lớn thứ hai còn đáng chú ý là người đã chơi hết GĐ18 rồi nghỉ (để bản sau).
- Trung vị thời lượng phiên KHÔNG dùng được: xem mục 0c.

## 0b. Phiên đầu nhanh hơn — VIỆC CHÍNH của bản này

GĐ1 chỉ có một nguồn thu và cần 2.000 Xu để qua. Mô phỏng người chơi tối ưu, chạm đều tay: khoảng 4–6 phút; người thật lâu hơn.

- [x] Soi nhóm bỏ ở GĐ1: đa số chỉ mở app một lần; khoảng một nửa thoát trước 1 phút, phần lớn còn lại thoát trước 3 phút.
- [x] Cutscene Chương 1 đợi tới khi người mới đã mua nâng cấp đầu tiên và xong/bỏ qua hướng dẫn; vào game là chạm cốc được ngay.
- [x] Giá mở GĐ3 500.000 → 100.000 Xu, nút vặn `stage3UnlockCost` (GĐ2 dài ~13 → ~6,5 phút theo mô phỏng).
- [x] Giảm giá mở GĐ2 2.000 → 300 Xu, nút vặn Remote Config `stage2UnlockCost`.
- [x] Mốc nhiệm vụ đứng trước "mở GĐ2": kiếm 1.000 → 150 Xu, 15 → 8 cấp (mô phỏng: làm theo nhiệm vụ không còn làm chậm việc mở GĐ2).
- [x] Chỉ rõ đích đến: nút mở giai đoạn ở GĐ1 ghi "Còn X Xu nữa là mở Kiosk…", câu cuối của hướng dẫn cũng nhắc.

**Xong khi:** mô phỏng cho thấy tới GĐ2 trong khoảng 1–2,5 phút (trước là 4–6,5 phút). Đo lại sau 2 tuần: tỉ lệ qua GĐ2 và D1.

## 0c. Sửa đo đạc

- [x] `endSession()` chạy ở cả `hidden` lẫn `paused`, và `hidden` còn bắn lần nữa khi quay lại app → một phiên ghi thành 2–3 dòng, có dòng gần 0 giây, có dòng là thời gian ở nền.
- [x] `purchase_delivered` ghi cả lúc khôi phục giao dịch mỗi lần mở app → chỉ ghi khi mua mới.
- [x] Cùng gốc, ảnh hưởng người chơi: `hidden` lúc quay lại app lưu ván trước khi tính offline → có thể mất tiền offline và quà trở lại (khi app chưa bị tắt hẳn).

Số `session_end` / `purchase_delivered` trước 1.0.15 không so được với sau.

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

Mốc đã chốt theo số liệu: GĐ1 phải thật gọn vì đó là nơi mất nhiều người nhất.

- [x] Hàm thuần `featureUnlocked(...)` trong `lib/state/feature_gate.dart`, dùng chung cho thanh dưới, chip, menu Trò chơi.
- [x] Mục chưa mở: ẩn hẳn, không để ổ khoá xám. Mục mới mở: chấm "mới" cho tới lần bấm đầu.
- [x] Tắt được cả cơ chế qua Remote Config (`progressiveUi` = 0). Từng mốc giai đoạn thì cố định trong code.
- [x] Rà các lối vào khác: banner Chợ đợi GĐ3, banner dịp lễ đợi GĐ2; nhiệm vụ ngày chỉ dùng mục đã mở ở GĐ2. Nhiệm vụ tuần loại Nhượng quyền/Chợ có thể hiện ở GĐ2 (còn cả tuần để tới GĐ3, giữ nguyên).
- [x] Người có save trước bản này: không ẩn gì (`progressive_ui` chỉ bật khi máy chưa có save).
- [x] Mời bật thông báo sau khi mở GĐ2; xin đánh giá App Store sau Nhượng quyền (mỗi thứ một lần).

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

- [x] Đơn đầu tiên: chỉ từng bước (chọn nguyên liệu → rót → sửa nếu sai → giao) bằng dòng 👉 ở bảng đáy và viền sáng quanh món cần chạm; thay hộp chữ 8 dòng tự bật lần đầu.
- [x] Nút "Cách chơi" (?) luôn có trên thanh tiêu đề (đã có sẵn; trận PK thì không).

**Xong khi:** một người chưa chơi bao giờ tự làm xong đơn đầu mà không cần hỏi.

## 4. Đã xong, đi kèm bản này

- [x] Bỏ mã quà dành cho reviewer (bản cũ vẫn nhận mã cho tới khi người chơi cập nhật).
- [x] Test chia sẻ ảnh chập chờn: chờ theo điều kiện thay vì chờ cứng 300 ms.
- [x] Boss ngày không trừ lượt quảng cáo (`5ec2e5f`) — Android đã có, iOS nhận ở bản này.

## 5. Phát hành

- [x] `pubspec.yaml` → `1.0.15+30`; `whatsNewVersion` + chuỗi `whatsNew*` đủ 7 ngôn ngữ.
- [x] Release notes + `APP_REVIEW_NOTES_1.0.15.md` + `assets/store/whatsnew_1.0.15/` (không emoji, ASC từ chối).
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
