import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Vẽ Xu ngay trong vùng ly. Không cần mở overlay hay dựng lại widget mỗi khung.
class TapCoinBurst extends StatefulWidget {
  const TapCoinBurst({required super.key, required this.onDone});

  final VoidCallback onDone;

  @override
  State<TapCoinBurst> createState() => _TapCoinBurstState();
}

class _TapCoinBurstState extends State<TapCoinBurst>
    with SingleTickerProviderStateMixin {
  late final AnimationController _progress =
      AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 720),
        )
        ..forward().then((_) {
          if (mounted) widget.onDone();
        });

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      RepaintBoundary(child: CustomPaint(painter: _CoinsPainter(_progress)));
}

class _CoinsPainter extends CustomPainter {
  _CoinsPainter(this.progress) : super(repaint: progress);

  final Animation<double> progress;
  final _rim = Paint()..color = const Color(0xffb9660b);
  final _gold = Paint()..color = const Color(0xffffc337);
  final _shine = Paint()..color = const Color(0xfffff4ae);

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2;
    for (var i = 0; i < 6; i++) {
      // Sáu đường parabol tỏa về hai bên. Thu nhỏ lúc tan thay cho lớp opacity.
      final t = (progress.value - (i % 3) * 0.045) / 0.91;
      if (t <= 0 || t >= 1) continue;
      final lane = i ~/ 2;
      final x = (i.isEven ? -1 : 1) * (0.14 + (0.79 - lane * 0.21) * t);
      final y = (2.5 * t - 2.1 - lane * 0.46) * t;
      final at = center + Offset(x, y) * radius;
      final r = radius * 0.092 * math.min(1.0, math.min(t * 7, (1 - t) * 4));
      final w = r * (0.35 + 0.65 * math.cos(7 * t + i).abs());
      canvas.drawOval(
        Rect.fromCenter(center: at, width: 2 * w, height: 2 * r),
        _rim,
      );
      canvas.drawOval(
        Rect.fromCenter(center: at, width: 1.55 * w, height: 1.55 * r),
        _gold,
      );
      canvas.drawCircle(at - Offset(w * 0.25, r * 0.33), w * 0.28, _shine);
    }
  }

  @override
  bool shouldRepaint(_CoinsPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
