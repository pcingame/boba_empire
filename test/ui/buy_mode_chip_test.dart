import 'package:boba_empire/data/game_storage.dart';
import 'package:boba_empire/core/models.dart';
import 'package:boba_empire/main.dart';
import 'package:boba_empire/state/game_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  for (final money in [0.0, 6000.0, 600000.0]) {
    testWidgets('so sánh đúng gói qua mốc 50 với $money Xu', (tester) async {
      await tester.binding.setSurfaceSize(const Size(400, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final game = GameState.newGame(nowMillis: 0)
        ..stage = 2
        ..money = money
        ..levels.addAll({'tra_den': 35, 'tran_chau': 40, 'thach': 1000, 'pudding': 1000});
      await GameStorage(prefs).save(game, nowMillis: 0);
      await tester.pumpWidget(ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          clockProvider.overrideWithValue(() => 0),
        ],
        child: const BobaEmpireApp(),
      ));
      await tester.pump();
      final chip = find.byKey(const Key('buy-mode-chip'));
      final best = find.byKey(const Key('best-buy-pulse'));
      Future<void> nextMode() async {
        await tester.tap(chip);
        await tester.pump();
      }
      void check(String id, bool enabled) {
        final button = find.descendant(of: best, matching: find.byKey(Key('buy-$id')));
        expect(button, findsOneWidget);
        expect(tester.widget<FilledButton>(button).onPressed != null, enabled);
      }
      check('tra_den', money > 0);
      await nextMode();
      // Trân châu từ 40 lên 50 được nhân đôi, Trà đen 35 lên 45 chưa qua mốc.
      check('tran_chau', money >= 600000);
      await nextMode();
      check(money == 600000 ? 'tran_chau' : 'tra_den', money > 0);
      if (money > 0) {
        final id = money == 600000 ? 'tran_chau' : 'tra_den';
        final button = find.byKey(Key('buy-$id'));
        final label = tester.widget<Text>(find.descendant(of: button, matching: find.byType(Text))).data!;
        final count = int.parse(label.split('×').last);
        final scope = ProviderScope.containerOf(tester.element(button), listen: false);
        final before = scope.read(gameControllerProvider).levelOf(id);
        await tester.tap(button);
        await tester.pump();
        expect(scope.read(gameControllerProvider).levelOf(id), before + count);
      }
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('MAX ưu tiên gói mua được dù gói đang thiếu Xu hiệu quả hơn', (tester) async {
    await tester.binding.setSurfaceSize(const Size(400, 950));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    await GameStorage(prefs).save(
      GameState.newGame(nowMillis: 0)..stage = 2..money = 15,
      nowMillis: 0,
    );
    await tester.pumpWidget(ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        clockProvider.overrideWithValue(() => 0),
      ],
      child: const BobaEmpireApp(),
    ));
    await tester.pump();
    final best = find.byKey(const Key('best-buy-pulse'));
    final chip = find.byKey(const Key('buy-mode-chip'));
    expect(find.descendant(of: best, matching: find.byKey(const Key('buy-thach'))), findsOneWidget);
    for (var i = 0; i < 2; i++) {
      await tester.tap(chip);
      await tester.pump();
    }
    final tea = find.byKey(const Key('buy-tra_den'));
    expect(find.descendant(of: best, matching: tea), findsOneWidget);
    await tester.tap(tea);
    await tester.pump();
    expect(tester.widget<FilledButton>(tea).onPressed, isNull);
    expect(find.descendant(of: best, matching: find.byKey(const Key('buy-thach'))), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('chip chế độ mua nằm cùng hàng tên giai đoạn và xoay ×1 → ×10 → MAX → ×1',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(400, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    await GameStorage(prefs).save(GameState.newGame(nowMillis: 0), nowMillis: 0);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        clockProvider.overrideWithValue(() => 0),
      ],
      child: const BobaEmpireApp(),
    ));
    await tester.pumpAndSettle();

    final chip = find.byKey(const Key('buy-mode-chip'));
    expect(chip, findsOneWidget);
    // Cùng hàng với tên giai đoạn (cùng tâm dọc, không phải hàng riêng bên dưới).
    final nameY = tester.getCenter(find.byKey(const Key('stage-header-name'))).dy;
    expect((tester.getCenter(chip).dy - nameY).abs(), lessThan(12));

    String label() => tester
        .widget<Text>(find.descendant(of: chip, matching: find.byType(Text)))
        .data!;
    expect(label(), '×1');
    for (final expected in ['×10', 'MAX', '×1']) {
      await tester.tap(chip);
      await tester.pump();
      expect(label(), expected);
    }
    await tester.pumpWidget(const SizedBox());
  });
}
