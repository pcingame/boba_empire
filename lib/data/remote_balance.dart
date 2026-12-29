/// Ghi đè vài nút vặn cân bằng bằng Firebase Remote Config, để tune game mà
/// KHÔNG phải nộp bản mới lên store (chờ duyệt iOS vài ngày là quá chậm cho
/// một vòng tune số).
///
/// Tên key trên console = đúng tên field trong [Balance], khỏi phải tra bảng.
/// Mỗi nút có khoảng hợp lệ: gõ nhầm trên console (số 0, số âm, thừa chữ số)
/// sẽ bị BỎ QUA chứ không phá save người chơi — `milestoneStep = 0` chẳng hạn
/// là chia cho 0 trong `economy.dart` → Infinity/NaN, đúng lớp bug đã từng làm
/// Xu âm.
library;

import 'dart:convert';
import 'dart:developer' as developer;

import 'package:flutter/foundation.dart' show visibleForTesting;

import 'package:firebase_remote_config/firebase_remote_config.dart';

import '../core/balance.dart';
import '../core/models.dart' show StageConfig;

/// Một nút vặn: đọc giá trị hiện tại, ghi giá trị mới, và khoảng hợp lệ.
typedef _Knob = ({
  double Function() read,
  void Function(double v) write,
  double min,
  double max,
});

class RemoteBalance {
  const RemoteBalance._();

