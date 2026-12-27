/// Hộp xin đánh giá chính thức của App Store, gọi MỘT lần mỗi máy sau một lần Nhượng quyền (lúc người chơi vừa nhận Sao).
/// Apple tự quyết định có hiện hay không và không báo kết quả lại. Android phát hành bằng APK ngoài Play nên không gọi.
library;

import 'dart:async';
import 'dart:developer' as developer;
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Khoá SharedPreferences: đã gọi hộp xin đánh giá.
const reviewAskedKey = 'review_asked';

/// Gọi hộp của hệ điều hành; null = nền tảng không hỗ trợ. Test ghi đè.
final reviewRequesterProvider = Provider<Future<void> Function()?>(
  (ref) => !kIsWeb && Platform.isIOS ? InAppReview.instance.requestReview : null,
);

Future<void> maybeRequestReview(SharedPreferences prefs, Future<void> Function()? request) async {
  if (request == null || prefs.getBool(reviewAskedKey) == true) return;
  unawaited(prefs.setBool(reviewAskedKey, true));
  try {
    await request();
  } catch (e) {
    developer.log('Xin đánh giá: bỏ qua ($e)', name: 'Review');
  }
}
