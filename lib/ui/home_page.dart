import 'dart:async';
import 'dart:developer' as developer;
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../analytics/analytics.dart';
import '../core/topup.dart';
import '../audio/audio_service.dart';
import '../core/accessories.dart';
import '../core/balance.dart';
import '../core/cloud_remind.dart';
import '../core/collection_milestones.dart';
import '../core/daily.dart' show dayIndex;
import '../core/economy.dart';
import '../core/essence.dart' show masteryMultiplier;
import '../core/accessory_loadout.dart' show loadoutBuffs;
import '../core/format.dart';
import '../ads/ad_bootstrap.dart';
import '../ads/ad_service.dart';
import '../core/models.dart';
import '../core/recipe_quiz.dart' show pickRecipes;
import '../core/recipes.dart' show unlockedRecipes;
import '../core/whats_new.dart';
import '../data/cloud_save_controller.dart' show cloudLinkedProvider;
import '../data/game_storage.dart';
import '../guild/guild_alert.dart';
import '../leaderboard/lb_rewards.dart';
import '../guild/guild_controller.dart' show guildControllerProvider;
import '../core/rival.dart';
import '../iap/iap_products.dart';
import '../iap/iap_service.dart';
import 'bank_order_dialog.dart';
import 'branches_page.dart' show showBranches;
import '../l10n/app_localizations.dart';
import '../l10n/l10n_ext.dart';
import '../market/market_highlight.dart';
import '../notify/recipe_reminder.dart';
import '../core/comeback.dart';
import '../notify/reminders.dart';
import '../notify/review_prompt.dart';
import '../state/feature_gate.dart';
import '../state/next_todo.dart';
import '../state/game_providers.dart';
import '../state/game_snapshot.dart';
import '../state/recipe_providers.dart';
import '../leaderboard/flair.dart';
import '../leaderboard/vip_presence.dart';
import '../referral/referral_controller.dart';
import 'accessory_inventory_page.dart';
import 'accessory_market_page.dart';
import 'email_gate.dart';
import 'community_hub_dialog.dart';
import 'whats_new_dialog.dart';
import 'cloud_remind_dialog.dart';
import 'compete_hub_dialog.dart';
import 'games_hub_dialog.dart';
import 'daily_hub_dialog.dart';
import 'daily_dialog.dart';
import 'event_dialog.dart';
import 'gem_shop.dart';
import 'leaderboards_hub_page.dart' show showLeaderboardsHub;
import 'notify_ask_dialog.dart';
import 'offline_dialog.dart';
import 'recap_dialog.dart';
import 'prestige_dialog.dart';
import 'recipe_order_page.dart' show showRecipeOrderFor;
import 'rival_event_dialog.dart';
import '../core/raid.dart' show raidPower;
import '../friends/friends.dart' show friendsAlertProvider, friendsRepositoryProvider, pushShopDisplay;
import 'settings_dialog.dart';
import 'story_dialog.dart';
import 'tutorial_overlay.dart';
import 'widgets/marquee_text.dart';
import 'widgets/anim_assets.dart';
import 'widgets/animated_count.dart';
import 'widgets/clay.dart';
import 'widgets/gain_effects.dart';
import 'widgets/idle_mascot.dart';
import 'widgets/mascot.dart';
import 'widgets/decorative_motion.dart';
import 'widgets/effects_quality.dart';
import 'widgets/tap_coin_burst.dart';
import 'widgets/motion.dart';
import 'widgets/one_shot_lottie.dart';
import 'widgets/phone_width.dart';
import 'widgets/stage_ambience.dart';
import 'widgets/stage_walkers.dart';
import 'widgets/trailing_box.dart';
import 'widgets/vip_shine.dart';

/// Cho phép tự hiện "Cách chơi" ở lần chơi đầu. App luôn bật; test tắt qua
/// flutter_test_config để dialog modal không che thao tác, và test hướng dẫn
/// bật lại để kiểm. (Giống [debugDisableMascotAnimation].)
bool debugAutoShowTutorial = true;

/// Cho phép tự hiện popup điểm danh hằng ngày khi mở app. Test tắt để dialog
/// modal không che thao tác.
bool debugAutoShowDaily = true;

/// Cho phép tự hiện cutscene cốt truyện khi có chương chờ. Test tắt để dialog
/// modal không che thao tác; test cốt truyện bật lại.
bool debugAutoShowStory = true;

/// Có nên tắt animation trang trí (thở/nhấp nháy/crossfade) không: khi test HOẶC
/// khi người dùng bật "giảm chuyển động" ở hệ điều hành (accessibility).
bool get _reduceMotion => reduceMotion;

/// Ảnh scene là banner 2:1; khung lại gần vuông. Phóng to ảnh (fitWidth) chừng
/// này để xe đẩy choán khung cho "đã mắt" mà chỉ cắt nhẹ hai mép (mất mây, giữ
/// nguyên thân xe + bánh). [_TapArea] cũng đọc số này để neo cup ngồi trên quầy.
const double _sceneZoom = 1.5;

/// Chế độ mua trong shop: 1 cấp · 10 cấp · tối đa. Lưu ở phiên (không persist).
enum _BuyMode { x1, x10, max }

final _buyModeProvider =
    NotifierProvider<_BuyModeNotifier, _BuyMode>(_BuyModeNotifier.new);

class _BuyModeNotifier extends Notifier<_BuyMode> {
  @override
  _BuyMode build() => _BuyMode.x1;
  void select(_BuyMode m) => state = m;
}

