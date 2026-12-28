import 'package:boba_empire/core/balance.dart';
import 'package:boba_empire/core/models.dart';
import 'package:boba_empire/data/cloud_save_controller.dart';
import 'package:boba_empire/data/game_storage.dart';
import 'package:boba_empire/main.dart';
import 'package:boba_empire/state/game_providers.dart';
import 'package:boba_empire/ui/widgets/ambient_ticker.dart';
import 'package:boba_empire/ui/widgets/tap_coin_burst.dart';
import 'package:boba_empire/ui/widgets/effects_quality.dart';
import 'package:boba_empire/ui/widgets/idle_mascot.dart';
import 'package:boba_empire/ui/widgets/mascot.dart' as mascot;
import 'package:boba_empire/ui/widgets/one_shot_lottie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeCloud extends CloudSaveController {
  @override
  CloudSaveViewState build() => const CloudSaveUnlinked();
}

void main() {
  final fx = EffectsController.instance;
  final cup = find.byKey(const Key('tap-circle'));
  final gain = find.byKey(const Key('tap-gain'));
  final coins = find.byType(TapCoinBurst);
  final settings = find.byKey(const Key('settings-button'));
  bool animated(WidgetTester t) =>
      t.widget<IdleMascot>(find.byType(IdleMascot)).animate;
  double scale(WidgetTester t) => t
      .widget<ScaleTransition>(
        find
            .descendant(
              of: find.byKey(const Key('best-buy-pulse')),
              matching: find.byType(ScaleTransition),
            )
            .first,
      )
      .scale
      .value;

  Future<ProviderContainer> home(
    WidgetTester t, {
    bool off = false,
    double money = 14,
  }) async {
    t.view.physicalSize = const Size(393 * 3, 852 * 3);
    t.view.devicePixelRatio = 3;
    addTearDown(t.view.reset);
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    mascot.debugDisableMascotAnimation = false;
    fx.init(prefs, platformStart: EffectsQuality.high, listenFrames: false);
    if (off) await fx.setPref(EffectsPref.off);
    await GameStorage(prefs).save(
      GameState.newGame(nowMillis: 0)
        ..tutorialSeen = true
        ..money = money,
      nowMillis: 0,
    );
    await t.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          cloudSaveControllerProvider.overrideWith(_FakeCloud.new),
          clockProvider.overrideWithValue(() => 0),
        ],
        child: const BobaEmpireApp(),
      ),
    );
    await t.pump();
    return ProviderScope.containerOf(t.element(cup), listen: false);
  }

  tearDown(() {
    fx.debugReset();
    mascot.debugDisableMascotAnimation = true;
    debugResetLiveEffects();
  });

  Future<void> change(WidgetTester t, String level) async {
    await t.tap(settings);
    await t.pumpAndSettle();
    expect(animated(t), isFalse);
    expect(AmbientTicker.instance.running, isFalse);
    final row = find.byKey(const Key('settings-effects'));
    await t.ensureVisible(row);
    await t.tap(row);
    await t.pumpAndSettle();
    await t.tap(find.byKey(Key('settings-effects-$level')));
    await t.pumpAndSettle();
    expect(fx.pref.name, level);
    expect(animated(t), isFalse);
    expect(AmbientTicker.instance.running, isFalse);
    Navigator.of(t.element(row)).pop();
    await t.pump();
    await t.pump(const Duration(milliseconds: 400));
  }

  testWidgets('chuyển cảnh vẫn mờ dần khi bảng màu đổi ngay', (t) async {
    final c = await home(t, money: Balance.stageConfig(2).unlockCost);
    final scene = find.byKey(const Key('stage-scene'));
    Finder image(int stage) => find.descendant(
      of: scene,
      matching: find.byWidgetPredicate(
        (w) =>
            w is Image && w.image == AssetImage('assets/scene/stage$stage.png'),
      ),
    );
    expect(image(1), findsOneWidget);
    expect(c.read(gameControllerProvider.notifier).unlockStage(), isTrue);
    await t.pump();
    await t.pump(const Duration(milliseconds: 200));
    expect(image(1), findsOneWidget);
    expect(image(2), findsOneWidget);
    expect(t.widget<Image>(image(1)).opacity!.value, 1);
    expect(t.widget<Image>(image(2)).opacity!.value, closeTo(0.4, 0.01));
    final color = Theme.of(t.element(cup)).colorScheme.primary;
    await t.pump(const Duration(milliseconds: 350));
    expect(image(1), findsNothing);
    expect(image(2), findsOneWidget);
    expect(Theme.of(t.element(cup)).colorScheme.primary, color);
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('ly co giãn mà không dựng thêm khung Lottie ở cỡ trung gian', (
    t,
  ) async {
    await home(t);
    double bob() => t
        .widget<Transform>(
          find
              .descendant(
                of: find.byType(IdleMascot),
                matching: find.byType(Transform),
              )
              .first,
        )
        .transform
        .getTranslation()
        .y;
    await t.pump(const Duration(milliseconds: 120));
    final start = bob();
    final width = t.getSize(cup).width;
    for (var i = 0; i < 6; i++) {
      await t.tap(cup);
      await t.pump();
      await t.pump(const Duration(milliseconds: 65));
      expect(t.getRect(cup).width, lessThan(width));
      expect(bob(), start);
    }
    await t.pump(const Duration(milliseconds: 250));
    await t.pump(const Duration(milliseconds: 90));
    expect(t.getRect(cup).width, width);
    expect(bob(), isNot(start));
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('mức Thấp giữ combo và tiền, không vẽ Xu bay', (t) async {
    final c = await home(t);
    await fx.setPref(EffectsPref.low);
    await t.pump();
    for (var i = 0; i < 4; i++) {
      await t.tap(cup);
      await t.pump(const Duration(milliseconds: 50));
    }
    expect(coins, findsNothing);
    expect(find.text('COMBO ×4'), findsOneWidget);
    expect(c.read(gameControllerProvider).money, 18);
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('Cài đặt Tắt → Cao → Tắt, giữ Xu và không phát lại nhịp mua', (
    t,
  ) async {
    final c = await home(t, off: true);
    final rect = t.getRect(cup);
    expect(animated(t), isFalse);
    for (var i = 0; i < 2; i++) {
      await t.tap(cup);
      await t.pump();
    }
    await t.pump(const Duration(milliseconds: 65));
    expect(c.read(gameControllerProvider).money, 16);
    expect(t.getRect(cup), rect);
    expect(gain, findsNothing);
    expect(coins, findsNothing);
    expect(find.text('COMBO ×2'), findsNothing);
    expect(scale(t), 1);
    await change(t, 'high');
    expect(animated(t), isTrue);
    expect(AmbientTicker.instance.running, isTrue);
    expect(scale(t), 1);
    await t.tap(cup);
    await t.pump();
    await t.pump(const Duration(milliseconds: 65));
    expect(t.getRect(cup).width, lessThan(rect.width));
    expect(coins, findsOneWidget);
    await change(t, 'off');
    expect(animated(t), isFalse);
    expect(t.getRect(cup), rect);
    expect(coins, findsNothing);
    expect(gain, findsNothing);
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('đủ 15 Xu chỉ nhún một lần, giữ sao khi có thêm Xu', (t) async {
    await home(t);
    expect(scale(t), 1);
    await t.tap(cup);
    await t.pump();
    await t.pump(const Duration(milliseconds: 90));
    expect(scale(t), greaterThan(1));
    await t.pump(const Duration(milliseconds: 200));
    expect(scale(t), 1);
    await t.tap(cup);
    await t.pump();
    for (var i = 0; i < 10; i++) {
      await t.pump(const Duration(milliseconds: 100));
      expect(scale(t), 1);
    }
    expect(find.byIcon(Icons.star_rounded), findsWidgets);
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('ra nền không có frame ở giữa vẫn bỏ nhịp cũ khi trở lại', (
    t,
  ) async {
    await home(t);
    final rect = t.getRect(cup);
    await t.tap(cup);
    await t.pump();
    await t.pump(const Duration(milliseconds: 65));
    expect(scale(t), greaterThan(1));
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    expect(AmbientTicker.instance.running, isFalse);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await t.pump();
    await t.pump(const Duration(milliseconds: 50));
    expect(animated(t), isTrue);
    expect(scale(t), 1);
    expect(t.getRect(cup), rect);
    expect(gain, findsNothing);
    expect(coins, findsNothing);
    await t.pumpWidget(const SizedBox());
  });

  for (final mode in ['off', 'reduce', 'inactive', 'dialog']) {
    testWidgets(
      '$mode giữa nhịp chạm đưa scale về 1 và huỷ hiệu ứng đang phát',
      (t) async {
        await home(t);
        final rect = t.getRect(cup);
        await t.tap(cup);
        await t.pump();
        await t.pump(const Duration(milliseconds: 65));
        expect(scale(t), greaterThan(1));
        expect(coins, findsOneWidget);
        switch (mode) {
          case 'off':
            await fx.setPref(EffectsPref.off);
          case 'reduce':
            t.platformDispatcher.accessibilityFeaturesTestValue =
                const FakeAccessibilityFeatures(disableAnimations: true);
          case 'inactive':
            t.binding.handleAppLifecycleStateChanged(
              AppLifecycleState.inactive,
            );
          case 'dialog':
            await t.tap(settings);
        }
        await t.pump();
        await t.pump(const Duration(milliseconds: 30));
        expect(animated(t), isFalse);
        expect(AmbientTicker.instance.running, isFalse);
        expect(scale(t), 1);
        expect(t.getRect(cup), rect);
        expect(gain, findsNothing);
        expect(coins, findsNothing);
        switch (mode) {
          case 'off':
            await fx.setPref(EffectsPref.high);
          case 'reduce':
            t.platformDispatcher.clearAccessibilityFeaturesTestValue();
          case 'inactive':
            t.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
          case 'dialog':
            Navigator.of(t.element(cup)).pop();
        }
        await t.pump();
        await t.pump(const Duration(milliseconds: 100));
        expect(animated(t), isTrue);
        expect(AmbientTicker.instance.running, isTrue);
        expect(scale(t), 1);
        expect(gain, findsNothing);
        await t.pumpWidget(const SizedBox());
      },
    );
  }
}
