/// Controller nối `core/` (mô phỏng) với UI qua Riverpod.
///
/// Giữ [GameState] mutable bên trong, chạy timer tick mỗi giây, và phát
/// [GameSnapshot] bất biến mỗi khi trạng thái đổi. Đây là cầu nối duy nhất —
/// UI không đụng thẳng vào GameState.
library;

import 'dart:async';
import 'dart:developer' as developer;
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../core/branches.dart';
import '../core/pet.dart';
import '../core/decor.dart';
import '../core/legacy.dart';
import '../core/regulars.dart';
import '../core/stats.dart';
import '../core/weather_delivery.dart';
import '../core/staff.dart';
import '../core/raid.dart';
import '../core/accessories.dart';
import '../core/achievements.dart';
import '../core/balance.dart';
import '../friends/friends.dart' show friendGiftFloor, friendGiftSeconds;
import '../core/collection_milestones.dart';
import '../core/collection_sets.dart';
import '../core/daily_item.dart';
import '../core/season.dart';
import '../core/daily.dart';
import '../core/daily_deal.dart';
import '../core/challenges.dart';
import '../core/daily_quests.dart';
import '../core/economy.dart';
import '../core/accessory_refine.dart';
import '../core/essence.dart';
import '../core/guild_dungeon.dart';
import '../core/event_quests.dart';
import '../core/guild.dart';
import '../core/guild_shop.dart';
import '../core/market_fee.dart' show weekendEventActive;
import '../core/models.dart';
import '../core/quests.dart';
import '../core/redeem.dart';
import '../core/rival.dart';
import '../core/simulation.dart';
import '../core/starter_pack.dart' as market_starter;
import '../core/story.dart';
import '../core/topup.dart';
import '../core/comeback.dart';
import '../core/monthly_challenge.dart';
import '../core/recap.dart';
import '../core/weekly_quests.dart';
import '../core/vip.dart';
import '../core/vip_shop.dart';
import '../core/wheel.dart';
import '../data/analytics_repository.dart';
import '../data/cloud_save_repository.dart';
import '../data/game_storage.dart';
import '../market/accessory_market_repository.dart';
import '../ui/widgets/effects_quality.dart' show EffectsController;
import '../core/recipe_mastery.dart';
import '../core/recipe_orders.dart' show dailyCashTipFactor, dailyChallengeGems, dailyMaxScore, orderComboTipFactor, orderFestivalBonusFactor, orderRushBonusFactor;
import 'game_providers.dart';
import 'game_snapshot.dart';

/// Kết quả [GameController.tryToggleEquippedAccessory].
enum EquipResult { equipped, removed, full, locked, notOwned }

class GameController extends Notifier<GameSnapshot> {
  /// Nhịp cộng tiền khi app đang mở.
  static const Duration tickInterval = Duration(seconds: 1);

  /// Tự lưu sau mỗi bao nhiêu tick (10s) để phòng mất tiến độ.
  static const int autoSaveEveryTicks = 10;

  late final GameStorage _storage;
  late final int Function() _clock;
  CloudSaveRepository? _cloudSaveRepo;
  AnalyticsRepository? _analyticsRepo;
  AccessoryMarketRepository? _marketRepo;

  /// Bookkeeping đồng bộ cloud cục bộ — xem GameStorage.loadCloudVersion()/
  /// loadCloudConflictPending() cho lý do tách riêng khỏi [_game].
  int _cloudVersion = 0;
  bool _cloudConflictPending = false;
  int? _sessionStartMillis;
  late GameState _game;
  Timer? _timer;
  int _ticksSinceSave = 0;
  double _offlineEarned = 0;

  /// Số ms vắng mặt của lần tính offline gần nhất (để quyết định có bật popup).
  int _offlineAwayMs = 0;
  int _comebackGems = 0;

  /// Thành tựu vừa mở khoá, chờ UI hiển thị (xoá qua acknowledgeAchievements).
  List<Achievement> _newAchievements = const [];

  final Random _random = Random();

  /// Mưa vàng: mèo có đang hiện hay không vẫn runtime-only (không cần
  /// persist — mèo tự spawn lại). Lúc boost kết thúc thì persist trong
  /// `_game.boostUntilMillis` (xem GameState) để kill app giữa buff không
  /// mất — trước đây là field runtime riêng, đã gộp vào GameState.
  bool _catVisible = false;
  int _catShownAtMillis = 0;
  int _nextCatMillis = 0;

  /// Khách VIP (runtime, giống sự kiện mèo nhưng thưởng Kim Cương).
  bool _vipVisible = false;
  int _vipShownAtMillis = 0;
  int _nextVipMillis = 0;

  /// Đối thủ cạnh tranh — sự kiện đang chờ trả lời (runtime, giống mèo/VIP) +
  /// buff/debuff tạm sau lựa chọn đối phó (runtime như Mưa vàng — kill app là mất,
  /// khớp cách xử lý boost hiện có).
  RivalEventType? _rivalEventPending;
  int _nextRivalEventMillis = 0;
  int _rivalModUntilMillis = 0;
  double _rivalModMult = 1.0;

  @override
  GameSnapshot build() {
    _storage = ref.read(gameStorageProvider);
    _clock = ref.read(clockProvider);
    _game = _storage.load() ?? GameState.newGame(nowMillis: _clock());
    sanitizeRepeatQuest(_game);
    _cloudVersion = _storage.loadCloudVersion();
    _cloudConflictPending = _storage.loadCloudConflictPending();
    // Bù mốc cho save đã hoàn thành Chương 18 TỪ TRƯỚC lúc sửa bug 2026-09-12
    // (makeStoryChoice() không chốt storyCompleteSeconds cho chương lựa chọn
    // CUỐI — xem story-speedrun-completion-never-fired memory): người chơi
    // đã chọn nhánh xong (storyChapter đã lên 18) nhưng mốc chưa từng được
    // ghi, nên KHÔNG BAO GIỜ hiện lên Bảng xếp hạng tốc độ dù đã hoàn thành
    // thật. Không có cách nào biết lại đúng thời điểm họ thực sự hoàn thành
    // (không được ghi lúc đó) — dùng thời điểm mở app NÀY làm mốc best-effort
    // (số giây sẽ cao hơn thực tế, nhưng còn hơn không bao giờ xuất hiện được).
    // `_stampStoryFinales` tự bỏ qua khi firstPlayedMillis không đáng tin
    // (xem GameState.firstPlayedIsEstimate) — cùng logic cho mốc Chương 28.
    _stampStoryFinales(_game.storyChapter, exact: false);
    // Save từ cloud/phiên bản khác có thể liệt kê món không còn sở hữu hoặc quá số chỗ.
    _game.equippedAccessories
      ..removeWhere((id) => !ownsAccessory(_game, id))
      ..removeRange(
          _game.equippedAccessories.length.clamp(
              0, maxEquippedFor(vip: vipActive(_game, _clock()))),
          _game.equippedAccessories.length);
    // Khoá đổi trang bị không bao giờ dài hơn mức cấu hình (save lỗi/đồng hồ chỉnh tay không khoá vĩnh viễn).
    _game.equipLockUntilMillis = _game.equipLockUntilMillis.clamp(
        0, _clock() + Balance.equipSwapLockMinutes * 60000);
    _rollDaily();
    // Tính tiền kiếm được lúc app tắt (có cap + chống lùi giờ ở tầng core).
    _offlineAwayMs = _clock() - _game.lastSeenMillis;
    _offlineEarned = applyOfflineEarnings(
      _game,
      _clock(),
      maxOfflineSeconds: _offlineCap(),
    );
    _comebackGems = claimComeback(_game, _clock(), _offlineAwayMs);
    _countOfflineDungeon();
    claimVipDailyGems(_game, _clock()); // Kim Cương VIP nếu sang ngày mới
    _scheduleNextCat(_clock());
    _scheduleNextVip(_clock());
    if (rivalActive(_game)) _scheduleNextRivalEvent(_clock());
    _timer = Timer.periodic(tickInterval, (_) => _onTick());
    ref.onDispose(() => _timer?.cancel());
    _awardAchievements(); // thành tựu đạt sẵn từ trước / qua tiền offline
    _sessionStartMillis = _clock();
    unawaited(_analytics?.log('session_start', {
      'stage': _game.stage,
      'prestigeStars': _game.prestigeStars,
      'lifetimeEarnings': _game.lifetimeEarnings,
      'fx': EffectsController.instance.quality.value.name,
    }));
    // Máy đuối nên tự hạ hiệu ứng: ghi lại để biết tỉ lệ máy rơi vào mỗi mức.
    EffectsController.instance.onAutoDrop =
        (from, to) => logEvent('fx_auto_drop', {'from': from.name, 'to': to.name});
    ref.onDispose(() => EffectsController.instance.onAutoDrop = null);
    return _snapshot();
  }

  /// Hệ số boost thời gian đang áp dụng: ×3 Mưa vàng và/hoặc ×2 "thu nhập 24h"
  /// (xem QC). Cộng dồn nếu trùng.
  double _boostMultiplier() {
    final now = _clock();
    var m = 1.0;
    if (now < _game.boostUntilMillis) m *= Balance.goldenRushMultiplier;
    if (now < _game.x2IncomeUntilMillis) m *= Balance.rewardedX2Multiplier;
    if (vipActive(_game, now)) m *= Balance.vipIncomeMultiplier;
    return m > Balance.maxTimeBoostMultiplier
        ? Balance.maxTimeBoostMultiplier
        : m;
  }

  /// Buff/debuff tạm của đối thủ (1.0 nếu đã hết hạn). Áp cho thu nhập tự động
  /// khi ĐANG CHƠI và giá trị chạm — KHÔNG áp offline (giống boost tạm).
  double _rivalModifier() =>
      _clock() < _rivalModUntilMillis ? _rivalModMult : 1.0;

  /// Hệ số sự kiện giới hạn thời gian đang chạy (Remote Config) — xem
  /// eventMultiplierAt() ở economy.dart. Tách khỏi _boostMultiplier() (không
  /// cộng vào trần Balance.maxTimeBoostMultiplier): sự kiện là một tầng độc
  /// lập, giống _rivalModifier(), không phải một loại "Mưa vàng" nữa.
  double _eventMultiplier() => eventMultiplierAt(
        _clock(),
        mult: Balance.eventIncomeMult,
        startMillis: Balance.eventStartMillis,
        endMillis: Balance.eventEndMillis,
      );

  /// Buff doanh thu dịp lễ (`festivals`): [Balance.festivalIncomeMult] khi đang
  /// trong dịp, 1.0 ngoài dịp. Tầng độc lập như _eventMultiplier().
  double _festivalMultiplier() => activeFestival(_nowUtc()) != null
      ? Balance.festivalIncomeMult
      : 1.0;

  /// Mọi hệ số tạm áp cho thu nhập khi ĐANG CHƠI (không áp offline).
  double _timedMultiplier() =>
      _boostMultiplier() *
      _rivalModifier() *
      _eventMultiplier() *
      _festivalMultiplier() *
      _guildBuffMultiplier();

  /// Buff thu nhập cả hội: [Balance.guildBuffMult] khi còn hạn. Hạn do SERVER quyết
  /// (xem applyGuildBuff), không áp offline như mọi boost tạm.
  double _guildBuffMultiplier() =>
      _clock() < _game.guildBuffUntilMillis ? Balance.guildBuffMult : 1.0;

  /// true nếu sự kiện đang chạy NGAY LÚC NÀY — UI dùng để hiện banner.
  bool get eventActive => _eventMultiplier() > 1.0;

  /// Số giây còn lại tới lúc sự kiện kết thúc, 0 nếu không có sự kiện đang
  /// chạy. Dùng cho đồng hồ đếm ngược ở banner.
  int get eventRemainingSeconds {
    if (!eventActive) return 0;
    return max(0, ((Balance.eventEndMillis - _clock()) / 1000).ceil());
  }

  /// Trần offline (giây) hiện tại — UI dùng để hẹn giờ thông báo "kho đã đầy"
  /// (lib/notify/reminders.dart).
  // Tên khác `offlineCapSeconds` của economy.dart (đã import) để khỏi che nó.
  int get currentOfflineCapSeconds => _offlineCap();

  /// Trần offline (giây) đã tính cấp "Kho lạnh" + cộng thưởng VIP nếu đang VIP.
  int _offlineCap() =>
      offlineCapSeconds(_game.offlineCapLevel) +
      (vipActive(_game, _clock()) ? Balance.vipOfflineBonusSeconds : 0) +
      (_game.coldStorageOwned ? Balance.coldStorageBonusSeconds : 0);

  /// Giây vắng mặt (đã kẹp theo trần offline) tính cho thanh 🌙 của Phó bản Hội.
  void _countOfflineDungeon() {
    final secs = _offlineAwayMs / 1000.0;
    if (secs > 0) {
      addDungeon(_game, DungeonBar.off, secs < _offlineCap() ? secs : _offlineCap(), _clock());
    }
  }

  /// Thu nhập/giây của quán chính KHÔNG tính buff tạm (Mưa vàng…) — nền để tính giá và doanh thu chi nhánh.
  double _branchBaseIncome() => effectiveIncomePerSecond(
        _game,
        Balance.generators,
        bonusPerStar: Balance.bonusPerStar,
      );

  /// Thưởng mốc boss ngày: [gems] 💎 + [seconds] giây thu nhập quán chính (sàn [raidRewardFloor]). Sau khi server xác nhận.
  double grantBossDayReward({required int gems, required int seconds}) {
    if (gems > 0) grantGems(_game, gems.toDouble());
    final income = _branchBaseIncome();
    final cash = max((income.isFinite ? income : 0.0) * seconds, raidRewardFloor);
    grantBonus(_game, cash);
    logEvent('world_boss_day_claim', {'gems': gems});
    unawaited(saveNow());
    state = _snapshot();
    return cash;
  }