/// Màn hình chính MVP: đầu trang hiển thị tiền, giữa là nút chạm pha trà,
/// dưới là shop nâng cấp. Cũng lo phần lifecycle (lưu khi app vào nền).
class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage>
    with WidgetsBindingObserver {
  StreamSubscription<IapProduct>? _iapSub;
  StreamSubscription<BankOrder>? _bankOrderSub;
  Timer? _vipPingTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Giải mã ảnh trước khi người chơi mở khóa để khung chuyển cảnh
    // không phải chờ ảnh mới. Chỉ giữ trước một cảnh sắp mua được.
    ref.listenManual(
      gameControllerProvider.select((s) {
        final next = Balance.nextStageConfig(s.stage);
        return next != null && s.money >= next.unlockCost ? next.stage : null;
      }),
      (_, stage) {
        if (stage == null) return;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            unawaited(precacheImage(AssetImage('assets/scene/stage$stage.png'), context));
          }
        });
      },
      fireImmediately: true,
    );
    // Người mới: hộp đồng ý quảng cáo/theo dõi đợi tới GĐ3 hoặc lần mở app sau (xem AdBootstrap.allow).
    ref.listenManual(
      gameControllerProvider.select((s) => s.stage >= 3 || s.prestigeStars > 0),
      (_, ok) {
        if (ok) AdBootstrap.allow();
      },
      fireImmediately: true,
    );
    // Nghe kết quả mua hàng để trao thưởng (stub phát rỗng → an toàn).
    _iapSub = ref.read(iapServiceProvider).purchases.listen(_onPurchase);
    _bankOrderSub = ref
        .read(bankOrdersProvider)
        .listen((order) {
      if (mounted) showBankOrderDialog(context, order);
    });
    // Tiền offline lúc mở app lạnh: ref.listen chỉ bắt thay đổi nên xử lý
    // giá trị ban đầu ở đây, sau frame đầu.
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // Đọc TRƯỚC mọi popup: markTutorialSeen() bên dưới lưu ván → cài mới cũng
      // thành "có save" và bị nhầm là người vừa cập nhật.
      final hadSaveAtLaunch =
          ref.read(sharedPreferencesProvider).containsKey(GameStorage.saveKey);
      if (hadSaveAtLaunch) AdBootstrap.allow();
      // Khôi phục sản phẩm non-consumable (Gỡ QC / Gói khởi động) đã mua.
      unawaited(ref.read(iapServiceProvider).restore());
      _startVipPresence();
      unawaited(ref.read(referralControllerProvider.notifier).reportStageIfNeeded());
      final state = ref.read(gameControllerProvider);
      // Buff thu nhập cả hội (nếu đang ở hội): áp ngay lúc mở app, không cần mở màn Hội.
      unawaited(ref.read(guildControllerProvider.notifier).syncBuff());
      unawaited(ref.read(guildControllerProvider.notifier).syncAlerts());
      unawaited(ref.read(lbRewardsControllerProvider.notifier).refresh());
      final chapter = _storyDue(state);
      // Hướng dẫn lần đầu là lớp phủ trên màn chơi (TutorialOverlay), không phải
      // popup. Chưa xong thì mọi popup khác chờ (cutscene mở đầu cũng chờ, xem [_storyDue]).
      // Vẫn ghi nhớ phiên bản (không bật "Có gì mới"), để lần mở sau người mới
      // không bị nhầm là "vừa cập nhật".
      if (debugAutoShowTutorial && !state.tutorialSeen) {
        if (debugAutoShowStory && chapter != null) _showStoryBeat(chapter);
        unawaited(_maybeShowWhatsNew(false, recordOnly: true));
        return;
      }
      // MỘT popup mỗi lần mở app, theo ưu tiên: điểm danh (mỗi ngày 1 lần, không
      // được bỏ lỡ kẻo đứt chuỗi) > cốt truyện > tiền offline (chỉ khi vắng đủ lâu) > tổng kết tuần
      // > "Có gì mới" > nhắc liên kết email. Cái nào không được hiện thì chờ lần mở
      // sau — mọi trạng thái đều giữ nguyên (điểm danh/cốt truyện còn chờ, "Có gì
      // mới" chưa ghi nhớ, nhắc email chưa tính lượt).
      if (debugAutoShowDaily && state.dailyAvailable) {
        await showDailyReward(context);
        return;
      }
      if (debugAutoShowStory && chapter != null) {
        _showStoryBeat(chapter);
        return;
      }
      if (state.offlineDialogDue) {
        await _showOfflineDialog(state.offlineEarned);
        return;
      }
      if (state.recapPending) {
        await showRecapDialog(context, state.recapData);
        if (mounted) ref.read(gameControllerProvider.notifier).dismissRecap();
        return;
      }
      // KHÔNG await: hỏi phiên bản qua kênh nền tảng, không được chặn chuỗi popup.
      unawaited(_maybeShowWhatsNew(hadSaveAtLaunch).then((shown) {
        if (!shown) _maybeRemindCloudLink();
      }));
    });
  }

  /// Ghi nhớ phiên bản hiện tại; nếu vừa cập nhật lên bản có nội dung mới thì
  /// hiện hộp "Có gì mới". Lỗi lấy phiên bản (test, nền tảng lạ) → bỏ qua im lặng.
  Future<bool> _maybeShowWhatsNew(bool hadSave, {bool recordOnly = false}) async {
    try {
      final prefs = ref.read(sharedPreferencesProvider);
      final current = await ref.read(appVersionProvider)();
      final seen = prefs.getString(whatsNewSeenKey);
      await prefs.setString(whatsNewSeenKey, current);
      if (!mounted) return false;
      if (!recordOnly &&
          shouldShowWhatsNew(seen: seen, current: current, hasSave: hadSave)) {
        await showWhatsNew(context, current);
        return true;
      }
    } catch (e) {
      developer.log('Có gì mới: bỏ qua ($e)', name: 'WhatsNew');
    }
    return false;
  }

  /// Nhắc người chưa liên kết email bật đồng bộ đám mây (nhẹ: từ lần mở thứ 3,
  /// cách 3 ngày, tối đa 5 lần — xem core/cloud_remind.dart).
  void _maybeRemindCloudLink() {
    if (!mounted) return;
    final due = takeCloudRemindTurn(
      ref.read(sharedPreferencesProvider),
      linked: ref.read(cloudLinkedProvider),
      nowMs: ref.read(clockProvider)(),
    );
    if (due) showCloudRemindDialog(context);
  }

  @override
  void dispose() {
    _iapSub?.cancel();
    _bankOrderSub?.cancel();
    _vipPingTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// VIP ≥ cấp 5: báo mình online (mở app, mỗi 4 phút) và nghe banner khi VIP khác vào
  /// game. Mọi lỗi mạng/Supabase được nuốt trong VipPresence.
  void _startVipPresence() {
    final presence = ref.read(vipPresenceProvider);
    presence.listen(_showVipBanner);
    unawaited(presence.ping());
    _vipPingTimer = Timer.periodic(const Duration(minutes: 4), (_) {
      if (mounted) unawaited(ref.read(vipPresenceProvider).ping());
    });
  }

  void _showVipBanner(VipAnnouncement a) {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context)..clearSnackBars()..showSnackBar(
      SnackBar(
        key: const Key('vip-online-banner'),
        content: Text(vipOnlineText(l10n, nickname: a.nickname, level: a.level)),
        duration: const Duration(seconds: 4),
      ),
    );
  }

  /// Trao thưởng cho một sản phẩm vừa mua/khôi phục. Idempotent: không báo trùng
  /// khi restore lặp lại lúc mở app.
  void _onPurchase(IapProduct product) {
    final controller = ref.read(gameControllerProvider.notifier);
    final l10n = AppLocalizations.of(context)!;
    String message;
    switch (product) {
      case IapProduct.gemsSmall ||
            IapProduct.gemsMedium ||
            IapProduct.gemsLarge ||
            IapProduct.gemsHuge ||
            IapProduct.gemsMega:
        final bonus =
            controller.grantGemsPurchase(product.gems, packId: product.id);
        message = bonus > 0
            ? l10n.iapGemsFirstSnack(formatNumber(product.gems + bonus))
            : l10n.iapGemsSnack(formatNumber(product.gems));
      case IapProduct.removeAds:
        final already = ref.read(gameControllerProvider).adsRemoved;
        controller.applyRemoveAds();
        if (already) return; // chỉ khôi phục lại, không báo trùng.
        message = l10n.iapRemoveAdsSnack;
      case IapProduct.starterPack:
        if (!controller.applyStarterPack()) return; // đã sở hữu.
        message = l10n.iapStarterSnack(formatNumber(Balance.iapStarterGems));
      case IapProduct.doubleIncome:
        final already = ref.read(gameControllerProvider).doubleIncomeOwned;
        controller.applyDoubleIncome();
        if (already) return; // chỉ khôi phục, không báo trùng.
        message = l10n.iapDoubleSnack;
      case IapProduct.coldStorage:
        final already = ref.read(gameControllerProvider).coldStorageOwned;
        controller.applyColdStorage();
        if (already) return; // chỉ khôi phục, không báo trùng.
        message = l10n.iapColdStorageSnack(Balance.coldStorageBonusSeconds ~/ 3600);
      case IapProduct.comboNoAdsX2:
        final s = ref.read(gameControllerProvider);
        final already = s.adsRemoved && s.doubleIncomeOwned;
        controller.applyComboNoAdsX2();
        if (already) return; // chỉ khôi phục, không báo trùng.
        message = l10n.iapComboSnack;
      case IapProduct.piggyBreak:
        final gained = controller.breakPiggy();
        if (gained <= 0) return;
        message = l10n.piggySnack(formatNumber(gained));
      case IapProduct.vip30:
        controller.buyVip();
        message = l10n.iapVipSnack;
    }
    // Mua MỚI (các nhánh "đã có" ở trên đã return) → ghi analytics, cộng điểm nạp, báo cấp VIP lên server.
    ref.read(analyticsProvider)('purchase_delivered', {'product': product.id});
    controller.addVipExp(product.vipExp);
    unawaited(ref
        .read(flairCacheProvider.notifier)
        .reportVip(ref.read(gameControllerProvider).vipExp));
    ref.read(audioServiceProvider).play(Sfx.reward);
    if (mounted) {
      ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(SnackBar(content: Text(message)));
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final wasInBackground = _inBackground;
    if (state == AppLifecycleState.resumed) _inBackground = false;
    // Quảng cáo toàn màn hình, không phải rời game. Đã ghi nhận ra nền thì vẫn phải xử lý lúc về (game đang dừng chờ).
    if (adBusy && !wasInBackground) return;
    final controller = ref.read(gameControllerProvider.notifier);
    switch (state) {
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
        // Flutter bắn `hidden` cả lúc đi (hidden → paused) lẫn lúc VỀ (paused → hidden → inactive → resumed). Chỉ xử lý
        // lần đầu: lưu lại lúc về sẽ đặt lastSeenMillis = bây giờ → mất sạch tiền offline và quà trở lại.
        if (wasInBackground) return;
        _inBackground = true;
        controller.saveNow(); // bắt cả trường hợp vuốt tắt app
        controller.endSession(); // ghi thời lượng session (analytics nhẹ)
        _wasPaused = true;
        _scheduleReminders(controller.currentOfflineCapSeconds);
      case AppLifecycleState.resumed:
        controller.handleResume(); // bù tiền cho lúc ở nền
        unawaited(ref.read(guildControllerProvider.notifier).syncBuff());
        unawaited(ref.read(guildControllerProvider.notifier).syncAlerts());
        unawaited(ref.read(lbRewardsControllerProvider.notifier).refresh());
        ref.invalidate(friendsAlertProvider);
        unawaited(ref.read(vipPresenceProvider).ping());
        unawaited(ref.read(referralControllerProvider.notifier).reportStageIfNeeded());
        Reminders.cancelAll(); // đã mở app rồi thì nhắc nữa là phiền
        // Xin quyền thông báo ở lần quay lại đầu tiên: lúc này app đang hiện
        // (dialog hệ thống mới bật được) và người chơi đã chơi ít nhất 1 phiên,
        // nên lời xin có ngữ cảnh — khác hẳn xin ngay lúc mở app lần đầu.
        // Bỏ qua nếu đã hỏi ở giai đoạn 2 (xem [_maybeAskNotify]).
        final prefs = ref.read(sharedPreferencesProvider);
        if (_wasPaused && prefs.getBool(notifyAskedKey) != true) {
          unawaited(prefs.setBool(notifyAskedKey, true));
          Reminders.requestPermission();
        }
      case AppLifecycleState.inactive:
      case AppLifecycleState.detached:
        break;
    }
  }

  bool _inBackground = false;
  bool _wasPaused = false;

  /// Hẹn 4 mốc nhắc quay lại (kho offline đầy / sang ngày mới / vắng 3 ngày /
  /// vắng 7 ngày). No-op nếu người chơi chưa cho quyền thông báo.
  void _scheduleReminders(int offlineCapSeconds) {
    final l10n = AppLocalizations.of(context)!;
    final now = DateTime.now();
    final ctrl = ref.read(gameControllerProvider.notifier);
    // Chỉ hứa quà trở lại trong thông báo khi lúc nhắc người chơi thật sự sẽ nhận được (qua thời gian chờ).
    final d3Gift = ctrl.comebackEligibleAtMillis(d3ReminderAt(now).millisecondsSinceEpoch);
    final d7Gift = ctrl.comebackEligibleAtMillis(d7ReminderAt(now).millisecondsSinceEpoch);
    Reminders.schedule(
      now: now,
      offlineCapSeconds: offlineCapSeconds,
      offlineTitle: l10n.notifyOfflineFullTitle,
      offlineBody: l10n.notifyOfflineFullBody,
      dailyTitle: l10n.notifyDailyTitle,
      dailyBody: l10n.notifyDailyBody,
      d3Title: l10n.notifyD3Title,
      d3Body: d3Gift ? l10n.notifyD3GiftBody(comebackGems(3 * 86400000)) : l10n.notifyD3Body,
      d7Title: l10n.notifyD7Title,
      d7Body: d7Gift ? l10n.notifyD7GiftBody(comebackGems(7 * 86400000)) : l10n.notifyD7Body,
      // Người có VIP: nhắc cả quà VIP (null → giữ nguyên lịch nhắc cũ).
      vip: topupVipLevel(ref.read(gameControllerProvider).vipExp) >= 1
          ? VipReminderTexts(
              title: l10n.reminderVipTitle,
              dailyBody: l10n.reminderVipDailyBody,
              weeklyBody: l10n.reminderVipWeeklyBody,
              monthlyBody: l10n.reminderVipMonthlyBody,
              unclaimedBody: l10n.reminderVipUnclaimedBody,
            )
          : null,
      vipUnclaimed: ref.read(gameControllerProvider.notifier).vipUnclaimedNow,
      // Nhắc ôn công thức (chuỗi sắp mất / món đến hạn); null nếu chưa từng luyện hay không có gì để nhắc.
      recipe: _recipeReminder(l10n),
    );
  }

  ({DateTime at, String title, String body})? _recipeReminder(AppLocalizations l10n) {
    final game = ref.read(gameControllerProvider);
    final plan = planRecipeReminder(
        now: DateTime.now(), streak: game.recipeStreak, progress: game.recipeProgress);
    if (plan == null) return null;
    return (
      at: plan.at,
      title: l10n.recipeNotifyTitle,
      body: plan.kind == RecipeReminderKind.streak
          ? l10n.recipeNotifyStreak(plan.n)
          : l10n.recipeNotifyDue(plan.n),
    );
  }

  bool _offlineDialogOpen = false;

  Future<void> _showOfflineDialog(double earned) async {
    if (_offlineDialogOpen || !mounted) return;
    _offlineDialogOpen = true;
    await showOfflineDialog(context, earned);
    _offlineDialogOpen = false;
    if (!mounted) return;
    // Dù đóng bằng cách nào cũng dọn trạng thái popup (no-op nếu đã nhân đôi).
    ref.read(gameControllerProvider.notifier).acknowledgeOffline();
  }

  bool _storyDialogOpen = false;

  /// Bật cutscene chương [chapterId]. Chương thường: "Tiếp tục" → bump con trỏ.
  /// Chương lựa chọn: chọn → ghi nhánh (dialog tự re-trigger nếu chưa chọn).
  ///
  /// Sau khi đóng, tự "rút" tiếp chương/sự kiện còn chờ — vì `ref.listen` chỉ
  /// bắt lúc GIÁ TRỊ ĐỔI, nên nhiều chương dồn (mở app sau khi vắng, nhảy nhiều
  /// giai đoạn) sẽ không tự nối nếu không có bước này.
  /// Chương đang chờ và ĐƯỢC phép tự hiện lúc này. Cutscene mở đầu (Chương 1) đợi người mới chạm cốc, mua nâng cấp đầu
  /// tiên và xong hướng dẫn: số liệu 2026-12 có một nửa số người bỏ lần đầu thoát trước 1 phút, đừng bắt đọc trước khi chơi.
  int? _storyDue(GameSnapshot s) {
    final id = s.pendingStoryChapterId;
    final hold = id == 1 &&
        debugAutoShowTutorial &&
        (!s.tutorialSeen || s.levelOf(Balance.generators.first.id) == 0);
    return hold ? null : id;
  }

  Future<void> _showStoryBeat(int chapterId) async {
    if (_storyDialogOpen || !mounted) return;
    _storyDialogOpen = true;
    final ctrl = ref.read(gameControllerProvider.notifier);
    await showStoryBeat(
      context,
      chapterId: chapterId,
      onContinue: ctrl.acknowledgeStoryBeat,
      onChoose: (key) {
        ctrl.makeStoryChoice(key);
        ref.read(audioServiceProvider).play(Sfx.unlock);
      },
    );
    _storyDialogOpen = false;
    if (!mounted || !debugAutoShowStory) return;
    final snap = ref.read(gameControllerProvider);
    if (snap.pendingStoryChapterId != null) {
      _showStoryBeat(snap.pendingStoryChapterId!);
    } else if (snap.pendingRivalEvent != null) {
      _showRivalEvent(snap.pendingRivalEvent!);
    } else if (chapterId == 2) {
      unawaited(_maybeAskNotify()); // vừa mở giai đoạn 2, đọc xong chương 2
    } else if (chapterId == 4) {
      _maybeAskReview(); // vừa Nhượng quyền lần đầu, đọc xong chương 4
    }
  }

  Future<void> _maybeAskNotify() async {
    final prefs = ref.read(sharedPreferencesProvider);
    if (prefs.getBool(notifyAskedKey) == true) return;
    unawaited(prefs.setBool(notifyAskedKey, true));
    final yes = await showNotifyAskDialog(context);
    if (!mounted) return;
    ref.read(analyticsProvider)('notify_ask', {'yes': yes});
    if (yes) unawaited(Reminders.requestPermission());
  }

  void _maybeAskReview() => unawaited(
      maybeRequestReview(ref.read(sharedPreferencesProvider), ref.read(reviewRequesterProvider)));

  bool _rivalDialogOpen = false;

  Future<void> _showRivalEvent(RivalEventType type) async {
    if (_rivalDialogOpen || !mounted) return;
    _rivalDialogOpen = true;
    final ctrl = ref.read(gameControllerProvider.notifier);
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final choice = await showRivalEvent(
      context,
      type: type,
      options: ctrl.pendingRivalOptions(),
      affordable: [ctrl.rivalOptionAffordable(0), ctrl.rivalOptionAffordable(1)],
    );
    _rivalDialogOpen = false;
    if (!mounted) return;
    if (choice == null) {
      ctrl.ignoreRivalEvent();
      messenger..clearSnackBars()..showSnackBar(SnackBar(content: Text(l10n.rivalIgnoredSnack)));
    } else if (ctrl.resolveRivalEvent(choice)) {
      ref.read(audioServiceProvider).play(Sfx.reward);
      messenger..clearSnackBars()..showSnackBar(SnackBar(content: Text(l10n.rivalResolvedSnack)));
    }
  }

  @override
  Widget build(BuildContext context) {
    // Tiền offline lúc app trở lại foreground (giá trị đổi từ 0 -> X).
    ref.listen(
      gameControllerProvider.select((s) => s.offlineDialogDue),
      (previous, next) {
        if (next) {
          _showOfflineDialog(ref.read(gameControllerProvider).offlineEarned);
        }
      },
    );

    // Mở khoá thành tựu → chỉ chơi âm thanh; chấm đỏ trên nút 🏆 mời người chơi
    // xem (tránh snackbar tranh chỗ với thông báo hành động khác).
    ref.listen(
      gameControllerProvider.select((s) => s.newAchievements.length),
      (previous, next) {
        if (next > (previous ?? 0)) {
          ref.read(audioServiceProvider).play(Sfx.reward);
        }
      },
    );

    // Đổi món trưng bày → cập nhật quán của mình cho bạn bè xem (chỉ khi đã liên kết email).
    ref.listen(
      gameControllerProvider.select((s) => '${s.equippedAccessories.join(',')}|${s.decorPlaced}'),
      (previous, next) {
        if (!ref.read(cloudLinkedProvider)) return;
        final g = ref.read(gameControllerProvider);
        unawaited(pushShopDisplay(ref.read(friendsRepositoryProvider), g.equippedAccessories,
            raidPower(equipped: g.equippedAccessories, refineLevels: g.refineLevels, stage: g.stage),
            g.decorPlaced));
      },
    );

    // Chương cốt truyện tới hạn trong lúc chơi (mở giai đoạn, prestige, hạ đối
    // thủ) → bật cutscene.
    ref.listen(
      gameControllerProvider.select(_storyDue),
      (previous, next) {
        if (debugAutoShowStory && next != null) _showStoryBeat(next);
      },
    );

    // Người chơi cũ đã qua chương 4: xin đánh giá ở lần Nhượng quyền kế tiếp (lần đầu thì đợi đọc xong chương, xem
    // [_showStoryBeat]).
    ref.listen(
      gameControllerProvider.select((s) => s.prestigeStars),
      (previous, next) {
        if (previous != null && next > previous && ref.read(gameControllerProvider).storyChapter >= 4) {
          _maybeAskReview();
        }
      },
    );

    // Sự kiện đối thủ mới → bật dialog đối phó (nhường nếu đang có cutscene).
    ref.listen(
      gameControllerProvider.select((s) => s.pendingRivalEvent),
      (previous, next) {
        if (next != null &&
            !_storyDialogOpen &&
            ref.read(gameControllerProvider).pendingStoryChapterId == null) {
          _showRivalEvent(next);
        }
      },
    );

    return DecorativeMotion(
      child: _homeLayout(),
    );
  }

  Widget _homeLayout() {
    return PhoneWidth(
      child: Scaffold(
        // Không còn AppBar (56dp chỉ chứa tên game + 📖 ⚙): 📖 ⚙ nằm hai bên số
        // Coins ở _MoneyHeader, trả chỗ cho cảnh quán. SafeArea chừa thanh trạng thái.
        body: SafeArea(
          bottom: false,
          child: Stack(
            children: [
              Column(
                children: [
                  const _TopBanner(),
                  const _MoneyHeader(),
                  // Nhiệm vụ: một dải mảnh trong bố cục (không nổi đè cảnh/cửa hàng).
                  const _QuestBar(),
                  // Cảnh quán cao theo TỈ LỆ TRANH (đủ thấy trọn xe), shop lấy phần
                  // còn lại và tự cuộn. Trước đây flex 42/58 nên cảnh co theo màn và
                  // mỗi hàng thêm vào đều bóp cảnh → xe bị cắt ở màn thấp.
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, box) {
                        // Ảnh 2:1 phóng [_sceneZoom] neo đáy: thấy trọn xe cần
                        // ≈ 0.65–0.70 × bề ngang; lấy 0.675 (= 0.9 × w/2 × zoom).
                        final natural = box.maxWidth / 2 * _sceneZoom * 0.9;
                        // Trần 55% để shop còn ≥ 45% (không thấp hơn 170 nếu có thể).
                        final sceneH = natural
                            .clamp(0.0, box.maxHeight * 0.55)
                            .clamp(0.0, box.maxHeight)
                            .toDouble();
                        return Column(
                          children: [
                            SizedBox(
                              key: const Key('stage-scene'),
                              height: sceneH,
                              child: const _StageScene(),
                            ),
                            const Expanded(child: _Shop()),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
              const _BoostIndicator(),
              TutorialOverlay(enabled: debugAutoShowTutorial),
            ],
          ),
        ),
        bottomNavigationBar: const _BottomBar(),
      ),
    );
  }
}

/// Thanh điều hướng dưới cùng: Cửa hàng · Nhượng quyền · Thành tựu · Thi
/// đấu. Mỗi mục mở dialog/trang tương ứng; giữ key cũ để test/quen thao
/// tác.
///
/// Lược sử rút gọn (phản hồi user lúc test máy thật, cả 2 lần đều để đỡ
/// chật thanh điều hướng):
/// - Bỏ mục "Nhà" (từng ở đầu, `onTap: () {}` — thuần trang trí, không có
///   chức năng điều hướng thật vì màn hình chính luôn hiện phía sau mọi
///   dialog/trang khác).
/// - Gộp "Đấu Trường" + "Bảng xếp hạng" (từng là 2 mục riêng) thành 1 mục
///   "Thi đấu" mở `compete_hub_dialog.dart` — dialog nhỏ cho chọn 1 trong
///   2, thay vì mỗi tính năng chiếm 1 icon.
class _BottomBar extends ConsumerWidget {
  const _BottomBar();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final stars =
        ref.watch(gameControllerProvider.select((s) => s.prestigeStars));
    final starsAvail = ref.watch(
      gameControllerProvider.select((s) => s.prestigeStarsAvailable),
    );
    // Hội đã sang chip Cộng đồng; Thi đấu chỉ còn báo thưởng top tuần.
    final lbAlert = ref.watch(lbRewardAlertProvider);
    bool shows(GatedFeature f) => ref.watch(featureVisibleProvider(f));
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            offset: const Offset(0, -1),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 62,
          child: Row(
            children: [
              if (shows(GatedFeature.prestige)) _navItem(theme,
                  feature: GatedFeature.prestige,
                  buttonKey: const Key('prestige-button'),
                  icon: Icons.star_rounded,
                  label: l10n.navPrestige,
                  badgeValue: stars > 0 ? stars : null,
                  highlight: starsAvail > 0,
                  onTap: () => showPrestigeDialog(context)),
              _navItem(theme,
                  buttonKey: const Key('gem-shop-button'),
                  icon: Icons.storefront,
                  label: l10n.navShop,
                  onTap: () => showGemShop(context)),
              if (shows(GatedFeature.compete)) _navItem(theme,
                  feature: GatedFeature.compete,
                  buttonKey: const Key('compete-button'),
                  icon: Icons.sports_kabaddi,
                  label: l10n.navCompete,
                  badge: lbAlert,
                  onTap: () => showCompeteHub(context)),
              if (shows(GatedFeature.games)) _navItem(theme,
                  feature: GatedFeature.games,
                  buttonKey: const Key('match3-button'),
                  icon: Icons.sports_esports_rounded,
                  label: l10n.navMatch3,
                  badge: ref.watch(branchReadyProvider),
                  onTap: () => showGamesHub(context)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(
    ThemeData theme, {
    Key? buttonKey,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    GatedFeature? feature,
    bool badge = false,
    double? badgeValue,
    bool highlight = false,
  }) {
    final item = InkWell(
        key: buttonKey,
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Stack tự vẽ thay vì Badge mặc định của Flutter: Badge không
            // giới hạn chiều rộng nhãn, nên số Sao nhiều chữ số (bug thật
            // gặp trên máy: hàng chục tỷ Sao) tràn hẳn sang icon tab kế
            // bên. _CountBadge co chữ vừa khung cố định thay vì tràn.
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(
                  icon,
                  // Light: cam đậm (amber sáng chỉ 1.6:1 trên thanh điều hướng pastel).
                  color: highlight
                      ? (theme.brightness == Brightness.light
                          ? Colors.orange.shade900
                          : Colors.amber)
                      : theme.colorScheme.primary,
                  size: 26,
                ),
                if (badgeValue != null)
                  Positioned(
                    right: -10,
                    top: -6,
                    child: _CountBadge(badgeValue),
                  )
                else if (badge)
                  Positioned(
                    right: -1,
                    top: -1,
                    child: PopIn(
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.error,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 2),
            // Từ 5 mục trở đi mỗi ô chỉ còn ~20% bề ngang: co chữ cho vừa thay
            // vì cắt cụt ("Thành tựu" -> "Thàn..."). Vẫn giữ ellipsis làm lưới
            // an toàn cho bản dịch cực dài.
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelSmall
                    ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
            ),
          ],
        ),
      );
    return Expanded(
      child: feature == null ? item : _NewDot(feature, offset: const Offset(14, 8), child: item),
    );
  }
}

/// Chấm "mới" ở góc trái một mục vừa mở khoá, tắt ở lần bấm đầu. Góc phải để dành cho số/chấm báo việc của chính mục đó.
class _NewDot extends ConsumerWidget {
  const _NewDot(this.feature, {required this.child, this.offset = const Offset(-2, -2)});

  final GatedFeature feature;
  final Widget child;
  final Offset offset;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(progressiveUiProvider)) return child;
    final isNew = !ref.watch(featuresSeenProvider).contains(feature.name);
    return Listener(
      onPointerUp: (_) => ref.read(featuresSeenProvider.notifier).mark(feature),
      child: Stack(
        clipBehavior: Clip.none,
        fit: StackFit.passthrough,
        children: [
          child,
          if (isNew)
            Positioned(
              left: offset.dx,
              top: offset.dy,
              child: IgnorePointer(
                child: Container(
                  key: Key('new-${feature.name}'),
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(color: Theme.of(context).colorScheme.tertiary, shape: BoxShape.circle),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Banner mời vào Chợ khi có listing mới (món hiếm nhất) kể từ lần mở Chợ
/// trước — biến mất ngay khi người chơi mở Chợ.
/// Chỉ MỘT banner mỗi lúc: sự kiện (có hạn, quan trọng hơn) che banner Chợ.
/// Festival đang diễn ra mà người chơi đã vào sự kiện (eventId khớp), hoặc null.
Festival? _activeFestivalFor(WidgetRef ref, String eventId) {
  final festival = activeFestival(
      DateTime.fromMillisecondsSinceEpoch(ref.read(clockProvider)(), isUtc: true));
  return festival != null && festival.id == eventId ? festival : null;
}

/// MỘT dải duy nhất trên đầu: dịp lễ (gộp luôn buff doanh thu) > buff sự kiện thường > tin Chợ.
class _TopBanner extends ConsumerWidget {
  const _TopBanner();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final eventActive =
        ref.watch(gameControllerProvider.select((s) => s.eventActive));
    final eventId = ref.watch(gameControllerProvider.select((s) => s.eventId));
    // Dịp lễ mở cùng lúc với Nhiệm vụ & Quà: người vừa vào game chưa biết chơi thì chưa mời sự kiện.
    if (_activeFestivalFor(ref, eventId) != null && ref.watch(featureVisibleProvider(GatedFeature.daily))) {
      return const _FestivalBanner();
    }
    if (eventActive) return const _EventBanner();
    return ref.watch(featureVisibleProvider(GatedFeature.collection)) ? const _MarketBanner() : const SizedBox.shrink();
  }
}

class _MarketBanner extends ConsumerStatefulWidget {
  const _MarketBanner();

  @override
  ConsumerState<_MarketBanner> createState() => _MarketBannerState();
}

class _MarketBannerState extends ConsumerState<_MarketBanner> {
  bool _hidden = false;

  /// ✕ = "đã xem": ẩn ngay, ghi mốc đã xem để banner + chấm đỏ ở nút Thi đấu
  /// không quay lại với cùng listing.
  void _dismiss() {
    setState(() => _hidden = true);
    ref
        .read(sharedPreferencesProvider)
        .setInt(marketSeenKey, DateTime.now().millisecondsSinceEpoch);
    ref.invalidate(marketHighlightProvider);
  }

  @override
  Widget build(BuildContext context) {
    if (_hidden) return const SizedBox.shrink();
    final listing = ref.watch(marketHighlightProvider).value;
    if (listing == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final acc = accessoryById(listing.accessoryId);
    final wished = ref.read(gameControllerProvider).wishlist.contains(acc.id);
    return Material(
      key: const Key('market-banner'),
      color: theme.colorScheme.tertiaryContainer,
      child: InkWell(
        onTap: () async {
          if (!await ensureOnlineLinked(context) || !context.mounted) return;
          showAccessoryMarket(context);
        },
        child: Padding(
          padding: const EdgeInsets.only(left: 12, top: 2, bottom: 2),
          child: Row(
            children: [
              if (wished)
                const Text('❤️',
                    key: Key('market-banner-wish'),
                    style: TextStyle(fontSize: 16)),
              Text(acc.emoji, style: const TextStyle(fontSize: 18)),
              const SizedBox(width: 8),
              Expanded(
                child: MarqueeText(
                  '${l10n.marketTitle} · ${accessoryName(l10n, acc.id)} '
                  '(${accessoryRarityLabel(l10n, acc.rarity)}) · '
                  '${listing.price} 🪙',
                  style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.onTertiaryContainer),
                ),
              ),
              IconButton(
                key: const Key('market-banner-dismiss'),
                icon: Icon(Icons.close,
                    size: 18, color: theme.colorScheme.onTertiaryContainer),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 40, minHeight: 36),
                onPressed: _dismiss,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Đầu trang: tiền + thu nhập/giây. Widget riêng để chỉ phần này rebuild mỗi
/// giây, không kéo theo cả màn hình (tối ưu Riverpod).
class _MoneyHeader extends ConsumerWidget {
  const _MoneyHeader();

  /// Nhóm chip VIP/💎. Chữ hệ thống to (>1.25×) làm nhóm này nở rộng, đẩy nút ⚙ ra khỏi màn (tràn ~39px ở 320px,
  /// chữ 2×) — nên giới hạn ở 40% bề ngang hàng và co chữ (FittedBox) cho vừa. Chữ thường: giữ nguyên bố cục cũ.
  Widget _capForBigText(BuildContext context, double maxWidth, List<Widget> chips) {
    final k = MediaQuery.textScalerOf(context).scale(1.0);
    final row = Row(mainAxisSize: MainAxisSize.min, children: chips);
    if (k <= 1.25) return row;
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerRight, child: row),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final money =
        ref.watch(gameControllerProvider.select((s) => s.money));
    final income =
        ref.watch(gameControllerProvider.select((s) => s.incomePerSecond));
    final gems = ref.watch(gameControllerProvider.select((s) => s.gems));
    final vip = ref.watch(gameControllerProvider.select((s) => s.vipActive));
    final globalPercent = ref.watch(gameControllerProvider
        .select((s) => ((s.globalMilestoneMult - 1) * 100).round()));
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    final onContainer = theme.colorScheme.onPrimaryContainer;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            theme.colorScheme.primaryContainer,
            theme.colorScheme.primaryContainer.withValues(alpha: 0.55),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Hàng trên: các lối tắt đã mở rộng đều nhau chiếm
          // TRỌN hàng — chip 💎/VIP đã chuyển xuống hàng tiền để chữ không bị
          // cắt/co nhỏ. Chữ trong mỗi nút co vừa (FittedBox), không "…".
          Row(
            children: [
              for (final (i, (f, chip)) in const [
                (GatedFeature.daily, _DailyQuestsChip()),
                (GatedFeature.collection, _CollectionChip()),
                (GatedFeature.community, _CommunityChip()),
              ].where((e) => ref.watch(featureVisibleProvider(e.$1))).indexed) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(child: _NewDot(f, child: chip)),
              ],
            ],
          ),
          // Icon xu là widget riêng (không nhét vào chuỗi số) để text tiền vẫn
          // đúng "X Xu" cho test và đọc màn hình. FittedBox co vừa bề ngang khi
          // số lớn hoặc ngôn ngữ dài (không tràn header).
          // RepaintBoundary: số đếm mượt mỗi frame → không repaint gradient
          // header theo.
          LayoutBuilder(builder: (context, rowBox) => Row(
            children: [
              Expanded(
                child: Center(
                  child: RepaintBoundary(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const ExcludeSemantics(
                            child: Text('🪙', style: TextStyle(fontSize: 26)),
                          ),
                          const SizedBox(width: 6),
                          AnimatedCount(
                            money,
                            suffix: l10n.coinsSuffix,
                            style: theme.textTheme.displaySmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: onContainer,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              // Chừa khe để số xu lớn (FittedBox co hết cỡ) không dính chip 💎.
              const SizedBox(width: 10),
              _capForBigText(context, rowBox.maxWidth * 0.4, [
              // 💎 (và VIP) cạnh nút cài đặt: trước đây nằm hàng trên làm chật 3 nút.
              if (vip) ...[
                VipShine(
                  radius: 14,
                  child: ClayChip(
                    color: Colors.amber.shade200,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    child: Text(
                      '👑 VIP',
                      semanticsLabel: 'VIP',
                      style: theme.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.brown.shade800,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
              ],
              EffectOnIncrease(
                value: gems,
                // Thưởng thành tựu có thể trùng lúc đổi cảnh. Chỉ nháy sáng
                // trên chip, giữ hiệu ứng kim cương lớn cho màn nhận thưởng.
                asset: AnimAssets.sparkle,
                child: ClayChip(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: Text(
                    '💎 ${formatNumber(gems)}',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: onContainer,
                    ),
                  ),
                ),
              ),
              ]),
              const SizedBox(width: 4),
              IconButton(
                key: const Key('settings-button'),
                icon: const Icon(Icons.settings_outlined),
                tooltip: l10n.settingsTitle,
                color: onContainer,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
                onPressed: () => showSettings(context),
              ),
            ],
          )),
          // Dòng "thu nhập/giây" gộp chip "Mốc vàng" (🌐 +%) và nút "Tiền tức
          // thì" cùng hàng — tiết kiệm chiều cao, trả chỗ cho cảnh quán.
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Row(
              children: [
                // Nhóm trái (thu nhập + chip 🌐) lấy TOÀN BỘ chỗ còn lại sau nút.
                // Thu nhập được ưu tiên: không Flexible/Spacer chia phần nên chữ
                // không còn bị cắt "+3.06jj /…" khi cả hàng còn dư (Flexible loose
                // chỉ được 1/n chỗ trống dù n-1 phần tử kia rỗng/nhỏ). Quá dài thì
                // THU NHỎ chữ (FittedBox) chứ không cắt; chip 🌐 nhận phần dư.
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, box) => Row(
                      children: [
                        ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: box.maxWidth),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Text(
                              key: const Key('income-per-second'),
                              l10n.incomePerSecond(formatNumber(income)),
                              maxLines: 1,
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: onContainer.withValues(alpha: 0.92),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        // Khoảng cách 8px nằm TRONG phần co giãn của chip — để ngoài thì
                        // tràn 8px khi chữ thu nhập chiếm hết hàng.
                        if (globalPercent > 0)
                          Flexible(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 8),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: Alignment.centerLeft,
                                child: _GlobalBonusChip(globalPercent),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                // Nút KHÔNG dùng Flexible (Flexible chia đều chỗ trống nên cắt "Tiền
                // tức thì" thành "Tiền tứ…" dù màn còn dư — gặp thật trên máy): cho
                // chiều rộng tự nhiên, chặn ở 42% bề rộng màn (trước 55%, nhường chỗ
                // cho thu nhập) và THU NHỎ CHỮ khi vượt — không tràn ở màn hẹp với
                // thu nhập cực lớn + chip 🌐 + nhãn dài pt/es.
                if (income > 0)
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: (MediaQuery.sizeOf(context).width * 0.42)
                          .clamp(110.0, 400.0),
                    ),
                    child: FilledButton.tonalIcon(
                      key: const Key('instant-cash'),
                      style: FilledButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                      ),
                      onPressed: () => _claimInstantCash(context, ref),
                      icon: const Icon(Icons.card_giftcard, size: 18),
                      label: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(l10n.instantCashButton, maxLines: 1),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _claimInstantCash(BuildContext context, WidgetRef ref) async {
    final ads = ref.read(adServiceProvider);
    final controller = ref.read(gameControllerProvider.notifier);
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context)!;
    final adFree = ref.read(gameControllerProvider).adFree;
    final outcome =
        adFree ? RewardOutcome.earned : await ads.showRewardedAd();
    if (!context.mounted) return;
    if (outcome != RewardOutcome.earned) {
      messenger..clearSnackBars()..showSnackBar(SnackBar(content: Text(l10n.adNotReadySnack)));
      return;
    }
    final reward = controller.claimInstantCash();
    if (reward > 0) {
      HapticFeedback.mediumImpact();
      ref.read(audioServiceProvider).play(Sfx.reward);
      messenger..clearSnackBars()..showSnackBar(
        SnackBar(content: Text(l10n.instantCashSnack(formatNumber(reward)))),
      );
    }
  }
}

/// Bấm bong bóng gọi món của khách: chọn một món (đến hạn ôn trước) trong các nhóm đã mở rồi vào Pha theo đơn.
void _openWalkerOrder(BuildContext context, WidgetRef ref) {
  final catalog = ref.read(recipeCatalogProvider).asData?.value;
  if (catalog == null) return;
  final progress = ref.read(gameControllerProvider).recipeProgress;
  final pool = unlockedRecipes(catalog, (id) => progress[id]?.best ?? 0);
  final today = dayIndex(ref.read(clockProvider)());
  final picked = pickRecipes(catalog, progress, today, ref.read(recipeRandomProvider), count: 1, pool: pool);
  if (picked.isEmpty) return;
  showRecipeOrderFor(context, picked.first.id);
}

/// Bấm bong bóng boa của khách: nhận Xu rồi báo (xu bay + âm thanh + thông báo ngắn).
void _collectWalkerTip(BuildContext context, WidgetRef ref, Offset at) {
  final cash = ref.read(gameControllerProvider.notifier).collectWalkerTip();
  if (cash == null) return;
  HapticFeedback.selectionClick();
  ref.read(audioServiceProvider).play(Sfx.reward);
  playEffect(context, AnimAssets.coinFly, size: 140, center: at, heavy: false);
  ScaffoldMessenger.of(context)
    ..clearSnackBars()
    ..showSnackBar(SnackBar(
      content: Text(AppLocalizations.of(context)!.walkerTipSnack(formatNumber(cash))),
      duration: const Duration(seconds: 2),
    ));
}

/// Trộn alpha khi vẽ chính ảnh thay vì áp opacity cho cả lớp đã cắt và phóng.
/// Cảnh cũ giữ nguyên phía dưới đến khi ảnh mới phủ kín.
Widget _fadeScene(Widget child, Animation<double> animation) {
  final scene = child as _SceneImage;
  return _SceneImage(stage: scene.stage, opacity: animation);
}

class _SceneImage extends StatelessWidget {
  const _SceneImage({super.key, required this.stage, this.opacity});

  final int stage;
  final Animation<double>? opacity;

  @override
  Widget build(BuildContext context) => ClipRect(
    child: Transform.scale(
      scale: _sceneZoom,
      alignment: Alignment.bottomCenter,
      child: Image.asset(
        'assets/scene/stage$stage.png',
        opacity: opacity,
        fit: BoxFit.fitWidth,
        alignment: Alignment.bottomCenter,
        errorBuilder: (_, _, _) => const SizedBox.shrink(),
      ),
    ),
  );
}

/// Backdrop cảnh quán theo giai đoạn (Xe đẩy → Kiosk → Chuỗi cafe) với vùng
/// chạm nổi lên trên. Đổi cảnh mượt (crossfade) khi mở khóa giai đoạn mới —
/// phần thưởng thị giác cho tiến trình.
class _StageScene extends ConsumerWidget {
  const _StageScene();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stage = ref.watch(gameControllerProvider.select((s) => s.stage));
    final theme = Theme.of(context);
    // Mỗi giai đoạn có cảnh riêng (assets/scene/stage1..18.png, sinh bằng
    // scripts/make_scenes.py). Vẫn clamp để giai đoạn mới thêm sau mà chưa kịp
    // vẽ cảnh thì dùng lại cảnh cuối chứ không vỡ ảnh.
    final n = stage.clamp(1, 18);

    return Stack(
      fit: StackFit.expand,
      children: [
        // Nền phủ kín phần trên khi ảnh (banner 2:1) không cao bằng khung — màu
        // lấy đúng nền trời của scene (#FAE9D4) nên nhìn như trời kéo dài lên.
        ColoredBox(
          color: theme.brightness == Brightness.dark
              ? theme.colorScheme.surface
              : const Color(0xFFFAE9D4),
        ),
        // RepaintBoundary: ảnh nền lớn thành layer cache riêng, không repaint
        // theo cup/mèo/VIP đang động phía trên.
        RepaintBoundary(
            child: AnimatedSwitcher(
          duration:
              !DecorativeMotion.allowedOf(context) || _reduceMotion
                  ? Duration.zero
                  : const Duration(milliseconds: 500),
          layoutBuilder: (currentChild, previousChildren) => Stack(
            fit: StackFit.expand,
            children: [
              ...previousChildren,
              ?currentChild,
            ],
          ),
          switchOutCurve: const Threshold(0),
          transitionBuilder: _fadeScene,
          child: _SceneImage(key: ValueKey(n), stage: n),
        )),
        // Dark mode: phủ lớp mờ để cảnh sáng hoà với nền tối + cup nổi rõ.
        if (theme.brightness == Brightness.dark)
          ColoredBox(
            color: theme.colorScheme.surface.withValues(alpha: 0.4),
          ),
        // Hạt trang trí theo giai đoạn (bụi, lá, hơi nước, đốm vàng, sao…); theo mức chất lượng.
        StageAmbience(stage: n),
        const RepaintBoundary(child: _TapArea()),
        // Khách ghé quán (giai đoạn 1–12), cùng lịch ở mọi mức hiệu ứng. Nằm TRÊN
        // vùng chạm để bong bóng boa luôn bấm được (phần Lottie của khách không chặn chạm).
        StageWalkers(
          stage: n,
          sceneZoom: _sceneZoom,
          canTip: () => ref.read(gameControllerProvider.notifier).walkerTipReady,
          onTip: (at) => _collectWalkerTip(context, ref, at),
          canOrder: () => ref.read(recipeCatalogProvider).asData != null,
          onOrder: () => _openWalkerOrder(context, ref),
        ),
        // Chip "tự động chạm" nằm TRONG cảnh quán (góc trên phải), không đè thanh tiêu đề.
        const _AutoTapIndicator(),
        // Cơ hội giới hạn thời gian: neo trong vùng cảnh (không đè panel Shop).
        const _GoldenCat(),
        const _VipCustomer(),
      ],
    );
  }
}

/// Vùng giữa: nút lớn để chạm pha trà. Có hiệu ứng nhấn (thu nhỏ + bật lại) và
/// rung nhẹ để "đã tay" — yếu tố quan trọng nhất của game chạm.
class _TapArea extends ConsumerStatefulWidget {
  const _TapArea();

  @override
  ConsumerState<_TapArea> createState() => _TapAreaState();
}

class _TapAreaState extends ConsumerState<_TapArea>
    with TickerProviderStateMixin {
  // Chạm → "squish rồi bật vượt" (0.9 → 1.06 → 1.0) cho cảm giác đã tay.
  late final AnimationController _pop = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 240),
  );
  late final Animation<double> _popScale = TweenSequence<double>([
    TweenSequenceItem(
      tween: Tween(begin: 1.0, end: 0.9).chain(CurveTween(curve: Curves.easeOut)),
      weight: 28,
    ),
    TweenSequenceItem(
      tween:
          Tween(begin: 0.9, end: 1.06).chain(CurveTween(curve: Curves.easeOut)),
      weight: 40,
    ),
    TweenSequenceItem(
      tween:
          Tween(begin: 1.06, end: 1.0).chain(CurveTween(curve: Curves.easeIn)),
      weight: 32,
    ),
  ]).animate(_pop);

  // Combo: mỗi cú chạm khi controller còn chạy sẽ +1; ngừng chạm ~1.1s thì
  // controller kết thúc và combo ẩn đi. Dùng AnimationController (không Timer)
  // để pumpAndSettle trong test không bị treo/kẹt timer.
  late final AnimationController _combo = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..addStatusListener((s) {
      if (s == AnimationStatus.completed && mounted) {
        setState(() => _comboCount = 0);
      }
    });
  int _comboCount = 0;

  double _comboGain = 0;
  bool _gainOnLeft = false;

  // Chặn giật khung hình khi chạm liên tục nhanh (đúng kiểu chơi idle/
  // clicker) — xem TapEffectGate (one_shot_lottie.dart) cho lý do.
  final _coinsEffectGate = TapEffectGate(minGapMs: 90);

  static const _maxCoinEffects = 3;
  final _coinEffects = <Key>{};
  bool _animate = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _animate = DecorativeMotion.allowedOf(context) && !_reduceMotion;
    if (!_animate) {
      _pop.reset();
      _combo.reset();
      _comboCount = 0;
      _coinEffects.clear();
    }
  }

  @override
  void dispose() {
    _pop.dispose();
    _combo.dispose();
    super.dispose();
  }

  void _onTap() {
    HapticFeedback.lightImpact();
    final gained = ref.read(gameControllerProvider.notifier).tapCup();
    ref.read(audioServiceProvider).play(Sfx.tap);
    if (!_animate) return;
    _pop.forward(from: 0);

    setState(() {
      final quality = EffectsController.instance.quality.value;
      if ((quality == EffectsQuality.medium || quality == EffectsQuality.high) &&
          _coinEffects.length < _maxCoinEffects &&
          _coinsEffectGate.allow(ref.read(clockProvider)())) {
        _coinEffects.add(UniqueKey());
      }
      if (_comboCount == 0) {
        _comboGain = 0;
        _gainOnLeft = !_gainOnLeft;
      }
      _comboCount++;
      _comboGain += gained;
    });
    _combo.forward(from: 0);
  }

  // Giữ MỘT instance: Flutter bỏ qua dựng lại khi widget con giống hệt (identical).
  late final Widget _circle =
      _TapCircle(popScale: _popScale, onTap: _onTap);

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        _circle,
        if (_comboCount > 0)
          IgnorePointer(
            child: _TapFeedback(
              coins: [
                for (final key in _coinEffects)
                  TapCoinBurst(
                    key: key,
                    onDone: () => setState(() => _coinEffects.remove(key)),
                  ),
              ],
              progress: _combo,
              count: _comboCount,
              gain: _comboGain,
              left: _gainOnLeft,
            ),
          ),
      ],
    );
  }
}

/// Dùng cùng hình học cho vòng chạm và chữ, kể cả khi banner đổi chiều cao cảnh.
({double side, double alignment, double top}) _cupLayout(BoxConstraints box) {
  final h = box.maxHeight;
  final side = (h - 36).clamp(120.0, 172.0);
  // Ảnh cảnh neo đáy, mặt quầy ở 58% chiều cao ảnh.
  final imgH = box.maxWidth / 2 * _sceneZoom;
  final counterY = (h - imgH) + imgH * 0.58;
  final alignment = (2 * counterY / h - 1).clamp(-0.4, 0.78);
  final top = (h - side) * (1 + alignment) / 2;
  return (side: side, alignment: alignment, top: top);
}

/// Vòng cốc chạm — tách riêng và dựng MỘT lần (instance giữ trong state) để mỗi cú
/// chạm (setState của _TapArea để thêm số bay/combo) KHÔNG dựng lại cả vòng +
/// Lottie bên trong. Đo trên Android thật: chạm cốc liên tục rớt 84% khung.
class _TapCircle extends StatelessWidget {
  const _TapCircle({required this.popScale, required this.onTap});

  final Animation<double> popScale;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final cup = _cupLayout(constraints);
        final side = cup.side;
        return Align(
          alignment: Alignment(0, cup.alignment),
          child: GestureDetector(
            onTap: onTap,
            // RepaintBoundary: pop/thở của cup lặp mỗi frame → cô lập layer.
            child: RepaintBoundary(
                child: ScaleTransition(
              scale: popScale,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                KeyedSubtree(
                key: ftueCupKey,
                child: Container(
                key: const Key('tap-circle'),
                width: side,
                height: side,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: theme.colorScheme.secondaryContainer.withValues(alpha: 0.87),
                  boxShadow: [
                    BoxShadow(
                      color:
                          theme.colorScheme.shadow.withValues(alpha: 0.12),
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                padding: const EdgeInsets.all(8),
                // Co lại khi vòng bị ép nhỏ (ngôn ngữ dài / vòng nhỏ) thay vì tràn.
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Animation nếu có file, ngược lại emoji 🧋. Bob nhẹ cho có hồn.
                      // IdleMascot: 30Hz bằng Timer (không ticker 60Hz) — xem idle_mascot.dart.
                      Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Positioned(
                            bottom: 3,
                            child: Container(
                              width: 36,
                              height: 6,
                              decoration: BoxDecoration(
                                color: theme.colorScheme.shadow.withValues(alpha: 0.16),
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),
                          ),
                          RepaintBoundary(
                            child: IdleMascot(
                              asset: AnimAssets.cup,
                              pauseWhile: popScale,
                              emoji: '🧋',
                              size: (side - 60).clamp(72.0, 88.0),
                              animate: DecorativeMotion.allowedOf(context) && !_reduceMotion,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      SizedBox(
                        width: 150,
                        child: Text(
                          AppLocalizations.of(context)!.tapBrew,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 15),
                        ),
                      ),
                    ],
                  ),
                ),
              )),
                ],
              ),
            )),
          ),
        );
      },
    );
  }
}

/// Một tổng cho cả chuỗi chạm, đổi bên khi bắt đầu chuỗi mới.
class _TapFeedback extends StatelessWidget {
  const _TapFeedback({
    required this.coins,
    required this.progress,
    required this.count,
    required this.gain,
    required this.left,
  });

  final List<TapCoinBurst> coins;
  final Animation<double> progress;
  final int count;
  final double gain;
  final bool left;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    Widget badge(String label, Color background, Color foreground, double size) {
      return FittedBox(
        fit: BoxFit.scaleDown,
        child: DecoratedBox(
          decoration: ShapeDecoration(color: background, shape: const StadiumBorder()),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
            child: Text(label, style: TextStyle(
              fontSize: size, height: 1.1, fontWeight: FontWeight.w900, color: foreground,
            )),
          ),
        ),
      );
    }

    return LayoutBuilder(builder: (context, box) {
      final cup = _cupLayout(box);
      final gutter = (box.maxWidth - cup.side * 1.06) / 2;
      // Chỉ mờ dần khi đã ngừng chạm. Tránh trộn alpha trên cả cảnh mỗi khung.
      final opacity = Tween(begin: 1.0, end: 0.0)
          .chain(CurveTween(curve: const Interval(0.7, 1)))
          .animate(progress);
      final diameter = math.min(cup.side, 140.0);
      return Stack(children: [
          for (final burst in coins)
            Positioned(
              key: burst.key,
              left: (box.maxWidth - diameter) / 2,
              top: cup.top + (cup.side - diameter) / 2,
              width: diameter,
              height: diameter,
              child: burst,
            ),
          if (count > 1)
            Positioned(
              top: 0,
              left: box.maxWidth * 0.25,
              right: box.maxWidth * 0.25,
              height: cup.top.clamp(16.0, 36.0),
              child: FadeTransition(
                opacity: opacity,
                child: badge('COMBO ×$count', colors.tertiaryContainer,
                    colors.onTertiaryContainer, 16),
              ),
            ),
          Positioned(
            left: left ? 4 : null,
            right: left ? null : 4,
            width: (gutter - 8).clamp(0.0, 120.0),
            top: cup.top + cup.side / 2 - 20,
            height: 40,
            child: SlideTransition(
              key: const Key('tap-gain'),
              position: Tween(begin: Offset.zero, end: const Offset(0, -0.6))
                  .animate(progress),
              child: FadeTransition(
                opacity: opacity,
                child: badge('+${formatNumber(gain)}', colors.primaryContainer,
                    colors.onPrimaryContainer, 22),
              ),
            ),
          ),
        ]);
    });
  }
}

/// Hệ số nhân thu nhập toàn cục ở trạng thái ổn định (KHÔNG tính boost tạm thời)
/// — dùng để quy đổi thu nhập biên "cơ bản" của mỗi nguồn thu ra giá trị thật.
double _globalIncomeMult(GameSnapshot s) =>
    s.globalMilestoneMult *
    prestigeMultiplier(
        s.prestigeStars,
        Balance.bonusPerStar *
            ascensionStarBonusFactor(s.ascensionStarBonusLevel)) *
    ascensionIncomeMultiplier(s.ascensionIncomeLevel) *
    permanentMultiplier(s.gemBoostLevel) *
    prestigeIncomeMultiplier(s.prestigeIncomeLevel) *
    loadoutBuffs(s.equippedAccessories, refine: s.refineLevels).incomeMultiplier *
    (s.doubleIncomeOwned ? 2.0 : 1.0);

/// Một cách tính chung cho nhãn giá, trạng thái nút và ngôi sao gợi ý.
/// MAX khi thiếu Xu vẫn hiện giá của một cấp để người chơi biết cần tích bao nhiêu.
({int count, double cost, bool affordable}) _offer(
    GameSnapshot s, GeneratorConfig c, _BuyMode mode) {
  final level = s.levelOf(c.id);
  final mult = s.upgradeCostMult;
  final count = switch (mode) {
    _BuyMode.x1 => 1,
    _BuyMode.x10 => 10,
    _BuyMode.max => math.max(1, maxAffordableLevels(c, level, s.money, mult)),
  };
  if (level + count > Balance.maxGeneratorLevel) {
    return (count: 0, cost: 0.0, affordable: false);
  }
  final cost = (count == 1 ? nextLevelCost(c, level) : bulkCost(c, level, count)) * mult;
  return (count: count, cost: cost, affordable: s.money >= cost);
}

/// ×1 và ×10 giữ gợi ý để tích Xu. MAX ưu tiên gói mua được ngay.
/// Hệ số thu nhập toàn cục giống nhau cho mọi nguồn nên triệt tiêu khi so sánh.
String? _bestBuyId(GameSnapshot s, _BuyMode mode) {
  String? best;
  var bestEff = 0.0;
  var hasAffordable = false;
  for (final c in Balance.generators) {
    if (c.stage > s.stage) continue;
    final offer = _offer(s, c, mode);
    if (offer.count == 0) continue;
    final preferred = mode == _BuyMode.max && offer.affordable;
    if (hasAffordable && !preferred) continue;
    final eff = bulkIncomeGain(c, s.levelOf(c.id), offer.count) *
        masteryMultiplier(s.masteryTiers, c.stage) / offer.cost;
    if ((preferred && !hasAffordable) || eff > bestEff) {
      hasAffordable = preferred;
      bestEff = eff;
      best = c.id;
    }
  }
  return best;
}

/// Danh sách nâng cấp — chỉ hiện nguồn thu của các giai đoạn đã mở khóa, có
/// tiêu đề giai đoạn + nút mở khóa, và cuộn được khi nhiều mục.
class _Shop extends ConsumerWidget {
  const _Shop();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stage = ref.watch(gameControllerProvider.select((s) => s.stage));
    // Hệ số toàn cục + gợi ý "đáng mua nhất": đổi hiếm nên rebuild shop hiếm.
    final globalMult =
        ref.watch(gameControllerProvider.select(_globalIncomeMult));
    final mode = ref.watch(_buyModeProvider);
    final bestBuyId = ref.watch(
      gameControllerProvider.select((s) => _bestBuyId(s, mode)),
    );
    // Auto-buy là mục ĐẦU danh sách (cuộn cùng list) thay vì một hàng cố định —
    // chỉ dùng thỉnh thoảng, không đáng chiếm ~48dp cố định của khung shop.
    final hasAutoBuy = ref.watch(
        gameControllerProvider.select((s) => s.prestigeAutoBuyLevel > 0));
    final extra = hasAutoBuy ? 1 : 0;
    final unlocked = [
      for (final config in Balance.generators)
        if (config.stage <= stage) config,
    ];

    return Material(
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            const _StageHeader(),
            // Danh sách lấp phần _Shop còn lại và tự cuộn — mở giai đoạn mới chỉ
            // thêm dòng, KHÔNG "ăn" chỗ của _StageScene nữa (bố cục theo flex).
            Expanded(
              child: LayoutBuilder(
                builder: (context, c) {
                  final list = ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: unlocked.length + extra,
                    itemBuilder: (context, i) {
                      if (hasAutoBuy && i == 0) return const _AutoBuyToggle();
                      final config = unlocked[i - extra];
                      return _ShopTile(
                        config,
                        globalMult: globalMult,
                        isBest: config.id == bestBuyId,
                      );
                    },
                  );
                  // Mờ mép dưới gợi ý cuộn khi nội dung tràn khung. Dùng lớp
                  // gradient phủ màu nền thay vì ShaderMask — ShaderMask bắt
                  // saveLayer cả vùng list mỗi frame lúc cuộn.
                  if (unlocked.length * 96 + extra * 48 <= c.maxHeight) return list;
                  final bg = Theme.of(context).canvasColor; // màu Material bọc ngoài
                  return Stack(
                    children: [
                      list,
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        height: c.maxHeight * 0.08,
                        child: IgnorePointer(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [bg.withValues(alpha: 0), bg],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Chế độ mua (×1 → ×10 → MAX) cho mọi dòng shop: một viên thuốc nhỏ, chạm để
/// xoay vòng — nằm cùng hàng với tên giai đoạn thay vì chiếm hàng riêng.
class _BuyModeChip extends ConsumerWidget {
  const _BuyModeChip();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(_buyModeProvider);
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final label = switch (mode) {
      _BuyMode.x1 => '×1',
      _BuyMode.x10 => '×10',
      _BuyMode.max => l10n.buyModeMax,
    };
    return Material(
      key: const Key('buy-mode-chip'),
      color: theme.colorScheme.secondaryContainer,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => ref
            .read(_buyModeProvider.notifier)
            .select(_BuyMode.values[(mode.index + 1) % _BuyMode.values.length]),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onSecondaryContainer,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 2),
              Icon(Icons.swap_horiz,
                  size: 14, color: theme.colorScheme.onSecondaryContainer),
            ],
          ),
        ),
      ),
    );
  }
}

/// Công tắc auto-buy — chỉ hiện khi đã mở perk "Tự động mua" (kho Sao).
class _AutoBuyToggle extends ConsumerWidget {
  const _AutoBuyToggle();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unlocked = ref.watch(
        gameControllerProvider.select((s) => s.prestigeAutoBuyLevel > 0));
    if (!unlocked) return const SizedBox.shrink();
    final on =
        ref.watch(gameControllerProvider.select((s) => s.autoBuyEnabled));
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Container(
      color: theme.colorScheme.surfaceContainerHighest,
      padding: const EdgeInsets.fromLTRB(16, 0, 8, 4),
      child: Row(
        children: [
          const Icon(Icons.autorenew, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(l10n.autoBuyLabel, style: theme.textTheme.labelLarge),
          ),
          Switch(
            value: on,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            onChanged: (v) =>
                ref.read(gameControllerProvider.notifier).setAutoBuy(v),
          ),
        ],
      ),
    );
  }
}

/// Thanh nhiệm vụ hiện tại: mô tả + tiến độ; đủ điều kiện thì hiện nút "Nhận".
/// Sau chuỗi 10 bước là chuỗi "kiếm thêm" vô hạn nên luôn hiển thị.
class _QuestBar extends ConsumerWidget {
  const _QuestBar();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quest =
        ref.watch(gameControllerProvider.select((s) => s.currentQuest));
    final progress =
        ref.watch(gameControllerProvider.select((s) => s.questProgress));
    final done = ref.watch(gameControllerProvider.select((s) => s.questDone));
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    // Nhiệm vụ xong thì nút Nhận đứng trước; còn lại nhường chỗ cho việc đáng làm nhất (nếu có).
    final todo = done ? null : ref.watch(nextTodoProvider);
    if (todo != null) return _TodoBar(todo);
    final ratio = (progress / quest.threshold).clamp(0.0, 1.0).toDouble();
    final cur = progress > quest.threshold ? quest.threshold : progress;

    return Container(
      key: const Key('quest-bar'),
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 32),
      color: theme.colorScheme.secondaryContainer,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      // MỘT dòng: 🎯 mô tả · thanh tiến độ mảnh · số/đích (hoặc nút Nhận). Mô tả
      // co chữ (FittedBox) thay vì cắt "…" khi dài.
      child: Row(
        children: [
          const ExcludeSemantics(child: Text('🎯', style: TextStyle(fontSize: 14))),
          const SizedBox(width: 6),
          Expanded(
            flex: 5,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                questDesc(l10n, quest),
                maxLines: 1,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.onSecondaryContainer,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 3,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: TweenAnimationBuilder<double>(
                tween: Tween(end: ratio),
                duration: !DecorativeMotion.allowedOf(context) || _reduceMotion
                    ? Duration.zero
                    : const Duration(milliseconds: 400),
                curve: Curves.easeOut,
                builder: (context, value, _) => LinearProgressIndicator(
                  value: value,
                  minHeight: 5,
                  backgroundColor: theme.colorScheme.onSecondaryContainer
                      .withValues(alpha: 0.15),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          if (done)
            // Nhịp phóng-thu 2 lần khi vừa hoàn thành rồi dừng (không lặp vô hạn).
            PulseOnMount(
              child: FilledButton(
              key: const Key('quest-claim'),
              style: FilledButton.styleFrom(
                visualDensity: VisualDensity.compact,
                padding: const EdgeInsets.symmetric(horizontal: 12),
              ),
              onPressed: () {
                if (ref
                        .read(gameControllerProvider.notifier)
                        .claimCurrentQuest() >
                    0) {
                  HapticFeedback.mediumImpact();
                  ref.read(audioServiceProvider).play(Sfx.reward);
                }
              },
              child: Text('${l10n.questClaim} +${quest.rewardGems}💎'),
            ),
            )
          else
            Text(
              '${formatNumber(cur.toDouble())}/'
              '${formatNumber(quest.threshold.toDouble())}',
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onSecondaryContainer,
                fontWeight: FontWeight.w600,
              ),
            ),
        ],
      ),
    );
  }
}

/// Thanh nhiệm vụ khi có việc đáng làm (xem [nextTodoProvider]): bấm là tới đúng chỗ. Cùng chiều cao với thanh nhiệm vụ.
class _TodoBar extends ConsumerWidget {
  const _TodoBar(this.todo);

  final Todo todo;

  Future<void> _open(BuildContext context, WidgetRef ref) async {
    ref.read(gameControllerProvider.notifier).logEvent('todo_tap', {'kind': todo.name});
    switch (todo) {
      case Todo.lbReward:
        if (!await ensureOnlineLinked(context) || !context.mounted) return;
        await showLeaderboardsHub(context);
      case Todo.daily:
        await showDailyHub(context);
      case Todo.prestige:
        ref.read(featuresSeenProvider.notifier).markId(prestigeNudgeId);
        await showPrestigeDialog(context);
      case Todo.branch:
        await showBranches(context);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final color = theme.colorScheme.onTertiaryContainer;
    final text = switch (todo) {
      Todo.lbReward => l10n.todoLbReward,
      Todo.daily => l10n.todoDaily,
      // Làm tròn để số không nhảy theo từng giây.
      Todo.prestige => l10n.todoPrestige(formatNumber(
          (ref.watch(gameControllerProvider.select((s) => (s.prestigeStarsAvailable * Balance.bonusPerStar * 10).floor())) * 10)
              .toDouble())),
      Todo.branch => l10n.todoBranch,
    };
    return Material(
      color: theme.colorScheme.tertiaryContainer,
      child: InkWell(
        key: Key('todo-${todo.name}'),
        onTap: () => _open(context, ref),
        child: Container(
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 32),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: Row(
            children: [
              const ExcludeSemantics(child: Text('👉', style: TextStyle(fontSize: 14))),
              const SizedBox(width: 6),
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    text,
                    maxLines: 1,
                    style: theme.textTheme.labelMedium?.copyWith(color: color, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              Icon(Icons.chevron_right, size: 18, color: color),
            ],
          ),
        ),
      ),
    );
  }
}

/// Chip "Mốc vàng" (🌐 +X% thu nhập toàn cục) — dùng ở dòng thu nhập header.
class _GlobalBonusChip extends StatelessWidget {
  const _GlobalBonusChip(this.percent);

  final int percent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: theme.colorScheme.tertiaryContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        AppLocalizations.of(context)!.globalBonusChip(percent),
        maxLines: 1,
        softWrap: false,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.labelSmall?.copyWith(
          color: theme.colorScheme.onTertiaryContainer,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

/// Chip ⚔️ thế trận với đối thủ — nhỏ gọn (màu tải nghĩa, chi tiết ở tooltip)
/// để không chen chỗ tên giai đoạn + nút mở khoá trên máy hẹp.
class _RivalChip extends StatelessWidget {
  const _RivalChip(this.standing);

  final RivalStanding standing;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final (Color color, String label) = switch (standing) {
      RivalStanding.ahead => (Colors.green.shade600, l10n.rivalMeterAhead),
      RivalStanding.even => (Colors.amber.shade700, l10n.rivalMeterEven),
      RivalStanding.behind => (Colors.red.shade600, l10n.rivalMeterBehind),
    };
    return Tooltip(
      message: label,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.18),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text('⚔️', style: TextStyle(fontSize: 12, color: color),
            semanticsLabel: label),
      ),
    );
  }
}

/// Chữ trên nút mở giai đoạn. Người mới ở GĐ1 thấy còn thiếu bao nhiêu và sẽ mở được gì; còn lại là giá như cũ. Tách
/// riêng để chỉ dòng chữ này dựng lại khi số Xu đổi.
class _UnlockLabel extends ConsumerWidget {
  const _UnlockLabel(this.next);
  final StageConfig next;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final need = ref.watch(gameControllerProvider.select((s) =>
        s.stage == 1 && s.prestigeStars == 0 && s.ascensionCount == 0 && s.money < next.unlockCost
            ? formatNumber((next.unlockCost - s.money).ceilToDouble())
            : null));
    return Text(
      need == null ? l10n.unlockStageButton(formatNumber(next.unlockCost)) : l10n.unlockNeed(need, stageName(l10n, next.stage)),
      maxLines: 1,
    );
  }
}

/// Tiêu đề giai đoạn hiện tại + nút mở khóa giai đoạn kế (nếu còn).
class _StageHeader extends ConsumerWidget {
  const _StageHeader();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stage = ref.watch(gameControllerProvider.select((s) => s.stage));
    // Chỉ cần biết đủ tiền mở khoá giai đoạn kế chưa (bool) — không theo dõi money
    // thô, nếu không cả hàng này dựng lại mỗi lần chạm cốc.
    final canUnlock = ref.watch(gameControllerProvider.select((s) {
      final n = Balance.nextStageConfig(s.stage);
      return n != null && s.money >= n.unlockCost;
    }));
    // Tiến độ tiền/giá mở khoá, làm tròn 1% để hàng này không dựng lại mỗi lần chạm cốc.
    final unlockPercent = ref.watch(gameControllerProvider.select((s) {
      final n = Balance.nextStageConfig(s.stage);
      return n == null || n.unlockCost <= 0 ? 0 : (s.money / n.unlockCost * 100).clamp(0, 100).floor();
    }));
    final rivalActive =
        ref.watch(gameControllerProvider.select((s) => s.rivalActive));
    final standing = ref
        .watch(gameControllerProvider.select((s) => s.rivalStanding));
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final next = Balance.nextStageConfig(stage);

    // Hàng 1: tên giai đoạn (thu nhỏ nếu dài) + chip đối thủ + chip chế độ mua.
    // Hàng 2: nút mở khoá giai đoạn kế rộng hết hàng (giá luôn đủ cỡ chữ) + thanh tiến độ tiền/giá.
    return Container(
      width: double.infinity,
      color: theme.colorScheme.surfaceContainerHighest,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              // Tên (+ chip đối thủ) lấy chỗ còn lại sau chip chế độ mua; tên thu nhỏ nếu dài.
              Expanded(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: FittedBox(
                        key: const Key('stage-header-name'),
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          l10n.stageHeader(stageName(l10n, stage)),
                          style: theme.textTheme.titleMedium,
                          maxLines: 1,
                        ),
                      ),
                    ),
                    if (rivalActive) ...[
                      const SizedBox(width: 6),
                      _RivalChip(standing),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const _BuyModeChip(),
            ],
          ),
          if (next != null) ...[
            const SizedBox(height: 6),
            FilledButton(
              key: const Key('unlock-stage'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                visualDensity: VisualDensity.compact,
              ),
              onPressed: canUnlock
                  ? () {
                      if (ref.read(gameControllerProvider.notifier).unlockStage()) {
                        HapticFeedback.mediumImpact();
                        ref.read(audioServiceProvider).play(Sfx.unlock);
                        playEffect(context, AnimAssets.celebration, size: 280);
                      }
                    }
                  : null,
              // FittedBox thay ellipsis: giá mở khoá là thông tin quan trọng, không được cắt.
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: _UnlockLabel(next),
              ),
            ),
            const SizedBox(height: 4),
            ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: LinearProgressIndicator(
                key: const Key('unlock-progress'),
                value: unlockPercent / 100,
                minHeight: 4,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Chip "Nhiệm vụ" ở đầu màn chính, có chấm đỏ khi có nhiệm vụ xong chưa nhận.
/// Dùng `_CountBadge` tự vẽ (không dùng `Badge` mặc định — không giới hạn chiều
/// rộng nhãn, xem shop-tile-overflow-pattern).
/// Nút nhỏ mở Sưu tập (Kho + Chợ phụ kiện + bảng xếp hạng; chỉ icon cho đỡ chật
/// hàng chip) — chấm đỏ = số mốc sưu tập chờ nhận + 1 nếu Chợ có listing mới.
class _CollectionChip extends ConsumerWidget {
  const _CollectionChip();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // select theo CHUỖI để so sánh theo giá trị (snapshot tạo list mới mỗi tick).
    final key = ref.watch(gameControllerProvider.select(
      (s) => '${s.ownedAccessories.length}|'
          '${s.collectionMilestonesClaimed.join(",")}',
    ));
    final parts = key.split('|');
    final owned = int.parse(parts[0]);
    final claimed = parts[1].isEmpty
        ? <int>{}
        : parts[1].split(',').map(int.parse).toSet();
    // Chợ đã gộp vào Sưu tập: listing mới cũng bật chấm đỏ ở đây (+1).
    final newMarket = ref.watch(marketHighlightProvider).value != null;
    final claimable = collectionMilestones
            .where((m) => owned >= m.count && !claimed.contains(m.count))
            .length +
        (newMarket ? 1 : 0);
    final theme = Theme.of(context);
    final label = AppLocalizations.of(context)!.collectionChip;
    return Tooltip(
      message: label,
      child: InkWell(
        key: const Key('collection-chip'),
        borderRadius: BorderRadius.circular(24),
        onTap: () => showAccessoryInventory(context),
        child: Stack(
          clipBehavior: Clip.none,
          fit: StackFit.passthrough,
          children: [
            ClayChip(
              subtle: true,
              // 3 nút rộng đều nhau; chữ co vừa (FittedBox) thay vì cắt "…".
              child: Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    '✨ $label',
                    maxLines: 1,
                    softWrap: false,
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
              ),
            ),
            if (claimable > 0)
              Positioned(right: -6, top: -6, child: _CountBadge(claimable)),
          ],
        ),
      ),
    );
  }
}

/// Dải mời vào sự kiện khi đang trong dịp lễ (xem core/event_quests.dart).
class _FestivalBanner extends ConsumerWidget {
  const _FestivalBanner();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(gameControllerProvider.select((s) => (
          s.eventId,
          s.eventClaimableCount,
          s.eventActive,
          s.eventRemainingSeconds,
          s.eventMultiplier,
        )));
    final festival = _activeFestivalFor(ref, s.$1);
    if (festival == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final style = theme.textTheme.labelLarge?.copyWith(
      fontWeight: FontWeight.bold,
      color: theme.colorScheme.onTertiary,
    );
    // "2" thay vì "2.0" cho hệ số tròn; giữ 1 số lẻ khi không tròn.
    final multText =
        s.$5 == s.$5.roundToDouble() ? s.$5.round().toString() : s.$5.toStringAsFixed(1);
    return Material(
      color: theme.colorScheme.tertiary,
      child: InkWell(
        key: const Key('event-banner'),
        onTap: () => showEventDialog(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(l10n.eventBanner(festivalName(l10n, festival.id)),
                          maxLines: 1, softWrap: false, style: style),
                      if (s.$3) ...[
                        const SizedBox(width: 8),
                        Text(
                          key: const Key('event-banner-text'),
                          l10n.eventBannerLabel(multText, formatDuration(s.$4)),
                          maxLines: 1,
                          style: style,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              if (s.$2 > 0) ...[const SizedBox(width: 8), _CountBadge(s.$2)],
            ],
          ),
        ),
      ),
    );
  }
}

/// Nút Cộng đồng (Hội + Bạn bè) cùng hàng với Nhiệm vụ / Sưu tập; chấm đỏ khi Hội hoặc Bạn bè có tin mới.
class _CommunityChip extends ConsumerWidget {
  const _CommunityChip();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final alert = ref.watch(guildAlertProvider) ||
        (ref.watch(friendsAlertProvider).value ?? 0) > 0;
    final theme = Theme.of(context);
    return InkWell(
      key: const Key('community-chip'),
      borderRadius: BorderRadius.circular(24),
      onTap: () => showCommunityHub(context),
      child: Stack(
        clipBehavior: Clip.none,
        fit: StackFit.passthrough,
        children: [
          ClayChip(
            subtle: true,
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  '👥 ${AppLocalizations.of(context)!.communityTitle}',
                  maxLines: 1,
                  softWrap: false,
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
              ),
            ),
          ),
          if (alert)
            Positioned(
              right: -2,
              top: -2,
              child: PopIn(
                child: Container(
                  key: const Key('community-chip-dot'),
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.error,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _DailyQuestsChip extends ConsumerWidget {
  const _DailyQuestsChip();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Thành tựu mới mở khoá nằm chung hộp này → cộng vào chấm đỏ.
    final count = ref.watch(gameControllerProvider
        .select((s) => s.dailyClaimableCount + s.newAchievements.length));
    final theme = Theme.of(context);
    return InkWell(
      key: const Key('daily-quests-chip'),
      borderRadius: BorderRadius.circular(24),
      onTap: () => showDailyHub(context),
      child: Stack(
        clipBehavior: Clip.none,
        fit: StackFit.passthrough,
        children: [
          ClayChip(
            subtle: true,
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  '🎯 ${AppLocalizations.of(context)!.dailyChip}',
                  maxLines: 1,
                  softWrap: false,
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
              ),
            ),
          ),
          if (count > 0)
            Positioned(right: -6, top: -6, child: _CountBadge(count)),
        ],
      ),
    );
  }
}

/// Huy hiệu số nhỏ (cấp nguồn thu / số Sao) đặt ở góc icon/avatar — bọc
/// trong khung chiều rộng cố định + [FittedBox] co chữ, không bao giờ tràn
/// sang phần tử bên cạnh dù số bao nhiêu chữ số. Rút gọn qua [formatNumber]
/// trước (cấp nguồn thu lẫn số Sao đều không có trần thấp, có thể lên hàng
/// chục tỷ) — bỏ số lẻ (`decimals: 0`) vì đây chỉ là con số ước lượng nhanh,
/// không cần chính xác, để chữ không phải co quá nhỏ mới vừa khung.
class _CountBadge extends StatelessWidget {
  const _CountBadge(this.value);

  final num value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 36, minHeight: 18),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
        decoration: BoxDecoration(
          color: theme.colorScheme.error,
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            formatNumber(value.toDouble(), decimals: 0),
            maxLines: 1,
            style: TextStyle(
              color: theme.colorScheme.onError,
              fontSize: 12,
              height: 1,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

/// Emoji minh họa cho từng nguồn thu (không phụ thuộc ngôn ngữ).
const Map<String, String> _generatorEmoji = {
  'tra_den': '🍵',
  'tran_chau': '🧋',
  'thach': '🍮',
  'pudding': '🍰',
  'kem_nuong': '🔥',
  'matcha': '🍵',
  'duong_den': '🥤',
  'brulee': '🍯',
  'cheese_foam': '🧀',
  'tra_trai_cay': '🍓',
  'boba_vang': '🌟',
  'galaxy': '🌌',
};

/// Một dòng shop. Watch riêng cấp của nó + tiền (để bật/mờ nút mua).
class _ShopTile extends ConsumerWidget {
  const _ShopTile(this.config, {required this.globalMult, required this.isBest});

  final GeneratorConfig config;

  /// Khung quanh nút mua: nút của nguồn thu ĐẦU TIÊN mang khoá cho hướng dẫn lần
  /// đầu đo vị trí. Chỉ nhún một lần khi chuyển từ thiếu sang đủ Xu.
  Widget _buyButtonFrame(Widget button, {required bool canAfford}) {
    var w = button;
    if (isBest) {
      w = PulseOnIncrease(
        key: const Key('best-buy-pulse'),
        value: canAfford ? 1 : 0,
        peak: 1.08,
        child: w,
      );
    }
    if (config.id == Balance.generators.first.id) {
      w = KeyedSubtree(key: ftueBuyKey, child: w);
    }
    return w;
  }

  /// Hệ số nhân thu nhập toàn cục hiện tại — để hiện thu nhập thật khi mua.
  final double globalMult;

  /// Nguồn thu đáng mua nhất lúc này → tô viền gợi ý.
  final bool isBest;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final level = ref.watch(
      gameControllerProvider.select((s) => s.levelOf(config.id)),
    );
    final mode = ref.watch(_buyModeProvider);
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    // Chỉ dựng lại khi gói hoặc khả năng mua đổi, không theo từng lần tăng Xu.
    final offer = ref.watch(gameControllerProvider.select((s) => _offer(s, config, mode)));
    final count = offer.count;
    final cost = offer.cost;
    final canAfford = offer.affordable;
    // Bí quyết của giai đoạn nguồn này (double → select so sánh theo giá trị, không dựng lại thừa).
    final mastery = ref.watch(gameControllerProvider
        .select((s) => masteryMultiplier(s.masteryTiers, config.stage)));
    final gain = bulkIncomeGain(config, level, count) * globalMult * mastery;
    final countLabel = count > 1 ? ' ×$count' : '';

    final card = ClayCard(
        flatShadow: true,
        radius: 18,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            // Emoji + huy hiệu cấp để đọc lướt nhanh. Stack tự vẽ thay vì
            // Badge mặc định: Badge không giới hạn chiều rộng nhãn, nên cấp
            // 3+ chữ số (bug thật gặp trên máy: "283" đè lên tên "Trà đen")
            // tràn ra ngoài avatar. _CountBadge co chữ vừa khung cố định.
            Stack(
              clipBehavior: Clip.none,
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: theme.colorScheme.secondaryContainer,
                  child: ExcludeSemantics(
                    child: Text(
                      _generatorEmoji[config.id] ?? '🧋',
                      style: const TextStyle(fontSize: 22),
                    ),
                  ),
                ),
                if (level > 0)
                  Positioned(right: -6, top: -6, child: _CountBadge(level)),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    generatorName(l10n, config.id),
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  // Thu nhập thật TĂNG THÊM khi mua 1 cấp (đã tính mốc + toàn
                  // cục) — trong cột Expanded nên tự bó chiều rộng, không tràn.
                  // FittedBox thay ellipsis: số thu nhập tăng thêm là thông tin chính
                  // của dòng, không được cắt "+3.06jj /…" khi cột hẹp.
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      count == 0 ? '—' : gain > 0
                          ? l10n.incomePerSecond(formatNumber(gain))
                          : l10n.generatorSubtitle(
                              formatNumber(config.incomePerLevelPerSecond)),
                      maxLines: 1,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: gain > 0 ? theme.colorScheme.primary : null,
                        fontWeight: gain > 0 ? FontWeight.w700 : null,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  _MilestoneBar(level: level),
                ],
              ),
            ),
            const SizedBox(width: 10),
            // Flexible + FittedBox: giá/số cấp mua (VD "135.26bb Xu ×21") có
            // thể rất dài ở cấp cao — không bọc thì nút tự giãn theo nội
            // dung và tràn hàng (RenderFlex overflow thật đã gặp). Co chữ
            // lại thay vì tràn, giống cách _TapArea xử lý ở màn hình chính.
            TrailingBox(
              maxFraction: 0.4,
              child: _buyButtonFrame(
                FilledButton(
                key: ValueKey('buy-${config.id}'),
                style: FilledButton.styleFrom(elevation: 0),
                onPressed: canAfford
                    ? () {
                        final ctrl =
                            ref.read(gameControllerProvider.notifier);
                        final bought = switch (mode) {
                          _BuyMode.x1 => ctrl.buy(config.id) ? 1 : 0,
                          _BuyMode.x10 => ctrl.buyBulk(config.id, 10),
                          _BuyMode.max => ctrl.buyMax(config.id),
                        };
                        if (bought > 0) {
                          HapticFeedback.selectionClick();
                          ref.read(audioServiceProvider).play(Sfx.buy);
                          // Tia sáng nhỏ tại ô vừa mua (rẻ hơn pháo giấy giữa màn); chạm mốc ×
                          // (mỗi Balance.milestoneStep cấp) thì thêm hiệu ứng lớn hơn.
                          final at = effectCenterOf(context);
                          playEffect(context, AnimAssets.sparkle,
                              size: 120, center: at, heavy: false);
                          if (level ~/ Balance.milestoneStep !=
                              (level + bought) ~/ Balance.milestoneStep) {
                            playEffect(context, AnimAssets.levelUp, size: 200, center: at);
                          }
                        }
                      }
                    : null,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(count == 0
                      ? (level == Balance.maxGeneratorLevel ? l10n.buyModeMax : '×10 > ${l10n.buyModeMax}')
                      : '${l10n.buyButton(formatNumber(cost))}$countLabel'),
                ),
              ),
                canAfford: canAfford,
              ),
            ),
          ],
        ),
      );

    // Nhấp nhẹ khi lên cấp (chỉ ô vừa mua chạy animation).
    return PulseOnIncrease(
      value: level,
      child: Padding(
      padding: const EdgeInsets.fromLTRB(10, 4, 10, 4),
      // Gợi ý "đáng mua nhất": viền màu + huy hiệu ⭐ (hình sao, không chỉ dựa
      // vào màu → người mù màu vẫn nhận ra).
      child: isBest
          ? Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                        color: theme.colorScheme.tertiary, width: 2),
                  ),
                  child: card,
                ),
                Positioned(
                  top: 4,
                  right: 6,
                  child: ExcludeSemantics(
                    child: Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.tertiary,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.star_rounded,
                          size: 14, color: theme.colorScheme.onTertiary),
                    ),
                  ),
                ),
              ],
            )
          : card,
    ));
  }
}

