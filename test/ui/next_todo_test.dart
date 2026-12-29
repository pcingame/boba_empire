// Thanh "Việc nên làm": đúng thứ tự ưu tiên, không gợi ý mục chưa mở, lời nhắc Nhượng quyền chỉ tới lần bấm đầu.
import 'package:boba_empire/core/balance.dart';
import 'package:boba_empire/core/models.dart';
import 'package:boba_empire/data/analytics_repository.dart';
import 'package:boba_empire/data/game_storage.dart';
import 'package:boba_empire/leaderboard/lb_rewards.dart';
import 'package:boba_empire/main.dart';
import 'package:boba_empire/state/feature_gate.dart';
import 'package:boba_empire/state/game_providers.dart';
import 'package:boba_empire/state/next_todo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Log implements AnalyticsRepository {
  final events = <String>[];
  @override
  Future<void> log(String event, [Map<String, dynamic> props = const {}]) async => events.add(event);
}

void main() {
  tearDown(() => debugProgressiveUi = false);

  // Đủ Sao cho +100% (50 Sao): (50 / prestigeK)².
  final worthIt = (60 / Balance.prestigeK) * (60 / Balance.prestigeK);

  GameState at(int stage, {double lifetime = 0}) => GameState.newGame(nowMillis: 0)
    ..stage = stage
    ..lifetimeEarnings = lifetime
    ..ascensionLifetime = lifetime
    ..questIndex = 9; // nhiệm vụ "kiếm Xu" xa đích, không có nút Nhận.

  ProviderContainer container(SharedPreferences prefs, {bool lb = false, bool branch = false}) {
    final c = ProviderContainer(overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      clockProvider.overrideWithValue(() => 0),
      lbRewardAlertProvider.overrideWithValue(lb),
      branchReadyProvider.overrideWithValue(branch),
    ]);
    addTearDown(c.dispose);
    return c;
  }

  Future<SharedPreferences> prefsWith(GameState s, {bool progressive = false}) async {
    SharedPreferences.setMockInitialValues({if (progressive) progressiveUiKey: true});
    final prefs = await SharedPreferences.getInstance();
    await GameStorage(prefs).save(s, nowMillis: 0);
    return prefs;
  }

  test('ưu tiên: thưởng tuần → Nhượng quyền → chi nhánh → không có gì', () async {
    final prefs = await prefsWith(at(4, lifetime: worthIt));
    // Thành tựu/nhiệm vụ mới của ván này đứng trước Nhượng quyền: xem hết đã.
    Todo? next({bool lb = false, bool branch = false, bool seen = false}) {
      final c = container(prefs, lb: lb, branch: branch);
      c.read(gameControllerProvider.notifier).acknowledgeAchievements();
      if (seen) c.read(featuresSeenProvider.notifier).markId(prestigeNudgeId);
      return c.read(nextTodoProvider);
    }

    expect(next(lb: true, branch: true), Todo.lbReward);
    expect(next(branch: true), Todo.prestige);
    expect(next(branch: true, seen: true), Todo.branch);
    expect(next(seen: true), isNull);
  });

  test('có thành tựu mới → Todo.daily, đứng sau thưởng tuần', () async {
    final prefs = await prefsWith(at(4, lifetime: worthIt));
    expect(container(prefs, branch: true).read(nextTodoProvider), Todo.daily);
    expect(container(prefs, lb: true).read(nextTodoProvider), Todo.lbReward);
  });

  test('mục chưa mở thì không gợi ý', () async {
    debugProgressiveUi = true;
    final prefs = await prefsWith(at(1), progressive: true);
    expect(container(prefs, lb: true, branch: true).read(nextTodoProvider), isNull);
  });

  test('firstPrestigeWorthIt: chỉ GĐ3+, chưa từng Nhượng quyền/Kỷ Nguyên, tăng ít nhất gấp đôi', () {
    bool f({int stage = 3, double stars = 0, int asc = 0, double avail = 50}) =>
        firstPrestigeWorthIt(stage: stage, prestigeStars: stars, ascensionCount: asc, starsAvailable: avail);
    expect(f(), isTrue);
    expect(f(stage: 2), isFalse);
    expect(f(stars: 1), isFalse);
    expect(f(asc: 1), isFalse);
    expect(f(avail: 49), isFalse);
  });

  for (final locale in ['vi', 'en', 'es', 'pt', 'id', 'th', 'ko']) {
    testWidgets('màn 320px ($locale): bấm lời nhắc mở hộp Nhượng quyền, sau đó trả lại thanh nhiệm vụ', (tester) async {
      await tester.binding.setSurfaceSize(const Size(320, 568));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final prefs = await prefsWith(at(3, lifetime: worthIt));
      await prefs.setString('app_locale', locale);
      await tester.pumpWidget(ProviderScope(overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        clockProvider.overrideWithValue(() => 0),
        lbRewardAlertProvider.overrideWithValue(false),
        branchReadyProvider.overrideWithValue(false),
      ], child: const BobaEmpireApp()));
      await tester.pump();
      final log = _Log();
      final ctrl = ProviderScope.containerOf(tester.element(find.byType(Scaffold).first)).read(gameControllerProvider.notifier)
        ..debugAnalytics = log
        ..acknowledgeAchievements();
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final bar = find.byKey(const Key('todo-prestige'));
      expect(bar, findsOneWidget);
      expect(find.byKey(const Key('quest-bar')), findsNothing);
      expect(find.descendant(of: bar, matching: find.textContaining('120%')), findsOneWidget);
      await tester.tap(bar);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('prestige-confirm')), findsOneWidget);
      expect(log.events, contains('todo_tap'));
      Navigator.of(tester.element(find.byKey(const Key('prestige-confirm')))).pop();
      await tester.pumpAndSettle();
      expect(bar, findsNothing);
      expect(find.byKey(const Key('quest-bar')), findsOneWidget);
      expect(ctrl, isNotNull);
      await tester.pumpWidget(const SizedBox());
    });
  }
}
