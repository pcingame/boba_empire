import 'dart:async';
import 'dart:math' as math;

import 'package:clock/clock.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import 'ambient_ticker.dart';
import 'anim_assets.dart';
import 'effects_quality.dart';
import 'motion.dart' show reduceMotion;
import 'one_shot_lottie.dart' show effectCenterOf;

/// Test đặt để lượt khách (và việc có bong bóng boa) xác định; app thật để null.
math.Random? debugWalkerRandom;

/// Một nhân vật khách: file Lottie + cách đặt vào cảnh + (tuỳ chọn) các bộ màu đổi qua delegate.
class WalkerSpec {
  const WalkerSpec(
    this.asset, {
    required this.canvasFrac,
    required this.feetFromBottom,
    this.palettes = const [null],
    this.hidePaths = const [],
    this.facesRight = true,
  });

  final String asset;

  /// Chiều cao khung Lottie so với chiều cao cảnh (nhân vật cao ~90–100% khung).
  final double canvasFrac;

  /// Khoảng cách từ chân nhân vật tới đáy khung Lottie, tính theo chiều cao khung (đo từ ảnh dựng
  /// thật; mỗi file một khác vì khung vẽ chừa lề khác nhau).
  final double feetFromBottom;

  /// Bộ màu (màu chính, màu phụ); null = màu gốc. Chỉ nhân vật có layer đặt tên rõ mới đổi được.
  final List<(Color, Color)?> palettes;

  /// Đường dẫn (KeyPath) tới layer vẽ sẵn "mặt đất"/bóng trong file: ẩn đi vì cảnh đã có nền riêng.
  final List<List<String>> hidePaths;

  /// Hướng đi gốc của hoạt ảnh trong file (false = đi sang trái); dùng để lật cho đúng chiều đi.
  final bool facesRight;
}

/// Các kiểu khách. Thứ tự = chỉ số `WalkerScript.spec`.
const walkerSpecs = <WalkerSpec>[
  // Cô gái đeo kính, váy đổi được 4 màu.
  WalkerSpec(
    AnimAssets.customerWalking,
    canvasFrac: 0.40,
    feetFromBottom: 0.19,
    hidePaths: [
      ['Shape Layer 1', '**'] // layer gốc (không phải layer cùng tên lồng bên trong)
    ],
    palettes: [
      null,
      (Color(0xFF2FA8A0), Color(0xFF1E7C76)), // xanh ngọc
      (Color(0xFFE8A93A), Color(0xFFB27818)), // vàng nghệ
      (Color(0xFF8E6BC7), Color(0xFF65459E)), // tím
    ],
  ),
  // Người dắt chó (hình PNG ghép, rộng hơn nên thấp hơn một chút).
  // Hoạt ảnh gốc đi sang TRÁI (chó dẫn đầu); có bóng elip ở chân (layer "Layer 1") cần ẩn.
  WalkerSpec(
    AnimAssets.customerWalking2,
    canvasFrac: 0.38,
    feetFromBottom: 0.16,
    facesRight: false,
    hidePaths: [
      ['**', 'Layer 1'] // layer ảnh PNG (989×59) là bóng elip
    ],
  ),
  // Doanh nhân xách cặp.
  WalkerSpec(AnimAssets.customerWalking3, canvasFrac: 0.33, feetFromBottom: 0.195),
];

/// Delegate Lottie cho [spec] với bộ màu [palette]: ẩn layer mặt đất/bóng, đổi màu nếu có.
LottieDelegates walkerDelegates(WalkerSpec spec, int palette) {
  final p = spec.palettes[palette];
  return LottieDelegates(values: [
    for (final path in spec.hidePaths) ...[
      // Layer hình vẽ (fill/stroke) VÀ layer ảnh PNG (chỉ có độ mờ của chính layer).
      ValueDelegate.opacity(path, value: 0),
      ValueDelegate.transformOpacity(
          path.last == '**' ? path.sublist(0, path.length - 1) : path,
          value: 0),
    ],
    if (p != null) ...[
      ValueDelegate.color(['**', 'Cloth', '**'], value: p.$1),
      ValueDelegate.color(['**', 'right Hand', '**'], value: p.$1),
      ValueDelegate.color(['**', 'Left Hand', '**'], value: p.$2),
      for (final f in ['Right Foot', 'Right Foot 2', 'Right Foot 3'])
        ValueDelegate.color(['**', f, '**'], value: p.$2),
    ],
  ]);
}