/// Huy hiệu mốc nhân bội của một nguồn thu: chip ×N hiện tại + thanh tiến độ
/// tới mốc kế → ×target. Thuần số/ký hiệu nên không cần dịch.
class _MilestoneBar extends StatelessWidget {
  const _MilestoneBar({required this.level});

  final int level;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Giữ dạng double, KHÔNG ép .round() ra int — generatorMilestoneMultiplier
    // có trần Balance.economyOverflowGuardCap (1e100), vượt xa int64
    // (~9.2e18) nên .round() sẽ bão hoà về int64.max, hiện ra chuỗi số dài
    // vô nghĩa thay vì "aa/bb..." như mọi số Xu khác trong game. Chỉ thực
    // sự chạm mốc này với save cũ/hỏng từ trước khi có Balance.maxGeneratorLevel
    // (cấp bình thường tối đa hiện tại chỉ ra mult ~2^40, vô hại) — vẫn nên
    // an toàn thay vì tin cấp luôn hợp lệ.
    final mult = generatorMilestoneMultiplier(level);
    final target = mult * Balance.milestoneFactor;
    final progress = (level % Balance.milestoneStep) / Balance.milestoneStep;

    return Row(
      children: [
        // Chip ×N và nhãn "→×M" đều co chữ (FittedBox) khi cột hẹp: ở cấp rất cao
        // (×524.24K → ×1.05M) hai nhãn cộng lại rộng hơn cả cột và tràn RenderFlex
        // 7.8px (thấy trên iPhone, người chơi cấp 999) — thanh tiến độ ở giữa lấy phần
        // còn lại, không bao giờ thành âm.
        if (mult > 1) ...[
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                decoration: BoxDecoration(
                  color: theme.colorScheme.tertiaryContainer,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '×${formatNumber(mult)}',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onTertiaryContainer,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
        ],
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: progress),
              duration: !DecorativeMotion.allowedOf(context) || _reduceMotion
                  ? Duration.zero
                  : const Duration(milliseconds: 400),
              curve: Curves.easeOut,
              builder: (context, value, _) => LinearProgressIndicator(
                value: value,
                minHeight: 5,
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
              ),
            ),
          ),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              // Mốc kế còn cộng +% toàn cục nếu vượt số mốc "miễn phí".
              level ~/ Balance.milestoneStep >= Balance.milestoneGlobalFreeTiers
                  ? '→×${formatNumber(target)} 🌐'
                  : '→×${formatNumber(target)}',
              maxLines: 1,
              style: theme.textTheme.labelSmall
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
          ),
        ),
      ],
    );
  }
}

