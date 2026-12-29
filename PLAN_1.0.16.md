# Plan 1.0.16 — "Có người vào, vào rồi ở lại" (soạn 2026-12-29)

**Mục tiêu:** (1) người nước ngoài tìm và nhận ra được game trên App Store; (2) người đã qua GĐ2 không bị kẹt ở GĐ3–4.
**Không làm:** hệ thống mới, tiền tệ mới, tính năng Hội/PvP mới.

**Mốc:**
- Khoảng 2 tuần sau khi 1.0.15 lên store: xem số liệu, chốt phạm vi (mục 0).
- Nộp App Store chậm nhất **22/2/2027**, live trước **10/3** (lúc sự kiện 8/3 hết và lịch lễ hội bắt đầu trống).
- Trễ thì cắt mục 5, rồi mục 4. Giữ mục 1, 2 và 3.

---

## 0. Chờ số liệu 1.0.15 rồi mới chốt

Chạy `select admin_metrics(90);`. So nhóm người mới của các tuần sau khi 1.0.15 live với các tuần trước.

| Kết quả | Làm gì |
|---|---|
| Tỉ lệ qua GĐ2 tăng rõ | Đúng hướng: làm mục 1–5 như dưới |
| Qua GĐ2 tăng nhưng tỉ lệ quay lại hôm sau không tăng | Ưu tiên mục 3 và 4, bỏ mục 5 nếu cần |
| Không tăng gì | Dừng chỉnh giá. Dùng số của mục 2 tìm chỗ rơi trong phút đầu, rồi mới sửa |

Người mới mỗi tuần hiện ít, nên chênh vài điểm % chưa nói lên gì. Chỉ kết luận khi chênh lớn.

## 1. Trang App Store cho người nước ngoài — ưu tiên số 1

**Hiện tại (kiểm tra 29/12):**
- Tên app là "Đế Chế Trà Sữa" ở **cả 10 nước đã xem** (Mỹ, Anh, Brazil, Thái, Hàn…). Tên "Boba Empire: Idle Tycoon" đã soạn sẵn nhưng chưa điền.
- Tìm "boba idle" ở App Store Mỹ: game không có trong 50 kết quả đầu.
- Từ khoá trang Brazil và Portugal vẫn là tiếng Việt ("trà sữa, kinh doanh…").
- Chưa có mục tiếng Tây Ban Nha: Tây Ban Nha và Mexico thấy mô tả **tiếng Việt**. Trang Portugal lại đang viết tiếng Tây Ban Nha.
- Promotional Text tiếng Việt đang trống. Chưa có mục English (U.S.), mới có English (U.K.).

**Việc cần làm** (chữ có sẵn trong `STORE_LISTING.md`):
- [ ] Tên + phụ đề theo từng ngôn ngữ. Nếu tên đã có người dùng thì chọn tên khác gần nhất.
- [ ] Từ khoá đúng ngôn ngữ, đủ mọi mục.
- [ ] Thêm English (U.S.), Spanish (Mexico), Spanish (Spain). Sửa Portuguese (Portugal) về tiếng Bồ Đào Nha.
- [ ] Rà mô tả: số chương, số ngôn ngữ, số phụ kiện cho khớp game hiện tại.
- [ ] Promotional Text: đổi được bất cứ lúc nào, không cần chờ bản mới.
- [ ] Ảnh store: ảnh đầu tiên là màn chính đang chạm pha trà; thêm bộ tiếng Hàn (chưa có).

Tên, phụ đề và từ khoá chỉ sửa được khi có phiên bản mới chưa gửi duyệt → xem quyết định 1.

**Xong khi:** mở trang store ở Mỹ, Brazil, Mexico, Thái, Hàn đều thấy tên và mô tả đúng tiếng.

## 2. Đo được phút đầu tiên

**Hiện tại:** từ lúc mở app tới lúc lên GĐ2 không có sự kiện nào, nên biết người mới bỏ ở GĐ1 nhưng không biết bỏ ở bước nào. `session_start` cũng không ghi phiên bản và nền tảng, nên không tách được 1.0.15 với 1.0.16, hay iOS với Android.

- [ ] Thêm phiên bản + nền tảng vào `session_start` và `stage_reached`.
- [ ] Ba sự kiện, mỗi máy ghi một lần: chạm cốc lần đầu, mua nâng cấp lần đầu, xong/bỏ qua hướng dẫn.
- [ ] Thêm `prestige` lần đầu ở giai đoạn nào (để kiểm chứng mục 3).
- [ ] `admin_metrics`: tách theo phiên bản, thêm phễu phút đầu. User chạy lại SQL.
- [ ] **Hoãn hộp xin quyền quảng cáo/theo dõi** với người chơi mới tới khi lên GĐ2. Hiện `main.dart` gọi ngay lúc mở app, nên hộp này có thể là thứ đầu tiên người mới thấy. Chưa khởi tạo quảng cáo thì chưa tải quảng cáo nào, thứ tự xin phép trước vẫn giữ. Người chơi cũ giữ nguyên.

**Xong khi:** save mới không thấy hộp quyền nào trước GĐ2; quảng cáo có thưởng vẫn chạy sau đó; test cho cả save cũ lẫn mới.

## 3. Gỡ chỗ kẹt GĐ3 → GĐ5

