// Mở dần các mục cho người mới; người chơi cũ và người đã nhượng quyền không mất gì.
import 'package:boba_empire/core/models.dart';
import 'package:boba_empire/data/game_storage.dart';
import 'package:boba_empire/main.dart';
import 'package:boba_empire/state/feature_gate.dart';
import 'package:boba_empire/state/game_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _keys = {
  'daily': Key('daily-quests-chip'),
  'collection': Key('collection-chip'),
  'community': Key('community-chip'),
  'prestige': Key('prestige-button'),
  'compete': Key('compete-button'),
  'games': Key('match3-button'),
};

void main() {
  setUp(() => debugProgressiveUi = true);
  tearDown(() => debugProgressiveUi = false);

  Future<SharedPreferences> pump(WidgetTester tester, {GameState? seed, bool newPlayer = true, Size size = const Size(400, 800)}) async {
    await tester.binding.setSurfaceSize(size);
    addTearDown(() => tester.binding.setSurfaceSize(null));
    SharedPreferences.setMockInitialValues({if (seed != null && newPlayer) progressiveUiKey: true});
    final prefs = await SharedPreferences.getInstance();
    if (seed != null) await GameStorage(prefs).save(seed, nowMillis: 0);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        clockProvider.overrideWithValue(() => 0),
      ],
      child: const BobaEmpireApp(),
    ));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    return prefs;
  }

  Set<String> shown() => {for (final e in _keys.entries) if (find.byKey(e.value).evaluate().isNotEmpty) e.key};
  GameState at(int stage) => GameState.newGame(nowMillis: 0)..stage = stage;
  Future<void> end(WidgetTester t) => t.pumpWidget(const SizedBox());

  testWidgets('ván mới tinh: chỉ còn Shop + Cài đặt; lần mở sau vẫn theo lối mở dần dù đã có save', (tester) async {
    final prefs = await pump(tester);
    expect(shown(), isEmpty);
    expect(find.byKey(const Key('gem-shop-button')), findsOneWidget);
    expect(find.byKey(const Key('settings-button')), findsOneWidget);
    expect(prefs.getBool(progressiveUiKey), isTrue);
    await end(tester);
  });

  for (final (stage, want) in [
    (1, <String>{}),
    (2, {'daily', 'games'}),
    (3, {'daily', 'games', 'collection', 'prestige'}),
    (4, _keys.keys.toSet()),
  ]) {
    testWidgets('người mới ở GĐ$stage thấy đúng $want', (tester) async {
      await pump(tester, seed: at(stage), size: const Size(320, 568));
      expect(shown(), want);
      await end(tester);
    });
  }

  testWidgets('đã nhượng quyền hoặc Kỷ Nguyên: về GĐ1 vẫn thấy đủ', (tester) async {
    await pump(tester, seed: at(1)..prestigeStars = 1);
    expect(shown(), _keys.keys.toSet());
    await end(tester);
    await pump(tester, seed: at(1)..ascensionCount = 1);
    expect(shown(), _keys.keys.toSet());
    await end(tester);
  });

  testWidgets('người chơi cũ (có save trước bản này) đang ở GĐ1: không bị ẩn gì, không có chấm mới', (tester) async {
    final prefs = await pump(tester, seed: at(1), newPlayer: false);
    expect(shown(), _keys.keys.toSet());
    expect(find.byKey(const Key('new-daily')), findsNothing);
    expect(prefs.getBool(progressiveUiKey), isNull);
    await end(tester);
  });

  testWidgets('chấm "mới" tắt ở lần bấm đầu và nhớ lại; menu Trò chơi ẩn Quán của tôi tới GĐ3', (tester) async {
    var prefs = await pump(tester, seed: at(2));
    expect(find.byKey(const Key('new-games')), findsOneWidget);
    await tester.tap(find.byKey(const Key('match3-button')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('games-branches')), findsOneWidget);
    expect(find.byKey(const Key('games-shop')), findsNothing);
    expect(find.byKey(const Key('new-games')), findsNothing);
    expect(find.byKey(const Key('new-daily')), findsOneWidget);
    expect(prefs.getStringList(featuresSeenKey), ['games']);
    await end(tester);

    await pump(tester, seed: at(3));
    await tester.tap(find.byKey(const Key('match3-button')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('games-shop')), findsOneWidget);
    await end(tester);
  });
}
