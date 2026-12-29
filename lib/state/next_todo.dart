/// "Việc nên làm": MỘT việc đáng làm nhất lúc này, hiện ở thanh nhiệm vụ của màn chính (xem _QuestBar). Chỉ gom các tín hiệu
/// có sẵn (chấm đỏ), không gọi mạng và không gợi ý mục người chơi chưa mở.
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/balance.dart';
import '../leaderboard/lb_rewards.dart';
import 'feature_gate.dart';
import 'game_providers.dart';

/// Thứ tự khai báo = thứ tự ưu tiên: quà có hạn trước, việc lặp lại sau.
enum Todo { lbReward, daily, prestige, branch }

/// Đánh dấu trong [featuresSeenProvider]: đã bấm lời nhắc Nhượng quyền lần đầu (chỉ nhắc tới lần bấm đó).
const prestigeNudgeId = 'prestigeNudge';

/// Nhượng quyền lần đầu đáng làm khi thu nhập vĩnh viễn tăng ít nhất gấp đôi. Mô phỏng 2026-12: không Nhượng quyền thì
/// GĐ5 mất ~19 giờ, có thì ~2 giờ.
bool firstPrestigeWorthIt({
  required int stage,
  required double prestigeStars,
  required int ascensionCount,
  required double starsAvailable,
}) =>
    stage >= 3 && prestigeStars == 0 && ascensionCount == 0 && starsAvailable * Balance.bonusPerStar >= 1;

final nextTodoProvider = Provider<Todo?>((ref) {
  bool open(GatedFeature f) => ref.watch(featureVisibleProvider(f));
  if (open(GatedFeature.compete) && ref.watch(lbRewardAlertProvider)) return Todo.lbReward;
  if (open(GatedFeature.daily) &&
      ref.watch(gameControllerProvider.select((s) => s.dailyClaimableCount > 0 || s.newAchievements.isNotEmpty))) {
    return Todo.daily;
  }
  if (!ref.watch(featuresSeenProvider).contains(prestigeNudgeId) &&
      ref.watch(gameControllerProvider.select((s) => firstPrestigeWorthIt(
          stage: s.stage,
          prestigeStars: s.prestigeStars,
          ascensionCount: s.ascensionCount,
          starsAvailable: s.prestigeStarsAvailable)))) {
    return Todo.prestige;
  }
  if (open(GatedFeature.games) && ref.watch(branchReadyProvider)) return Todo.branch;
  return null;
});
