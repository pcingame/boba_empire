/// Rời app rồi quay lại khi app CHƯA bị tắt hẳn. Trạng thái được bơm qua kênh `flutter/lifecycle` như máy thật:
/// Flutter tự chèn các bước giữa, nên `hidden` xuất hiện cả lúc đi (hidden → paused) LẪN lúc về (hidden → inactive → resumed).
library;

import 'package:boba_empire/core/models.dart';
import 'package:boba_empire/data/analytics_repository.dart';
import 'package:boba_empire/data/game_storage.dart';
import 'package:boba_empire/main.dart';
import 'package:boba_empire/state/game_providers.dart';
import 'package:boba_empire/ui/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

late final SupabaseClient _client;

class _Rec extends AnalyticsRepository {
  _Rec(SharedPreferences prefs) : super(_client, prefs);
  final sessions = <num>[];
  @override
  Future<void> log(String event, [Map<String, dynamic> props = const {}]) async {
    if (event == 'session_end') sessions.add(props['seconds'] as num);
  }
}

void main() {
  setUpAll(() => _client = SupabaseClient('http://localhost', 'anon')); // ngoài FakeAsync: client có timer chạy mãi

  testWidgets('quay lại app sau 1 giờ: vẫn được tiền offline, mỗi lượt chơi ghi đúng MỘT session_end', (tester) async {
    await tester.binding.setSurfaceSize(const Size(400, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    await GameStorage(prefs).save(GameState.newGame(nowMillis: 0)..levels['tra_den'] = 10, nowMillis: 0);
    final rec = _Rec(prefs);
    var now = 0;
    await tester.pumpWidget(ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        clockProvider.overrideWithValue(() => now),
      ],
      child: const BobaEmpireApp(),
    ));
    await tester.pump();
    final c = ProviderScope.containerOf(tester.element(find.byType(HomePage)));
    c.read(gameControllerProvider.notifier).debugAnalytics = rec;
    Future<void> go(AppLifecycleState s) => tester.binding.defaultBinaryMessenger.handlePlatformMessage(
        'flutter/lifecycle', const StringCodec().encodeMessage(s.toString()), (_) {});

    await go(AppLifecycleState.resumed);
    now += 60 * 1000; // chơi 1 phút
    await go(AppLifecycleState.paused);
    now += 3600 * 1000; // vắng 1 giờ
    final before = c.read(gameControllerProvider).money;
    await tester.pump(const Duration(seconds: 1)); // nhịp 1 giây chạy TRƯỚC khi app báo resumed: không được trả tiền
    expect(c.read(gameControllerProvider).money, before);
    await go(AppLifecycleState.resumed);
    expect(c.read(gameControllerProvider).offlineEarned, greaterThan(0));

    now += 30 * 1000; // chơi thêm 30 giây
    await go(AppLifecycleState.paused);
    expect(rec.sessions, [60, 30]);

    await go(AppLifecycleState.resumed);
    await tester.pump(const Duration(seconds: 2)); // cho hộp thoại tiền offline dựng xong trước khi gỡ cây
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });
}
