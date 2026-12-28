import 'package:flutter/material.dart';

/// Thẻ "đất sét" (claymorphism): bo tròn dày, bóng kép (bóng tối dưới + highlight
/// sáng trên) tạo cảm giác mềm, phồng — phong cách casual game.
class ClayCard extends StatelessWidget {
  const ClayCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(12),
    this.radius = 20,
    this.flatShadow = false,
    this.color,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final bool flatShadow;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final base = color ?? theme.colorScheme.surface;
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: base,
        borderRadius: BorderRadius.circular(radius),
        // MỘT bóng mềm (trước: 2 bóng blur 14 + 8 — highlight trắng phía trên bị bỏ).
        // Mỗi bóng blur là một lần làm mờ trên GPU mỗi khung; đo trên Android thật
        // thì bóng đổ là thủ phạm chính của rớt khung khi chạm cốc.
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: dark ? 0.35 : 0.12),
            blurRadius: flatShadow ? 0 : 10,
            offset: Offset(0, flatShadow ? 2 : 5),
          ),
        ],
      ),
      child: child,
    );
  }
}

/// Ô mềm nhẹ cho các dòng trong dialog (mục shop, thành tựu...): nền tô + bo
/// tròn + bóng rất nhẹ. Nhẹ hơn [ClayCard] để không nặng nề trong dialog.
class ClayTile extends StatelessWidget {
  const ClayTile({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    this.margin = const EdgeInsets.symmetric(vertical: 4),
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;

  /// Có thì cả ô bấm được (vd mở hồ sơ người chơi); không có thì y như cũ.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tile = Container(
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
    if (onTap == null) return tile;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: tile,
    );
  }
}

/// Chip "đất sét" nhỏ gọn — dùng cho số Kim Cương/Xu ở đầu trang.
class ClayChip extends StatelessWidget {
  const ClayChip({
    super.key,
    required this.child,
    this.color,
    this.subtle = false,
    this.padding = const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
  });

  final Widget child;
  final Color? color;
  final bool subtle;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? theme.colorScheme.surface.withValues(alpha: subtle ? 0.62 : 0.9),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: subtle ? 0.06 : 0.12),
            blurRadius: subtle ? 0 : 8,
            offset: Offset(0, subtle ? 1 : 3),
          ),
        ],
      ),
      child: child,
    );
  }
}
