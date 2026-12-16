import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';

/// Reusable card following Forui's official Card composition pattern using
/// [FCard] and [context.theme.cardStyle] without manual colors or fonts.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    this.title,
    this.subtitle,
    this.child,
  });

  final Widget? title;
  final Widget? subtitle;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final style = context.theme.cardStyle;
    return FCard(
      child: Padding(
        padding: style.padding,
        child: Column(
          crossAxisAlignment: .start,
          mainAxisSize: .min,
          children: [
            if (title != null)
              DefaultTextStyle.merge(
                style: style.titleTextStyle,
                child: title!,
              ),
            if (subtitle != null)
              Padding(
                padding: const EdgeInsets.only(top: 3),
                child: DefaultTextStyle.merge(
                  style: style.subtitleTextStyle,
                  child: subtitle!,
                ),
              ),
            if (child != null)
              Padding(
                padding: EdgeInsets.only(
                  top: (title != null || subtitle != null) ? 12 : 0,
                ),
                child: child,
              ),
          ],
        ),
      ),
    );
  }
}
