/// Mở dần các mục trên màn chính cho NGƯỜI MỚI. Số liệu 2026-12: 63% máy mới không qua nổi giai đoạn 1, trong khi màn chính
/// bày đủ mọi mục từ giây đầu. Mục chưa tới lượt thì ẩn hẳn; mới mở thì có chấm tới lần bấm đầu tiên.
///
/// Người đã có ván từ trước bản này KHÔNG bị ẩn gì (xem [progressiveUiProvider]).
library;

import 'dart:async';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/balance.dart';
import '../data/game_storage.dart';
import 'game_providers.dart';

enum GatedFeature {
  /// Nhiệm vụ & Quà.
  daily(2),

  /// Trò chơi: Chi nhánh, Trân Châu Rơi, Pha chế.
  games(2),

  /// Sưu tập + tin Chợ.
  collection(3),

  /// Quán của tôi (trong menu Trò chơi).
  myShop(3),
  prestige(3),

  /// Hai mục sau phần lớn cần liên kết email.
  compete(4),
  community(4);

  const GatedFeature(this.minStage);
  final int minStage;
}

/// Nhượng quyền / Kỷ Nguyên đưa giai đoạn về 1, nên ai đã từng làm thì luôn mở hết.
bool featureUnlocked(GatedFeature f, {required int stage, required double prestigeStars, required int ascensionCount}) =>
    stage >= f.minStage || prestigeStars > 0 || ascensionCount > 0;

/// Test tắt sẵn (flutter_test_config) để các test cũ thấy đủ nút ở ván mới.
@visibleForTesting
bool debugProgressiveUi = true;

const progressiveUiKey = 'progressive_ui';
const featuresSeenKey = 'features_seen';

/// Máy này có theo lối mở dần không: chỉ khi bắt đầu từ ván mới tinh. Quyết định một lần ở lần mở app đầu tiên rồi ghi lại.
final progressiveUiProvider = Provider<bool>((ref) {
  if (!debugProgressiveUi || Balance.progressiveUi < 1) return false;
  final prefs = ref.watch(sharedPreferencesProvider);
  if (prefs.getBool(progressiveUiKey) == true) return true;
  if (prefs.containsKey(GameStorage.saveKey)) return false;
  unawaited(prefs.setBool(progressiveUiKey, true));
  return true;
});

final featureVisibleProvider = Provider.family<bool, GatedFeature>((ref, f) =>
    !ref.watch(progressiveUiProvider) ||
    ref.watch(gameControllerProvider.select((s) => featureUnlocked(f,
        stage: s.stage, prestigeStars: s.prestigeStars, ascensionCount: s.ascensionCount))));

/// Các mục người chơi đã bấm vào ít nhất một lần (để tắt chấm "mới").
final featuresSeenProvider = NotifierProvider<FeaturesSeen, Set<String>>(FeaturesSeen.new);

class FeaturesSeen extends Notifier<Set<String>> {
  @override
  Set<String> build() => {...?ref.watch(sharedPreferencesProvider).getStringList(featuresSeenKey)};

  void mark(GatedFeature f) => markId(f.name);

  void markId(String id) {
    if (state.contains(id)) return;
    state = {...state, id};
    unawaited(ref.read(sharedPreferencesProvider).setStringList(featuresSeenKey, state.toList()));
  }
}