/// Chân khách đứng ở đâu so với đáy cảnh (đơn vị dp), để chân đặt ĐÚNG trên dải "mặt đất" thay vì
/// lơ lửng trên thân xe. Ảnh cảnh 2:1 vẽ `fitWidth` rồi phóng [zoom] neo đáy; dải đất cao ~18.3% ảnh
/// (20.2% ở giai đoạn 10 — đồng cỏ); chân đứng ở 40% chiều dày dải tính từ đáy (trước bánh xe).
double walkerFeetFromBottom(int stage, double sceneWidth, double zoom) {
  final band = (stage == 10 ? 0.202 : 0.183) * 0.5 * zoom * sceneWidth;
  return band * 0.4;
}

/// Giai đoạn có khách đi qua: quán/chuỗi cửa hàng (1..12). Các giai đoạn sau (quốc gia, hành
/// tinh…) không hợp với khách đi bộ ngoài phố.
bool stageHasWalkers(int stage) => stage >= 1 && stage <= 12;

/// Lịch khách độc lập với đồ họa. Mỗi pha là chờ hoặc ghé quán.
class WalkerScript {
  WalkerScript(this.random) {
    duration = _seconds(2, 5);
  }

  final math.Random random;
  late Duration duration;
  bool walking = false;
  int _walks = 0;

  Duration _seconds(double min, double max) =>
      Duration(milliseconds: ((min + random.nextDouble() * (max - min)) * 1000).round());

  /// +1 đi từ trái sang phải, −1 ngược lại.
  int dir = 1;
  int palette = 0;

  /// Chỉ số trong [walkerSpecs] của lượt hiện tại (không lặp lại kiểu vừa đi).
  int spec = 0;

  /// Hệ số cỡ nhân vật (0.9..1.1).
  double scale = 1;

  void advance() {
    walking = !walking;
    if (!walking) {
      duration = _seconds(12, 26); // Khoảng chờ của mức Vừa trước đây.
      return;
    }
    duration = _seconds(6.5, 9);
    dir = random.nextBool() ? 1 : -1;
    var next = random.nextInt(walkerSpecs.length);
    if (walkerSpecs.length > 1 && next == spec && _walks > 0) next = (next + 1) % walkerSpecs.length;
    spec = next;
    _walks++;
    palette = random.nextInt(walkerSpecs[spec].palettes.length);
    scale = 0.9 + random.nextDouble() * 0.2;
  }
}

/// Khách động ở Vừa/Cao. Thấp, Tắt và giảm chuyển động giữ bong bóng tĩnh.
/// Hộp thoại và ứng dụng ra nền tạm dừng cả lịch lẫn chuyển động.
class StageWalkers extends StatefulWidget {
  const StageWalkers({
    super.key,
    required this.stage,
    this.sceneZoom = 1.5,
    this.canTip,
    this.onTip,
    this.canOrder,
    this.onOrder,
    this.random,
  });

  final int stage;

  /// Hệ số phóng của ảnh cảnh (khớp `_sceneZoom` ở màn chính) — để đặt chân khách lên dải đất.
  final double sceneZoom;

  /// Có cho khách lượt này mang bong bóng boa không (hỏi lúc khách bắt đầu đi; null = không bao giờ).
  final bool Function()? canTip;

  /// Người chơi bấm bong bóng boa; [center] là toạ độ toàn cục của bong bóng (để phát hiệu ứng).
  final void Function(Offset center)? onTip;

  /// Khách lượt này có gọi món không (bong bóng ly trà; chỉ khi không mang boa). Null = không bao giờ.
  final bool Function()? canOrder;

  /// Người chơi bấm bong bóng gọi món → vào Pha theo đơn.
  final VoidCallback? onOrder;

