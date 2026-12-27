// Hai lời mời gắn với mốc vui của người chơi: bật thông báo (mở GĐ2) và đánh giá App Store (Nhượng quyền).
import 'package:boba_empire/analytics/analytics.dart';
import 'package:boba_empire/core/balance.dart';
import 'package:boba_empire/core/models.dart';
import 'package:boba_empire/data/game_storage.dart';
import 'package:boba_empire/l10n/app_localizations.dart';
import 'package:boba_empire/main.dart';
import 'package:boba_empire/notify/review_prompt.dart';
import 'package:boba_empire/state/game_providers.dart';
import 'package:boba_empire/ui/home_page.dart';
import 'package:boba_empire/ui/notify_ask_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _continue = Key('story-continue');
const _yes = Key('notify-ask-yes');
const _later = Key('notify-ask-later');

void main() {
  late SharedPreferences prefs;
  late List<Object?> answers;
  late int reviews;

  setUp(() => debugAutoShowStory = true);
  tearDown(() => debugAutoShowStory = false);

  Future<ProviderContainer> pump(WidgetTester tester, GameState seed, {Map<String, Object> stored = const {}}) async {
    await tester.binding.setSurfaceSize(const Size(400, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    SharedPreferences.setMockInitialValues(stored);
    prefs = await SharedPreferences.getInstance();
    await GameStorage(prefs).save(seed, nowMillis: 0);
    answers = [];
    reviews = 0;
    await tester.pumpWidget(ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        clockProvider.overrideWithValue(() => 0),
        analyticsProvider.overrideWithValue((name, [params]) {
          if (name == 'notify_ask') answers.add(params?['yes']);
        }),
        reviewRequesterProvider.overrideWithValue(() async => reviews++),
      ],
      child: const BobaEmpireApp(),
    ));
    await tester.pumpAndSettle();
    return ProviderScope.containerOf(tester.element(find.byType(HomePage)));
  }

  GameState stage1() => GameState.newGame(nowMillis: 0)
    ..storyChapter = 1
    ..money = Balance.stageConfig(2).unlockCost;

  Future<void> unlockAndRead(WidgetTester tester) async {
    await tester.tap(find.byKey(const Key('unlock-stage')));
    await tester.pumpAndSettle();
    expect(find.byKey(_yes), findsNothing, reason: 'đọc xong chương 2 mới hỏi, không chồng hộp');
    await tester.tap(find.byKey(_continue));
    await tester.pumpAndSettle();
  }

  for (final (key, yes) in [(_yes, true), (_later, false)]) {
    testWidgets('mở GĐ2 → mời bật thông báo một lần, ghi câu trả lời $yes', (tester) async {
      await pump(tester, stage1());
      await unlockAndRead(tester);
      await tester.tap(find.byKey(key));
      await tester.pumpAndSettle();
      expect(answers, [yes]);
      expect(prefs.getBool(notifyAskedKey), isTrue);
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('đã hỏi rồi (vd hộp hệ điều hành lúc quay lại app) → không mời nữa', (tester) async {
    await pump(tester, stage1(), stored: {notifyAskedKey: true});
    await unlockAndRead(tester);
    expect(find.byKey(_yes), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  GameState canPrestige(int chapter) => GameState.newGame(nowMillis: 0)
    ..storyChapter = chapter
    ..stage = 3
    ..lifetimeEarnings = 1e12;

  testWidgets('Nhượng quyền lần đầu: đọc xong chương 4 mới xin đánh giá, chỉ một lần', (tester) async {
    final c = await pump(tester, canPrestige(3));
    expect(c.read(gameControllerProvider.notifier).doPrestige(), greaterThan(0));
    await tester.pumpAndSettle();
    expect(reviews, 0);
    await tester.tap(find.byKey(_continue));
    await tester.pumpAndSettle();
    expect(reviews, 1);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('người chơi cũ (đã qua chương 4): xin ở lần Nhượng quyền kế tiếp; đã xin rồi thì thôi', (tester) async {
    var c = await pump(tester, canPrestige(4));
    c.read(gameControllerProvider.notifier).doPrestige();
    await tester.pumpAndSettle();
    expect(reviews, 1);
    await tester.pumpWidget(const SizedBox());

    c = await pump(tester, canPrestige(4), stored: {reviewAskedKey: true});
    c.read(gameControllerProvider.notifier).doPrestige();
    await tester.pumpAndSettle();
    expect(reviews, 0);
    await tester.pumpWidget(const SizedBox());
  });

  for (final locale in ['vi', 'en', 'es', 'id', 'ko', 'pt', 'th']) {
    testWidgets('[$locale] hộp mời bật thông báo không tràn ở 320x568', (tester) async {
      await tester.binding.setSurfaceSize(const Size(320, 568));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(MaterialApp(
        locale: Locale(locale),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(builder: (ctx) => TextButton(onPressed: () => showNotifyAskDialog(ctx), child: const Text('mo'))),
      ));
      await tester.tap(find.text('mo'));
      await tester.pumpAndSettle();
      expect(find.byKey(_yes), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
