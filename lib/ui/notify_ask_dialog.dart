/// Lời mời bật thông báo, hiện MỘT lần ngay sau khi người mới mở giai đoạn 2. Trước đây chỉ hộp của hệ điều hành ở lần quay
/// lại app đầu tiên, nên ai mở game đúng một lần (một nửa số máy mới, số liệu 2026-12) không bao giờ được hỏi hay được nhắc.
/// Hỏi bằng hộp của game trước: hệ điều hành chỉ cho hỏi thật một lần, "Để sau" ở đây không làm mất lượt đó.
library;

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import 'widgets/app_dialog.dart';

/// Khoá SharedPreferences: đã hỏi (bằng hộp này hoặc hộp của hệ điều hành).
const notifyAskedKey = 'notify_asked';

/// True nếu người chơi muốn được nhắc.
Future<bool> showNotifyAskDialog(BuildContext context) async {
  final l10n = AppLocalizations.of(context)!;
  return await showAppDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l10n.notifyAskTitle),
          content: Text(l10n.notifyAskBody),
          actions: [
            TextButton(
              key: const Key('notify-ask-later'),
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.cloudRemindLater),
            ),
            FilledButton(
              key: const Key('notify-ask-yes'),
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l10n.notifyAskYes),
            ),
          ],
        ),
      ) ??
      false;
}
