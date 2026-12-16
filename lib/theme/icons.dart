part of 'theme.dart';

/// Forui [FIcon] adapter for [HugeIcon] following Forui's Customizing Icons guide.
///
/// Leaves `size` and `color` unset so every Forui widget's ambient [IconTheme]
/// controls icon sizing, color, and disabled opacity automatically.
class HugeFIcon implements FIcon {
  const HugeFIcon(this.icon, {this.strokeWidth});

  final List<List<dynamic>> icon;
  final double? strokeWidth;

  @override
  Widget call(BuildContext _, {String? semanticsLabel}) => HugeIcon(
    icon: icon,
    size: null,
    strokeWidth: strokeWidth,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HugeFIcon &&
          icon == other.icon &&
          strokeWidth == other.strokeWidth;

  @override
  int get hashCode => Object.hash(icon, strokeWidth);
}

/// Theme icon tokens mapped to HugeIcons (`stroke-rounded`).
FIcons _icons() => const FIcons(
  arrowLeft: HugeFIcon(HugeIcons.strokeRoundedArrowLeft02),
  calendar: HugeFIcon(HugeIcons.strokeRoundedCalendar01),
  check: HugeFIcon(HugeIcons.strokeRoundedTick01),
  chevronDown: HugeFIcon(HugeIcons.strokeRoundedArrowDown01),
  chevronLeft: HugeFIcon(HugeIcons.strokeRoundedArrowLeft01),
  chevronRight: HugeFIcon(HugeIcons.strokeRoundedArrowRight01),
  chevronUp: HugeFIcon(HugeIcons.strokeRoundedArrowUp01),
  chevronsUpDown: HugeFIcon(HugeIcons.strokeRoundedArrowUpDown),
  circleAlert: HugeFIcon(HugeIcons.strokeRoundedAlertCircle),
  clock4: HugeFIcon(HugeIcons.strokeRoundedClock01),
  ellipsis: HugeFIcon(HugeIcons.strokeRoundedMoreHorizontal),
  error: HugeFIcon(HugeIcons.strokeRoundedAlertCircle),
  eye: HugeFIcon(HugeIcons.strokeRoundedView),
  eyeClosed: HugeFIcon(HugeIcons.strokeRoundedViewOff),
  gripHorizontal: HugeFIcon(HugeIcons.strokeRoundedDragDropHorizontal),
  gripVertical: HugeFIcon(HugeIcons.strokeRoundedDragDropVertical),
  loader: HugeFIcon(HugeIcons.strokeRoundedLoading01),
  loaderCircle: HugeFIcon(HugeIcons.strokeRoundedLoading02),
  loaderPinwheel: HugeFIcon(HugeIcons.strokeRoundedLoading03),
  search: HugeFIcon(HugeIcons.strokeRoundedSearch01),
  userRound: HugeFIcon(HugeIcons.strokeRoundedUser),
  x: HugeFIcon(HugeIcons.strokeRoundedCancel01),
);