  static final Map<String, _Knob> _knobs = {
    // Giá mở GĐ2 — quyết định phiên đầu dài bao lâu (300 ≈ 1–2,5 phút).
    'stage2UnlockCost': (
      read: () => Balance.stages[1].unlockCost,
      write: (v) => Balance.stages[1] =
          StageConfig(stage: 2, name: Balance.stages[1].name, unlockCost: v),
      min: 50,
      max: 100000,
    ),
    'stage3UnlockCost': (
      read: () => Balance.stages[2].unlockCost,
      write: (v) => Balance.stages[2] =
          StageConfig(stage: 3, name: Balance.stages[2].name, unlockCost: v),
      min: 1000,
      max: 1e7,
    ),
    'stage4UnlockCost': (
      read: () => Balance.stages[3].unlockCost,
      write: (v) => Balance.stages[3] =
          StageConfig(stage: 4, name: Balance.stages[3].name, unlockCost: v),
      min: 100000,
      max: 1e9,
    ),
    'progressiveUi': (
      read: () => Balance.progressiveUi,
      write: (v) => Balance.progressiveUi = v,
      min: 0,
      max: 1,
    ),
    // Kinh tế lõi — xem GAME_DESIGN §5 trước khi vặn.
    'bonusPerStar': (
      read: () => Balance.bonusPerStar,
      write: (v) => Balance.bonusPerStar = v,
      min: 0.0001,
      max: 1,
    ),
    'prestigeK': (
      read: () => Balance.prestigeK,
      write: (v) => Balance.prestigeK = v,
      // Trần 0.05: trigger chống gian lận của bảng xếp hạng
      // (leaderboard_schema.sql) chặn sao > floor(0.05·√lifetime). Vặn cao hơn
      // là mọi người chơi bị server từ chối.
      min: 0.001,
      max: 0.05,
    ),
    'milestoneStep': (
      read: () => Balance.milestoneStep.toDouble(),
      write: (v) => Balance.milestoneStep = v.round(),
      min: 5,
      max: 500,
    ),
    'milestoneFactor': (
      read: () => Balance.milestoneFactor,
      write: (v) => Balance.milestoneFactor = v,
      min: 1.1,
      max: 5,
    ),
    'milestoneGlobalBonus': (
      read: () => Balance.milestoneGlobalBonus,
      write: (v) => Balance.milestoneGlobalBonus = v,
      min: 0,
      max: 1,
    ),
    // Giữ chân / nhịp quay lại.
    'maxOfflineSeconds': (
      read: () => Balance.maxOfflineSeconds.toDouble(),
      write: (v) => Balance.maxOfflineSeconds = v.round(),
      min: 60 * 30,
      max: 7 * 24 * 60 * 60,
    ),
    'catSpawnMinMs': (
      read: () => Balance.catSpawnMinMs.toDouble(),
      write: (v) => Balance.catSpawnMinMs = v.round(),
      min: 10 * 1000,
      max: 60 * 60 * 1000,
    ),
    'catSpawnMaxMs': (
      read: () => Balance.catSpawnMaxMs.toDouble(),
      write: (v) => Balance.catSpawnMaxMs = v.round(),
      min: 10 * 1000,
      max: 60 * 60 * 1000,
    ),
    'vipSpawnMinMs': (
      read: () => Balance.vipSpawnMinMs.toDouble(),
      write: (v) => Balance.vipSpawnMinMs = v.round(),
      min: 10 * 1000,
      max: 60 * 60 * 1000,
    ),
    'vipSpawnMaxMs': (
      read: () => Balance.vipSpawnMaxMs.toDouble(),
      write: (v) => Balance.vipSpawnMaxMs = v.round(),
      min: 10 * 1000,
      max: 60 * 60 * 1000,
    ),
    // Hành trình Ghép 3 (độ khó màn chơi).
    'm3Moves': (
      read: () => Balance.m3Moves.toDouble(),
      write: (v) => Balance.m3Moves = v.round(),
      min: 5,
      max: 200,
    ),
    'm3TargetBase': (
      read: () => Balance.m3TargetBase,
      write: (v) => Balance.m3TargetBase = v,
      min: 50,
      max: 100000,
    ),
    'm3TargetGrowth': (
      read: () => Balance.m3TargetGrowth,
      // Trần 1.5: màn 60 = base·1.5^59 ~ 1e10, đã là không thể qua nổi.
      write: (v) => Balance.m3TargetGrowth = v,
      min: 1.0,
      max: 1.5,
    ),
    'm3TargetCap': (
      read: () => Balance.m3TargetCap,
      write: (v) => Balance.m3TargetCap = v,
      min: 1000,
      max: 1e9,
    ),
    'm3LevelCount': (
      read: () => Balance.m3LevelCount.toDouble(),
      write: (v) => Balance.m3LevelCount = v.round(),
      min: 1,
      max: 500,
    ),
    'm3Star2Mult': (
      read: () => Balance.m3Star2Mult,
      write: (v) => Balance.m3Star2Mult = v,
      min: 1.0,
      max: 5,
    ),
    'm3Star3Mult': (
      read: () => Balance.m3Star3Mult,
      write: (v) => Balance.m3Star3Mult = v,
      min: 1.0,
      max: 10,
    ),
    'm3CollectEvery': (
      read: () => Balance.m3CollectEvery.toDouble(),
      write: (v) => Balance.m3CollectEvery = v.round(),
      // 0 = tắt hẳn màn thu thập; 1 = màn nào cũng thu thập.
      min: 0,
      max: 20,
    ),
    'm3CollectBase': (
      read: () => Balance.m3CollectBase,
      write: (v) => Balance.m3CollectBase = v,
      min: 3,
      max: 500,
    ),
    'm3CollectGrowth': (
      read: () => Balance.m3CollectGrowth,
      // Trần 1.3: màn thu thập thứ 20 = base·1.3^19 ~ 1500 ô, đã quá tay.
      write: (v) => Balance.m3CollectGrowth = v,
      min: 1.0,
      max: 1.3,
    ),
    'm3ThreeStarGems': (
      read: () => Balance.m3ThreeStarGems.toDouble(),
      write: (v) => Balance.m3ThreeStarGems = v.round(),
      min: 0,
      max: 100,
    ),
    // Nguồn 💎 — theo dõi lạm phát 💎 (GAME_DESIGN §19).
    'dailyQuestRewardGems': (
      read: () => Balance.dailyQuestRewardGems.toDouble(),
      write: (v) => Balance.dailyQuestRewardGems = v.round(),
      min: 0,
      max: 200,
    ),
    'dailyQuestBonusGems': (
      read: () => Balance.dailyQuestBonusGems.toDouble(),
      write: (v) => Balance.dailyQuestBonusGems = v.round(),
      min: 0,
      max: 500,
    ),
    // Sự kiện giới hạn thời gian — 3 nút cùng nhóm, đặt CẢ BA thì sự kiện mới
    // chạy (xem eventMultiplierAt() trong economy.dart). Publish xong tự tắt
    // khi qua endMillis, không cần quay lại tắt tay.
    'eventIncomeMult': (
      read: () => Balance.eventIncomeMult,
      write: (v) => Balance.eventIncomeMult = v,
      min: 1.0,
      max: 5.0,
    ),
    'eventStartMillis': (
      read: () => Balance.eventStartMillis,
      write: (v) => Balance.eventStartMillis = v,
      min: 0,
      max: 4102444800000, // năm 2100 — trần rộng rãi, chỉ chặn số bịa
    ),
    'eventEndMillis': (
      read: () => Balance.eventEndMillis,
      write: (v) => Balance.eventEndMillis = v,
      min: 0,
      max: 4102444800000,
    ),
  };

