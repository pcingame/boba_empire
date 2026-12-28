import 'package:boba_empire/core/balance.dart';
import 'package:boba_empire/core/models.dart';
import 'package:boba_empire/data/game_storage.dart';
import 'package:boba_empire/main.dart';
import 'package:boba_empire/state/game_providers.dart';
import 'package:boba_empire/ui/widgets/tap_coin_burst.dart';
import 'package:boba_empire/ui/widgets/effects_quality.dart';
import 'package:boba_empire/ui/widgets/mascot.dart' as mascot;
import 'package:boba_empire/ui/widgets/one_shot_lottie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  for (final size in const [
    Size(320, 568),
    Size(393, 852),
    Size(1024, 1366),
    Size(360, 640),
  ]) {
    testWidgets('Xu và combo ở $size', (tester) async {
      final view = tester.view;
      view.devicePixelRatio = 3;
      view.physicalSize = size * 3;
      view.padding = const FakeViewPadding(top: 72);
      addTearDown(view.reset);
      final platform = tester.platformDispatcher;
      platform.localesTestValue = const [Locale('vi')];
      addTearDown(platform.clearLocalesTestValue);
      final banner = size.width == 360;
      if (banner) {
        platform.platformBrightnessTestValue = Brightness.dark;
        platform.textScaleFactorTestValue = 1.3;
        addTearDown(platform.clearPlatformBrightnessTestValue);
        addTearDown(platform.clearTextScaleFactorTestValue);
        final old = (
          Balance.eventIncomeMult,
          Balance.eventStartMillis,
          Balance.eventEndMillis,
        );
        addTearDown(() {
          Balance.eventIncomeMult = old.$1;
          Balance.eventStartMillis = old.$2;
          Balance.eventEndMillis = old.$3;
        });
        Balance.eventIncomeMult = 2;
        Balance.eventStartMillis = 0;
        Balance.eventEndMillis = 3665000;
      }
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      mascot.debugDisableMascotAnimation = false;
      EffectsController.instance.init(
        prefs,
        platformStart: EffectsQuality.high,
        listenFrames: false,
      );
      addTearDown(() {
        EffectsController.instance.debugReset();
        mascot.debugDisableMascotAnimation = true;
        debugResetLiveEffects();
      });
      await GameStorage(prefs).save(
        GameState.newGame(nowMillis: 0)..tutorialSeen = true,
        nowMillis: 0,
      );
      var now = 1000;
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            clockProvider.overrideWithValue(() => now),
          ],
          child: const BobaEmpireApp(),
        ),
      );
      await tester.pump();
      final cup = find.byKey(const Key('tap-circle'));
      final before = tester.getRect(cup);
      final scope = ProviderScope.containerOf(
        tester.element(cup),
        listen: false,
      );
      final start = scope.read(gameControllerProvider).money;
      if (banner) {
        expect(find.byKey(const Key('event-banner-text')), findsOneWidget);
      }
      for (var i = 0; i < 2; i++) {
        await tester.tap(cup);
        await tester.pump();
      }
      await tester.pump(const Duration(milliseconds: 65));
      final coins = find.byType(TapCoinBurst);
      final center = tester.getCenter(coins);
      final combo = tester.getRect(find.text('COMBO ×2'));
      final scene = tester.getRect(find.byKey(const Key('stage-scene')));
      expect((center - before.center).distance, lessThan(4));
      expect(combo.top, greaterThanOrEqualTo(scene.top));
      expect(combo.bottom, lessThanOrEqualTo(before.top));
      now += 65;
      for (var i = 2; i < 12; i++) {
        now += 40;
        await tester.tap(cup);
        await tester.pump(const Duration(milliseconds: 40));
      }
      // Đã qua nhiều cửa sổ 90 ms nhưng chỉ tối đa ba lớp Xu chạy cùng lúc.
      expect(coins, findsNWidgets(3));
      expect(find.text('COMBO ×12'), findsOneWidget);
      final total = scope.read(gameControllerProvider).money - start;
      expect(total, greaterThanOrEqualTo(12));
      final amount = tester.getRect(find.byKey(const Key('tap-gain')));
      expect(
        find.descendant(
          of: find.byKey(const Key('tap-gain')),
          matching: find.text('+${total.toInt()}'),
        ),
        findsOneWidget,
      );
      expect(amount.overlaps(before), isFalse);
      expect(amount.overlaps(combo), isFalse);
      await tester.pump(const Duration(milliseconds: 1200));
      expect(find.byKey(const Key('tap-gain')), findsNothing);
      expect(coins, findsNothing);
      expect(tester.getRect(cup), before);
      await tester.pumpWidget(const SizedBox());
    });
  }
}
