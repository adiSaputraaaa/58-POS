import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';

import 'refresh_and_skeleton.dart';

/// Responsive helpers built strictly on Forui's [FBreakpoints] (`context.theme.breakpoints`).
///
/// Breakpoints (logical pixels):
/// - `sm`: 640 (mobile -> tablet)
/// - `md`: 768 (tablet)
/// - `lg`: 1024 (desktop / persistent sidebar)
/// - `xl`: 1280 (wide desktop)
/// - `xl2`: 1536
class AppResponsive {
  const AppResponsive._();

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < context.theme.breakpoints.sm;

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final bp = context.theme.breakpoints;
    return width >= bp.sm && width < bp.lg;
  }

  /// Landscape tablet (`width >= md` and `landscape` orientation).
  static bool isLandscapeTablet(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final bp = context.theme.breakpoints;
    return size.width > size.height &&
        size.width >= bp.md &&
        size.width < bp.lg;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= context.theme.breakpoints.lg;

  /// Persistent sidebar is shown on desktop (`>= lg`) and landscape tablets (`>= md` landscape).
  static bool hasPersistentSidebar(BuildContext context) =>
      isDesktop(context) || isLandscapeTablet(context);

  static EdgeInsets pagePadding(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final bp = context.theme.breakpoints;
    return switch (width) {
      _ when width < bp.sm => const EdgeInsets.all(16),
      _ when width < bp.lg => const EdgeInsets.all(20),
      _ => const EdgeInsets.all(24),
    };
  }

  static int gridColumns(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final bp = context.theme.breakpoints;
    return switch (width) {
      _ when width < bp.sm => 1,
      _ when width < bp.xl => 2,
      _ => 3,
    };
  }
}

/// Centers content with a comfortable reading max-width on tablet & desktop.
class AppResponsiveContainer extends StatelessWidget {
  const AppResponsiveContainer({
    super.key,
    required this.child,
    this.maxWidth = 960,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: child,
    ),
  );
}

/// Responsive multi-column card list that avoids fixed-height overflow
/// and optionally supports infinite scroll pagination.
///
/// Renders 1 column on mobile (`< sm`), 2 columns on tablet/desktop (`sm..xl`),
/// and 3 columns on wide desktop (`>= xl`).
class AppResponsiveCardList extends StatelessWidget {
  const AppResponsiveCardList({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.padding,
    this.spacing = 12,
    this.physics,
    this.hasMore = false,
    this.isLoadingMore = false,
    this.onLoadMore,
  });

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final EdgeInsetsGeometry? padding;
  final double spacing;
  final ScrollPhysics? physics;
  final bool hasMore;
  final bool isLoadingMore;
  final VoidCallback? onLoadMore;

  @override
  Widget build(BuildContext context) {
    final columns = AppResponsive.gridColumns(context);
    final effectivePadding = padding ?? AppResponsive.pagePadding(context);
    final effectivePhysics = physics ?? const AlwaysScrollableScrollPhysics();
    final showFooter =
        onLoadMore != null && itemCount > 0 && (isLoadingMore || !hasMore);

    Widget list;
    if (columns <= 1) {
      list = ListView.separated(
        physics: effectivePhysics,
        padding: effectivePadding,
        itemCount: itemCount + (showFooter ? 1 : 0),
        separatorBuilder: (_, _) => SizedBox(height: spacing),
        itemBuilder: (context, index) {
          if (showFooter && index == itemCount) {
            return AppLoadMoreFooter(
              isLoadingMore: isLoadingMore,
              hasMore: hasMore,
            );
          }
          return itemBuilder(context, index);
        },
      );
    } else {
      final rowCount = (itemCount + columns - 1) ~/ columns;
      list = ListView.separated(
        physics: effectivePhysics,
        padding: effectivePadding,
        itemCount: rowCount + (showFooter ? 1 : 0),
        separatorBuilder: (_, _) => SizedBox(height: spacing),
        itemBuilder: (context, rowIndex) {
          if (showFooter && rowIndex == rowCount) {
            return AppLoadMoreFooter(
              isLoadingMore: isLoadingMore,
              hasMore: hasMore,
            );
          }
          final start = rowIndex * columns;
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: spacing,
            children: [
              for (var col = 0; col < columns; col++)
                Expanded(
                  child: start + col < itemCount
                      ? itemBuilder(context, start + col)
                      : const SizedBox.shrink(),
                ),
            ],
          );
        },
      );
    }

    if (onLoadMore == null) {
      return list;
    }

    return AppInfiniteScrollWrapper(
      hasMore: hasMore,
      isLoadingMore: isLoadingMore,
      onLoadMore: onLoadMore!,
      child: list,
    );
  }
}
