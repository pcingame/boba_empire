/// Mã quà tặng — bù đắp thủ công (VD mã xin lỗi sau sự cố crash). Thuần dữ
/// liệu + hàm thuần, giống các module core/ khác. Mã nằm trong app nên ai cũng
/// đọc được: đừng đặt mã mở tính năng trả phí ở đây.
library;

import 'models.dart';
import 'simulation.dart' show grantGems;

/// code (đã chuẩn hoá UPPERCASE, trim) -> số 💎. Thêm mã mới ở đây khi
/// cần gửi quà đợt sau — không cần đổi UI/controller.
const Map<String, double> redeemCodes = {
  'XINLOI2026': 1000,
};

enum RedeemStatus { success, alreadyClaimed, invalid }

/// Áp [rawCode] vào [state]. Thuần — không lưu, bên gọi (GameController) tự
/// `saveNow()` khi status == success.
({RedeemStatus status, double gems}) applyRedeemCode(
  GameState state,
  String rawCode,
) {
  final code = rawCode.trim().toUpperCase();
  final gems = redeemCodes[code];
  if (gems == null) return (status: RedeemStatus.invalid, gems: 0);
  if (state.redeemedCodes.contains(code)) {
    return (status: RedeemStatus.alreadyClaimed, gems: 0);
  }
  grantGems(state, gems);
  state.redeemedCodes.add(code);
  return (status: RedeemStatus.success, gems: gems);
}
