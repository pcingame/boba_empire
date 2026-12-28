import 'package:flutter/widgets.dart';

import 'effects_quality.dart';

/// Chỉ điều khiển phần trang trí, giữ nguyên đồng hồ và thao tác trong game.
class DecorativeMotion extends StatefulWidget {
  const DecorativeMotion({super.key, required this.child});

  final Widget child;

  static bool allowedOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_MotionState>()?.allowed ??
      true;

  @override
  State<DecorativeMotion> createState() => _DecorativeMotionState();
}

class _DecorativeMotionState extends State<DecorativeMotion>
    with WidgetsBindingObserver {
  bool _suspended = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    setState(() => _suspended = true);
    if (state != AppLifecycleState.resumed) return;
    // Khi paused, Flutter có thể ngừng dựng khung trước khi widget kịp
    // reset. Dành khung đầu lúc quay lại để dọn nhịp cũ rồi mới bật lại.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted &&
          WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed) {
        setState(() => _suspended = false);
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = WidgetsBinding.instance.lifecycleState;
    final visible =
        !_suspended &&
        (state == null || state == AppLifecycleState.resumed) &&
        (ModalRoute.isCurrentOf(context) ?? true) &&
        !MediaQuery.disableAnimationsOf(context);
    return ValueListenableBuilder(
      valueListenable: EffectsController.instance.quality,
      child: widget.child,
      builder: (_, quality, child) => _MotionState(
        allowed: visible && quality != EffectsQuality.off,
        child: child!,
      ),
    );
  }
}

class _MotionState extends InheritedWidget {
  const _MotionState({required this.allowed, required super.child});

  final bool allowed;

  @override
  bool updateShouldNotify(_MotionState oldWidget) =>
      allowed != oldWidget.allowed;
}