**Mô phỏng** (chạm 1 lần/giây, luôn mua món lời nhất, không tính offline/quảng cáo/💎):

| Chặng | Không Nhượng quyền | Có Nhượng quyền |
|---|---|---|
| Tới GĐ2 | 2 phút | 2 phút |
| Tới GĐ3 | 10 phút | 10 phút |
| Tới GĐ4 (giá hiện tại 50 triệu) | **160 phút** | **88–93 phút** |
| Tới GĐ4 (nếu giá 10 triệu) | 66 phút | 47–62 phút |
| Tới GĐ4 (nếu giá 5 triệu) | 39 phút | 39–45 phút |
| Tới GĐ5 (giá hiện tại) | **khoảng 19 giờ** | khoảng 2 giờ 15 phút |

Hai kết luận:
1. GĐ3 → GĐ4 đột ngột dài gấp hơn 10 lần chặng trước.
2. Ai không biết dùng Nhượng quyền thì gần như đứng yên ở GĐ4.

- [ ] Giá mở GĐ4 50 triệu → **10 triệu**, thêm nút vặn Remote Config `stage4UnlockCost` như GĐ2/GĐ3.
- [ ] Gợi ý Nhượng quyền lần đầu: khi đang ở GĐ3+, chưa từng Nhượng quyền và đủ Sao để thu nhập tăng rõ, hiện một dòng nói rõ **được gì** (+X% thu nhập vĩnh viễn) và **mất gì** (tiền, cấp, giai đoạn). Mỗi máy nhắc một lần, không ép.
- [ ] Rà nhiệm vụ và cốt truyện quanh GĐ3–4 cho khớp giá mới (bài học 1.0.15: mốc nhiệm vụ cũ kéo người chơi chậm lại).

**Xong khi:** mô phỏng tới GĐ4 trong khoảng 45–70 phút dù có hay không Nhượng quyền; test cho điều kiện gợi ý.

## 4. Thẻ "Việc nên làm" (chuyển từ 1.0.15)

- [ ] Một dòng trên màn chính, hiện **một** việc đáng làm nhất, bấm là tới đúng chỗ. Hết việc thì ẩn.
- [ ] Thứ tự: quà sắp mất → quà nhận ngay → Nhượng quyền lần đầu (mục 3) → chi nhánh chờ thu → việc hằng ngày.
- [ ] Chỉ đọc provider có sẵn (`branchReadyProvider`, `guildAlertProvider`, `lbRewardAlertProvider`, `dailyClaimableCount`). Không gọi mạng thêm.
- [ ] Dùng chung hàng với thanh nhiệm vụ (`_QuestBar`), không gợi ý mục chưa mở (`feature_gate.dart`).

**Xong khi:** test thứ tự ưu tiên; `home_layout_budget_test` vẫn xanh ở 320px, đủ 7 ngôn ngữ.

## 5. Lịch lễ hội 10/3 → 8/9/2027

Hệ thống lễ hội đã có, chỉ thêm dữ liệu: 4 món/dịp và tên dịch 7 ngôn ngữ. Đề xuất 3 dịp:

| Dịp | Ngày (dự kiến) | Hợp với ai |
|---|---|---|
| Té nước Songkran | 10/4 – 18/4 | Thái Lan |
| Ngày Trà Sữa | 28/4 – 5/5 | Mọi nước, đúng chủ đề game |
| Lễ hội mùa hè | 1/7 – 11/7 | Mọi nước |

- [ ] Thêm 3 `Festival` + tên dịp và tên món.
- [ ] Kiểm tra bảng xếp hạng sự kiện phía server có cần khai báo dịp mới không.
- [ ] Để bản sau: Halloween, Giáng sinh 2027 lặp lại. Cần quyết định món cũ hay món mới.

## 6. Việc nhỏ đi kèm

- [ ] APK Android 85 MB: bỏ phần x86_64 (chủ yếu cho máy ảo) là bớt khoảng 27 MB. Sửa một dòng trong workflow: `--target-platform android-arm,android-arm64`.

## 7. Phát hành

- [ ] `1.0.16+31`, "Có gì mới" 7 ngôn ngữ, ghi chú App Review.
- [ ] Full test + thử máy thật: save mới, save cũ, save đang ở GĐ3 chưa Nhượng quyền.
- [ ] iOS nộp chậm nhất 22/2. Android: tag `android-v1.0.16` (workflow tự làm hết, đã chạy tốt ở 1.0.15).

---

## Cần user quyết định

1. ~~Tách làm hai bản?~~ **Đã chốt 29/12: gộp hết vào 1.0.16.**
2. **Kéo người.** Tối ưu store chỉ giúp người đang tìm. Muốn có thêm người chơi thì vẫn cần đăng bài dịp Tết (`PROMO_POSTS.md`, phần Android trong đó đã cũ).
3. **Repo công khai** vẫn để lộ code và plan (đã nêu ở 1.0.15).

## Việc có hạn, ngoài bản này

- Câu hỏi độ tuổi của Apple: trả lời trước **15/1/2027**.
- Tết trong game mở 30/1: đăng bài trước vài ngày.

## Để bản sau

Nội dung cho người đã chơi hết GĐ18; cấp VIP xác nhận phía server; nâng Flutter/Firebase bản lớn (phải thử lại lỗi emoji trống trên Android).