  /// Trừ [amount] 💎 (đã kiểm đủ). false nếu không đủ — không trừ gì.
  bool spendGems(int amount) {
    if (amount <= 0 || !(_game.gems >= amount)) return false;
    _game.gems -= amount;
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  /// Thưởng đột kích/phòng thủ: [seconds] giây thu nhập (sàn [raidRewardFloor]). Chỉ gọi SAU khi server xác nhận.
  double grantRaidReward(int seconds) {
    final income = _branchBaseIncome();
    final cash = max((income.isFinite ? income : 0.0) * seconds, raidRewardFloor);
    grantBonus(_game, cash);
    logEvent('friend_raid_reward', {'seconds': seconds});
    unawaited(saveNow());
    state = _snapshot();
    return cash;
  }

  /// Nền tính giá/doanh thu chi nhánh (để màn hình hiện đúng con số sẽ bị trừ/nhận).
  double get branchIncome => _branchBaseIncome();

  /// Mở (cấp 0 → 1, tốn 💎) hoặc nâng cấp (tốn Xu) chi nhánh [id]. Trả null nếu không làm được (thiếu Xu/💎, chưa đủ giai đoạn,
  /// đã tối đa, id lạ); ngược lại trả số Xu lễ khai trương đã tặng (>0 chỉ lần mở đầu tiên).
  double? upgradeBranch(String id) {
    final c = branchCityById(id);
    if (c == null) return null;
    final lvl = branchLevel(_game.branchLevels, id);
    if (lvl >= branchMaxLevel) return null;
    if (lvl == 0 && _game.stage < c.minStage) return null;
    final income = _branchBaseIncome();
    final cost = branchCost(c, lvl + 1, income, discount: branchPerk(_game.branchLevels, BranchPerk.discount));
    final gems = lvl == 0 ? branchOpenGems(c) : 0;
    if (lvl == 0 ? !(_game.gems >= gems) : !cost.isFinite || !(_game.money >= cost)) return null;
    if (lvl == 0) {
      _game.gems -= gems;
    } else {
      _game.money -= cost;
    }
    var gala = 0.0;
    if (lvl == 0) {
      _game.branchSince[id] = _clock();
      gala = income.isFinite && income > 0 ? income * branchGalaSeconds : 0;
      grantBonus(_game, gala);
    } else {
      // Thu phần đã tích theo cấp CŨ trước khi đổi tỉ lệ (không mất, không được hời).
      final pending = branchPendingIncomeSeconds(_game.branchLevels, _game.branchSince, c, _clock(),
          manager: branchManagerActive());
      _game.branchSince[id] = _clock();
      if (pending > 0 && income.isFinite) grantBonus(_game, pending * income);
    }
    _game.branchLevels[id] = lvl + 1;
    _bumpBranchQuest(2, 1);
    logEvent('branch_upgrade', {'id': id, 'level': lvl + 1});
    unawaited(saveNow());
    state = _snapshot();
    return gala;
  }

  /// Cộng tiến độ nhiệm vụ chi nhánh [i] (sang ngày mới thì làm mới trước). Chỉ sửa state, caller tự lưu.
  void _bumpBranchQuest(int i, int n) {
    final day = branchQuestDay(_clock());
    if (_game.branchQuestDayKey != day) {
      _game.branchQuestDayKey = day;
      _game.branchQuestProgress = [0, 0, 0, 0];
      _game.branchQuestClaimed = 0;
    }
    _game.branchQuestProgress[i] += n;
  }

  /// Nhận thưởng nhiệm vụ chi nhánh: [i] 0..3 từng nhiệm vụ, 4 = thưởng đủ bộ. false nếu chưa đủ/đã nhận.
  bool claimBranchQuest(int i) {
    if (_game.branchQuestDayKey != branchQuestDay(_clock())) return false;
    if (!branchQuestClaimable(_game.branchQuestProgress, _game.branchQuestClaimed).contains(i)) return false;
    _game.branchQuestClaimed |= 1 << i;
    grantGems(_game, (i == 4 ? branchQuestAllGems : branchQuestGems).toDouble());
    logEvent('branch_quest_claim', {'i': i});
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  bool branchManagerActive() => _game.branchManagerUntilMillis > _clock();

  int _lastBranchAutoMillis = 0;

  /// Thuê/gia hạn Quản lý chi nhánh: +[branchManagerDays] ngày (tối đa [branchManagerMaxDays] ngày kể từ nay), trừ 💎.
  bool hireBranchManager() {
    final now = _clock();
    final base = max(_game.branchManagerUntilMillis, now);
    const day = 86400000;
    if (base - now + branchManagerDays * day > branchManagerMaxDays * day) return false;
    if (!spendGems(branchManagerGems)) return false;
    _game.branchManagerUntilMillis = base + branchManagerDays * day;
    logEvent('branch_manager_hire', {'days': branchManagerDays});
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  /// Chọn/đổi chuyên ngành (1 xuất khẩu, 2 du lịch) khi chi nhánh đạt cấp tối đa. Lần đầu miễn phí, đổi tốn 💎.
  bool setBranchSpec(String id, int spec) {
    if (spec != 1 && spec != 2) return false;
    if (branchLevel(_game.branchLevels, id) < branchMaxLevel) return false;
    final cur = _game.branchSpecs[id];
    if (cur == spec) return false;
    if (cur != null && !spendGems(branchSpecRespecGems)) return false;
    _game.branchSpecs[id] = spec;
    logEvent('branch_spec', {'id': id, 'spec': spec});
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  /// Nhận sự kiện chi nhánh của ô thời gian hiện tại. Trả Xu nhận được, null nếu không có/đã nhận.
  double? claimBranchEvent() {
    final slot = branchEventSlot(_clock());
    final e = branchEventFor(_game.branchLevels, slot);
    if (e == null || _game.branchEventClaimedSlot == slot) return null;
    final income = _branchBaseIncome();
    final secs = branchEventRewardSeconds(e.type, branchLevel(_game.branchLevels, e.cityId));
    final cash = max((income.isFinite ? income : 0.0) * secs, raidRewardFloor);
    _game.branchEventClaimedSlot = slot;
    _bumpBranchQuest(3, 1);
    grantBonus(_game, cash);
    logEvent('branch_event_claim', {'id': e.cityId, 'type': e.type});
    unawaited(saveNow());
    state = _snapshot();
    return cash;
  }

  /// Mua món trang trí [id] (💎 nếu món hiếm, Xu nếu món thường). false nếu đã có/id lạ/thiếu tiền.
  bool buyDecor(String id) {
    final item = decorById(id);
    if (item == null || _game.decorOwned.contains(id)) return false;
    if (item.gems > 0) {
      if (!(_game.gems >= item.gems)) return false;
      _game.gems -= item.gems;
    } else {
      final cost = decorXuCost(_branchBaseIncome());
      if (!cost.isFinite || !(_game.money >= cost)) return false;
      _game.money -= cost;
    }
    _game.decorOwned.add(id);
    logEvent('decor_buy', {'id': id});
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  /// Đặt món [id] (đã sở hữu) vào ô [slotKey]; món đang ở ô khác thì dời sang. false nếu sai loại/chưa có.
  bool placeDecor(String slotKey, String id) {
    if (!_game.decorOwned.contains(id) || !decorFits(slotKey, id)) return false;
    _game.decorPlaced.removeWhere((_, v) => v == id);
    _game.decorPlaced[slotKey] = id;
    logEvent('decor_place', {'slot': slotKey, 'id': id});
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  /// Gỡ món khỏi ô [slotKey] (món vẫn thuộc kho).
  bool clearDecor(String slotKey) {
    if (_game.decorPlaced.remove(slotKey) == null) return false;
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  /// Giá Xu hiện tại của món thường (UI hiển thị).
  double get decorXuPrice => decorXuCost(_branchBaseIncome());

  /// Thống kê cá nhân tại thời điểm gọi (màn Thống kê).
  PlayerStats playerStats() => PlayerStats.from(_game, _clock());

  /// Chọn menu [menu] (0..3) cho khung giờ thời tiết hiện tại. Trả Xu thưởng (0 nếu đã chọn khung này/sai chỉ số).
  double pickWeatherMenu(int menu) {
    final now = _clock();
    final slot = weatherSlot(now);
    if (menu < 0 || menu >= weatherKinds || _game.weatherSlotPicked == slot) return 0;
    final cash = weatherReward(menu == weatherBestMenu(weatherOf(slot)), _branchBaseIncome());
    _game.weatherSlotPicked = slot;
    grantBonus(_game, cash);
    logEvent('weather_pick', {'right': menu == weatherBestMenu(weatherOf(slot))});
    unawaited(saveNow());
    state = _snapshot();
    return cash;
  }

  /// Nhận hợp đồng giao hàng [tier] (cược Xu). false nếu đang có hợp đồng/thiếu Xu.
  bool startDelivery(int tier) {
    if (tier < 0 || tier >= deliveryTiers.length || _game.contractTier >= 0) return false;
    final stake = deliveryStake(tier, _branchBaseIncome());
    if (!stake.isFinite || !(_game.money >= stake)) return false;
    final now = _clock();
    _game.money -= stake;
    _game.contractTier = tier;
    _game.contractStake = stake;
    _game.contractEnd = now + deliveryDurationMillis(tier);
    _game.contractSeed = now ^ (stake.toInt() * 2654435761);
    logEvent('delivery_start', {'tier': tier});
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  /// Chốt hợp đồng đã đến hạn: thắng thì +cược×hệ số. Trả Xu nhận (>0 thắng, 0 thua), null nếu chưa xong/không có.
  double? finishDelivery() {
    final tier = _game.contractTier;
    if (tier < 0 || _clock() < _game.contractEnd) return null;
    final win = deliveryWins(tier, _game.contractSeed);
    final gain = win ? _game.contractStake * deliveryTiers[tier].payout : 0.0;
    _game.contractTier = -1;
    _game.contractStake = 0;
    if (gain > 0) grantBonus(_game, gain);
    logEvent('delivery_done', {'tier': tier, 'win': win});
    unawaited(saveNow());
    state = _snapshot();
    return gain;
  }

  /// Phục vụ khách quen [i] bằng đồ uống [drink] (chỉ số trong [regularDrinks]). Trả điểm nhận được
  /// (0 nếu khách không ghé hôm nay/đã phục vụ/thiếu Xu). Lên cấp thì thưởng 💎.
  int serveRegular(int i, int drink) {
    final today = dayIndex(_clock());
    if (_game.regularDay != today) {
      _game.regularDay = today;
      _game.regularServed.clear();
    }
    if (i < 0 || i >= regularCount || drink < 0 || drink >= regularDrinks.length) return 0;
    if (!regularsVisiting(today).contains(i) || _game.regularServed.contains(i)) return 0;
    final cost = regularServeCost(_branchBaseIncome());
    if (!cost.isFinite || !(_game.money >= cost)) return 0;
    _game.money -= cost;
    final before = regularLevel(_game.regularPoints, i);
    final gain = regularPointsFor(i, drink);
    _game.regularPoints['$i'] = regularPoints(_game.regularPoints, i) + gain;
    _game.regularServed.add(i);
    final after = regularLevel(_game.regularPoints, i);
    for (var lv = before + 1; lv <= after; lv++) {
      grantGems(_game, regularLevelGems(lv).toDouble());
    }
    logEvent('regular_serve', {'i': i, 'gain': gain, 'level': after});
    unawaited(saveNow());
    state = _snapshot();
    return gain;
  }

  /// Thu nhập/giây hiện tại (để UI linh vật tính Xu chờ nhặt).
  double get petIncome => _branchBaseIncome();

  /// Áp khoản máy phải nhận từ Đấu giá (💎 hoàn + món thắng, chỉ món độc quyền hợp lệ). Gọi TRƯỚC khi báo ack.
  void applyAuctionPickups({required int refundGems, required Iterable<String> itemIds}) {
    if (refundGems > 0) grantGems(_game, refundGems.toDouble());
    final valid = limitedAccessories.map((a) => a.id).toSet();
    for (final id in itemIds) {
      if (valid.contains(id) && !_game.ownedLimited.contains(id)) _game.ownedLimited.add(id);
    }
    logEvent('auction_pickup', {'gems': refundGems, 'items': itemIds.length});
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Nhận nuôi linh vật (💎) hoặc nâng cấp (Xu). false nếu thiếu tiền/đã tối đa.
  bool upgradePet() {
    final lvl = _game.petLevel;
    if (lvl >= petMaxLevel) return false;
    if (lvl == 0) {
      if (!spendGems(petAdoptGems)) return false;
      _game.petSince = _clock();
    } else {
      final cost = petLevelCost(lvl, _branchBaseIncome());
      if (!cost.isFinite || !(_game.money >= cost)) return false;
      _game.money -= cost;
    }
    _game.petLevel = lvl + 1;
    logEvent('pet_up', {'level': lvl + 1});
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  /// Nhặt Xu linh vật tích luỹ. Trả số Xu (0 nếu chưa có linh vật/chưa có gì).
  double collectPet() {
    final now = _clock();
    final xu = petPendingXu(_game.petLevel, _game.petSince, now, _branchBaseIncome());
    if (xu <= 0) return 0;
    grantBonus(_game, xu);
    _game.petSince = now;
    logEvent('pet_collect', {});
    unawaited(saveNow());
    state = _snapshot();
    return xu;
  }

  /// Thuê (cấp 0→1, bằng 💎) hoặc nâng (bằng Xu) nhân viên [i]. false nếu thiếu tiền/đã tối đa.
  bool upgradeStaff(int i) {
    if (i < 0 || i >= staffCount) return false;
    final lvl = staffLevel(_game.staff, i);
    if (lvl >= staffMaxLevel) return false;
    if (lvl == 0) {
      if (!spendGems(staffHireGems(i))) return false;
    } else {
      final cost = staffUpgradeCost(i, lvl, Balance.generators);
      if (!cost.isFinite || !(_game.money >= cost)) return false;
      _game.money -= cost;
    }
    _game.staff['$i'] = lvl + 1;
    logEvent('staff_up', {'i': i, 'level': lvl + 1});
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  /// Nâng quầy [i] (0..2) của chi nhánh [id] bằng Xu. false nếu chưa mở khoá/đã tối đa/thiếu Xu.
  bool upgradeBranchStall(String id, int i) {
    final c = branchCityById(id);
    if (c == null || i < 0 || i >= branchStallCount) return false;
    if (branchLevel(_game.branchLevels, id) < branchStallUnlock[i]) return false;
    final lvl = branchStallLevel(_game.branchStalls, id, i);
    if (lvl >= branchStallMaxLevel) return false;
    final cost = branchStallCost(c, lvl, i, _branchBaseIncome(),
        discount: branchPerk(_game.branchLevels, BranchPerk.discount));
    if (!cost.isFinite || !(_game.money >= cost)) return false;
    _game.money -= cost;
    _game.branchStalls[branchStallKey(id, i)] = lvl + 1;
    _bumpBranchQuest(2, 1);
    logEvent('branch_stall', {'id': id, 'i': i, 'level': lvl + 1});
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  /// Mở tuyến thương mại [a]-[b] (cấp 1) hoặc nâng tuyến đã có, bằng Xu. false nếu không hợp lệ/đã tối đa/thiếu Xu.
  bool upgradeBranchRoute(String a, String b) {
    final lvl = branchRouteLevel(_game.branchRoutes, a, b);
    if (lvl >= branchRouteMaxLevel) return false;
    if (lvl == 0 && !branchRouteCanOpen(_game.branchLevels, _game.branchRoutes, a, b)) return false;
    final cost = branchRouteCost(a, b, lvl, _branchBaseIncome(), discount: branchPerk(_game.branchLevels, BranchPerk.discount));
    if (!cost.isFinite || !(_game.money >= cost)) return false;
    _game.money -= cost;
    _game.branchRoutes[branchRouteKey(a, b)] = lvl + 1;
    logEvent('branch_route', {'key': branchRouteKey(a, b), 'level': lvl + 1});
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  void setBranchMapSkin(int skin) {
    if (skin < 0 || skin >= branchMapSkinCount || skin == _game.branchMapSkin) return;
    _game.branchMapSkin = skin;
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Nhận thưởng mốc bộ sưu tập chi nhánh ([key] dạng 'asia:1'). false nếu chưa đạt/đã nhận.
  bool claimBranchSet(String key) {
    if (_game.branchSetClaims.contains(key)) return false;
    if (!branchSetsClaimable(_game.branchLevels, _game.branchSetClaims).contains(key)) return false;
    final set = branchSets.firstWhere((s) => s.id == key.split(':').first);
    final r = branchSetReward(set, int.parse(key.split(':').last));
    _game.branchSetClaims.add(key);
    grantBossDayReward(gems: r.gems, seconds: r.seconds);
    logEvent('branch_set_claim', {'key': key});
    return true;
  }

  /// Thu doanh thu mọi chi nhánh: Xu = giây tích × thu nhập quán chính hiện tại; mỗi chi nhánh [branchRushChance] gặp
  /// giờ cao điểm ×[branchRushMult]. Trả (Xu, số lần cao điểm).
  ({double xu, int rushes}) collectBranches({bool auto = false}) {
    final now = _clock();
    final income = _branchBaseIncome();
    var xu = 0.0;
    var rushes = 0;
    final rushChance = branchRushChance + branchPerk(_game.branchLevels, BranchPerk.rush);
    final collectBonus = 1 + branchPerk(_game.branchLevels, BranchPerk.collect);
    for (final c in branchCities) {
      final sec = branchPendingIncomeSeconds(_game.branchLevels, _game.branchSince, c, now,
          manager: branchManagerActive());
      if (sec <= 0) continue;
      final spec = _game.branchSpecs[c.id] ?? 0;
      var gain = income.isFinite
          ? sec * income * (collectBonus + (spec == 1 ? branchSpecCollectBonus : 0)) * branchStallMultiplier(_game.branchStalls, c.id) * branchRouteMultiplier(_game.branchRoutes, _game.branchLevels, c.id)
          : 0.0;
      if (_random.nextDouble() < rushChance + (spec == 2 ? branchSpecRushBonus : 0)) {
        gain *= branchRushMult;
        rushes++;
      }
      xu += gain;
      _game.branchSince[c.id] = now;
    }
    if (xu > 0) {
      grantBonus(_game, xu);
      if (!auto) _bumpBranchQuest(0, 1);
      if (rushes > 0) _bumpBranchQuest(1, rushes);
      logEvent('branch_collect', {'rushes': rushes});
      unawaited(saveNow());
      state = _snapshot();
    }
    return (xu: xu, rushes: rushes);
  }

  /// Tổng luỹ kế Phó bản tuần này (chạm / giây offline / điểm Công thức) để báo server.
  /// Một lần chạm vào boss: cộng vào bộ đếm chạm tuần (đã thành sát thương khi báo server).
  void bossTap() => addDungeon(_game, DungeonBar.tap, 1, _clock());

  ({int tap, int off, int rec}) dungeonProgress() => dungeonTotals(_game, _clock());

  /// Cấp 💎 + rương phụ kiện của ải Phó bản SAU KHI server đã xác nhận (Xu Hội server tự cộng).
  AccessoryDrop? grantDungeonReward({required int gems, required bool chest}) {
    if (gems > 0) grantGems(_game, gems.toDouble());
    final drop = chest ? _dropAccessory(source: 'guild') : null;
    seasonEarn(_game, SeasonSource.dungeon, _clock());
    logEvent('guild_dungeon_claimed', {'gems': gems, 'chest': chest});
    unawaited(saveNow());
    state = _snapshot();
    return drop;
  }

  /// Người chơi chạm con mèo → kích hoạt Mưa vàng ×3 trong 2 phút.
  void activateGoldenRush() {
    if (!_catVisible) return;
    final now = _clock();
    _game.boostUntilMillis = now + Balance.goldenRushDurationMs;
    addDailyProgress(_game, DailyQuestKind.cat, 1);
    _catVisible = false;
    _scheduleNextCat(now);
    unawaited(saveNow()); // lưu ngay — persist boostUntilMillis, không đợi 10s
    state = _snapshot();
  }

  void _scheduleNextCat(int now) {
    final span = Balance.catSpawnMaxMs - Balance.catSpawnMinMs;
    _nextCatMillis = now + Balance.catSpawnMinMs + _random.nextInt(span + 1);
  }

  /// Cập nhật vòng đời con mèo mỗi tick: hiện khi tới giờ, tự ẩn nếu để lâu.
  void _updateCat(int now) {
    if (!_catVisible && now >= _nextCatMillis) {
      _catVisible = true;
      _catShownAtMillis = now;
    } else if (_catVisible && now - _catShownAtMillis >= Balance.catLingerMs) {
      _catVisible = false;
      _scheduleNextCat(now);
    }
  }

  /// Ép hiện mèo ngay (chỉ dùng cho test).
  @visibleForTesting
  void debugSpawnCat() {
    _catVisible = true;
    _catShownAtMillis = _clock();
    state = _snapshot();
  }

  /// Khách VIP đến (đi ô tô): thu tiền lớn + tip Kim Cương. KHÔNG cần xem quảng
  /// cáo — đây là thưởng cho sự hiện diện và là nguồn "faucet" Kim Cương.
  /// Trả về phần thưởng để UI hiển thị (0/0 nếu không có VIP).
  ({double cash, int gems}) collectVip() {
    if (!_vipVisible) return (cash: 0.0, gems: 0);
    final now = _clock();
    final gems = Balance.vipGemsMin +
        _random.nextInt(Balance.vipGemsMax - Balance.vipGemsMin + 1);
    final production = effectiveIncomePerSecond(
          _game,
          Balance.generators,
          bonusPerStar: Balance.bonusPerStar,
        ) *
        Balance.vipCashSeconds;
    final cash = max(production, _game.tapValue * 10); // "x10 tiền" làm sàn
    grantBonus(_game, cash);
    _game.gems += gems;
    addDailyProgress(_game, DailyQuestKind.vip, 1);
    _vipVisible = false;
    _scheduleNextVip(now);
    state = _snapshot();
    return (cash: cash, gems: gems);
  }

  /// Ghi một câu trả lời luyện công thức [recipeId]: cập nhật bậc (chỉ khi món đến hạn ôn — xem
  /// recipe_mastery.dart) và trao thưởng LẦN ĐẦU đạt mỗi bậc cao hơn: Xu theo giây sản xuất (có sàn),
  /// thêm 💎 ở bậc Thạo. Lưu ngay (có 💎).
  ///
  /// [hinted] = câu đã dùng gợi ý (xem quảng cáo loại 2 đáp án sai): không tính bậc, không thưởng — nếu
  /// không người chơi sẽ mua bậc bằng quảng cáo và phá cơ chế ôn cách quãng.
  RecipeAnswerResult answerRecipe(int recipeId, bool correct, {bool hinted = false}) {
    final today = dayIndex(_clock());
    final key = '$recipeId';
    final stored = _game.recipeProgress[key];
    final before = stored == null ? const RecipeProgress() : RecipeProgress.fromList(stored);
    final out = applyRecipeAnswer(before, correct, today);
    if (hinted || !out.counted) {
      return RecipeAnswerResult(
          before, before, RecipeAnswerOutcome(before, counted: false, leveledUp: false, newBest: false), 0, 0);
    }
    _game.recipeProgress[key] = out.next.toList();
    if (correct) addDungeon(_game, DungeonBar.rec, 1, _clock()); // chỉ câu được tính bậc: không cày món chưa đến hạn
    // Chuỗi ngày ôn: chỉ câu thật sự được tính bậc mới nối chuỗi (không phải câu gợi ý / chỉ luyện).
    final streakUp = updateRecipeStreak(_recipeStreak, today);
    _game
      ..recipeStreak = streakUp.next.days
      ..recipeStreakLastDay = streakUp.next.lastDay
      ..recipeStreakBest = streakUp.next.best;
    if (streakUp.milestoneGems > 0) {
      _game.gems += streakUp.milestoneGems;
      logEvent('recipe_streak', {'days': streakUp.next.days});
    }
    if (out.leveledUp) addWeeklyProgress(_game, WeeklyQuestKind.recipeLevels, 1);
    var cash = 0.0;
    var gems = 0;
    var essence = 0;
    if (out.newBest) {
      final box = out.next.box;
      final production = effectiveIncomePerSecond(
            _game,
            Balance.generators,
            bonusPerStar: Balance.bonusPerStar,
          ) *
          recipeRewardSeconds[box];
      cash = max(production, _game.tapValue * recipeRewardFloorTaps[box]);
      grantBonus(_game, cash);
      if (box == recipeMaxBox) {
        gems = recipeMaxBoxGems;
        _game.gems += gems;
      }
      // 🧪 theo số bậc: tự giới hạn tổng đời (mỗi món mỗi bậc một lần) nên không cần trần ngày.
      essence = grantEssenceOnce(_game, box);
      logEvent('recipe_level', {'recipe': recipeId, 'box': box});
    }
    // Rương phụ kiện theo mốc số món đã từng Thạo (nhận tự động, một lần mỗi mốc).
    var milestone = 0;
    AccessoryDrop? drop;
    if (out.newBest && out.next.box == recipeMaxBox) {
      final mastered = recipeMasteredEver(_game.recipeProgress);
      for (final m in recipeAccessoryMilestones.keys) {
        if (mastered >= m && !_game.recipeMilestonesClaimed.contains(m)) {
          _game.recipeMilestonesClaimed.add(m);
          milestone = m;
          drop = _dropAccessory(source: 'recipe', rarity: recipeAccessoryMilestones[m]);
        }
      }
    }
    unawaited(saveNow());
    state = _snapshot();
    return RecipeAnswerResult(before, out.next, out, cash, gems,
        milestone: milestone,
        drop: drop,
        streakDays: streakUp.next.days,
        streakExtended: streakUp.extended,
        streakGems: streakUp.milestoneGems,
        essence: essence);
  }

  RecipeStreak get _recipeStreak => RecipeStreak(
      days: _game.recipeStreak, lastDay: _game.recipeStreakLastDay, best: _game.recipeStreakBest);

  /// Cứu chuỗi ôn đã đứt đúng một ngày. [payGems] true: trừ [recipeStreakRestoreGems] 💎 (false nếu
  /// thiếu 💎 hoặc không còn cứu được); false: người chơi đã xem quảng cáo thưởng (UI lo phần xem).
  bool restoreRecipeStreakNow({required bool payGems}) {
    final today = dayIndex(_clock());
    final s = _recipeStreak;
    if (!s.restorable(today)) return false;
    if (payGems) {
      if (_game.gems < recipeStreakRestoreGems) return false;
      _game.gems -= recipeStreakRestoreGems;
    }
    final r = restoreRecipeStreak(s, today);
    _game
      ..recipeStreak = r.days
      ..recipeStreakLastDay = r.lastDay
      ..recipeStreakBest = r.best;
    logEvent('recipe_streak_restore', {'gems': payGems ? recipeStreakRestoreGems : 0});
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  /// Kết thúc một buổi luyện công thức: tính cho nhiệm vụ ngày/tuần CHỈ khi có ít nhất một câu thật sự
  /// được tính bậc ([anyCounted]) — buổi toàn món chưa tới hạn (chỉ luyện) hay toàn câu dùng gợi ý
  /// không đếm, nên không thể cày nhiệm vụ bằng cách bấm đại.
  void completeRecipeSession({required bool anyCounted}) {
    if (!anyCounted) return;
    addDailyProgress(_game, DailyQuestKind.recipe, 1);
    addWeeklyProgress(_game, WeeklyQuestKind.recipeSessions, 1);
    seasonEarn(_game, SeasonSource.recipe, _clock());
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Tip combo của trò Pha theo đơn: boa-nền (như boa khách đi ngang) nhân [orderComboTipFactor]. Chỉ Xu.
  /// [festival]: đơn lễ hội hoàn hảo — cộng thêm [orderFestivalBonusFactor]. [rush]: đơn hoàn hảo kịp giờ trong Giờ cao điểm — cộng thêm [orderRushBonusFactor]. Trả 0 nếu chưa đủ combo và không rush.
  double grantOrderTip(int combo, {bool rush = false, bool festival = false}) {
    final factor =
        orderComboTipFactor(combo) + (rush ? orderRushBonusFactor : 0) + (festival ? orderFestivalBonusFactor : 0);
    if (factor <= 0) return 0;
    final production = effectiveIncomePerSecond(
          _game,
          Balance.generators,
          bonusPerStar: Balance.bonusPerStar,
        ) *
        Balance.walkerTipSeconds;
    final cash = max(production, _game.tapValue * Balance.walkerTipFloorTaps) * factor;
    grantBonus(_game, cash);
    logEvent('order_combo_tip', {'combo': combo, 'rush': rush, 'festival': festival, 'cash': cash});
    state = _snapshot();
    return cash;
  }

  /// 🧪 cho một đơn Pha theo đơn đạt 3★ (UI chỉ gọi khi không gợi ý, không trễ, món đến hạn ôn — chống cày
  /// bằng cách lặp món dễ). Kẹp theo trần ngày. Trả số thực cộng (0 nếu hết trần).
  int grantOrderEssence() {
    addDungeon(_game, DungeonBar.rec, 1, _clock()); // đơn 3★ hợp lệ (cùng điều kiện chống cày) cũng là điểm Phó bản
    final n = grantEssenceOrder(_game, dayIndex(_clock()), Balance.essencePerPerfectOrder);
    if (n > 0) {
      unawaited(saveNow());
      state = _snapshot();
    }
    return n;
  }

  /// Hoàn tất thử thách hằng ngày với tổng [score] (0..[dailyMaxScore]). Mỗi ngày MỘT lần: đã làm hôm nay thì
  /// không ghi đè điểm, không thưởng lại (trả `counted: false`). Thưởng: 💎 cố định + Xu tỉ lệ điểm.
  ({bool counted, int gems, double cash, int essence}) completeDailyChallenge(int score) {
    final today = dayIndex(_clock());
    if (_game.recipeDailyDay == today) return (counted: false, gems: 0, cash: 0, essence: 0);
    final s = score.clamp(0, dailyMaxScore);
    _game
      ..recipeDailyDay = today
      ..recipeDailyScore = s
      ..recipeDailyCount += 1;
    final production = effectiveIncomePerSecond(
          _game,
          Balance.generators,
          bonusPerStar: Balance.bonusPerStar,
        ) *
        Balance.walkerTipSeconds;
    final cash = max(production, _game.tapValue * Balance.walkerTipFloorTaps) * dailyCashTipFactor * s / dailyMaxScore;
    grantBonus(_game, cash);
    _game.gems += dailyChallengeGems;
    final essence = grantEssenceRepeatable(_game, today, Balance.essenceDailyChallenge);
    logEvent('recipe_daily', {'score': s});
    unawaited(saveNow());
    state = _snapshot();
    return (counted: true, gems: dailyChallengeGems, cash: cash, essence: essence);
  }

  /// Ghi món vừa pha hoàn hảo không nhìn công thức mẫu (bảng xếp hạng Pha theo đơn). Không trùng.
  void recordOrderPerfect(int recipeId) {
    if (_game.recipeOrderPerfect.contains(recipeId)) return;
    _game.recipeOrderPerfect.add(recipeId);
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Nhân đôi phần Xu thưởng của một buổi sau khi người chơi xem quảng cáo (không 💎). [essence] là số 🧪
  /// buổi đó đã kiếm: cộng thêm đúng chừng đó nhưng vẫn kẹp trần chung mỗi ngày. Trả số 🧪 thực cộng thêm.
  int doubleRecipeReward(double cash, {int essence = 0}) {
    final extra = grantEssenceRepeatable(_game, dayIndex(_clock()), essence);
    if (cash.isFinite && cash > 0) grantBonus(_game, cash);
    if (extra > 0 || (cash.isFinite && cash > 0)) {
      logEvent('recipe_double', {'cash': cash, 'essence': extra});
      unawaited(saveNow());
      state = _snapshot();
    }
    return extra;
  }

  // Chỉ trong bộ nhớ: mở lại app là hết thời gian hồi, nhưng muốn có boa vẫn phải bấm trúng một khách
  // (xuất hiện thưa), nên không đáng lưu bền.
  int _nextWalkerTipMillis = 0;

  /// Khách đi ngang có được phép mang bong bóng boa không (hết thời gian hồi chưa).
  bool get walkerTipReady => _clock() >= _nextWalkerTipMillis;

  /// Nhận boa của khách: [Balance.walkerTipSeconds] giây sản xuất (sàn [Balance.walkerTipFloorTaps]
  /// lần chạm). Null nếu còn thời gian hồi (bấm trúng bong bóng cũ lúc vừa nhận xong).
  double? collectWalkerTip() {
    final now = _clock();
    if (now < _nextWalkerTipMillis) return null;
    final production = effectiveIncomePerSecond(
          _game,
          Balance.generators,
          bonusPerStar: Balance.bonusPerStar,
        ) *
        Balance.walkerTipSeconds;
    final cash = max(production, _game.tapValue * Balance.walkerTipFloorTaps);
    grantBonus(_game, cash);
    _nextWalkerTipMillis = now + Balance.walkerTipCooldownMs;
    logEvent('walker_tip', {'cash': cash});
    state = _snapshot();
    return cash;
  }

  void _scheduleNextVip(int now) {
    final span = Balance.vipSpawnMaxMs - Balance.vipSpawnMinMs;
    _nextVipMillis = now + Balance.vipSpawnMinMs + _random.nextInt(span + 1);
  }

  /// Cập nhật vòng đời VIP mỗi tick (song song với mèo).
  void _updateVip(int now) {
    if (!_vipVisible && now >= _nextVipMillis) {
      _vipVisible = true;
      _vipShownAtMillis = now;
    } else if (_vipVisible && now - _vipShownAtMillis >= Balance.vipLingerMs) {
      _vipVisible = false;
      _scheduleNextVip(now);
    }
  }

  /// Ép hiện VIP ngay (chỉ dùng cho test).
  @visibleForTesting
  void debugSpawnVip() {
    _vipVisible = true;
    _vipShownAtMillis = _clock();
    state = _snapshot();
  }

  // --- Đối thủ cạnh tranh ---

  void _scheduleNextRivalEvent(int now) {
    final span =
        Balance.rivalEventSpawnMaxMs - Balance.rivalEventSpawnMinMs;
    _nextRivalEventMillis =
        now + Balance.rivalEventSpawnMinMs + _random.nextInt(span + 1);
  }

  /// Vòng đời sự kiện đối thủ mỗi tick: tới giờ & chưa có sự kiện chờ → tung một
  /// sự kiện ngẫu nhiên. Đồng thời chốt "hạ đối thủ" khi đủ điều kiện.
  void _updateRival(int now) {
    if (!rivalActive(_game)) return;
    if (_rivalEventPending == null && now >= _nextRivalEventMillis) {
      _rivalEventPending = RivalEventType
          .values[_random.nextInt(RivalEventType.values.length)];
    }
    if (rivalDefeatable(_game)) {
      _game.rivalDefeated = true;
      _rivalEventPending = null;
      unawaited(saveNow());
    }
  }

  void _applyRivalOutcome(RivalOutcome o) {
    _game.money -= o.spendMoney;
    _game.gems -= o.spendGems;
    _game.rivalPressureSeconds =
        max(0.0, _game.rivalPressureSeconds + o.pressureDelta);
    if (o.modifierSeconds > 0) {
      _rivalModMult = o.modifierMult;
      _rivalModUntilMillis = _clock() + o.modifierSeconds * 1000;
    }
  }

  /// Hai lựa chọn đối phó cho sự kiện đối thủ đang chờ (rỗng nếu không có sự
  /// kiện). Chi phí theo % Xu hiện có nên tính lúc gọi.
  List<RivalOutcome> pendingRivalOptions() {
    final type = _rivalEventPending;
    return type == null ? const [] : rivalOptions(_game, type);
  }

  /// Lựa chọn [optionIndex] có đủ tài nguyên để chọn không.
  bool rivalOptionAffordable(int optionIndex) {
    final opts = pendingRivalOptions();
    return optionIndex >= 0 &&
        optionIndex < opts.length &&
        opts[optionIndex].affordableFor(_game);
  }

  /// Đối phó sự kiện đối thủ bằng lựa chọn [optionIndex] (0/1). Trả về false nếu
  /// không đủ tài nguyên hoặc không có sự kiện. Lưu ngay (có tiêu 💎).
  bool resolveRivalEvent(int optionIndex) {
    final type = _rivalEventPending;
    if (type == null) return false;
    final outcome = rivalOptions(_game, type)[optionIndex];
    if (!outcome.affordableFor(_game)) return false;
    _applyRivalOutcome(outcome);
    _rivalEventPending = null;
    _scheduleNextRivalEvent(_clock());
    if (rivalDefeatable(_game)) _game.rivalDefeated = true;
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  /// Phớt lờ sự kiện đối thủ: đối thủ lấn tới + debuff tạm.
  void ignoreRivalEvent() {
    if (_rivalEventPending == null) return;
    _applyRivalOutcome(rivalIgnoreOutcome);
    _rivalEventPending = null;
    _scheduleNextRivalEvent(_clock());
    unawaited(saveNow());
    state = _snapshot();
  }

  /// UI đã hiển thị xong một chương truyện (nút "Tiếp tục"): bump con trỏ chương.
  /// Với chương lựa chọn, con trỏ vẫn bump nhưng `pendingStoryChapterId` còn trả
  /// lại chính nó tới khi [makeStoryChoice] được gọi.
  void acknowledgeStoryBeat() {
    final id = pendingChapterId(_game);
    if (id == null) return;
    final firstTime = id > _game.storyChapter;
    markChapterSeen(_game, id);
    if (firstTime && id == rivalIntroChapter) {
      _scheduleNextRivalEvent(_clock());
    }
    // Vừa xem xong chương cuối lần đầu — chốt mốc thời gian hoàn thành cốt
    // truyện (giây thực tế kể từ firstPlayedMillis), dùng cho Bảng xếp hạng
    // tốc độ. Ghi 1 lần, không đổi lại (giống storyChoiceA/B/C/D).
    if (firstTime) _stampStoryFinales(id, exact: true);
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Chốt mốc thời gian hoàn thành cốt truyện (giây thực tế từ firstPlayedMillis)
  /// cho bảng "Hồi 1" (Chương 18), "Hồi 2" (Chương 28) và "Hồi 3" (Chương 36).
  /// Mỗi mốc ghi đúng 1 lần. [exact] = chương vừa xem xong (== mốc); false =
  /// save đã ở chương >= mốc (bù mốc lúc mở app).
  void _stampStoryFinales(int chapter, {required bool exact}) {
    // firstPlayedMillis là giá trị ĐOÁN (save cũ chưa từng có mốc thật, xem
    // GameState.firstPlayedIsEstimate) → `clock - firstPlayedMillis` có thể
    // ra một con số nhỏ giả tạo (đo được trên bảng xếp hạng thật: 86s, 150s
    // cho save lẽ ra phải mất hàng giờ mới lên tới GĐ12). Không chốt gì cả
    // còn hơn chốt sai — bỏ qua vĩnh viễn cho save này, không phải lỗi.
    if (_game.firstPlayedIsEstimate) return;
    bool hit(int finale) => exact ? chapter == finale : chapter >= finale;
    final seconds = max(1, (_clock() - _game.firstPlayedMillis) ~/ 1000);
    if (hit(storyFinaleChapterId) && _game.storyCompleteSeconds == null) {
      _game.storyCompleteSeconds = seconds;
    }
    if (hit(storyExtendedFinaleChapterId) &&
        _game.storyExtCompleteSeconds == null) {
      _game.storyExtCompleteSeconds = seconds;
    }
    if (hit(storyThirdActFinaleChapterId) &&
        _game.storyThirdActCompleteSeconds == null) {
      _game.storyThirdActCompleteSeconds = seconds;
    }
    if (hit(storyFourthActFinaleChapterId) &&
        _game.storyFourthActCompleteSeconds == null) {
      _game.storyFourthActCompleteSeconds = seconds;
    }
  }

  /// Ghi lựa chọn nhánh cho chương đang hiển thị. Trả về true nếu vừa ghi.
  bool makeStoryChoice(String optionKey) {
    final id = pendingChapterId(_game);
    if (id == null) return false;
    if (!applyStoryChoice(_game, id, optionKey)) return false;
    final firstTime = id > _game.storyChapter;
    markChapterSeen(_game, id);
    // Bug thật (2026-09-12): Chương 18 (chương CUỐI) cũng là chương lựa chọn
    // — story_dialog.dart không hề render nút "Tiếp tục" cho chương lựa chọn
    // (actions: isChoice ? null : [...]), chỉ có 2 nút chọn nhánh gọi
    // onChoose → hàm này. Trước đây mốc storyCompleteSeconds CHỈ được chốt ở
    // acknowledgeStoryBeat() (nhánh "Tiếp tục") — nghĩa là không người chơi
    // thật nào từng kích hoạt được nó khi hoàn thành cốt truyện thật sự, làm
    // Bảng xếp hạng tốc độ hoàn thành không bao giờ có dữ liệu thật. Chốt
    // cùng logic ở đây, giống hệt acknowledgeStoryBeat.
    if (firstTime) _stampStoryFinales(id, exact: true);
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  /// Ép con trỏ chương (chỉ dùng cho test).
  @visibleForTesting
  void debugSetStoryChapter(int chapter) {
    _game.storyChapter = chapter;
    if (rivalActive(_game)) _scheduleNextRivalEvent(_clock());
    state = _snapshot();
  }

  /// Ép hiện một sự kiện đối thủ ngay (chỉ dùng cho test).
  @visibleForTesting
  void debugSpawnRivalEvent(RivalEventType type) {
    _rivalEventPending = type;
    state = _snapshot();
  }

  /// Trạng thái game đang giữ (chỉ cho test: đọc tiến độ nhiệm vụ/ô nhớ không có trong snapshot).
  @visibleForTesting
  GameState get debugGame => _game;

  /// Trạng thái gốc CHỈ ĐỌC cho màn Thẻ Mùa (hàm thuần `seasonCanClaim`/`seasonClaimable` cần GameState). Không ghi qua đây.
  GameState get gameStateForSeason => _game;

  /// Chạy một nhịp tick (chỉ dùng cho test, thay cho việc chờ timer thật).
  @visibleForTesting
  void debugTick() => _onTick();

  /// Cộng tiền ngay (chỉ dùng cho test).
  @visibleForTesting
  void debugGrantCash(double amount) {
    grantBonus(_game, amount);
    state = _snapshot();
  }

  /// Đếm số cấp nâng cấp: vừa vào [GameState.buyCount] (nhiệm vụ chuỗi) vừa vào
  /// nhiệm vụ ngày "Nâng cấp". Đếm SỐ LẦN MUA, không đếm cấp hiện có — nên
  /// Nhượng quyền/Kỷ Nguyên (reset cấp) không làm tiến độ ngày tụt.
  void _addBuys(int n) {
    if (n <= 0) return;
    if (_game.buyCount == 0) logEvent('first_buy');
    _game.buyCount += n;
    addDailyProgress(_game, DailyQuestKind.buy, n.toDouble());
  }

  /// Sang ngày (UTC) mới thì đổi bộ nhiệm vụ ngày. Gọi TRƯỚC khi cộng tiền
  /// offline để Xu lúc vắng tính vào ngày hôm nay, không bị xoá ngay sau đó.
  void _rollDaily() {
    rollGuildWeek(_game, _clock());
    rollEvent(
        _game, DateTime.fromMillisecondsSinceEpoch(_clock(), isUtc: true));
    rollWeeklyQuests(_game, _clock());
    rollMonthlyChallenge(_game, _clock());
    rollRecap(_game, _clock());
    rollDailyQuests(
      _game,
      _clock(),
      effectiveIncomePerSecond(_game, Balance.generators,
          bonusPerStar: Balance.bonusPerStar),
    );
  }

  /// Nhận thưởng nhiệm vụ sự kiện [index] (0..3). Trả về 💎 (0 nếu không hợp lệ).
  int claimEventQuestReward(int index) {
    final gems = claimEventQuest(_game, index, _nowUtc());
    if (gems > 0) {
      unawaited(saveNow());
      state = _snapshot();
    }
    return gems;
  }

  /// Đổi điểm sự kiện lấy món lễ hội [itemId].
  bool redeemEventReward(String itemId) {
    final ok = redeemEventItem(_game, itemId, _nowUtc());
    if (ok) {
      logEvent('event_item_redeemed', {'item': itemId});
      unawaited(saveNow());
      state = _snapshot();
    }
    return ok;
  }

  /// Nhận thưởng mốc tuần [index] của hội SAU KHI server đã xác nhận (xem
  /// GuildController.claim). 💎 + (mốc cuối) 1 phụ kiện. Lưu ngay.
  AccessoryDrop? grantGuildReward(int index) {
    if (index < 0 || index >= guildMilestones.length) return null;
    final ms = guildMilestones[index];
    _game.gems += ms.gems;
    final drop = ms.accessory ? _dropAccessory(source: 'guild') : null;
    logEvent('guild_reward_claimed', {'milestone': index + 1});
    unawaited(saveNow());
    state = _snapshot();
    return drop;
  }

  /// Trừ phí tạo hội SAU KHI server đã tạo xong. Trả false nếu lúc này không đủ
  /// 💎 (vừa tiêu mất giữa chừng) — khi đó không trừ âm. Lưu ngay.
  bool chargeGuildCreation() {
    final cost = guildCreateCostFor(topupVipLevel(_game.vipExp));
    if (_game.gems < cost) return false;
    _game.gems -= cost;
    logEvent('guild_created', {'cost': cost});
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  /// Trừ [cost] 💎 sau khi server đã mở thêm chỗ cho hội.
  bool chargeGuildExpansion(int cost) {
    if (_game.gems < cost) return false;
    _game.gems -= cost;
    logEvent('guild_expanded', {'cost': cost});
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  /// Áp buff hội theo số giây server báo còn lại (0 = hết/không ở hội). Dùng đồng
  /// hồ máy chỉ để đếm ngược phần còn lại, nên chỉnh giờ máy không kéo dài buff.
  void applyGuildBuff(int secondsLeft) {
    final until = secondsLeft > 0 ? _clock() + secondsLeft * 1000 : 0;
    if (until == _game.guildBuffUntilMillis) return;
    _game.guildBuffUntilMillis = until;
    unawaited(saveNow());
    state = _snapshot();
  }

  void setGuildJoined(bool joined) {
    if (_game.guildJoined == joined) return;
    _game.guildJoined = joined;
    if (!joined) _game.guildVipBonusPct = 0; // rời/bị kick hội → mất thưởng ngay
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Áp % thưởng thu nhập từ thành viên VIP của hội (server báo), kẹp 0..[guildVipBonusCap].
  void applyGuildVipBonus(int pct) {
    // Không ở hội thì không có thưởng (chặn cả trường hợp RPC trễ báo về sau khi đã rời hội).
    final v = _game.guildJoined ? pct.clamp(0, guildVipBonusCap) : 0;
    if (v == _game.guildVipBonusPct) return;
    _game.guildVipBonusPct = v;
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Trừ 💎 nạp vào hội SAU KHI server đã ghi nhận. Trả false nếu lúc này không đủ.
  bool chargeGuildDonation(int gems) {
    if (gems <= 0 || _game.gems < gems) return false;
    _game.gems -= gems;
    logEvent('guild_donated', {'gems': gems});
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  /// Trừ 💎 tặng hội viên SAU KHI server đã ghi nhận. Trả false nếu lúc này không đủ.
  bool chargeGuildGift(int gems) {
    if (gems <= 0 || _game.gems < gems) return false;
    _game.gems -= gems;
    logEvent('guild_gift_sent', {'gems': gems});
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  /// Cộng 💎 quà hội viên tặng SAU KHI server xác nhận nhận thành công.
  void grantGuildGift(int gems) {
    if (gems <= 0) return;
    grantGems(_game, gems.toDouble());
    logEvent('guild_gift_received', {'gems': gems});
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Cộng 💎 rương boss Hội SAU KHI server xác nhận.
  void grantGuildBossGems(int gems) {
    if (gems <= 0) return;
    grantGems(_game, gems.toDouble());
    logEvent('guild_boss_claimed', {'gems': gems});
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Quà bạn bè (SAU KHI server xác nhận): mỗi quà = [friendGiftSeconds] giây thu nhập, sàn [friendGiftFloor] Xu.
  /// Trả số Xu cộng vào.
  double grantFriendGift(int count) {
    if (count <= 0) return 0;
    final perGift = max(
        effectiveIncomePerSecond(_game, Balance.generators, bonusPerStar: Balance.bonusPerStar) * friendGiftSeconds,
        friendGiftFloor);
    final reward = perGift * count;
    grantBonus(_game, reward);
    unawaited(saveNow());
    state = _snapshot();
    return reward;
  }

  /// Cộng 💎 thưởng top bảng xếp hạng tuần SAU KHI server xác nhận.
  void grantLeaderboardRewardGems(int gems) {
    if (gems <= 0) return;
    grantGems(_game, gems.toDouble());
    logEvent('lb_reward_claimed', {'gems': gems});
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Cấp phụ kiện hội đã đổi (hoặc khôi phục từ server khi mất save). Chỉ nhận id có
  /// trong cửa hàng hội; trả số món MỚI thêm vào.
  int grantGuildItems(Iterable<String> ids) {
    final valid = guildAccessories.map((a) => a.id).toSet();
    var added = 0;
    for (final id in ids) {
      if (valid.contains(id) && !_game.ownedLimited.contains(id)) {
        _game.ownedLimited.add(id);
        added++;
      }
    }
    if (added > 0) {
      unawaited(saveNow());
      state = _snapshot();
    }
    return added;
  }

  DateTime _nowUtc() =>
      DateTime.fromMillisecondsSinceEpoch(_clock(), isUtc: true);

  /// Nhận thưởng nhiệm vụ ngày thứ [index] (0..2). Trả về 💎 nhận (0 nếu chưa
  /// xong/đã nhận). Lưu ngay vì 💎 là premium.
  int claimDailyQuestReward(int index) {
    final gems = claimDailyQuest(_game, index);
    if (gems > 0) {
      seasonEarn(_game, SeasonSource.dailyQuest, _clock());
      unawaited(saveNow());
      state = _snapshot();
    }
    return gems;
  }

  /// Nhận thưởng thử thách ngày thứ [index]. Trả về 💎 nhận (0 nếu chưa xong/đã nhận). Lưu ngay vì 💎 là premium.
  int claimChallengeReward(int index) {
    final gems = claimChallenge(_game, index);
    if (gems > 0) {
      unawaited(saveNow());
      state = _snapshot();
    }
    return gems;
  }

  /// Nhận thưởng "xong cả bộ thử thách" (một lần/ngày). 0 nếu chưa đủ điều kiện.
  int claimChallengeBonusReward() {
    final gems = claimChallengeBonus(_game);
    if (gems > 0) {
      seasonEarn(_game, SeasonSource.challengeBonus, _clock());
      unawaited(saveNow());
      state = _snapshot();
    }
    return gems;
  }

  /// Nhận thưởng nhiệm vụ tuần thứ [index] (0..2). Trả về 💎 nhận (0 nếu chưa xong/đã nhận).
  int claimWeeklyQuestReward(int index) {
    final gems = claimWeeklyQuest(_game, index);
    if (gems > 0) {
      seasonEarn(_game, SeasonSource.weeklyQuest, _clock());
      unawaited(saveNow());
      state = _snapshot();
    }
    return gems;
  }

  /// Nhận thưởng mục Thử thách tháng [k]. Trả về 💎 nhận (0 nếu chưa xong/đã nhận).
  int claimMonthlyReward(MonthlyKind k) {
    final gems = claimMonthly(_game, k);
    if (gems > 0) {
      unawaited(saveNow());
      state = _snapshot();
    }
    return gems;
  }

  /// Mở rương tháng: 💎 + 1 phụ kiện Sử thi trở lên (xem [lastAccessoryDrop]). 0 nếu chưa đủ điều kiện.
  int claimMonthlyChestReward() {
    lastAccessoryDrop = null;
    final gems = claimMonthlyChest(_game);
    if (gems > 0) {
      _dropAccessory(source: 'monthly_challenge', minRarity: AccessoryRarity.epic);
      unawaited(saveNow());
      state = _snapshot();
    }
    return gems;
  }

  /// Mở rương tuần: 💎 + 1 phụ kiện Hiếm trở lên (xem [lastAccessoryDrop]). 0 nếu chưa đủ điều kiện.
  int claimWeeklyChestReward() {
    lastAccessoryDrop = null;
    final gems = claimWeeklyChest(_game);
    if (gems > 0) {
      _dropAccessory(source: 'weekly_quest', minRarity: AccessoryRarity.rare);
      seasonEarn(_game, SeasonSource.weeklyChest, _clock());
      unawaited(saveNow());
      state = _snapshot();
    }
    return gems;
  }

  /// Một giao dịch ở Chợ (đăng bán hoặc mua thành công) — tính cho nhiệm vụ tuần.
  void recordMarketTrade() {
    addWeeklyProgress(_game, WeeklyQuestKind.trade, 1);
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Nhận thưởng "xong cả 3 nhiệm vụ ngày" — kèm rớt 1 phụ kiện sưu tập
  /// (trùng thì quy đổi 💎, xem grantAccessory). Không đổi chữ ký trả về
  /// (int gems) để khỏi đụng `claim()` helper dùng chung ở daily_quests_dialog.dart
  /// — phụ kiện vừa nhận không có popup riêng, xem ở màn "Kho phụ kiện".
  /// Lần rớt phụ kiện gần nhất (nhiệm vụ ngày hoặc rương vòng quay) — KHÔNG lưu, chỉ để UI
  /// đọc ngay sau khi nhận và hiện "khoảnh khắc nhận".
  AccessoryDrop? lastAccessoryDrop;

  /// 🧪 Tinh chất của ván Ghép 3 vừa ghi ([grantMatch3Result]); 0 nếu không phá kỷ lục sao.
  int lastMatch3Essence = 0;

  /// Rớt 1 phụ kiện ngẫu nhiên: cấp cho ván, ghi nhận lên server NGAY (không đợi lúc đăng
  /// bán — xem _registerAccessoryDropServerSide và PROPOSAL_ACCESSORY_MARKET.md §0 cho lý do:
  /// chặn thông đồng 2 tài khoản bơm phụ kiện giả). Fire-and-forget: không chặn/trễ việc
  /// nhận thưởng cục bộ. Dùng chung cho nhiệm vụ ngày và rương vòng quay.
  AccessoryDrop _dropAccessory({
    required String source,
    AccessoryRarity? rarity,
    AccessoryRarity minRarity = AccessoryRarity.common,
  }) {
    final nowUtc = DateTime.fromMillisecondsSinceEpoch(_clock(), isUtc: true);
    final weekend = weekendEventActive(nowUtc) || seasonPackActive(nowUtc);
    final rolled = rarity == null
        ? rollAccessoryWith(_random, weekend: weekend, min: minRarity)
        : rollAccessoryOfRarity(rarity, _random.nextDouble());
    final isNew = grantAccessory(_game, rolled);
    unawaited(
      _registerAccessoryDropServerSide(
        rolled.id,
        1 + (_game.accessorySpares[rolled.id] ?? 0),
      ),
    );
    logEvent('accessory_dropped', {
      'source': source,
      'accessory': rolled.id,
      'rarity': rolled.rarity.name,
      'isNew': isNew,
      'weekend': weekend,
    });
    return lastAccessoryDrop = AccessoryDrop(rolled, isNew: isNew);
  }

  /// Ghi 1 sự kiện analytics (best-effort, không bao giờ ném). Public để Chợ
  /// (controller riêng) dùng chung cùng đường ghi.
  void logEvent(String event, [Map<String, dynamic> props = const {}]) =>
      unawaited(_analytics?.log(event, props));

  @visibleForTesting
  set debugAnalytics(AnalyticsRepository? repo) => _analyticsRepo = repo;

  /// Mua gói phụ kiện bằng 💎. Null nếu thiếu 💎. Lưu ngay (💎 là premium).
  AccessoryDrop? buyAccessoryPack(AccessoryPack pack) {
    final cost =
        pack.cost(DateTime.fromMillisecondsSinceEpoch(_clock(), isUtc: true));
    if (_game.gems < cost) return null;
    _game.gems -= cost;
    final drop =
        _dropAccessory(source: 'pack_${pack.name}', minRarity: pack.minRarity);
    logEvent('accessory_pack_bought', {'pack': pack.name, 'gems': cost});
    unawaited(saveNow());
    state = _snapshot();
    return drop;
  }

  /// Vòng quay phụ kiện. [withAd]: người dùng đã xem xong QC (UI lo) — tốn 1 lượt
  /// trong hạn mức ngày; ngược lại trừ [Balance.accessorySpinGems] 💎. Null nếu hết
  /// lượt / thiếu 💎 (không đổi gì).
  AccessoryDrop? spinAccessoryWheel({required bool withAd}) {
    final now = _clock();
    if (withAd) {
      if (accessoryAdSpinsLeft(_game, now) <= 0) return null;
      if (_game.accessoryAdSpinDay != dayIndex(now)) {
        _game.accessoryAdSpinDay = dayIndex(now);
        _game.accessoryAdSpins = 0;
      }
      _game.accessoryAdSpins++;
    } else {
      if (_game.gems < Balance.accessorySpinGems) return null;
      _game.gems -= Balance.accessorySpinGems;
    }
    final drop = _dropAccessory(source: withAd ? 'wheel_ad' : 'wheel_gems');
    unawaited(saveNow());
    state = _snapshot();
    return drop;
  }

  /// Mua Gói Lễ Hội (phụ kiện độc quyền) đang bán. Null nếu không có dịp lễ nào
  /// hoặc thiếu 💎. Lưu ngay.
  AccessoryDrop? buyFestivalPack() {
    final f = activeFestival(
        DateTime.fromMillisecondsSinceEpoch(_clock(), isUtc: true));
    if (f == null || _game.gems < Balance.festivalPackGems) return null;
    _game.gems -= Balance.festivalPackGems;
    final item = pickFestivalItem(_game, f, _random.nextDouble());
    final isNew = grantFestivalItem(_game, item);
    logEvent('festival_pack_bought',
        {'festival': f.id, 'item': item.id, 'isNew': isNew});
    unawaited(saveNow());
    state = _snapshot();
    return lastAccessoryDrop = AccessoryDrop(item, isNew: isNew);
  }

  /// Lượt rớt phụ kiện thưởng xem QC (người dùng đã xem xong QC ở UI): 1 lần/ngày,
  /// chỉ sau khi nhận thưởng "xong cả bộ" nhiệm vụ ngày. Null nếu không hợp lệ.
  AccessoryDrop? claimAdAccessoryDrop() {
    if (!accessoryAdDropAvailable(_game, _clock())) return null;
    _game.accessoryAdDropDay = dayIndex(_clock());
    final drop = _dropAccessory(source: 'ad');
    unawaited(saveNow());
    state = _snapshot();
    return drop;
  }

  int claimDailyBonus() {
    final gems = claimDailyQuestBonus(_game);
    if (gems > 0) {
      _dropAccessory(source: 'daily_quest');
      seasonEarn(_game, SeasonSource.dailyBonus, _clock());
      unawaited(saveNow());
      state = _snapshot();
    }
    return gems;
  }

  /// Chợ Phụ kiện: bớt 1 món khỏi kho local NGAY sau khi đăng bán thành công
  /// trên server (xem AccessoryMarketController.listItem). Lưu ngay (không
  /// đợi tick nền) để giảm cửa sổ "hồi sinh" món đã bán qua đồng bộ đa máy
  /// — xem PROPOSAL_ACCESSORY_MARKET.md §5.
  void removeOwnedAccessoryLocally(String accessoryId) {
    final spare = _game.accessorySpares[accessoryId] ?? 0;
    if (spare > 1) {
      _game.accessorySpares[accessoryId] = spare - 1;
    } else if (spare == 1) {
      _game.accessorySpares.remove(accessoryId);
    } else if (!_game.ownedAccessories.remove(accessoryId)) {
      return;
    } else {
      // Bán nốt bản cuối → không còn món để trưng bày.
      _game.equippedAccessories.remove(accessoryId);
    }
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Bật/tắt trang bị [accessoryId] (vừa trưng bày quanh cốc, vừa cho buff — xem accessory_loadout.dart).
  /// Chỉ trang bị món ĐANG CÓ, tối đa [maxEquippedFor] chỗ. Lấp ô trống luôn được; THÁO/thay thì cần
  /// hết khoá ([GameState.equipLockUntilMillis]) rồi khoá tiếp [Balance.equipSwapLockMinutes] phút.
  EquipResult tryToggleEquippedAccessory(String accessoryId) {
    final equipped = _game.equippedAccessories;
    final now = _clock();
    if (equipped.contains(accessoryId)) {
      if (now < _game.equipLockUntilMillis) return EquipResult.locked;
      equipped.remove(accessoryId);
      _game.equipLockUntilMillis = now + Balance.equipSwapLockMinutes * 60000;
      _afterEquipChange();
      return EquipResult.removed;
    }
    if (!ownsAccessory(_game, accessoryId)) return EquipResult.notOwned;
    if (equipped.length >= maxEquippedFor(vip: vipActive(_game, now))) {
      return EquipResult.full;
    }
    equipped.add(accessoryId);
    _afterEquipChange();
    return EquipResult.equipped;
  }

  /// Giữ API cũ: true nếu trạng thái trang bị đã đổi (thêm hoặc bớt).
  bool toggleEquippedAccessory(String accessoryId) {
    final r = tryToggleEquippedAccessory(accessoryId);
    return r == EquipResult.equipped || r == EquipResult.removed;
  }

  /// Mở khoá đổi trang bị ngay (sau khi xem quảng cáo thưởng, hoặc người gỡ QC/VIP bấm thẳng).
  void unlockEquipSwap() {
    if (_game.equipLockUntilMillis == 0) return;
    _game.equipLockUntilMillis = 0;
    _afterEquipChange();
  }

  void _afterEquipChange() {
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Chợ Phụ kiện: thêm 1 món vào kho local sau khi mua hoặc huỷ đăng thành
  /// công trên server (xem AccessoryMarketController.buyItem/cancelItem).
  void addOwnedAccessoryLocally(String accessoryId) {
    if (_game.ownedAccessories.contains(accessoryId)) {
      _game.accessorySpares[accessoryId] =
          (_game.accessorySpares[accessoryId] ?? 0) + 1;
    } else {
      _game.ownedAccessories.add(accessoryId);
    }
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Chạm ly → +tiền (nhân boost Mưa vàng nếu đang có). Trả về số Xu vừa nhận
  /// để UI hiện hiệu ứng "+X" bay lên.
  double tapCup() {
    if (_game.tapCount++ == 0) logEvent('first_tap');
    addDailyProgress(_game, DailyQuestKind.tap, 1);
    addDungeon(_game, DungeonBar.tap, 1, _clock());
    final gained =
        tap(_game,
            boostMultiplier: _timedMultiplier());
    state = _snapshot();
    return gained;
  }

  /// Nâng cấp một nguồn thu. Trả về true nếu đủ tiền và mua thành công.
  bool buy(String generatorId) {
    final ok = buyUpgrade(_game, generatorId);
    if (ok) {
      _addBuys(1);
      _awardAchievements();
      state = _snapshot();
    }
    return ok;
  }

  /// Mua liền [count] cấp (nút "×10"). Trả về số cấp thực mua (0 nếu thiếu tiền).
  int buyBulk(String generatorId, int count) {
    final bought = buyUpgradeBulk(_game, generatorId, count);
    if (bought > 0) {
      _addBuys(bought);
      _awardAchievements();
      state = _snapshot();
    }
    return bought;
  }

  /// Mua tối đa số cấp có thể (nút "MAX"). Trả về số cấp thực mua.
  int buyMax(String generatorId) {
    final config = Balance.generators.firstWhere((c) => c.id == generatorId);
    final count = maxAffordableLevels(
      config,
      _game.levels[generatorId] ?? 0,
      _game.money,
      upgradeCostMultiplierFor(_game),
    );
    return buyBulk(generatorId, count);
  }

  /// Nhận thưởng nhiệm vụ hiện tại (nếu đã đạt) và sang nhiệm vụ kế. Trả về gems
  /// nhận (0 nếu chưa đạt). Lưu ngay vì gems premium.
  int claimCurrentQuest() {
    final gems = claimQuest(_game);
    if (gems > 0) {
      unawaited(saveNow());
      state = _snapshot();
    }
    return gems;
  }

  /// Mở khóa giai đoạn kế tiếp bằng tiền. Trả về true nếu thành công.
  bool unlockStage() {
    final ok = unlockNextStage(_game);
    if (ok) {
      _awardAchievements();
      unawaited(saveNow());
      logEvent('stage_reached', {'stage': _game.stage});
      state = _snapshot();
    }
    return ok;
  }

  /// Mua vật phẩm Kim Cương "Tăng thu nhập". Lưu ngay vì gems là premium.
  bool buyGemBoostUpgrade() {
    final ok = buyGemBoost(_game);
    if (ok) {
      unawaited(saveNow());
      state = _snapshot();
    }
    return ok;
  }

  /// Mua vật phẩm Kim Cương "Kho lạnh offline". Lưu ngay vì gems là premium.
  bool buyOfflineCapUpgrade() {
    final ok = buyOfflineCap(_game);
    if (ok) {
      unawaited(saveNow());
      state = _snapshot();
    }
    return ok;
  }

  /// "Mở giai đoạn tức thì" bằng 💎. Trả về true nếu thành công.
  bool buyInstantStage() {
    final ok = buyInstantStageUnlock(_game);
    if (ok) {
      _awardAchievements();
      unawaited(saveNow());
      logEvent('stage_reached', {'stage': _game.stage});
      state = _snapshot();
    }
    return ok;
  }

  /// "Tua nhanh" bằng 💎. Trả về số Xu vừa cộng (0 nếu thiếu 💎 / chưa có thu nhập).
  double buyGemTimeSkipReward() {
    final reward = buyGemTimeSkip(_game, _clock());
    if (reward > 0) {
      unawaited(saveNow());
      state = _snapshot();
    }
    return reward;
  }

  /// Mua "Món của ngày" (mỗi ngày UTC một lần): phụ kiện đích danh bằng 💎. Null nếu hôm nay đã mua hoặc thiếu 💎.
  AccessoryDrop? buyDailyItem() {
    final today = dayIndex(_clock());
    if (_game.dailyItemDay == today) return null;
    final item = dailyItemFor(today, _game.ownedAccessories.toSet());
    final price = dailyItemPrice(item.rarity);
    if (_game.gems < price) return null;
    _game.gems -= price;
    final isNew = grantAccessory(_game, item);
    unawaited(_registerAccessoryDropServerSide(item.id, 1 + (_game.accessorySpares[item.id] ?? 0)));
    _game.dailyItemDay = today;
    logEvent('daily_item_bought', {'accessory': item.id, 'rarity': item.rarity.name, 'gems': price, 'isNew': isNew});
    unawaited(saveNow());
    state = _snapshot();
    return lastAccessoryDrop = AccessoryDrop(item, isNew: isNew);
  }

  /// Mua đường Cao cấp của Thẻ Mùa bằng 💎. False nếu đã mua hoặc thiếu 💎.
  bool buySeasonPremium() {
    seasonSync(_game, _clock());
    if (_game.seasonPremium || _game.gems < seasonPremiumGems) return false;
    _game.gems -= seasonPremiumGems;
    _game.seasonPremium = true;
    logEvent('season_premium_bought', {'season': _game.seasonId, 'gems': seasonPremiumGems});
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  /// Nhận thưởng bậc [tier] của Thẻ Mùa (đường [premium] hoặc miễn phí). Null nếu chưa đủ điều kiện/đã nhận.
  ({int gems, int essence, AccessoryDrop? drop})? claimSeasonTier(int tier, {required bool premium}) {
    seasonSync(_game, _clock());
    if (!seasonCanClaim(_game, tier, premium: premium)) return null;
    final r = premium ? seasonPremiumReward(tier) : seasonFreeReward(tier);
    (premium ? _game.seasonPremiumClaimed : _game.seasonFreeClaimed).add(tier);
    if (r.gems > 0) grantGems(_game, r.gems.toDouble());
    if (r.essence > 0) _game.essence += r.essence;
    AccessoryDrop? drop;
    if (r.exclusive) {
      // Món độc quyền của mùa (nhóm độc quyền: không tính bộ sưu tập chính, không lên Chợ).
      final items = seasonItemsFor(_game.seasonId);
      final item = premium ? items.premium : items.free;
      drop = lastAccessoryDrop = AccessoryDrop(item, isNew: grantFestivalItem(_game, item));
    } else if (r.accessory != null) {
      drop = _dropAccessory(source: premium ? 'season_premium' : 'season_free', minRarity: r.accessory!);
    }
    logEvent('season_tier_claimed', {'season': _game.seasonId, 'tier': tier, 'premium': premium});
    unawaited(saveNow());
    state = _snapshot();
    return (gems: r.gems, essence: r.essence, drop: drop);
  }

  /// Mua "Ưu đãi hôm nay" (mỗi ngày UTC một lần): gói phụ kiện hoặc tua nhanh với giá đã giảm.
  /// Null nếu hôm nay đã mua, thiếu 💎 hoặc (tua nhanh) chưa có thu nhập — không đổi gì. Lưu ngay.
  ({double cash, AccessoryDrop? drop})? buyDailyDeal() {
    final now = _clock();
    final today = dayIndex(now);
    if (_game.dealClaimedDay == today) return null;
    final deal = dailyDealFor(today);
    var cash = 0.0;
    AccessoryDrop? drop;
    if (deal.kind == DealKind.timeSkip) {
      cash = claimTimeSkipDeal(_game, deal.price);
      if (cash <= 0) return null;
    } else {
      if (_game.gems < deal.price) return null;
      _game.gems -= deal.price;
      drop = _dropAccessory(
          source: 'deal_${deal.kind.name}', minRarity: deal.pack!.minRarity);
    }
    _game.dealClaimedDay = today;
    logEvent('daily_deal_bought', {'deal': deal.kind.name, 'gems': deal.price});
    unawaited(saveNow());
    state = _snapshot();
    return (cash: cash, drop: drop);
  }

  /// Nhận thưởng đăng nhập hằng ngày. Trả về (gems nhận, streak mới); gems=0
  /// nếu chưa tới ngày mới. Lưu ngay vì gems là premium.
  ({int gems, int streak}) claimDailyReward(
      {bool restore = false, bool payGems = false}) {
    // Cứu streak: trả 💎 (hoặc đã xem QC → payGems=false). Thiếu 💎 → nhận thường.
    if (restore && !streakRestorable(_game, _clock())) restore = false;
    if (restore && payGems) {
      if (_game.gems < streakRestoreGems) {
        restore = false;
      } else {
        _game.gems -= streakRestoreGems;
      }
    }
    final gems = claimDaily(_game, _clock(),
        restore: restore, vipLevel: topupVipLevel(_game.vipExp));
    if (gems > 0) {
      seasonEarn(_game, SeasonSource.login, _clock());
      unawaited(saveNow());
      state = _snapshot();
    }
    return (gems: gems, streak: _game.dailyStreak);
  }

  /// Nâng perk "Siêu thu nhập" bằng ⭐ Sao. Lưu ngay (premium). True nếu mua được.
  bool buyPrestigeIncomeUpgrade() {
    final ok = buyPrestigeIncome(_game);
    if (ok) {
      unawaited(saveNow());
      state = _snapshot();
    }
    return ok;
  }

  /// Nâng perk "Siêu chạm" bằng ⭐ Sao. Lưu ngay (premium). True nếu mua được.
  bool buyPrestigeTapUpgrade() {
    final ok = buyPrestigeTap(_game);
    if (ok) {
      unawaited(saveNow());
      state = _snapshot();
    }
    return ok;
  }

  /// Nâng perk "Siêu offline" bằng ⭐ Sao. True nếu mua được.
  bool buyPrestigeOfflineUpgrade() => _buyPerk(() => buyPrestigeOffline(_game));

  /// Nâng perk "Vốn khởi nghiệp" bằng ⭐ Sao. True nếu mua được.
  bool buyPrestigeStartCashUpgrade() =>
      _buyPerk(() => buyPrestigeStartCash(_game));

  /// Nâng perk "Giữ giai đoạn" bằng ⭐ Sao. True nếu mua được.
  bool buyPrestigeKeepStageUpgrade() =>
      _buyPerk(() => buyPrestigeKeepStage(_game));

  /// Nâng perk "Mua sỉ" bằng ⭐ Sao. True nếu mua được.
  bool buyPrestigeDiscountUpgrade() => _buyPerk(() => buyPrestigeDiscount(_game));

  /// Mở khoá perk "Tự động mua" bằng ⭐ Sao. True nếu mua được.
  bool buyPrestigeAutoBuyUpgrade() => _buyPerk(() => buyPrestigeAutoBuy(_game));

  /// Bật/tắt công tắc auto-buy (chỉ có tác dụng khi có perk). Lưu ngay.
  void setAutoBuy(bool on) {
    if (_game.autoBuyEnabled == on) return;
    _game.autoBuyEnabled = on;
    unawaited(saveNow());
    state = _snapshot();
  }

  bool _buyPerk(bool Function() action) {
    final ok = action();
    if (ok) {
      unawaited(saveNow());
      state = _snapshot();
    }
    return ok;
  }

  /// Nhượng quyền. Trả về số Sao vừa nhận (0 nếu chưa đủ).
  double doPrestige({bool adBonus = false}) {
    // Đọc thu nhập TRƯỚC reset (sau reset thu nhập tụt về gần 0).
    final bonusCash = adBonus
        ? state.incomePerSecond * Balance.prestigeAdBonusSeconds
        : 0.0;
    final (stage, first) = (_game.stage, _game.prestigeStars == 0 && _game.ascensionCount == 0);
    final gained = prestige(_game);
    if (gained > 0) {
      addWeeklyProgress(_game, WeeklyQuestKind.prestige, 1);
      grantBonus(_game, bonusCash); // tự chặn NaN/Infinity
      _awardAchievements();
      unawaited(saveNow());
      unawaited(_analytics?.log('prestige', {
        'starsGained': gained,
        'totalStars': _game.prestigeStars,
        'stage': stage,
        'first': first,
      }));
      state = _snapshot();
    }
    return gained;
  }

  /// Kỷ Nguyên hoá (prestige tầng 2). Trả về số Điểm vừa nhận (0 nếu chưa đủ
  /// điều kiện — không đổi gì). Lưu NGAY: đây là reset lớn, kill app giữa
  /// chừng mà không lưu thì mất cả Điểm lẫn tiến độ.
  int doAscend() {
    final gained = ascend(_game);
    if (gained > 0) {
      _dropAccessory(
        source: 'ascension',
        rarity: _random.nextDouble() < Balance.ascensionLegendaryChance
            ? AccessoryRarity.legendary
            : AccessoryRarity.epic,
      );
      _awardAchievements();
      unawaited(saveNow());
      unawaited(_analytics?.log('ascend', {
        'pointsGained': gained,
        'ascensionCount': _game.ascensionCount,
      }));
      state = _snapshot();
    }
    return gained;
  }

  /// Nâng perk Di sản (thu nhập hoặc chạm) bằng ⏳ dư. false nếu chưa mở/thiếu ⏳/tối đa.
  bool buyLegacy({required bool tap}) {
    if (!legacyUnlocked(_game.ascensionCount)) return false;
    final lvl = tap ? _game.legacyTapLevel : _game.legacyIncomeLevel;
    if (lvl >= legacyMaxLevel) return false;
    final cost = legacyCost(lvl);
    if (ascensionPointsSpendable(_game) < cost) return false;
    if (tap) {
      _game.legacyTapLevel = lvl + 1;
    } else {
      _game.legacyIncomeLevel = lvl + 1;
    }
    logEvent('legacy_buy', {'tap': tap, 'level': lvl + 1});
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  bool buyAscensionIncomeUpgrade() => _buyPerk(() => buyAscensionIncome(_game));
  bool buyAscensionStarBonusUpgrade() =>
      _buyPerk(() => buyAscensionStarBonus(_game));
  bool buyAscensionStarGainUpgrade() =>
      _buyPerk(() => buyAscensionStarGain(_game));

  /// UI gọi khi app chuyển nền (AppLifecycleState.paused/hidden), CẠNH
  /// saveNow() chứ không thay — ghi thời lượng session vừa chơi. Phiên mới bắt
  /// đầu ở [handleResume], nên thời gian ở nền không bị tính.
  void endSession() {
    final start = _sessionStartMillis;
    if (start == null) return;
    final seconds = (_clock() - start) / 1000;
    if (seconds > 0) {
      unawaited(_analytics?.log('session_end', {'seconds': seconds}));
    }
    _sessionStartMillis = null;
  }

  /// Lưu ngay — UI gọi khi app chuyển nền (AppLifecycleState.paused). Đẩy
  /// kèm lên cloud (no-op nếu chưa liên kết email, hoặc nếu Supabase chưa
  /// init — VD chạy test không qua `main()` — xem [_cloudSave]).
  Future<void> saveNow() async {
    await _storage.save(_game, nowMillis: _clock());
    final cloud = _cloudSave;
    if (cloud != null) unawaited(_syncCloud(cloud));
  }

  /// Đẩy save lên cloud CÓ ĐIỀU KIỆN (xem
  /// CloudSaveRepository.pushIfCurrent) — KHÔNG ghi đè mù như trước đây.
  /// Nếu version cloud đã đổi (máy khác vừa lưu sau lần đồng bộ gần nhất
  /// của máy này), đánh dấu [_cloudConflictPending] thay vì âm thầm ghi đè
  /// — dialog Đồng bộ đám mây tự phát hiện cờ này và hỏi lại người chơi
  /// (khôi phục / giữ máy này) ở lần mở kế tiếp, tái dùng đúng luồng xung
  /// đột đã có lúc liên kết lần đầu. Xem known-issues-backlog memory mục 7.
  Future<void> _syncCloud(CloudSaveRepository cloud) async {
    if (!cloud.isLinked) return;
    try {
      final newVersion = await cloud.pushIfCurrent(_game.toJson(), _cloudVersion);
      if (newVersion != null) {
        applyCloudSyncVersion(newVersion);
      } else if (!_cloudConflictPending) {
        _cloudConflictPending = true;
        unawaited(_storage.saveCloudConflictPending(true));
      }
    } catch (_) {
      // Lỗi mạng — bỏ qua, saveNow() lần kế tiếp tự thử lại.
    }
  }

  /// Ghi nhận mốc đồng bộ cloud mới (sau push/pull thành công) + xoá cờ
  /// xung đột nếu có. Gọi từ [_syncCloud] và từ CloudSaveController (qua
  /// `onSyncVersionKnown`/`onRestore`) sau khi người chơi giải quyết xung
  /// đột (khôi phục hoặc giữ máy này) hoặc sau lần liên kết đầu tiên.
  void applyCloudSyncVersion(int version) {
    _cloudVersion = version;
    _cloudConflictPending = false;
    unawaited(_storage.saveCloudVersion(version));
    unawaited(_storage.saveCloudConflictPending(false));
  }

  /// true nếu lần lưu nền gần nhất phát hiện xung đột chưa xử lý — dialog
  /// Đồng bộ đám mây đọc qua đây để tự hỏi lại khi mở.
  bool get cloudConflictPending => _cloudConflictPending;

  /// Lazy + tự bắt lỗi: `Supabase.instance` ném assert nếu chưa gọi
  /// `Supabase.initialize()` (luôn đúng trong test, vì test dựng
  /// GameController thẳng qua ProviderScope, không qua `main()`). Đồng bộ
  /// cloud là tiện ích cộng thêm — KHÔNG được phép làm hỏng save local hay
  /// làm crash bất kỳ chỗ nào gọi saveNow() nếu Supabase có vấn đề.
  CloudSaveRepository? get _cloudSave {
    if (_cloudSaveRepo != null) return _cloudSaveRepo;
    try {
      return _cloudSaveRepo = CloudSaveRepository(Supabase.instance.client);
    } catch (_) {
      return null;
    }
  }

  /// Cùng nguyên tắc lazy + tự bắt lỗi như [_cloudSave] — analytics KHÔNG
  /// BAO GIỜ được phép ảnh hưởng gameplay (xem AnalyticsRepository).
  AnalyticsRepository? get _analytics {
    if (_analyticsRepo != null) return _analyticsRepo;
    try {
      return _analyticsRepo = AnalyticsRepository(
        Supabase.instance.client,
        ref.read(sharedPreferencesProvider),
      );
    } catch (_) {
      return null;
    }
  }

  /// Cùng nguyên tắc lazy + tự bắt lỗi như [_cloudSave] — ghi nhận rớt phụ
  /// kiện lên server KHÔNG BAO GIỜ được phép chặn/làm hỏng việc nhận thưởng
  /// nhiệm vụ ngày cục bộ nếu Supabase có vấn đề (xem [claimDailyBonus]).
  @visibleForTesting
  set debugMarketRepo(AccessoryMarketRepository? repo) => _marketRepo = repo;

  AccessoryMarketRepository? get _market {
    if (_marketRepo != null) return _marketRepo;
    try {
      return _marketRepo = AccessoryMarketRepository(Supabase.instance.client);
    } catch (_) {
      return null;
    }
  }

  /// Ghi nhận món vừa rớt lên server (accessory_server_ownership) — cho
  /// phép đăng bán sau này trên Chợ Phụ kiện (xem PROPOSAL_ACCESSORY_MARKET.md
  /// §0, lý do cần RPC này: list_accessory phải verify sở hữu server-side,
  /// không tin suông lời client). Lỗi mạng ở đây KHÔNG được chặn việc nhận
  /// thưởng cục bộ — [AccessoryMarketController.reconcileOwnership] sẽ bù
  /// lại lúc mở Chợ nếu lần này lỡ mất.
  Future<void> _registerAccessoryDropServerSide(
    String accessoryId,
    int copies,
  ) async {
    try {
      await _market?.registerDrop(accessoryId, copies: copies);
    } catch (e) {
      developer.log('đăng ký sở hữu phụ kiện lỗi, sẽ bù lúc mở Chợ: $e',
          name: 'Market');
    }
  }

  /// Thêm/bỏ [accessoryId] khỏi danh sách muốn có. Trả danh sách mới, hoặc null
  /// nếu đầy ([Balance.maxWishlist]) khi đang thêm.
  List<String>? toggleWishlist(String accessoryId) {
    final list = _game.wishlist;
    if (!list.remove(accessoryId)) {
      if (list.length >= Balance.maxWishlist) return null;
      list.add(accessoryId);
    }
    unawaited(saveNow());
    state = _snapshot();
    return List.of(list);
  }

  void _markMilestoneClaimed(int count) {
    if (!_game.collectionMilestonesClaimed.contains(count)) {
      _game.collectionMilestonesClaimed.add(count);
    }
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Nhận thưởng mốc sưu tập [count] (server trước, đánh dấu cục bộ sau). Trả
  /// số Xu Chợ nhận được, hoặc mã lỗi (`not_reached`, `already_claimed`,
  /// `network`) — `already_claimed` cũng đánh dấu cục bộ để ẩn nút.
  Future<({int? coins, String? error})> claimCollectionMilestone(
      int count) async {
    final market = _market;
    final m = collectionMilestones.where((m) => m.count == count).firstOrNull;
    if (market == null ||
        m == null ||
        !milestoneReached(_game, m) ||
        milestoneClaimed(_game, m)) {
      return (coins: null, error: 'not_reached');
    }
    try {
      // Server tự đếm món — bù những món local có mà server chưa biết (cùng
      // việc đối chiếu lúc mở Chợ) để không bị 'not_reached' oan.
      final server = await market.fetchServerCopies();
      for (final id in _game.ownedAccessories.toList()) {
        if (!server.containsKey(id)) {
          await market.registerDrop(id,
              copies: 1 + (_game.accessorySpares[id] ?? 0));
        }
      }
      final coins = await market.claimCollectionMilestone(count);
      logEvent('collection_milestone', {'milestone': count, 'coins': coins});
      _markMilestoneClaimed(count);
      return (coins: coins, error: null);
    } catch (e) {
      final msg = '$e';
      if (msg.contains('already_claimed')) {
        _markMilestoneClaimed(count);
        return (coins: null, error: 'already_claimed');
      }
      developer.log('nhận mốc sưu tập lỗi: $e', name: 'Market');
      return (
        coins: null,
        error: msg.contains('not_reached') ? 'not_reached' : 'network'
      );
    }
  }

  void _markSetClaimed(String id) {
    if (!_game.collectionSetsClaimed.contains(id)) _game.collectionSetsClaimed.add(id);
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Nhận thưởng bộ sưu tập [setId] (server trước, đánh dấu cục bộ sau) — cùng khuôn
  /// [claimCollectionMilestone]. Mã lỗi: `not_reached`, `already_claimed`, `network`.
  Future<({int? coins, String? error})> claimCollectionSet(String setId) async {
    final market = _market;
    final set = collectionSets.where((x) => x.id == setId).firstOrNull;
    if (market == null || set == null || !setComplete(_game, set) || setClaimed(_game, set)) {
      return (coins: null, error: 'not_reached');
    }
    try {
      // Bù những món local có mà server chưa biết (như mốc theo số món).
      final server = await market.fetchServerCopies();
      for (final id in _game.ownedAccessories.toList()) {
        if (!server.containsKey(id)) {
          await market.registerDrop(id, copies: 1 + (_game.accessorySpares[id] ?? 0));
        }
      }
      final coins = await market.claimCollectionSet(setId);
      logEvent('collection_set', {'set': setId, 'coins': coins});
      _markSetClaimed(setId);
      return (coins: coins, error: null);
    } catch (e) {
      final msg = '$e';
      if (msg.contains('already_claimed')) {
        _markSetClaimed(setId);
        return (coins: null, error: 'already_claimed');
      }
      developer.log('nhận bộ sưu tập lỗi: $e', name: 'Market');
      return (coins: null, error: msg.contains('not_reached') ? 'not_reached' : 'network');
    }
  }

  /// Nhận Gói Khởi Nghiệp Chợ: server trước, cấp cục bộ sau (cùng nguyên tắc
  /// [convertGemsToMarketCoins]). Trả null nếu xong, hoặc mã lỗi server
  /// (`already_claimed`, `not_eligible`, `daily_cap`, `network`).
  Future<String?> claimMarketStarter() async {
    final market = _market;
    if (market == null || !market_starter.starterPackEligible(_game)) {
      return 'not_eligible';
    }
    final item = market_starter.starterPackAccessory(_game);
    try {
      await market.claimStarterPack(item.id, _game.stage);
    } catch (e) {
      final msg = '$e';
      if (msg.contains('already_claimed')) {
        _game.starterPackClaimed = true; // server đã ghi nhận — thôi hiện thẻ
        unawaited(saveNow());
        state = _snapshot();
        return 'already_claimed';
      }
      developer.log('nhận Gói Khởi Nghiệp lỗi: $e', name: 'Market');
      return msg.contains('daily_cap')
          ? 'daily_cap'
          : msg.contains('not_eligible')
              ? 'not_eligible'
              : 'network';
    }
    market_starter.grantMarketStarter(_game, item);
    logEvent('starter_pack_claimed', {'accessory': item.id});
    unawaited(saveNow());
    state = _snapshot();
    return null;
  }

  /// Đổi 💎 lấy Xu Chợ — MỘT CHIỀU (xem Balance.marketCoinsPerGem). Gọi RPC
  /// trước, chỉ trừ 💎 cục bộ nếu RPC thành công — tránh mất 💎 oan nếu lỗi
  /// mạng giữa chừng. Trả false nếu không đủ 💎 hoặc RPC lỗi.
  Future<bool> convertGemsToMarketCoins(int marketCoinsWanted) async {
    if (marketCoinsWanted <= 0) return false;
    final cost = marketCoinsWanted / Balance.marketCoinsPerGem;
    if (!(_game.gems >= cost)) return false;
    final market = _market;
    if (market == null) return false;
    try {
      await market.creditMarketCoins(marketCoinsWanted);
    } catch (e) {
      developer.log('đổi 💎 lấy Xu Chợ lỗi mạng, chưa trừ gì cục bộ: $e',
          name: 'Market');
      return false;
    }
    _game.gems -= cost;
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  /// Đổi Xu lấy Xu Chợ theo giây-thu-nhập HIỆN TẠI (xem
  /// Balance.marketCoinsIncomeSeconds) — không dùng tỉ giá Xu cố định vì Xu
  /// co giãn nhiều bậc suốt game. Cùng nguyên tắc server-trước-trừ-sau như
  /// convertGemsToMarketCoins.
  Future<bool> convertMoneyToMarketCoins(int marketCoinsWanted) async {
    if (marketCoinsWanted <= 0) return false;
    final income = effectiveIncomePerSecond(_game, Balance.generators,
        bonusPerStar: Balance.bonusPerStar);
    if (!income.isFinite || income <= 0) return false;
    final cost = marketCoinsWanted * Balance.marketCoinsIncomeSeconds * income;
    // `!(x >= y)` thay vì `x < y` để NaN cũng bị từ chối.
    if (!cost.isFinite || cost <= 0 || !(_game.money >= cost)) return false;
    final market = _market;
    if (market == null) return false;
    try {
      await market.creditMarketCoins(marketCoinsWanted);
    } catch (e) {
      developer.log('đổi Xu lấy Xu Chợ lỗi mạng, chưa trừ gì cục bộ: $e',
          name: 'Market');
      return false;
    }
    _game.money -= cost;
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  /// Xuất save hiện tại dạng JSON — dùng cho Đồng bộ đám mây (đẩy save máy
  /// này lên cloud lần đầu liên kết / khi chọn "Giữ máy này" lúc xung đột).
  Map<String, dynamic> exportSaveJson() => _game.toJson();

  /// Ghi đè toàn bộ ván hiện tại bằng save khôi phục từ cloud (người chơi
  /// chọn "Khôi phục" ở dialog Đồng bộ đám mây khi phát hiện save khác trên
  /// cloud). Lưu local ngay để không mất nếu app bị tắt giữa chừng.
  void restoreFromCloud(Map<String, dynamic> json, {required int cloudVersion}) {
    final GameState restored;
    try {
      restored = GameState.fromJson(json);
    } catch (e) {
      // Payload cloud hỏng/không khớp schema (máy khác version) — bỏ qua,
      // giữ nguyên save hiện tại thay vì crash (cùng nguyên tắc như
      // game_storage.dart khi load local hỏng).
      debugPrint('restoreFromCloud: payload hỏng, bỏ qua: $e');
      return;
    }
    _game = restored..lastSeenMillis = _clock();
    sanitizeRepeatQuest(_game);
    applyCloudSyncVersion(cloudVersion);
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Lúc [atMillis] có nhận được quà trở lại không (xem comeback.dart) — thông báo nhắc chỉ hứa quà khi đúng.
  bool comebackEligibleAtMillis(int atMillis) => comebackEligibleAt(_game, atMillis);

  /// UI gọi khi app trở lại foreground: bù tiền cho khoảng vừa ở nền.
  void handleResume() {
    _sessionStartMillis ??= _clock(); // phiên mới; null = phiên trước đã chốt ở endSession
    _rollDaily();
    _offlineAwayMs = _clock() - _game.lastSeenMillis;
    _offlineEarned = applyOfflineEarnings(
      _game,
      _clock(),
      maxOfflineSeconds: _offlineCap(),
    );
    _comebackGems = claimComeback(_game, _clock(), _offlineAwayMs);
    _countOfflineDungeon();
    claimVipDailyGems(_game, _clock());
    state = _snapshot();
  }

  /// UI gọi sau khi đã hiện popup tổng kết tuần: không hiện lại.
  void dismissRecap() {
    if (!_game.recapPending) return;
    _game.recapPending = false;
    unawaited(saveNow());
    state = _snapshot();
  }

  /// UI gọi sau khi đã hiện popup tiền offline.
  void acknowledgeOffline() {
    if (_offlineEarned == 0 && _comebackGems == 0) return;
    _offlineEarned = 0;
    _comebackGems = 0;
    state = _snapshot();
  }

  /// Trao mọi thành tựu vừa đạt (nếu có) và xếp hàng cho UI báo. Gọi ở các điểm
  /// state đổi (mua, mở giai đoạn, prestige, tick). KHÔNG tự phát snapshot —
  /// người gọi phát ngay sau đó.
  void _awardAchievements() {
    final newly = grantNewAchievements(_game);
    if (newly.isNotEmpty) {
      _newAchievements = [..._newAchievements, ...newly];
      unawaited(saveNow());
    }
  }

  /// UI gọi sau khi đã hiển thị thông báo mở khoá thành tựu.
  void acknowledgeAchievements() {
    if (_newAchievements.isEmpty) return;
    _newAchievements = const [];
    state = _snapshot();
  }

  /// Nhân đôi tiền offline (sau khi người chơi xem quảng cáo thưởng): cộng
  /// thêm đúng bằng số vừa nhận. Trả về số Xu thưởng thêm (0 nếu không có).
  double claimDoubleOffline() {
    if (_offlineEarned <= 0) return 0;
    final bonus = _offlineEarned;
    grantBonus(_game, bonus);
    _offlineEarned = 0;
    state = _snapshot();
    return bonus;
  }

  /// "Tiền tức thì" (sau khi xem quảng cáo): thưởng bằng
  /// [Balance.instantCashSeconds] giây sản xuất theo nhịp cơ bản (không tính
  /// boost Mưa vàng cho ổn định). Trả về số Xu thưởng (0 nếu chưa có thu nhập).
  double claimInstantCash() {
    final reward = effectiveIncomePerSecond(
          _game,
          Balance.generators,
          bonusPerStar: Balance.bonusPerStar,
        ) *
        Balance.instantCashSeconds;
    if (reward <= 0) return 0;
    grantBonus(_game, reward);
    state = _snapshot();
    return reward;
  }

  /// Tự động chạm đang chạy: còn hạn từ QC, hoặc VIP đủ cấp ([Balance.autoTapVipLevel]).
  bool autoTapActive(int now) =>
      now < _game.autoTapUntilMillis ||
      topupVipLevel(_game.vipExp) >= Balance.autoTapVipLevel;

  /// Bật tự động chạm thêm [Balance.autoTapAdMs] (sau khi xem QC), cộng dồn tới [Balance.autoTapMaxMs].
  void activateAutoTap() {
    final now = _clock();
    final from = now > _game.autoTapUntilMillis ? now : _game.autoTapUntilMillis;
    _game.autoTapUntilMillis = min(from + Balance.autoTapAdMs, now + Balance.autoTapMaxMs);
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Bật "x2 thu nhập 24h" (sau khi xem QC). Cộng dồn thời gian nếu đang có.
  void activateX2Income() {
    final now = _clock();
    final from =
        now > _game.x2IncomeUntilMillis ? now : _game.x2IncomeUntilMillis;
    _game.x2IncomeUntilMillis = from + Balance.rewardedX2DurationMs;
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Tua nhanh (xem QC): thưởng [Balance.rewardedTimeSkipSeconds] giây sản xuất
  /// theo nhịp cơ bản. Trả về số Xu thưởng (0 nếu chưa có thu nhập).
  double claimTimeSkip() {
    final reward = effectiveIncomePerSecond(
          _game,
          Balance.generators,
          bonusPerStar: Balance.bonusPerStar,
        ) *
        Balance.rewardedTimeSkipSeconds;
    if (reward <= 0) return 0;
    grantBonus(_game, reward);
    state = _snapshot();
    return reward;
  }

  /// Quay Vòng quay may mắn. [free]=true đánh dấu đã dùng lượt free hôm nay. Trả
  /// về (chỉ số ô trúng, loại thưởng, giá trị đã nhận) để UI quay + báo.
  ({int index, WheelKind kind, double value, AccessoryDrop? drop}) spin(
      {required bool free}) {
    final i = spinWheel(_random.nextDouble());
    final p = wheelPrizes[i];
    addDailyProgress(_game, DailyQuestKind.spin, 1);
    double value = 0;
    AccessoryDrop? drop;
    switch (p.kind) {
      case WheelKind.chest:
        drop = _dropAccessory(source: 'wheel');
        value = drop.isNew ? 1 : 0;
      case WheelKind.coins:
        value = effectiveIncomePerSecond(
              _game,
              Balance.generators,
              bonusPerStar: Balance.bonusPerStar,
            ) *
            p.amount;
        grantBonus(_game, value);
      case WheelKind.gems:
        value = p.amount.toDouble();
        grantGems(_game, value);
      case WheelKind.x2:
        final now = _clock();
        final from =
            now > _game.x2IncomeUntilMillis ? now : _game.x2IncomeUntilMillis;
        _game.x2IncomeUntilMillis = from + Balance.rewardedX2DurationMs;
        value = Balance.rewardedX2DurationMs / 3600000; // giờ
    }
    if (free) _game.lastFreeSpinDay = dayIndex(_clock());
    unawaited(saveNow());
    state = _snapshot();
    return (index: i, kind: p.kind, value: value, drop: drop);
  }

  /// Nhập mã quà tặng (VD mã bù đắp sự cố) — xem `core/redeem.dart`. Lưu ngay
  /// nếu thành công (gems là premium).
  ({RedeemStatus status, double gems}) redeemCode(String code) {
    final result = applyRedeemCode(_game, code);
    if (result.status == RedeemStatus.success) {
      unawaited(saveNow());
      state = _snapshot();
    }
    return result;
  }

  /// Nhận Kim Cương miễn phí (sau khi xem QC). Lưu ngay vì gems là premium.
  void grantFreeGems() {
    grantGems(_game, Balance.rewardedFreeGems.toDouble());
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Bật "x2 thu nhập vĩnh viễn" (IAP). Idempotent — restore nhiều lần vẫn đúng.
  void applyDoubleIncome() {
    if (_game.doubleIncomeOwned) return;
    _game.doubleIncomeOwned = true;
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Bật "Kho lạnh vĩnh viễn" (IAP). Idempotent như [applyDoubleIncome].
  void applyColdStorage() {
    if (_game.coldStorageOwned) return;
    _game.coldStorageOwned = true;
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Cộng VIP EXP sau một lần mua IAP MỚI (không gọi khi chỉ khôi phục).
  void addVipExp(int exp) {
    if (exp <= 0) return;
    _game.vipExp += exp;
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Mua một khối EXP bằng 💎 ([vipExpBlockGems] 💎 → [vipExpBlock] EXP). False nếu
  /// thiếu 💎 hoặc đã chạm trần [vipExpGemCap]. Lưu ngay (💎 là premium).
  bool buyVipExp() {
    if (!canBuyVipExp(_game.gems, _game.vipExpFromGems)) return false;
    _game.gems -= vipExpBlockGems;
    _game.vipExp += vipExpBlock;
    _game.vipExpFromGems += vipExpBlock;
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  /// Cộng 💎 thưởng "Mời bạn" SAU KHI server xác nhận (người nhập mã hoặc người mời nhận thưởng).
  void grantReferralGems(int gems) {
    if (gems <= 0) return;
    grantGems(_game, gems.toDouble());
    logEvent('referral_reward', {'gems': gems});
    unawaited(saveNow());
    state = _snapshot();
  }

  void markReferralRedeemed() {
    if (_game.referralRedeemed) return;
    _game.referralRedeemed = true;
    unawaited(saveNow());
    state = _snapshot();
  }

  void markReferralStageSent() {
    if (_game.referralStageSent) return;
    _game.referralStageSent = true;
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Chọn danh hiệu VIP hiển thị dưới tên ở BXH: -1 tự động, 0 ẩn, 1..cấp hiện tại. False nếu
  /// ngoài khoảng (không đổi gì). Lưu ngay; đồng bộ lên server do UI gọi reportVip.
  bool setVipTitle(int choice) {
    final level = topupVipLevel(_game.vipExp);
    if (choice < -1 || choice > level) return false;
    _game.vipTitleChoice = choice;
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  /// Rớt phụ kiện cho thưởng VIP: huyền thoại = đúng huyền thoại, còn lại là mức sàn.
  AccessoryDrop _vipDrop(String source, AccessoryRarity r) => _dropAccessory(
        source: source,
        rarity: r == AccessoryRarity.legendary ? r : null,
        minRarity: r,
      );

  /// Nhận thưởng bậc [index] của Mốc VIP một lần. Null nếu chưa đủ EXP / đã nhận /
  /// chỉ số sai. Lưu ngay (💎 là premium). Phụ kiện kèm theo ở [lastAccessoryDrop].
  ({double gems, AccessoryDrop? drop})? claimTopupTier(int index) {
    if (index < 0 || index >= topupTiers.length) return null;
    final tier = topupTiers[index];
    if (_game.vipExp < tier.exp || _game.topupClaimed.contains(index)) {
      return null;
    }
    _game.topupClaimed.add(index);
    grantGems(_game, tier.gems);
    final r = tier.accessory;
    final drop = r == null ? null : _vipDrop('topup', r);
    unawaited(saveNow());
    state = _snapshot();
    return (gems: tier.gems, drop: drop);
  }

  /// Quà VIP theo kỳ đã nhận trong kỳ hiện tại chưa.
  bool vipBenefitClaimed(VipPeriod period) {
    final cur = vipPeriodIndex(period, _clock());
    return switch (period) {
      VipPeriod.daily => _game.vipClaimDay >= cur,
      VipPeriod.weekly => _game.vipClaimWeek >= cur,
      VipPeriod.monthly => _game.vipClaimMonth >= cur,
    };
  }

  /// Đổi Xu VIP lấy phụ kiện độc quyền [itemId] (vào [GameState.ownedLimited]). Chỉ trừ Xu khi
  /// thành công; mọi lý do thất bại trả về mã tương ứng và không đổi gì. Lưu ngay.
  VipShopResult buyVipShopItem(String itemId) {
    final item = vipShopItems.where((i) => i.id == itemId).firstOrNull;
    if (item == null) return VipShopResult.unknownItem;
    if (_game.ownedLimited.contains(itemId)) return VipShopResult.alreadyOwned;
    if (topupVipLevel(_game.vipExp) < item.minLevel) return VipShopResult.locked;
    if (_game.vipCoins < item.price) return VipShopResult.notEnoughCoins;
    _game.vipCoins -= item.price;
    _game.ownedLimited.add(itemId);
    logEvent('vip_shop_bought', {'item': itemId, 'coins': item.price});
    unawaited(saveNow());
    state = _snapshot();
    return VipShopResult.ok;
  }

  /// Có cấp VIP mà còn ít nhất một quà kỳ (ngày/tuần/tháng) chưa nhận — dùng để hẹn nhắc.
  bool get vipUnclaimedNow =>
      topupVipLevel(_game.vipExp) >= 1 &&
      VipPeriod.values.any((p) => !vipBenefitClaimed(p));

  /// Nhận quà VIP của [period] (mỗi ngày/tuần/tháng UTC một lần). Null nếu chưa có
  /// cấp VIP hoặc đã nhận trong kỳ này.
  ({double gems, int coins, AccessoryDrop? drop})? claimVipBenefit(VipPeriod period) {
    final benefit = vipBenefit(period, topupVipLevel(_game.vipExp));
    if (benefit == null || vipBenefitClaimed(period)) return null;
    final cur = vipPeriodIndex(period, _clock());
    switch (period) {
      case VipPeriod.daily:
        _game.vipClaimDay = cur;
      case VipPeriod.weekly:
        _game.vipClaimWeek = cur;
      case VipPeriod.monthly:
        _game.vipClaimMonth = cur;
    }
    grantGems(_game, benefit.gems);
    final coins = vipCoinsFor(period, topupVipLevel(_game.vipExp));
    _game.vipCoins += coins;
    final r = benefit.accessory;
    final drop = r == null ? null : _vipDrop('vip_${period.name}', r);
    unawaited(saveNow());
    state = _snapshot();
    return (gems: benefit.gems, coins: coins, drop: drop);
  }

  /// Combo gỡ QC + x2 thu nhập (IAP): bật cả hai, idempotent.
  void applyComboNoAdsX2() {
    applyRemoveAds();
    applyDoubleIncome();
  }

  /// Kích hoạt/gia hạn VIP Pass 30 ngày (IAP). Nhận luôn Kim Cương VIP hôm nay.
  void buyVip() {
    activateVip(_game, _clock());
    claimVipDailyGems(_game, _clock());
    unawaited(saveNow());
    state = _snapshot();
  }

  /// "Đập heo đất" (IAP): trao toàn bộ Kim Cương đã tích rồi reset heo. Trả về
  /// số gems trao (0 nếu heo rỗng). Lưu ngay vì gems premium.
  double breakPiggy() {
    final gained = _game.piggyGems;
    if (gained <= 0) return 0;
    grantGems(_game, gained);
    _game.piggyGems = 0;
    unawaited(saveNow());
    state = _snapshot();
    return gained;
  }

  /// Trao Kim Cương mua bằng tiền thật (IAP consumable). Lưu ngay vì premium.
  ///
  /// [packId] (id sản phẩm): lần MUA ĐẦU của từng gói được thưởng gấp đôi — cộng thêm
  /// đúng [amount] 💎, mỗi gói một lần. Trả về số 💎 thưởng thêm (0 nếu không).
  double grantGemsPurchase(double amount, {String? packId}) {
    final bonus =
        packId != null && !_game.firstBuyClaimed.contains(packId) ? amount : 0.0;
    if (bonus > 0) _game.firstBuyClaimed.add(packId!);
    grantGems(_game, amount + bonus);
    unawaited(saveNow());
    state = _snapshot();
    return bonus;
  }

  /// Trao Kim Cương thưởng sau trận Đấu Trường (thắng/thua) — xem
  /// `lib/arena/arena_controller.dart`. Module Đấu Trường không đụng trực
  /// tiếp vào `GameState`, chỉ gọi qua đây, giống đường quest/IAP/ads.
  void grantArenaReward(int gems) {
    grantGems(_game, gems.toDouble());
    seasonEarn(_game, SeasonSource.arena, _clock());
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Đánh dấu đã tự hiện hướng dẫn trò [id] ('recipes' | 'orders' | 'daily') để lần sau không tự hiện nữa.
  void markHowToSeen(String id) {
    if (_game.howToSeen.contains(id)) return;
    _game.howToSeen.add(id);
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Đánh dấu đã xem hướng dẫn Trân Châu Rơi (để lần sau không tự hiện nữa).
  void markM3HowToSeen() {
    if (_game.m3HowToSeen) return;
    setM3HowToSeen(_game);
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Ghi kết quả một màn Ghép 3 (chơi đơn) và trao thưởng. Trả về (Xu, 💎) vừa
  /// nhận — 0 nếu không phá được kỷ lục sao cũ của màn đó.
  (double, int) grantMatch3Result(int levelId, int stars) {
    final oldStars = levelId > _game.m3Stars.length ? 0 : _game.m3Stars[levelId - 1];
    final firstClear = stars > 0 && oldStars == 0;
    lastAccessoryDrop = null;
    lastMatch3Essence = 0;
    final reward = applyMatch3Result(
      _game,
      levelId,
      stars,
      incomePerSecond: state.incomePerSecond,
    );
    // 🧪 = số sao TĂNG THÊM so với kỷ lục cũ của màn (tối đa 3 mỗi màn, cả đời).
    if (stars > oldStars) lastMatch3Essence = grantEssenceOnce(_game, stars - oldStars);
    final milestone = Balance.m3AccessoryMilestones[levelId];
    if (firstClear && milestone != null) {
      _dropAccessory(source: 'match3', rarity: milestone);
    }
    // LUÔN lưu + phát snapshot mới khi màn có sao: `applyMatch3Result` ghi
    // `m3Stars` kể cả lúc thưởng bằng 0, và chính bản ghi đó mới là thứ mở khoá
    // màn sau. Chỉ lưu khi có thưởng thì người chơi mới (thu nhập/giây = 0) qua
    // màn 1 mà màn 2 vẫn khoá, mở lại app là mất sạch tiến độ.
    if (stars > 0) {
      seasonEarn(_game, SeasonSource.match3, _clock());
      addDungeon(_game, DungeonBar.rec, 1, _clock());
      addWeeklyProgress(_game, WeeklyQuestKind.m3Win, 1);
      addChallengeM3Win(_game);
      unawaited(saveNow());
      state = _snapshot();
    }
    return reward;
  }

  /// Tinh luyện một cấp cho phụ kiện [id] (tiêu bản dư + 🧪). Lưu ngay. Xem accessory_refine.dart.
  RefineResult refineAccessory(String id) {
    final r = tryRefine(_game, id);
    if (r == RefineResult.ok) {
      logEvent('accessory_refine', {'id': id, 'level': refineLevel(_game.refineLevels, id)});
      unawaited(saveNow());
      state = _snapshot();
    }
    return r;
  }

  /// Mua một bậc Bí quyết ở [stage] bằng 🧪. False nếu thiếu 🧪 / đã đầy / giai đoạn không có.
  bool buyMasteryTier(int stage) {
    if (!buyMastery(_game, stage)) return false;
    logEvent('mastery_buy', {'stage': stage, 'tier': masteryTier(_game.masteryTiers, stage)});
    unawaited(saveNow());
    state = _snapshot();
    return true;
  }

  /// Trao Kim Cương thưởng giữ hạng cao trên Bảng xếp hạng — xem
  /// `lib/leaderboard/leaderboard_controller.dart`. Cùng nguyên tắc với
  /// [grantArenaReward]: module Bảng xếp hạng không đụng trực tiếp
  /// GameState, chỉ gọi qua đây.
  void grantLeaderboardReward(int gems) {
    grantGems(_game, gems.toDouble());
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Bật "Gỡ quảng cáo" (IAP). Idempotent — an toàn khi khôi phục nhiều lần.
  void applyRemoveAds() {
    setAdsRemoved(_game);
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Trao "Gói khởi động" đúng một lần (chống trùng khi restore). Trả về true
  /// nếu vừa trao (để UI báo), false nếu đã sở hữu.
  bool applyStarterPack() {
    final granted = claimStarterPack(_game, Balance.iapStarterGems);
    if (granted) {
      unawaited(saveNow());
      state = _snapshot();
    }
    return granted;
  }

  /// Đánh dấu đã xem hướng dẫn "Cách chơi". Lưu ngay để lần sau không tự hiện.
  void markTutorialSeen() {
    if (_game.tutorialSeen) return;
    logEvent('tutorial_done', {'skipped': _game.buyCount == 0});
    setTutorialSeen(_game);
    unawaited(saveNow());
    state = _snapshot();
  }

  /// Xóa save và bắt đầu ván mới (nút chơi lại / debug).
  Future<void> resetGame() async {
    await _storage.clear();
    _game = GameState.newGame(nowMillis: _clock());
    _ticksSinceSave = 0;
    state = _snapshot();
  }

  void _onTick() {
    // Đang ở nền (đã chốt phiên): để handleResume tính theo luật offline. Nếu nhịp này chạy trước `resumed`, nó sẽ trả
    // cả quãng vắng theo giá online (không trần) rồi nuốt mất popup tiền offline và quà trở lại.
    if (_sessionStartMillis == null) return;
    _rollDaily();
    final now = _clock();
    final dt = (now - _game.lastSeenMillis) / 1000.0;
    if (dt > 0) {
      tick(_game, dt,
          boostMultiplier: _timedMultiplier());
      // Tự động chạm (QC / VIP đủ cấp): cắt dt để một nhịp trễ không đổi thành cú cộng lớn.
      if (autoTapActive(now)) {
        autoTap(_game, min(dt, 5.0), boostMultiplier: _timedMultiplier());
      }
      fillPiggy(_game, dt); // heo đất tích theo thời gian chơi
      // Sự kiện đối thủ đang chờ trả lời → đối thủ "lấn tới" (nhỏ, tạo cảm giác gấp).
      if (_rivalEventPending != null && rivalActive(_game)) {
        _game.rivalPressureSeconds +=
            dt * Balance.rivalPendingPressurePerSecond;
      }
      // Giữ mốc "đã tính tiền tới đây" luôn cập nhật trong lúc chơi, để lần
      // tính offline kế tiếp không đếm trùng thời gian online.
      _game.lastSeenMillis = now;
    }
    if (branchManagerActive() && now - _lastBranchAutoMillis >= branchManagerCollectEverySeconds * 1000) {
      _lastBranchAutoMillis = now;
      collectBranches(auto: true);
    }
    _addBuys(autoBuyBest(_game)); // perk "Tự động mua" (no-op nếu tắt)
    _updateCat(now);
    _updateVip(now);
    _updateRival(now);
    _awardAchievements(); // bắt các mốc lifetimeEarnings tăng theo thời gian
    if (++_ticksSinceSave >= autoSaveEveryTicks) {
      _ticksSinceSave = 0;
      unawaited(saveNow());
    }
    state = _snapshot();
  }

  /// Tiến độ tới ngưỡng Kỷ Nguyên theo THANG LOG (0..1): lifetime tăng theo cấp
  /// số nhân nên thang tuyến tính gần như luôn hiển thị 0% rồi nhảy vọt.
  double _ascensionProgress() {
    final since = lifetimeSinceAscension(_game);
    if (since <= 1) return 0;
    return (log(since) / log(Balance.ascensionMinLifetime)).clamp(0.0, 1.0);
  }

  GameSnapshot _snapshot() {
    // Tính một lần các giá trị dùng nhiều lần trong snapshot (chạy mỗi giây).
    final now = _clock();
    seasonSync(_game, now); // sang mùa mới thì xoá tiến độ trước khi đọc
    final qp = currentQuestProgress(_game);
    final vip = vipActive(_game, now);
    final remainingMs = _game.boostUntilMillis - now;
    return GameSnapshot(
      money: _game.money,
      gems: _game.gems,
      incomePerSecond: effectiveIncomePerSecond(
        _game,
        Balance.generators,
        bonusPerStar: Balance.bonusPerStar,
        boostMultiplier: _timedMultiplier(),
      ),
      prestigeStars: _game.prestigeStars,
      prestigeStarsAvailable: prestigeStarsAvailable(_game),
      offlineEarned: _offlineEarned,
      offlineDialogDue: (_offlineEarned > 0 &&
              _offlineAwayMs >= Balance.offlineDialogMinSeconds * 1000) ||
          _comebackGems > 0,
      comebackGems: _comebackGems,
      recapPending: _game.recapPending,
      recapData: Map.unmodifiable(_game.recapData),
      catVisible: _catVisible,
      boostRemainingSeconds: remainingMs > 0 ? remainingMs / 1000.0 : 0,
      vipVisible: _vipVisible,
      eventActive: eventActive,
      eventRemainingSeconds: eventRemainingSeconds,
      eventMultiplier: _eventMultiplier(),
      gemBoostLevel: _game.gemBoostLevel,
      offlineCapLevel: _game.offlineCapLevel,
      stage: _game.stage,
      adsRemoved: _game.adsRemoved,
      // Bản sao: dùng chung instance thì `.select((s) => s.m3Stars)` so sánh
      // ra "y nguyên" (cùng object) và UI không bao giờ rebuild.
      m3Stars: List.unmodifiable(_game.m3Stars),
      // Bản sao — cùng lý do m3Stars ở trên (xem snapshot-list-aliasing-select
      // memory: chia sẻ instance List làm `.select()` không rebuild).
      ownedAccessories: List.unmodifiable(_game.ownedAccessories),
      ownedLimited: List.unmodifiable(_game.ownedLimited),
      eventId: _game.eventId,
      guildScore: guildScore(_game),
      guildJoined: _game.guildJoined,
      guildVipBonusPct: _game.guildVipBonusPct,
      guildBuffActive: _clock() < _game.guildBuffUntilMillis,
      eventPoints: _game.eventPoints,
      eventProgress: Map.unmodifiable(_game.eventProgress),
      eventClaimed: List.unmodifiable(_game.eventClaimed),
      eventClaimableCount: eventClaimableCount(_game),
      accessorySpares: Map.unmodifiable(_game.accessorySpares),
      equippedAccessories: List.unmodifiable(_game.equippedAccessories),
      equipLockUntilMillis: _game.equipLockUntilMillis,
      essence: _game.essence,
      // Bản sao — không chia sẻ instance với GameState (xem snapshot-list-aliasing-select).
      masteryTiers: Map.unmodifiable(_game.masteryTiers),
      refineLevels: Map.unmodifiable(_game.refineLevels),
      branchLevels: Map.unmodifiable(Map.of(_game.branchLevels)),
      branchSince: Map.unmodifiable(Map.of(_game.branchSince)),
      branchSetClaims: List.unmodifiable(_game.branchSetClaims),
      branchManagerUntilMillis: _game.branchManagerUntilMillis,
      branchSpecs: Map.unmodifiable(Map.of(_game.branchSpecs)),
      branchEventClaimedSlot: _game.branchEventClaimedSlot,
      branchMapSkin: _game.branchMapSkin,
      branchQuestDayKey: _game.branchQuestDayKey,
      branchQuestProgress: List.unmodifiable(_game.branchQuestProgress),
      branchQuestClaimed: _game.branchQuestClaimed,
      branchStalls: Map.unmodifiable(Map.of(_game.branchStalls)),
      staff: Map.unmodifiable(Map.of(_game.staff)),
      petLevel: _game.petLevel,
      regularPoints: Map.unmodifiable(Map.of(_game.regularPoints)),
      regularDay: _game.regularDay,
      decorOwned: List.unmodifiable(_game.decorOwned),
      decorPlaced: Map.unmodifiable(Map.of(_game.decorPlaced)),
      legacyIncomeLevel: _game.legacyIncomeLevel,
      legacyTapLevel: _game.legacyTapLevel,
      weatherSlotPicked: _game.weatherSlotPicked,
      contractTier: _game.contractTier,
      contractEnd: _game.contractEnd,
      contractStake: _game.contractStake,
      regularServed: List.unmodifiable(_game.regularServed),
      petSince: _game.petSince,
      branchRoutes: Map.unmodifiable(Map.of(_game.branchRoutes)),
      collectionMilestonesClaimed:
          List.unmodifiable(_game.collectionMilestonesClaimed),
      collectionSetsClaimed: List.unmodifiable(_game.collectionSetsClaimed),
      wishlist: List.unmodifiable(_game.wishlist),
      m3HowToSeen: _game.m3HowToSeen,
      starterPackOwned: _game.starterPackOwned,
      tutorialSeen: _game.tutorialSeen,
      dailyAvailable: dailyAvailable(_game, now),
      accessoryAdDropAvailable: accessoryAdDropAvailable(_game, now),
      accessoryAdSpinsLeft: accessoryAdSpinsLeft(_game, now),
      dailyStreakRestorable: streakRestorable(_game, now),
      dailyStreak: _game.dailyStreak,
      newAchievements: _newAchievements,
      lifetimeEarnings: _game.lifetimeEarnings,
      achievementsClaimed: _game.achievementsClaimed,
      prestigeStarsSpendable: prestigeStarsSpendable(_game),
      prestigeIncomeLevel: _game.prestigeIncomeLevel,
      prestigeTapLevel: _game.prestigeTapLevel,
      prestigeOfflineLevel: _game.prestigeOfflineLevel,
      prestigeStartCashLevel: _game.prestigeStartCashLevel,
      prestigeKeepStageLevel: _game.prestigeKeepStageLevel,
      prestigeDiscountLevel: _game.prestigeDiscountLevel,
      upgradeCostMult: upgradeCostMultiplierFor(_game),
      globalMilestoneMult: globalMilestoneMultiplier(_game),
      currentQuest: currentQuest(_game),
      questProgress: qp,
      questDone: currentQuestDone(_game),
      prestigeAutoBuyLevel: _game.prestigeAutoBuyLevel,
      autoBuyEnabled: _game.autoBuyEnabled,
      doubleIncomeOwned: _game.doubleIncomeOwned,
      coldStorageOwned: _game.coldStorageOwned,
      vipExp: _game.vipExp,
      vipExpFromGems: _game.vipExpFromGems,
      vipCoins: _game.vipCoins,
      dealClaimedDay: _game.dealClaimedDay,
      dailyItemDay: _game.dailyItemDay,
      seasonXp: _game.seasonXp,
      seasonPremium: _game.seasonPremium,
      seasonFreeClaimed: List.unmodifiable(_game.seasonFreeClaimed),
      seasonPremiumClaimed: List.unmodifiable(_game.seasonPremiumClaimed),
      referralRedeemed: _game.referralRedeemed,
      referralStageSent: _game.referralStageSent,
      vipTitleChoice: _game.vipTitleChoice,
      vipClaimDay: _game.vipClaimDay,
      vipClaimWeek: _game.vipClaimWeek,
      vipClaimMonth: _game.vipClaimMonth,
      topupClaimed: List.unmodifiable(_game.topupClaimed),
      firstBuyClaimed: List.unmodifiable(_game.firstBuyClaimed),
      x2IncomeRemainingSeconds:
          max(0, (_game.x2IncomeUntilMillis - now) / 1000.0),
      autoTapRemainingSeconds: max(0, (_game.autoTapUntilMillis - now) / 1000.0),
      autoTapActive: autoTapActive(now),
      piggyGems: _game.piggyGems,
      adFree: _game.adsRemoved || vip,
      vipActive: vip,
      vipRemainingSeconds: max(0, (_game.vipUntilMillis - now) / 1000.0),
      freeSpinAvailable: dayIndex(now) > _game.lastFreeSpinDay,
      gemTimeSkipRemainingToday: gemTimeSkipRemainingToday(_game, now),
      storyChapter: _game.storyChapter,
      pendingStoryChapterId: pendingChapterId(_game),
      storyChoiceA: _game.storyChoiceA,
      storyChoiceB: _game.storyChoiceB,
      storyCompleteSeconds: _game.storyCompleteSeconds,
      storyExtCompleteSeconds: _game.storyExtCompleteSeconds,
      storyThirdActCompleteSeconds: _game.storyThirdActCompleteSeconds,
      storyFourthActCompleteSeconds: _game.storyFourthActCompleteSeconds,
      rivalActive: rivalActive(_game),
      rivalDefeated: _game.rivalDefeated,
      rivalStanding: rivalStanding(_game),
      rivalPowerRatio: rivalPowerRatio(_game),
      pendingRivalEvent: _rivalEventPending,
      rivalModifierRemainingSeconds:
          max(0, (_rivalModUntilMillis - now) / 1000.0),
      rivalModifierMult: _rivalModifier(),
      dailyQuests: [
        for (final q in currentDailyQuests(_game))
          DailyQuestView(
            kind: q.kind,
            target: q.target,
            progress: dailyQuestProgress(_game, q.kind),
            rewardGems: q.rewardGems,
            claimed: dailyQuestClaimed(_game, q),
          ),
      ],
      dailyBonusAvailable: dailyBonusAvailable(_game),
      dailyBonusClaimed: _game.dailyBonusClaimed,
      starterPackReady: market_starter.starterPackEligible(_game),
      dailyClaimableCount: dailyClaimableCount(_game) +
          weeklyClaimableCount(_game) +
          monthlyClaimableCount(_game) +
          challengeClaimableCount(_game),
      challenges: [
        for (final c in currentChallenges(_game))
          ChallengeView(
            kind: c.kind,
            target: c.target,
            progress: challengeProgress(_game, c),
            rewardGems: c.rewardGems,
            claimed: challengeClaimed(_game, c),
          ),
      ],
      challengeBonusAvailable: challengeBonusAvailable(_game),
      challengeBonusClaimed: challengeBonusClaimed(_game),
      weeklyQuests: [
        for (final q in currentWeeklyQuests(_game))
          WeeklyQuestView(
            kind: q.kind,
            target: q.target,
            progress: weeklyQuestProgress(_game, q.kind),
            rewardGems: q.rewardGems,
            claimed: weeklyQuestClaimed(_game, q),
          ),
      ],
      monthly: [
        for (final k in MonthlyKind.values)
          MonthlyView(
            kind: k,
            target: monthlyTargets[k]!,
            progress: monthlyProgress(_game, k),
            claimed: monthlyClaimed(_game, k),
          ),
      ],
      monthlyChestAvailable: monthlyChestAvailable(_game),
      monthlyChestClaimed: _game.monthlyChestClaimed,
      recipeStreak: _recipeStreak,
      recipeOrderPerfect: List.unmodifiable(_game.recipeOrderPerfect),
      recipeDailyDay: _game.recipeDailyDay,
      recipeDailyScore: _game.recipeDailyScore,
      recipeDailyCount: _game.recipeDailyCount,
      howToSeen: _game.howToSeen.join(','),
      recipeProgress: {
        for (final e in _game.recipeProgress.entries)
          if (int.tryParse(e.key) != null) int.parse(e.key): RecipeProgress.fromList(e.value),
      },
      weeklyChestAvailable: weeklyChestAvailable(_game),
      weeklyChestClaimed: _game.weeklyBonusClaimed,
      ascensionCount: _game.ascensionCount,
      ascensionPointsAvailable: ascensionPointsAvailable(_game),
      ascensionPointsSpendable: ascensionPointsSpendable(_game),
      ascensionProgress: _ascensionProgress(),
      ascensionIncomeLevel: _game.ascensionIncomeLevel,
      ascensionStarBonusLevel: _game.ascensionStarBonusLevel,
      ascensionStarGainLevel: _game.ascensionStarGainLevel,
      levels: _game.levels,
    );
  }
}