  /// Chỉ cho test.
  final math.Random? random;

  @override
  State<StageWalkers> createState() => _StageWalkersState();
}

class _StageWalkersState extends State<StageWalkers> with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  // Controller KHÔNG có ticker chạy: giá trị do nhịp chung đặt (giống IdleMascot).
  late final AnimationController _c = AnimationController(vsync: this);
  final _tick = ValueNotifier<int>(0); // đổi mỗi nhịp để dựng lại vị trí
  late final WalkerScript _script;
  VoidCallback? _unsub;
  final _elapsed = clock.stopwatch();
  Timer? _phaseTimer;
  bool _covered = false;
  bool _resumed = true;
  bool _disableAnimations = false;
  bool _tipOffered = false; // lượt hiện tại có bong bóng boa chưa bị bấm
  bool _orderOffered = false; // lượt hiện tại có bong bóng gọi món
  double get _cycle => _elapsed.elapsedMilliseconds / 1000;
  double _loopSeconds = 1.0;

  @override
  void initState() {
    super.initState();
    _script = WalkerScript(widget.random ?? debugWalkerRandom ?? math.Random());
    WidgetsBinding.instance.addObserver(this);
    final state = WidgetsBinding.instance.lifecycleState;
    _resumed = state == null || state == AppLifecycleState.resumed;
    EffectsController.instance.quality.addListener(_onQuality);
  }

  bool get _animated => !_disableAnimations && !reduceMotion &&
      EffectsController.instance.quality.value != EffectsQuality.low;

  void _onQuality() => setState(_sync);

  @override
  void didUpdateWidget(StageWalkers old) {
    super.didUpdateWidget(old);
    if (old.stage != widget.stage) _sync();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _resumed = state == AppLifecycleState.resumed;
    _sync();
  }

  void _sync() {
    final active = stageHasWalkers(widget.stage) && _resumed && !_covered;
    // Một timer cho mỗi lần đến/rời quán. Đổi đồ họa không tạo lại lượt.
    if (active) {
      _elapsed.start();
      _phaseTimer ??= Timer(_script.duration - _elapsed.elapsed, _advance);
    } else {
      _phaseTimer?.cancel();
      _phaseTimer = null;
      _elapsed.stop();
    }
    if (active && _script.walking && _animated) {
      _unsub ??= AmbientTicker.instance.subscribe(_onTick);
    } else {
      _unsub?.call();
      _unsub = null;
    }
  }

  void _advance() {
    _phaseTimer = null;
    _elapsed.reset();
    _script.advance();
    _tipOffered = _script.walking && (widget.canTip?.call() ?? false) && _script.random.nextDouble() < 0.7;
    _orderOffered = _script.walking && !_tipOffered &&
        (widget.canOrder?.call() ?? false) && _script.random.nextDouble() < 0.4;
    setState(_sync);
  }

  void _onTick(double _) {
    _c.value = (_cycle % _loopSeconds) / _loopSeconds;
    _tick.value++;
  }

  void _onOrderTap() {
    if (!_orderOffered) return;
    setState(() => _orderOffered = false);
    widget.onOrder?.call();
  }

  final _bubbleKey = GlobalKey();

  void _onTipTap() {
    if (!_tipOffered) return;
    final center = _bubbleKey.currentContext == null ? null : effectCenterOf(_bubbleKey.currentContext!);
    setState(() => _tipOffered = false);
    widget.onTip?.call(center ?? Offset.zero);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    _covered = route != null && !route.isCurrent;
    _disableAnimations = MediaQuery.disableAnimationsOf(context);
    _sync();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _phaseTimer?.cancel();
    EffectsController.instance.quality.removeListener(_onQuality);
    _unsub?.call();
    _c.dispose();
    _tick.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!stageHasWalkers(widget.stage) || !_script.walking) return const SizedBox.shrink();
    final bubble = _tipOffered
        ? _TipBubble(key: _bubbleKey, onTap: _onTipTap)
        : _orderOffered ? _OrderBubble(onTap: _onOrderTap) : null;
    if (!_animated) {
      if (bubble == null) return const SizedBox.shrink();
      return Align(
        alignment: Alignment.topLeft,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            const IgnorePointer(child: Icon(Icons.person_rounded, size: 26, color: Color(0xFF70452F))),
            bubble,
          ]),
        ),
      );
    }
    return LayoutBuilder(builder: (context, box) {
          // Nhân vật chiếm ~90% chiều cao khung Lottie, đứng giữa khung: khung = chiều cao mong muốn.
          final spec = walkerSpecs[_script.spec];
          final canvas = box.maxHeight * spec.canvasFrac * _script.scale;
          final bottom = walkerFeetFromBottom(widget.stage, box.maxWidth, widget.sceneZoom) -
              canvas * spec.feetFromBottom;
          final lottie = Lottie.asset(
            spec.asset,
            key: ValueKey((_script.spec, _script.palette)),
            controller: _c,
            width: canvas,
            height: canvas,
            fit: BoxFit.contain,
            // Cache lệnh vẽ (nhẹ bộ nhớ), KHÔNG cache ảnh: khung 1080px × 24 khung sẽ ngốn hàng chục MB.
            renderCache: RenderCache.drawingCommands,
            frameRate: const FrameRate(20),
            delegates: walkerDelegates(spec, _script.palette),
            onLoaded: (comp) => _loopSeconds = comp.duration.inMilliseconds / 1000.0,
            errorBuilder: (_, _, _) => const SizedBox.shrink(),
          );
          return AnimatedBuilder(
            animation: _tick,
            builder: (context, child) {
              final p = (_elapsed.elapsedMilliseconds / _script.duration.inMilliseconds).clamp(0.0, 1.0);
              final from = _script.dir == 1 ? -0.12 : 1.12;
              final to = _script.dir == 1 ? 1.12 : -0.12;
              final cx = (from + (to - from) * p) * box.maxWidth;
              return Stack(children: [
                Positioned(
                  left: cx - canvas / 2,
                  bottom: bottom,
                  child: IgnorePointer(child: RepaintBoundary(child: child!)),
                ),
                if (bubble != null)
                  Positioned(
                    // Vẫn bấm được cả khi khách vừa bước vào hoặc sắp đi khỏi.
                    left: (cx - _tipBubbleSize / 2).clamp(0.0, math.max(0.0, box.maxWidth - _tipBubbleSize)),
                    bottom: (bottom + canvas * 0.93 + 3 * math.sin(_cycle * 5))
                        .clamp(0.0, math.max(0.0, box.maxHeight - _tipBubbleSize)),
                    child: bubble,
                  ),
              ]);
            },
            child: Transform.flip(flipX: (_script.dir == 1) != spec.facesRight, child: lottie),
          );
        });
  }
}

const _tipBubbleSize = 44.0; // vùng chạm tối thiểu cho ngón tay

/// Bong bóng gọi món trên đầu khách: ly trà trong khung trắng.
class _OrderBubble extends StatelessWidget {
  const _OrderBubble({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      key: const Key('walker-order'),
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: _tipBubbleSize,
        height: _tipBubbleSize,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          border: Border.all(color: const Color(0xFFA06A45), width: 3),
          boxShadow: const [BoxShadow(color: Color(0x55000000), blurRadius: 6, offset: Offset(0, 2))],
        ),
        child: const Text('🧋', style: TextStyle(fontSize: 22)),
      ),
    );
  }
}

/// Bong bóng boa trên đầu khách: đồng xu vàng viền trắng.
class _TipBubble extends StatelessWidget {
  const _TipBubble({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      key: const Key('walker-tip'),
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: _tipBubbleSize,
        height: _tipBubbleSize,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFFFFC107),
          border: Border.all(color: Colors.white, width: 3),
          boxShadow: const [BoxShadow(color: Color(0x55000000), blurRadius: 6, offset: Offset(0, 2))],
        ),
        child: const Icon(Icons.attach_money_rounded, color: Colors.white, size: 26),
      ),
    );
  }
}
