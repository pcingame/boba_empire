// Chạy bằng test_driver/perf_driver.dart ở profile mode trên cùng một máy.
// Chỉ dùng dữ liệu trong bộ nhớ. RSS đo cả tiến trình ở cuối mỗi kịch bản.
import 'dart:convert';
import 'dart:io';
import 'dart:ui' show FrameTiming, ImageByteFormat;

import 'package:boba_empire/core/cloud_remind.dart';
import 'package:boba_empire/core/whats_new.dart';
import 'package:boba_empire/core/models.dart';
import 'package:boba_empire/data/game_storage.dart';
import 'package:boba_empire/main.dart';
import 'package:boba_empire/state/game_providers.dart';
import 'package:boba_empire/ui/home_page.dart' as home;
import 'package:boba_empire/ui/widgets/effects_quality.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:integration_test/integration_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('màn chính trước và sau tinh chỉnh', (tester) async {
    binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
    home.debugAutoShowTutorial = false;
    home.debugAutoShowDaily = false;
    home.debugAutoShowStory = false;
    SharedPreferences.setMockInitialValues({
      whatsNewSeenKey: whatsNewVersion,
      cloudRemindCountKey: cloudRemindMaxTimes,
    });
    final prefs = await SharedPreferences.getInstance();
    final fx = EffectsController.instance;
    fx.init(prefs, platformStart: EffectsQuality.high, listenFrames: false);
    await fx.setPref(EffectsPref.high);
    final now = DateTime.now().millisecondsSinceEpoch;
    await GameStorage(prefs).save(
      GameState.newGame(nowMillis: now)
        ..stage = 17
        ..money = 1e60
        ..storyChapter = 30
        ..tutorialSeen = true,
      nowMillis: now,
    );
    final container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const BobaEmpireApp(),
      ),
    );
    await tester.pump(const Duration(seconds: 3));
    expect(find.byKey(const Key('tap-circle')).hitTestable(), findsOneWidget);
    WidgetController.hitTestWarningShouldBeFatal = true;
    var interrupted = false;
    final listener = AppLifecycleListener(
      onStateChange: (state) {
        if (state != AppLifecycleState.resumed) interrupted = true;
      },
    );
    addTearDown(listener.dispose);
    final hz = tester.view.display.refreshRate;
    final report = <String, dynamic>{'refreshHz': hz};
    binding.reportData = report;
    Future<void> measure(String name, Future<void> Function() run) async {
      final frames = <FrameTiming>[];
      void collect(List<FrameTiming> batch) => frames.addAll(batch);
      binding.addTimingsCallback(collect);
      try {
        await run();
        await tester.pump(const Duration(milliseconds: 200));
      } finally {
        binding.removeTimingsCallback(collect);
      }
      expect(
        interrupted,
        isFalse,
        reason: 'Ứng dụng mất tiêu điểm trong lúc đo $name',
      );
      expect(frames, isNotEmpty);
      double p95(Duration Function(FrameTiming) field) {
        final values = frames.map((f) => field(f).inMicroseconds).toList()
          ..sort();
        return values[(values.length * .95).ceil() - 1] / 1000;
      }

      final budget = 1000000 / hz;
      // Giữ thứ tự khung để phân biệt giật lúc bắt đầu với giật kéo dài.
      if (const bool.fromEnvironment('HOME_FRAME_TIMINGS') &&
          (name == 'stage' || name == 'tap')) {
        report['${name}Raw'] = [
          for (final frame in frames)
            [
              frame.buildDuration.inMicroseconds,
              frame.rasterDuration.inMicroseconds,
              frame.vsyncOverhead.inMicroseconds,
            ],
        ];
      }
      report[name] = {
        'frames': frames.length,
        'buildP95ms': p95((f) => f.buildDuration),
        'rasterP95ms': p95((f) => f.rasterDuration),
        'overBudget': frames
            .where(
              (f) =>
                  f.buildDuration.inMicroseconds > budget ||
                  f.rasterDuration.inMicroseconds > budget,
            )
            .length,
        'rssMiB': ProcessInfo.currentRss / 1048576,
      };
    }

    const period = Duration(seconds: 30);
    await measure('idle', () => tester.pump(period));
    final cup = find.byKey(const Key('tap-circle'));
    var taps = 0;
    await measure('tap', () async {
      final watch = Stopwatch()..start();
      while (watch.elapsed < period) {
        await tester.tap(cup);
        taps++;
        await tester.pump(const Duration(milliseconds: 40));
      }
    });
    report['taps'] = taps;
    await tester.pump(const Duration(seconds: 2));
    final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
    await measure('dialog', () async {
      showDialog<void>(
        context: nav.overlay!.context,
        builder: (_) => const AlertDialog(title: Text('Đo chuyển động')),
      );
      await tester.pump(period);
    });
    nav.pop();
    await tester.pump(const Duration(seconds: 1));
    await measure('stage', () async {
      expect(
        container.read(gameControllerProvider.notifier).unlockStage(),
        isTrue,
      );
      await tester.pump(const Duration(seconds: 2));
    });
    await tester.pumpWidget(const SizedBox());
    if (const bool.fromEnvironment('HOME_SHOTS')) {
      final shots = <String, String>{};
      for (final stage in [1, 8, 18]) {
        for (final dark in [false, true]) {
          final time = DateTime.now().millisecondsSinceEpoch;
          await GameStorage(prefs).save(
            GameState.newGame(nowMillis: time)
              ..stage = stage
              ..money = 10000
              ..storyChapter = 30
              ..tutorialSeen = true,
            nowMillis: time,
          );
          final key = GlobalKey();
          await tester.pumpWidget(
            RepaintBoundary(
              key: key,
              child: ProviderScope(
                overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
                child: MediaQuery(
                  data: MediaQueryData.fromView(tester.view).copyWith(
                    platformBrightness: dark
                        ? Brightness.dark
                        : Brightness.light,
                  ),
                  child: const BobaEmpireApp(),
                ),
              ),
            ),
          );
          await tester.pump(const Duration(milliseconds: 1500));
          final boundary =
              key.currentContext!.findRenderObject() as RenderRepaintBoundary;
          final image = await boundary.toImage(pixelRatio: 2);
          final bytes = await image.toByteData(format: ImageByteFormat.png);
          shots['stage_${stage}_${dark ? 'dark' : 'light'}'] = base64Encode(
            bytes!.buffer.asUint8List(),
          );
          image.dispose();
          await tester.pumpWidget(const SizedBox());
        }
      }
      report['homeShots'] = shots;
    }
  }, timeout: const Timeout(Duration(minutes: 4)));
}