/// Đồng hồ đếm ngược khi Mưa vàng đang chạy (×3). Ẩn khi không có boost.
/// Dải ngang mỏng báo sự kiện giới hạn thời gian (Remote Config) đang chạy —
/// ĐẶT RIÊNG, không nhét vào _MoneyHeader: hàng "thu nhập/giây" ở đó đã chật
/// (chip Mốc vàng + nút "Tiền tức thì", từng tràn ở màn 400px với nhãn dài
/// pt/es — xem chú thích tại chỗ). Một sự kiện marketing cũng đáng được thấy
/// rõ hơn là chen vào một chip bé tí.
class _EventBanner extends ConsumerWidget {
  const _EventBanner();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (active, remaining, mult) = ref.watch(gameControllerProvider.select(
        (s) => (s.eventActive, s.eventRemainingSeconds, s.eventMultiplier)));
    if (!active) return const SizedBox.shrink();
    final theme = Theme.of(context);
    // "2" thay vì "2.0" cho hệ số tròn (trường hợp thường gặp nhất); giữ 1 số
    // lẻ khi không tròn (VD ×1.5) thay vì cắt cụt sai số.
    final multText = mult == mult.roundToDouble()
        ? mult.round().toString()
        : mult.toStringAsFixed(1);
    return Container(
      width: double.infinity,
      color: theme.colorScheme.tertiary,
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            key: const Key('event-banner-text'),
            AppLocalizations.of(context)!.eventBannerLabel(
              multText,
              formatDuration(remaining),
            ),
            maxLines: 1,
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onTertiary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

/// Chip nhỏ góc trên phải khi tự động chạm đang chạy: đếm ngược nếu bật bằng QC, "VIP" nếu mở sẵn.
class _AutoTapIndicator extends ConsumerWidget {
  const _AutoTapIndicator();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final active = ref.watch(gameControllerProvider.select((s) => s.autoTapActive));
    if (!active) return const SizedBox.shrink();
    final remaining = ref.watch(gameControllerProvider.select((s) => s.autoTapRemainingSeconds));
    final theme = Theme.of(context);
    final text = remaining > 0 ? '🤖 ${formatDuration(remaining.ceil())}' : '🤖 VIP';
    return Positioned(
      top: 8,
      right: 8,
      child: Container(
        key: const Key('auto-tap-chip'),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: theme.colorScheme.secondaryContainer,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(text,
            style: theme.textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w700, color: theme.colorScheme.onSecondaryContainer)),
      ),
    );
  }
}

