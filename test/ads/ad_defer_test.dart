// Người mới không thấy hộp đồng ý quảng cáo/theo dõi ngay lúc mở app: khởi tạo quảng cáo đợi AdBootstrap.allow().
// Cổng là static một chiều nên mọi bước nằm trong MỘT test, đúng thứ tự.
import 'package:boba_empire/ads/ad_bootstrap.dart';
import 'package:boba_empire/core/models.dart';
import 'package:boba_empire/data/game_storage.dart';
import 'package:boba_empire/main.dart';
import 'package:boba_empire/state/game_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('ván mới tinh: chưa cho phép; có save từ trước: cho phép ngay lúc mở app', (tester) async {
    var allowed = false;
    AdBootstrap.allowed.then((_) => allowed = true);

    Future<void> open({GameState? save}) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      if (save != null) await GameStorage(prefs).save(save, nowMillis: 0);
      await tester.pumpWidget(ProviderScope(key: UniqueKey(), overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        clockProvider.overrideWithValue(() => 0),
      ], child: const BobaEmpireApp()));
      await tester.pumpAndSettle();
      await tester.pumpWidget(const SizedBox());
    }

    await open();
    expect(allowed, isFalse);
    await open(save: GameState.newGame(nowMillis: 0));
    expect(allowed, isTrue);
  });
}
