import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Bấm nút chia sẻ rồi chờ tới khi [done] — không chờ thời gian cứng: chụp ảnh cần engine thật nên lúc máy bận
/// (chạy cả bộ test) có thể lâu hơn nhiều so với chạy riêng. Quá 10 giây thì thôi, để `expect` phía sau báo lỗi.
Future<void> tapShareAndWait(WidgetTester tester, bool Function() done) async {
  // toImage cần engine thật → chạy ngoài FakeAsync.
  await tester.runAsync(() async {
    await tester.tap(find.byIcon(Icons.ios_share).last);
    for (var i = 0; i < 200 && !done(); i++) {
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
  });
  await tester.pump();
}