class _BoostIndicator extends ConsumerWidget {
  const _BoostIndicator();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final remaining = ref.watch(
      gameControllerProvider.select((s) => s.boostRemainingSeconds),
    );
    if (remaining <= 0) return const SizedBox.shrink();
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Positioned(
      top: 8,
      left: 0,
      right: 0,
      child: Center(
        child: Chip(
          // "Vàng nóng" cho Mưa vàng nhưng trầm lại ở dark mode để đỡ chói.
          backgroundColor:
              dark ? const Color(0xFF6B4F1A) : Colors.amber.shade300,
          side: BorderSide.none,
          visualDensity: VisualDensity.compact,
          label: Text(
            AppLocalizations.of(context)!.boostChip(remaining.ceil()),
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: dark ? const Color(0xFFFFE08A) : Colors.brown.shade900,
            ),
          ),
        ),
      ),
    );
  }
}

/// Nhấp nháy (scale in/out lặp) để hút mắt vào cơ hội giới hạn thời gian (mèo
/// may mắn / khách VIP). Tắt trong test qua [debugDisableMascotAnimation] để
/// pumpAndSettle không treo bởi ticker lặp vô hạn.
class _Pulse extends StatefulWidget {
  const _Pulse({required this.child});

  final Widget child;

  @override
  State<_Pulse> createState() => _PulseState();
}

