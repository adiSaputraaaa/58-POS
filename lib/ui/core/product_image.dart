import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../core/config/api_config.dart';
import 'app_icon.dart';

/// Reusable product thumbnail using Forui theme tokens and HugeIcons fallback.
///
/// Pass [size] for a fixed square thumbnail, or `size: null` to fill a parent
/// container (e.g. `AspectRatio(aspectRatio: 1)` in a product grid).
class AppProductImage extends StatelessWidget {
  const AppProductImage({
    super.key,
    this.gambarUrl,
    this.gambar,
    this.size = 64,
  });

  final String? gambarUrl;
  final String? gambar;
  final double? size;

  @override
  Widget build(BuildContext context) {
    final resolvedUrl = ApiConfig.resolveImageUrl(
      gambarUrl: gambarUrl,
      gambar: gambar,
    );
    final colors = context.theme.colors;
    final radius = context.theme.style.borderRadius.md;
    final iconSize = size != null ? size! * 0.42 : 28.0;

    Widget placeholder() => DecoratedBox(
      decoration: BoxDecoration(
        color: colors.muted,
        borderRadius: radius,
        border: Border.all(color: colors.border),
      ),
      child: Center(
        child: AppIcon(
          HugeIcons.strokeRoundedImage01,
          size: iconSize,
          color: colors.mutedForeground,
        ),
      ),
    );

    Widget wrapSize(Widget child) => size != null
        ? SizedBox.square(dimension: size, child: child)
        : SizedBox.expand(child: child);

    if (resolvedUrl == null) {
      return wrapSize(placeholder());
    }

    return wrapSize(
      ClipRRect(
        borderRadius: radius,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colors.muted,
            borderRadius: radius,
          ),
          child: Image.network(
            resolvedUrl,
            width: size ?? double.infinity,
            height: size ?? double.infinity,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) {
                return child;
              }
              return const Center(child: FCircularProgress.loader());
            },
            errorBuilder: (_, _, _) => placeholder(),
          ),
        ),
      ),
    );
  }
}
