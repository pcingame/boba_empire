# Boba Empire · Review UI và animation

Ngày 28/12/2026. Phạm vi gồm màn chính, cửa hàng nâng cấp, pha đơn và Match-3. Đã đọc mã hiện tại, đối chiếu ảnh lưu trong dự án và đo bằng Flutter widget test. Ảnh cửa hàng ứng dụng có bố cục cũ. Khi có khác biệt, báo cáo dùng mã hiện tại. Số đo khung hình trên thiết bị thật của đợt 6 được ghi riêng bên dưới. Chưa đo trực tiếp mức sử dụng CPU, GPU hoặc pin.

## Tiến độ sửa theo đợt

Các mô tả và số đo ở phần 1–3 ghi nhận bản trước khi sửa. Mỗi đợt bên dưới có phạm vi riêng để dễ kiểm tra lại.

- [x] Đợt 1 · PK pha đơn (1.1, 1.2). Gọi onServe ngay khi bấm hợp lệ, vẫn giữ 950 ms lắc ly. Đóng đúng bảng lượng và trang pha khi hết giờ. [Mã xử lý](lib/ui/recipe_order_page.dart#L393) · [Test hồi quy](test/ui/recipe_order_ui_test.dart#L236).
- [x] Đợt 2 · Match-3 (1.3). Ghi sao và thưởng ngay, chờ bàn ổn định mới ăn mừng và hiện kết quả. Đã sửa thêm lỗi Chơi lại sau Chơi nốt. [Bàn](lib/ui/match3_board.dart#L462) · [Trang chơi](lib/ui/match3_play_page.dart#L198).
- [x] Đợt 3 · Khách ghé quán (2.3). Dùng chung lịch khách cho mọi mức đồ họa và giữ hồi boa 90 giây. [Lịch khách](lib/ui/widgets/stage_walkers.dart#L112) · [Test nhận boa](test/ui/walker_tip_home_test.dart#L138).
- [x] Đợt 4 · Phản hồi chạm ly (2.1). Neo Xu vào vòng chạm, đặt combo ở mép trên và gộp số cộng bên cạnh ly. [Mã xử lý](lib/ui/home_page.dart#L1406) · [Test bố cục](test/ui/tap_feedback_test.dart).
- [x] Đợt 5 · Chuyển động (2.2). Đồng bộ Tắt, giảm chuyển động, chuyển ứng dụng và mở hộp thoại. [Điều khiển chuyển động](lib/ui/widgets/decorative_motion.dart) · [Test màn chính](test/ui/home_motion_test.dart).
- [x] Đợt 6 · Gợi ý theo gói, tinh chỉnh giao diện và cử chỉ, phản hồi gửi đơn. Đã đo profile và chụp sáu ảnh trên Android.
- [x] Đợt 7 · Chạm nhanh và đổi giai đoạn. Đã sửa và kiểm thử chức năng, cả hai kịch bản đạt p95 dưới 16,67 ms trong lượt đo trên máy 60 Hz.

### Kiểm tra đợt 7

Khi chạm, [hiệu ứng Xu](lib/ui/widgets/tap_coin_burst.dart) được vẽ trong vùng ly, tối đa ba đợt cùng lúc, cách nhau ít nhất 90 ms. Mỗi lần chạm vẫn ghi tiền và combo như trước. Đã giảm bóng đổ ở cửa hàng, tải trước ảnh cảnh khi đủ tiền mở khóa và đổi bảng màu ngay ở cấp ứng dụng. Chuyển sáng/tối hệ thống cũng đổi màu ngay.

Đo lại trên 23129RAA4G ở mức Cao theo [kịch bản đợt 6](integration_test/home_review_test.dart). Mỗi bản có một lượt đo hợp lệ. Kịch bản đổi cảnh gọi trực tiếp `unlockStage()` từ 17 lên 18, chưa tính hiệu ứng ăn mừng của nút mở khóa. Mỗi ô ghi raster p95 tính bằng ms và số khung có build hoặc raster vượt 16,67 ms trên tổng số khung.

| Kịch bản | [Trước đợt 7](review/ui-animation/raster/control.json) | [Bản thử đầu](review/ui-animation/raster/optimized.json) | [Giữ khung ly](review/ui-animation/raster/stable.json) | [Bản cuối](review/ui-animation/raster/sparkle.json) |
|---|---:|---:|---:|---:|
| Đứng yên | 9,72 · 1/1809 | 8,39 · 1/1809 | 8,71 · 3/1809 | 8,96 · 2/1805 |
| Chạm nhanh | 23,58 · 301/1745 | 22,73 · 453/1724 | 12,71 · 7/1686 | 12,19 · 5/1704 |
| Hộp thoại | 8,82 · 3/1808 | 8,55 · 0/1806 | 8,66 · 1/1805 | 8,26 · 1/1806 |
| Đổi cảnh | 23,11 · 15/132 | 21,48 · 16/123 | 19,06 · 12/130 | 10,20 · 4/130 |

Bản thử đầu tăng tỉ lệ khung chậm khi chạm từ 17,2% lên 26,3% với 497 và 492 lần chạm trong 30 giây. [Sáu ảnh sáng và tối](review/ui-animation/raster/) được chụp ở bản thử này.

Bản tiếp theo giữ nguyên khung Lottie trong lúc ly co giãn để tránh tạo ảnh đệm ở nhiều kích thước. Sau khi dừng chạm, ly nhún tiếp. Cảnh cũ nằm dưới ảnh mới trong 500 ms, chỉ ảnh mới tăng độ đậm. [Kiểm thử chuyển động](test/ui/home_motion_test.dart) đã kiểm tra cả hai hành vi. Đạt 451/451 test trong 37 file, phân tích tĩnh 9 file không báo lỗi.

Đo lại sau khi kết nối Android, bản giữ khung ly có 456 lần chạm trong 30 giây và 0,42% khung vượt ngưỡng khi chạm. Khi đổi cảnh, 10/12 khung chậm nằm từ khung 48 trở đi, sau hiệu ứng mờ. Thành tựu giai đoạn 18 tặng 750 Kim Cương và kích hoạt hiệu ứng trên thanh tiền trong 2 giây.

Bản cuối dùng tia sáng khoảng 0,73 giây khi số Kim Cương trên màn chính tăng, giữ nguyên phần thưởng. Chạm 453 lần trong 30 giây, tỉ lệ khung chậm còn 0,29%. Tốc độ chạm thực tế thấp hơn bản đối chứng. Khi đổi cảnh, cả 4 khung chậm đều nằm trong 29 khung đầu, có một khung build 69,23 ms. P95 đạt mục tiêu trong cửa sổ đo 2 giây cộng 200 ms nhận dữ liệu, vẫn có thể khựng lúc bắt đầu. Đã chạy lại 48/48 test liên quan và phân tích tĩnh màn chính sau thay đổi này.

Để phân tích từng khung, thêm `--dart-define=HOME_FRAME_TIMINGS=true` khi chạy bài đo. Hai mảng `tapRaw` và `stageRaw` ghi lần lượt thời gian build, raster và vsyncOverhead theo microgiây cho mỗi khung.

### Kiểm tra đợt 1

Đạt 106/106 test trong `recipe_order_ui_test.dart`, `recipe_order_motion_test.dart` và `arena_recipe_page_test.dart`. Phân tích tĩnh hai file Dart đã sửa không báo lỗi. Hạn trận và thao tác trong test PK dùng chung đồng hồ mô phỏng để thời gian khởi động test không ảnh hưởng kết quả.

Ba test mới trong `test/ui/recipe_order_ui_test.dart` đã tái hiện lỗi trước khi sửa. Hai test bấm Phục vụ liên tiếp khi còn khoảng 500 ms và 1.500 ms, kiểm tra callback chỉ chạy một lần kể cả khi hết giờ giữa lúc lắc. Test còn lại giữ nút rót đến hết giờ và kiểm tra có thể chạm trang trước. Các test này kiểm chứng phía ứng dụng. Việc máy chủ nhận đơn đúng hạn còn phụ thuộc mạng và đồng hồ trận.

### Kiểm tra đợt 2

Đạt 126/126 test Match-3 trong 10 file. [Test nước cuối](test/ui/match3_play_page_test.dart#L125) dùng nước đi hợp lệ ở màn 1, gồm cả trường hợp xóa một lần và liên hoàn. Trước khi sửa, cả hai trường hợp đều có hộp thoại ở 50 ms. Sau khi sửa, sao đã được ghi lúc đó và hộp thoại vẫn chưa hiện khi còn 10 ms ở đợt rơi cuối. Khi bàn ổn định, kết quả hiện một lần.

Đã kiểm tra xoay màn hình giữa lượt, mở lại ván dở, [rời màn khi đang đổi ô](test/ui/match3_pause_test.dart#L108), Chơi nốt và Chơi lại. Lỗi phát hiện thêm là lựa chọn Chơi nốt trước đó khiến Chơi lại giữ nguyên ván đã hết nước. Test với ván hai nước hiện xác nhận số nước đã đi trở về 0. Chưa đánh giá độ mượt trên thiết bị thật.

### Kiểm tra đợt 3

Ở giai đoạn 1–12, dùng khoảng chờ 12–26 giây của mức Vừa cũ cho mọi máy. So với bản trước, khách đến thưa hơn ở Cao và thường hơn ở Thấp. Khi Tắt, Thấp hoặc giảm chuyển động, bong bóng boa và đơn vẫn bấm được ở góc trên trái. Giữ nguyên xác suất, công thức tiền boa và thời gian hồi.

Đạt 132/132 test liên quan. [Test lịch khách](test/ui/stage_walkers_test.dart) so sánh cùng chuỗi ngẫu nhiên trong 120 giây mô phỏng ở bốn mức. Đã kiểm tra đổi mức giữa lượt, bấm hai lần, tạm dừng khi ra nền hoặc mở hộp thoại và tiếp tục đúng thời gian còn lại. Chưa đo mức thay đổi thu nhập thực tế trên thiết bị.

### Kiểm tra đợt 4

Đo lại theo điều kiện ở mục 2.1, bật chuyển động ở mức Cao. Tâm lớp Xu trùng tâm vòng chạm ở cả ba khung. Số đo tính bằng dp, làm tròn đến 0,1 dp.

| Khung | Tâm ly Y | Tâm Xu Y | Độ lệch trước → sau |
|---|---:|---:|---:|
| 320 × 568 | 260,0 | 260,0 | 24,0 → 0,0 |
| 393 × 852 | 308,1 | 308,1 | 117,9 → 0,0 |
| 1024 × 1366 | 375,9 | 375,9 | 307,1 → 0,0 |

Ở 320 × 568 sau hai chạm và 65 ms, chữ combo nằm ở Y 169,7–184,5, phía trên vòng chạm lúc nghỉ (Y 185,3). Mỗi chuỗi dùng một số cộng dồn, đổi bên khi bắt đầu chuỗi mới. Sau 12 chạm nhanh, số hiển thị khớp mức tăng trong ví. Vùng chạm giữ nguyên.

Đạt 88/88 test trong 8 file liên quan, gồm khung 360 × 640 với banner sự kiện, giao diện tối và chữ 1,3×, cùng [thao tác nhận boa khi đang có combo](test/ui/walker_tip_home_test.dart). Các phép đo kiểm tra khung widget, chưa đánh giá từng hạt Xu hoặc độ dễ đọc trên máy thật.

### Kiểm tra đợt 5

Màn chính dừng nhún ly, gỡ Xu đang bay, ẩn combo và số cộng khi tắt hiệu ứng hoặc giảm chuyển động. Chạm vẫn cộng tiền. [Nút gợi ý](lib/ui/home_page.dart#L2441) chỉ nhún một lần trong 220 ms khi chuyển từ thiếu sang đủ Xu. Viền và sao vẫn hiện. Khi mở Cài đặt, nhịp nền của cảnh dừng. Đổi từ Tắt sang Cao trong hộp thoại chỉ cho ly chạy lại sau khi đóng.

Đã thử cả tình huống chuyển thẳng từ paused về resumed mà Flutter không dựng khung nào ở giữa. Trước khi xử lý trường hợp này, nút còn phóng 1,075 lần. Sau sửa, khung đầu khi quay lại đưa tỉ lệ về 1 và dọn hiệu ứng cũ.

Đạt 187/187 test trong 21 file, gồm 7 test mới bật chuyển động thật trong môi trường widget test. Test Cài đặt giả lập tài khoản chưa liên kết. Phân tích tĩnh 9 file của đợt này không báo lỗi. Phân tích toàn dự án còn hai thông báo avoid_print trong server và một cảnh báo unnecessary_cast trong monthly_challenge_controller_test.dart. Chưa đo pin hoặc thời gian dựng khung trên máy thật.

### Kiểm tra đợt 6

- [Nâng cấp](lib/ui/home_page.dart#L1653) dùng chung số cấp và giá cho ngôi sao, nút mua và thu nhập tăng thêm. ×1 và ×10 vẫn gợi ý để tích Xu. MAX ưu tiên gói đủ tiền. Nếu chưa mua được gì, MAX so sánh giá một cấp. Bỏ qua gói vượt trần 1.000 cấp. Không thay luật tự mua. [Test gói](test/ui/buy_mode_chip_test.dart) đặt Trà đen ở cấp 35, Trân châu ở cấp 40. ×1 chọn Trà đen, ×10 chọn Trân châu vì lên 50 được nhân đôi. Thử 0, 15, 6.000 và 600.000 Xu, kiểm tra số cấp thực mua ở MAX.
- Ly có kích thước danh nghĩa 72–88 dp tùy khoảng trống và bóng tiếp xúc. Giữ nguyên vòng nhận chạm. Giảm bóng ba lối tắt và nền đầu trang. [Test đầu trang](test/ui/header_coin_gem_gap_test.dart) đo trực tiếp mép chip sau khi co, kiểm tra số dài, VIP bật/tắt và chữ 1,3× ở bảy ngôn ngữ trên khung rộng 320 dp.
- [Match-3](test/ui/match3_hud_layout_test.dart) giữ hai cột ngang, gom điểm và bàn thành một cụm giữa khung dọc. Khoảng cách từ đáy thẻ tới bàn là 20 dp gồm 4 dp đệm và 16 dp khoảng trống. Thử 320 × 640, 640 × 320, 507 × 1024 và 1024 × 1366. [Test cử chỉ](test/ui/match3_board_test.dart) kéo 10 bước trong 100 ms ở chiều rộng 320, 393 và 560 dp. Vuốt nửa ô hoặc một ô chỉ đổi một lần khi chơi đơn. Kéo chéo 45° không đổi ô. Giữ cách cuộn cũ trong Đấu Trường.
- [Pha đơn](lib/ui/recipe_order_page.dart#L375) hiện trạng thái ngay trên nút trong khi lắc. PK chỉ hiện xác nhận và điểm khi máy chủ trả điểm, kể cả 0. Phản hồi null hiện chưa xác nhận. Không chờ mạng để chuyển đơn. Test dùng phản hồi giả lập, gồm cả trả lời sau khi hết giờ.

### Đo profile Android

Đã chạy 420/420 test trong 35 file và phân tích tĩnh 14 file không có lỗi. [Bài đo](integration_test/home_review_test.dart) chạy trên 23129RAA4G, Android 15, 60 Hz, mức Cao, giai đoạn 17 với cùng dữ liệu giả lập. Dùng mã ứng dụng riêng, loại bỏ hộp thoại cập nhật và bỏ các lần đo có ứng dụng khác che hoặc chạm không trúng ly. Chỉ đưa các thay đổi màn chính của đợt 6 vào bản so sánh để tách khỏi các thay đổi song song trong dự án.

Mỗi ô so sánh [trước đợt 6](review/ui-animation/before.json) → [bản cuối](review/ui-animation/after.json). Mỗi kịch bản kéo dài 30 giây, riêng chuyển giai đoạn 17 lên 18 đo trong 2 giây. Thêm 200 ms cuối để nhận thông tin khung hình. Cột vượt ngưỡng đếm khung có thời gian dựng hoặc raster trên 16,67 ms. RSS là bộ nhớ tiến trình cuối kịch bản.

| Kịch bản | Dựng p95 (ms) | Raster p95 (ms) | Vượt ngưỡng / tổng | RSS (MiB) |
|---|---:|---:|---:|---:|
| Đứng yên | 8,84 → 9,12 | 9,68 → 9,53 | 2/1805 → 1/1807 | 310,9 → 307,7 |
| Chạm liên tục | 7,19 → 7,19 | 21,43 → 22,53 | 284/1765 → 297/1749 | 340,6 → 338,6 |
| Mở hộp thoại | 2,23 → 2,20 | 8,70 → 8,57 | 3/1811 → 2/1807 | 339,2 → 337,4 |
| Đổi giai đoạn | 11,68 → 11,22 | 18,28 → 20,91 | 15/132 → 15/125 | 347,7 → 342,0 |

Bản giữ lại cho phép tối đa ba lớp Xu. Khi chạm nhanh, raster p95 tăng từ 21,43 lên 22,53 ms và tỉ lệ vượt ngưỡng tăng từ 16,1% lên 17,0%. Khi chuyển giai đoạn, raster p95 cũng tăng từ 18,28 lên 20,91 ms. [Thử nghiệm chỉ một lớp Xu](review/ui-animation/one-effect.json) cho kết quả 24,60 ms và 359/1.723 khung vượt ngưỡng khi chạm nên đã bỏ thay đổi này. Số chạm lần lượt là 504 trước đợt 6, 501 với bản giữ lại và 491 với thử nghiệm một lớp. Hai tình huống chạm nhanh và đổi giai đoạn vẫn vượt 16,67 ms ở p95.

Mỗi bản chỉ đo một lượt hợp lệ. Flutter integration test chủ động bơm khung khi giao diện đứng yên nên số khung vượt ngưỡng chỉ dùng so sánh trong bài đo. Chưa đo pin, FPS thực tế khi chơi tự do hoặc máy iOS.

### Ảnh màn chính trên Android

Ảnh chụp ứng dụng ở 393 × 873 dp, độ phân giải xuất 786 × 1746 px, tiếng Anh và có banner sự kiện. Dùng dữ liệu thử để hiện cả ba lối tắt. Ảnh chụp khi đứng yên ở bản giữ lại sau đợt 6.

| Giai đoạn | Sáng | Tối |
|---|---|---|
| 1 | [Xe đẩy](review/ui-animation/stage_1_light.png) | [Xe đẩy](review/ui-animation/stage_1_dark.png) |
| 8 | [Thành phố](review/ui-animation/stage_8_light.png) | [Thành phố](review/ui-animation/stage_8_dark.png) |
| 18 | [Quầy cuối](review/ui-animation/stage_18_light.png) | [Quầy cuối](review/ui-animation/stage_18_dark.png) |

## 1. Những lỗi nên sửa trước khi thay giao diện

### 1.1. PK pha đơn có thể mất lượt gửi khi bật hiệu ứng

[Đồng hồ](lib/ui/recipe_order_page.dart#L271) · [Phục vụ](lib/ui/recipe_order_page.dart#L393) · [Gửi đơn](lib/ui/recipe_order_page.dart#L381)

- Mở một trận giả lập 12 giây, thêm nguyên liệu rồi bấm Phục vụ khoảng 300 ms trước hạn. Thử cùng thao tác khi bật và khi bỏ qua chuyển động.
- Khi bật, giao diện chờ 950 ms để đậy nắp và lắc ly. Màn bị gỡ giữa lúc chờ, kiểm tra mounted làm hàm kết thúc trước khi gọi onServe. Đo được 0 lần gửi. Khi bỏ qua chuyển động, callback chạy ngay 1 lần. Phép thử dừng ở callback phía ứng dụng, chưa kiểm tra phản hồi máy chủ.
- Chốt chỉ số đơn và bản sao nguyên liệu ngay khi bấm hợp lệ. Gửi đúng một lần rồi phát animation riêng. Giữ khóa bấm lặp, giữ quyền quyết định hạn nhận đơn ở máy chủ. Tránh gọi onServe lần hai khi chấm xong.
- Kiểm tra lại với 300 ms và 1.200 ms còn lại, bấm đôi, thoát giữa hiệu ứng, và bấm sau hạn. Cùng thao tác hợp lệ phải tạo cùng số lần gửi ở mọi mức hiệu ứng.

### 1.2. Bảng chọn lượng còn mở sau khi trận kết thúc

[Hết giờ](lib/ui/recipe_order_page.dart#L271) · [Mở bảng](lib/ui/recipe_order_page.dart#L321)

- Mở một nguyên liệu, để bảng chọn lượng hiện đến hết giờ. Widget test thấy 0 RecipeOrderPage nhưng vẫn còn 1 order-amount.
- Bảng chọn lượng là route riêng. Khi hết giờ, đóng đúng bảng của phiên đang chơi rồi đóng trang pha. Không gọi pop hai lần vô điều kiện vì người chơi có thể đã tự đóng bảng.
- Kiểm tra cả lúc đang giữ nút rót, vừa thả và vừa kéo bảng xuống. Sau khi hết giờ phải về đúng trang trước, không còn bảng, không gửi thêm đơn.

### 1.3. Bảng kết quả Match-3 che nước cuối

[Điều kiện kết thúc](lib/ui/match3_play_page.dart#L75) · [Phát nước đi](lib/ui/match3_board.dart#L254)

- Cho màn 1 còn đúng một nước, thực hiện nước hợp lệ. Sau 50 ms đã tìm thấy AlertDialog trong cây widget. Nước thử có 3 trạng thái. Chuỗi chờ danh định dài 610 ms gồm đổi 200, xóa 170, tạo ô 20 và rơi 220 ms. Mỗi đợt liên hoàn thêm khoảng 410 ms.
- Giữ việc ghi kết quả độc lập với hình ảnh. Bàn báo hoàn tất theo moveId để trang mở kết quả và phát hiệu ứng ăn mừng. Tránh hẹn giờ cố định vì số đợt liên hoàn thay đổi.
- Kiểm tra nước cuối một đợt và nhiều đợt, chơi tiếp sau khi đạt mục tiêu, rời màn giữa chừng, ván tải lại không có chuỗi hình. Chỉ hiện một hộp thoại và ghi thưởng đúng một lần.

## 2. Màn chính và điều khiển chuyển động

### 2.1. Phản hồi bấm ly lệch vị trí và có thể bị che

[Phát Xu](lib/ui/home_page.dart#L1406) · [Thứ tự vẽ](lib/ui/home_page.dart#L1434) · [Vị trí mặc định](lib/ui/widgets/one_shot_lottie.dart#L108)

Đo ở giai đoạn 1, tiếng Việt, khoảng chừa phía trên 24 dp, tỉ lệ điểm ảnh 3. Tọa độ tính từ cạnh trên. Cột cuối đo độ lệch giữa tâm lớp hiệu ứng mặc định và tâm vòng chạm, không đo từng hạt trong file Lottie.

| Khung (dp) | Tâm ly Y | Tâm màn Y | Độ lệch xuống |
|---|---:|---:|---:|
| 320 × 568 | 260 | 284 | 24 dp |
| 393 × 852 | 308 | 426 | 118 dp |
| 1024 × 1366 | 376 | 683 | 307 dp |

- Ở 320 × 568 sau hai chạm và 65 ms, khung combo nằm từ y≈197 đến 226, khung ly từ y≈193 đến 327. Ly được vẽ sau combo. Phần giữa dòng chữ có nguy cơ bị che. Độ che chính xác còn tùy font và hình tròn.
- Dùng effectCenterOf trên chính vòng chạm, tránh lấy tâm toàn vùng cảnh. Vẽ số và combo phía trên ly trong IgnorePointer. Chừa một dải cho combo ở mép trên, đưa số cộng sang hai bên và gộp khi chạm nhanh. Không thay vùng nhận chạm.
- Kiểm tra thêm khi có banner, cỡ chữ lớn, giao diện tối, khách có bong bóng đi qua và khi chạm liên tục. Tâm lớp hiệu ứng nên cách tâm ly dưới 4 dp.

### 2.2. Tắt hiệu ứng chưa có tác dụng nhất quán

[Ly](lib/ui/home_page.dart#L1388) · [Widget ly được giữ lại](lib/ui/home_page.dart#L1430) · [Nút gợi ý](lib/ui/home_page.dart#L2441) · [Nhịp nền](lib/ui/widgets/ambient_ticker.dart#L33)

- Khởi động với hiệu ứng Tắt, chạm hai lần. Vẫn có 2 số bay, combo và ly co từ 172 xuống khoảng 155 dp ở 65 ms trên khung 393 × 852. Chuyển sang Cao và chờ 2 giây, IdleMascot.animate vẫn false trong phép thử đổi mức trực tiếp.
- Chiều ngược lại, khởi động ở Cao với 10.000 Xu, mở hộp thoại rồi chuyển sang Tắt. Tỉ lệ nút gợi ý sau lớp phủ vẫn đổi từ 1,005 lên 1,075 trong 300 ms. Đây là chuyển động đo được, chưa suy ra mức tiêu thụ pin.
- Cho phần động lắng nghe thay đổi mức hiệu ứng và tùy chọn giảm chuyển động của hệ điều hành. Khi tắt, dừng controller và trả scale về 1. Giữ số cộng tĩnh ngắn hạn nếu cần. Khi bật lại, chỉ khởi động phần đang hiển thị. Nút đáng mua chỉ cần nhún một lần khi vừa đủ Xu, sau đó giữ viền và sao.
- Kiểm tra đổi mức qua màn Cài đặt thật, mở và đóng hộp thoại, ra nền rồi quay lại. Các phép thử tạm đổi trực tiếp giá trị chất lượng để tách hành vi widget khỏi điều hướng.

### 2.3. Mức đồ họa làm thay đổi cơ hội tương tác với khách

[Lịch khách](lib/ui/widgets/stage_walkers.dart#L140) · [Điều kiện chạy](lib/ui/widgets/stage_walkers.dart#L236) · [Boa](lib/state/game_controller.dart#L955)

Đọc từ mã. Ở giai đoạn 1–12, thời gian chờ giữa các lượt đi là 6–14 giây ở Cao, 12–26 ở Vừa, 45–70 ở Thấp. Khi tắt hoặc giảm chuyển động, phần tạo bong bóng boa và gọi món cũng dừng. Boa còn có hồi chiêu 90 giây và xác suất riêng nên không thể suy thẳng ra mức chênh lệch thu nhập.

Đề xuất tách lịch cơ hội khỏi hoạt ảnh. Dùng cùng quy tắc tạo và hết hạn cho mọi mức, thay nhân vật đi bộ bằng biểu tượng khách đứng yên khi cần. Kiểm tra cùng đồng hồ và chuỗi ngẫu nhiên, đổi mức giữa lượt không làm mất hoặc nhân đôi cơ hội.

## 3. Cải thiện giao diện sau khi sửa lỗi

| Khu vực | Thay đổi nên thử | Cách đánh giá |
|---|---|---|
| Ly và quầy | Giữ vùng chạm, giảm độ đậm nền tròn, tăng hình ly từ 72 lên khoảng 88 dp nếu đủ chỗ, thêm bóng tiếp xúc với mặt quầy. | Người mới nhìn ra chỗ pha, vẫn thấy quầy ở 320 × 568, chữ không bị co quá nhỏ. |
| Đầu trang | Giữ ba lối tắt hiện có, giảm bóng và độ tương phản của nút phụ. Ưu tiên số Xu và thu nhập mỗi giây. | Kiểm tra số rất dài và chữ 1,3× ở cả bảy ngôn ngữ. |
| Nâng cấp | Sao đang tính theo hiệu quả một cấp, nút có thể mua ×10 hoặc MAX. Tính theo gói đang hiển thị hoặc ghi rõ ý nghĩa sao. | So sánh gain/cost của các gói đi qua mốc nhân. Kiểm tra cả khi chưa đủ Xu. |
| Match-3 | Trong khung dọc cao, đặt điểm và số nước gần bàn hơn. Thử khoảng cách 16–24 dp. Giữ bố cục ngang hai cột. | Kiểm tra iPad dọc, cửa sổ chia đôi và màn hẹp. |
| Cử chỉ Match-3 | Trong phép kéo 10 bước kéo dài 100 ms, nửa ô chưa đổi, một ô đổi đúng một lần ở cả ba chiều rộng thử. | Nếu muốn nhận vuốt ngắn, tính từ điểm đặt tay và thử lại cả thao tác chạm chọn, kéo chéo và cuộn. |
| Phản hồi pha đơn | Giữ chuyển động đậy nắp và lắc ly. Cho thấy trạng thái đã tiếp nhận ngay khi nhấn. | Không trừ thời gian người chơi vì hiệu ứng. Phân biệt đang gửi và máy chủ đã xác nhận. |

Tham chiếu [gợi ý mua](lib/ui/home_page.dart#L1671), [gói thực tế](lib/ui/home_page.dart#L2473), [cử chỉ](lib/ui/match3_board.dart#L698) và [bố cục bàn](lib/ui/match3_play_page.dart#L153).

## 4. Kiểm chứng trước khi phát hành

- Chạy lại các tình huống trên với chuyển động bật thật sự. [Cấu hình test](test/flutter_test_config.dart#L15) mặc định vô hiệu hóa chuyển động mascot và làm reduceMotion trả về true.
- Trên thiết bị thật, dùng profile mode, so sánh cùng thiết bị và cùng dữ liệu trước và sau thay đổi. Đo riêng 30 giây đứng yên, 30 giây chạm nhanh, 30 giây mở hộp thoại và một lần đổi giai đoạn. Ghi thời gian dựng, raster p95, số khung trễ và bộ nhớ.
- Chụp lại màn chính giai đoạn 1, 8 và 18, chế độ sáng và tối, trước khi quyết định thay toàn bộ icon hoặc vẽ lại cảnh.