class _PulseState extends State<_Pulse>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  );
  // Tạo MỘT lần: CurvedAnimation tự gắn listener vào controller — tạo trong build()
  // thì mỗi lần dựng lại thêm một listener không bao giờ gỡ.
  late final CurvedAnimation _curve =
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (DecorativeMotion.allowedOf(context) && !_reduceMotion) {
      if (!_controller.isAnimating) _controller.repeat(reverse: true);
    } else {
      _controller.reset();
    }
  }

  @override
  void dispose() {
    _curve.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: ScaleTransition(
        scale: Tween<double>(begin: 1.0, end: 1.12).animate(_curve),
        child: widget.child,
      ),
    );
  }
}

/// Con mèo may mắn: hiện khi có sự kiện, chạm để kích hoạt Mưa vàng.
class _GoldenCat extends ConsumerWidget {
  const _GoldenCat();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final visible =
        ref.watch(gameControllerProvider.select((s) => s.catVisible));
    if (!visible) return const SizedBox.shrink();

    return Positioned(
      right: 24,
      bottom: 24,
      child: GestureDetector(
        key: const Key('golden-cat'),
        onTap: () async {
          // Xem quảng cáo thưởng để nhận Mưa vàng (đúng thiết kế GDD). Nếu đã
          // mua "Gỡ quảng cáo" thì trao ngay, không cần xem.
          final ads = ref.read(adServiceProvider);
          final controller = ref.read(gameControllerProvider.notifier);
          final adFree = ref.read(gameControllerProvider).adFree;
          final outcome =
              adFree ? RewardOutcome.earned : await ads.showRewardedAd();
          if (!context.mounted) return;
          if (outcome == RewardOutcome.earned) {
            controller.activateGoldenRush();
            HapticFeedback.mediumImpact();
            ref.read(audioServiceProvider).play(Sfx.reward);
          }
        },
        child: _Pulse(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.amber,
              boxShadow: [
                BoxShadow(color: Colors.amber, blurRadius: 24, spreadRadius: 4),
              ],
            ),
            child: const Mascot(asset: AnimAssets.cat, emoji: '🐱', size: 56),
          ),
        ),
      ),
    );
  }
}

