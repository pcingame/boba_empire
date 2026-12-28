import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import 'ambient_ticker.dart';

/// Nhân vật "sống" (Lottie + nhún nhẹ) chạy ở 30 khung/giây bằng [Timer] thay vì
/// ticker vsync 60Hz.
///
/// Vì sao: một animation lặp vô hạn trên ticker ép Flutter nộp khung MỖI vsync,
/// và mỗi khung GPU phải vẽ lại toàn bộ màn chính (~8ms trên Android tầm trung) —
/// tức ~50% GPU liên tục, kể cả khi người chơi chỉ nhìn. Ở 30Hz tải GPU/pin giảm
/// một nửa; chuyển động của một con cốc 72dp gần như không khác mắt thường. Không
/// có ticker nào chạy → khi [animate] = false màn chính HOÀN TOÀN yên (0 khung).
///
/// Thiếu file Lottie thì về [emoji] (giống `Mascot`).
class IdleMascot extends StatefulWidget {
  const IdleMascot({
    super.key,
    required this.asset,
    required this.emoji,
    this.size = 72,
    this.animate = true,
    this.pauseWhile,
  });

  final String asset;
  final String emoji;
  final double size;

  /// false (test / người dùng bật "giảm chuyển động"): đứng yên ở khung đầu.
  final bool animate;

  /// Giữ khung hiện tại trong lúc cha co giãn. Bộ đệm raster của Lottie
  /// dùng kích thước sau biến đổi, cập nhật khi đó sẽ tạo ảnh ở mỗi cỡ.
  final Animation<double>? pauseWhile;

  @override
  State<IdleMascot> createState() => _IdleMascotState();
}

class _IdleMascotState extends State<IdleMascot>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  static const _bobSeconds = 1.4; // chu kỳ nhún (đi + về)
  static const _bobPixels = 7.0;

  // KHÔNG forward()/repeat(): controller không có ticker chạy → không ép khung vsync.
  late final AnimationController _c = AnimationController(vsync: this);
  VoidCallback? _unsub;
  // Bị hộp thoại/trang khác phủ lên (route không còn là route hiện tại): cốc ở sau lớp
  // phủ tối, animate cũng vô ích mà còn buộc vẽ lại cả màn chính + hộp thoại cao ở 30Hz
  // suốt lúc hộp thoại mở. Dừng hẳn → hộp thoại mở xong là TĨNH (0 khung nền).
  bool _covered = false;
  double _t = 0; // giây
  double _loopSeconds = 2.4; // cập nhật theo độ dài thật của file Lottie

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (widget.animate) _start();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // ModalRoute.of đăng ký phụ thuộc: tự gọi lại khi isCurrent đổi (đẩy/đóng route).
    final route = ModalRoute.of(context);
    _covered = route != null && !route.isCurrent;
  }

  @override
  void didUpdateWidget(IdleMascot old) {
    super.didUpdateWidget(old);
    if (widget.animate != old.animate) {
      if (widget.animate) {
        _start();
      } else {
        _stop();
        _t = 0;
        _c.reset();
      }
    }
  }

  void _start() {
    // Nhịp chung (30Hz; 15Hz ở mức Thấp; không tick khi mức Tắt hoặc app ra nền).
    _unsub ??= AmbientTicker.instance.subscribe((dt) {
      if (_covered || widget.pauseWhile?.isAnimating == true) return; // không đổi giá trị → không lên lịch khung nào
      _t += dt;
      _c.value = (_t % _loopSeconds) / _loopSeconds;
    });
  }

  void _stop() {
    _unsub?.call();
    _unsub = null;
  }

  // Ra nền thì dừng hẳn (không đốt pin vô ích); quay lại thì chạy tiếp.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!widget.animate) return;
    state == AppLifecycleState.resumed ? _start() : _stop();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _stop();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lottie = Lottie.asset(
      widget.asset,
      controller: _c,
      fit: BoxFit.contain,
      // Lottie vector (nhiều lớp) tốn ~5ms raster MỖI khung trên Android tầm trung — đo
      // bằng cách cắt từng khối: bỏ nó thì mở/đóng hộp thoại rớt khung 100 → 5/220.
      // Cache từng khung thành ảnh (vẽ một texture) giữ nguyên animation mà gần như
      // hết chi phí (9.5 vs 8.8ms khi bỏ hẳn). 24fps ⇒ ~58 khung × (72dp·dpr)² ≈ 7MB.
      renderCache: RenderCache.raster,
      frameRate: const FrameRate(24),
      onLoaded: (composition) =>
          _loopSeconds = composition.duration.inMilliseconds / 1000.0,
      errorBuilder: (context, error, stackTrace) => Center(
        child: Text(widget.emoji, style: TextStyle(fontSize: widget.size * 0.7)),
      ),
    );
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, child) {
          // Tam giác 0→1→0 theo chu kỳ nhún, làm mượt bằng easeInOut.
          final u = (_t / _bobSeconds) % 2;
          final bob = Curves.easeInOut.transform(u <= 1 ? u : 2 - u);
          return Transform.translate(
            offset: Offset(0, -_bobPixels * bob),
            child: child,
          );
        },
        child: lottie,
      ),
    );
  }
}
