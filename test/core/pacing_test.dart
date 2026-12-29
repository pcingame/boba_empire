// Nhịp đầu game: người chạm 1 lần/giây, luôn mua món lời nhất, KHÔNG biết Nhượng quyền vẫn phải tới GĐ4 trong một buổi.
import 'package:boba_empire/core/balance.dart';
import 'package:boba_empire/core/economy.dart';
import 'package:boba_empire/core/models.dart';
import 'package:boba_empire/core/simulation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('tới GĐ2 ≤ 3 phút, GĐ3 ≤ 15 phút, GĐ4 ≤ 75 phút', () {
    final s = GameState.newGame(nowMillis: 0);
    final reached = <int, double>{};
    for (var t = 1; t <= 2 * 3600 && s.stage < 4; t++) {
      tick(s, 1);
      tap(s);
      if (unlockNextStage(s)) {
        reached[s.stage] = t / 60;
        continue;
      }
      final perSecond =
          effectiveIncomePerSecond(s, Balance.generators, bonusPerStar: Balance.bonusPerStar) + tapGain(s);
      // Sắp đủ tiền mở giai đoạn (≤ 1 phút) thì để dành.
      if (s.money + perSecond * 60 >= Balance.nextStageConfig(s.stage)!.unlockCost) continue;
      for (var id = bestBuyGeneratorId(s); id != null && buyUpgrade(s, id); id = bestBuyGeneratorId(s)) {}
    }
    expect(reached[2], lessThanOrEqualTo(3));
    expect(reached[3], lessThanOrEqualTo(15));
    expect(reached[4], lessThanOrEqualTo(75));
  });
}
