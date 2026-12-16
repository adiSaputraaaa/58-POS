import 'package:flutter/widgets.dart';
import 'package:hugeicons/hugeicons.dart';

/// Standard HugeIcons wrapper for Forui UI components.
///
/// Defaults [size] and [color] to `null` so icons automatically inherit
/// the ambient [IconTheme] set by Forui widgets (`FButton`, `FSidebarItem`,
/// `FHeaderAction`, `FTile`, etc.).
class AppIcon extends StatelessWidget {
  const AppIcon(
    this.icon, {
    super.key,
    this.size,
    this.color,
    this.strokeWidth,
  });

  final List<List<dynamic>> icon;
  final double? size;
  final Color? color;
  final double? strokeWidth;

  @override
  Widget build(BuildContext context) => HugeIcon(
    icon: icon,
    size: size,
    color: color,
    strokeWidth: strokeWidth,
  );
}