/// Khách VIP đi ô tô đến: chạm để thu tiền lớn + Kim Cương (không cần quảng cáo).
class _VipCustomer extends ConsumerWidget {
  const _VipCustomer();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final visible =
        ref.watch(gameControllerProvider.select((s) => s.vipVisible));
    if (!visible) return const SizedBox.shrink();
    final animate = DecorativeMotion.allowedOf(context) && !reduceMotion;

    return Positioned(
      left: 24,
      bottom: 24,
      child: GestureDetector(
        key: const Key('vip-customer'),
        onTap: () {
          final messenger = ScaffoldMessenger.of(context);
          final reward = ref.read(gameControllerProvider.notifier).collectVip();
          if (reward.gems > 0) {
            HapticFeedback.mediumImpact();
            ref.read(audioServiceProvider).play(Sfx.vip);
            showVipBurst(context, label: '+${reward.gems} 💎');
            messenger..clearSnackBars()..showSnackBar(
              SnackBar(
                content: Text(
                  AppLocalizations.of(context)!
                      .vipSnack(formatNumber(reward.cash), reward.gems),
                ),
              ),
            );
          }
        },
        // Xe lao vào từ trái (một lần), rồi nhịp thở + quầng vàng.
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: animate ? 0.0 : 1.0, end: 1.0),
          duration: const Duration(milliseconds: 700),
          curve: Curves.easeOutBack,
          builder: (_, v, child) => !animate ? child! : Transform.translate(
            offset: Offset(-160 * (1 - v), 0),
            child: Opacity(opacity: v.clamp(0.0, 1.0), child: child),
          ),
          child: _Pulse(
            child: VipShine(
              circle: true,
              sweep: false,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.deepPurple,
                ),
                child: const Mascot(asset: AnimAssets.car, emoji: '🚗', size: 56),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
