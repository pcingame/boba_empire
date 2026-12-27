// Nút mở giai đoạn: người mới ở GĐ1 thấy còn thiếu bao nhiêu Xu và sẽ mở được gì; người đã nhượng quyền thấy giá như cũ.
import 'package:boba_empire/core/models.dart';
import 'package:boba_empire/data/game_storage.dart';
import 'package:boba_empire/main.dart';
import 'package:boba_empire/state/game_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<String> label(WidgetTester tester, GameState seed, {String locale = 'vi'}) async {
    await tester.binding.setSurfaceSize(const Size(320, 568));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    SharedPreferences.setMockInitialValues({'app_locale': locale});
    final prefs = await SharedPreferences.getInstance();
    await GameStorage(prefs).save(seed, nowMillis: 0);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        clockProvider.overrideWithValue(() => 0),
      ],
      child: const BobaEmpireApp(),
    ));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    final t = tester.widget<Text>(
        find.descendant(of: find.byKey(const Key('unlock-stage')), matching: find.byType(Text)));
    await tester.pumpWidget(const SizedBox());
    return t.data!;
  }

  GameState at(double money) => GameState.newGame(nowMillis: 0)..money = money;

  testWidgets('còn thiếu → làm tròn lên; đủ tiền hoặc đã nhượng quyền → giá', (tester) async {
    expect(await label(tester, at(119.5)), 'Còn 181 Xu nữa là mở Kiosk cửa hàng nhỏ');
    expect(await label(tester, at(300)), 'Mở khóa 300 Xu');
    expect(await label(tester, at(100)..prestigeStars = 1), 'Mở khóa 300 Xu');
    expect(await label(tester, at(100)..stage = 2), startsWith('Mở khóa '));
  });

  for (final l in ['en', 'es', 'id', 'ko', 'pt', 'th']) {
    testWidgets('[$l] có số và không tràn ở 320px', (tester) async {
      expect(await label(tester, at(100), locale: l), contains('200'));
    });
  }
}