  /// Giá trị đang biên dịch trong app — dùng làm default của Remote Config để
  /// chưa fetch được (offline, lần chạy đầu) vẫn đúng như bản đã test.
  static Map<String, Object> defaults() =>
      {for (final e in _knobs.entries) e.key: e.value.read()};

  /// Áp các giá trị đọc từ Remote Config. Key lạ hoặc ngoài khoảng hợp lệ bị bỏ
  /// qua (giữ giá trị biên dịch sẵn). Trả về số nút đã đổi.
  static int applyValues(Map<String, num> values) {
    var applied = 0;
    for (final entry in values.entries) {
      final knob = _knobs[entry.key];
      if (knob == null) continue;
      final v = entry.value.toDouble();
      if (!v.isFinite || v < knob.min || v > knob.max) {
        developer.log(
          'Bỏ qua ${entry.key}=$v (ngoài khoảng ${knob.min}..${knob.max})',
          name: 'RemoteBalance',
        );
        continue;
      }
      if (v == knob.read()) continue;
      knob.write(v);
      applied++;
    }
    return applied;
  }

  /// Gọi một lần ở `main()`, KHÔNG await — mạng chậm không được chặn frame đầu.
  /// Áp giá trị cache của phiên trước ngay, rồi áp tiếp bản mới khi fetch xong.
  static Future<void> init() async {
    try {
      final rc = FirebaseRemoteConfig.instance;
      await rc.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(seconds: 10),
          minimumFetchInterval: const Duration(hours: 1),
        ),
      );
      await rc.setDefaults(defaults());
      _applyFrom(rc); // bản đã activate từ phiên trước
      await rc.fetchAndActivate();
      _applyFrom(rc); // bản vừa tải về, áp luôn cho phiên này
    } catch (e) {
      // Không có mạng / chưa bật Remote Config trên console → giữ số biên dịch.
      developer.log('Không nạp được Remote Config: $e', name: 'RemoteBalance');
    }
  }

  /// Tên tham số JSON gộp trên console. Chỉ cần MỘT tham số này là tune được
  /// tất cả — sửa một chỗ, publish một lần, không sợ gõ sai tên 22 tham số rời.
  static const String jsonParamKey = 'boba_remote_config';

  static void _applyFrom(FirebaseRemoteConfig rc) {
    // Tham số rời (nếu ai đó tạo tay) áp trước...
    applyValues({for (final k in _knobs.keys) k: rc.getDouble(k)});
    // ...rồi tham số JSON gộp đè lên, vì đó mới là chỗ chính để tune.
    final blob = parseJsonParam(rc.getString(jsonParamKey));
    final changed = applyValues(blob);
    // Log để kiểm nhanh console đã cấu hình đúng chưa: `đọc` = số nút vặn tìm
    // thấy trong JSON (phải bằng số nút app có), `đổi` = số nút khác giá trị
    // biên dịch. Đọc = 0 nghĩa là tham số chưa publish, sai tên, hoặc JSON hỏng.
    developer.log(
      'Remote Config: đọc ${blob.length}/${_knobs.length} nút vặn, đổi $changed',
      name: 'RemoteBalance',
    );
  }

  /// Đọc tham số JSON gộp: `{"prestigeK": 0.03, "m3Moves": 18}`.
  ///
  /// Bỏ qua key có giá trị KHÔNG PHẢI SỐ (ghi chú, chuỗi...) thay vì ném lỗi —
  /// người tune hay để lại dòng ghi chú trong JSON, và một lỗi parse ở đây sẽ
  /// nuốt luôn mọi nút vặn khác.
  @visibleForTesting
  static Map<String, num> parseJsonParam(String raw) {
    if (raw.trim().isEmpty) return const {};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return const {};
      return {
        for (final entry in decoded.entries)
          if (entry.key is String && entry.value is num)
            entry.key as String: entry.value as num,
      };
    } catch (e) {
      developer.log('Tham số $jsonParamKey không phải JSON hợp lệ: $e',
          name: 'RemoteBalance');
      return const {};
    }
  }
}
