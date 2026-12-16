import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';

/// Reusable modal dialog following Forui v0.28 [FDialog] composition.
class AppDialog extends StatelessWidget {
  const AppDialog({
    super.key,
    required this.title,
    required this.body,
    required this.actions,
    this.style = const .context(),
    this.animation,
  });

  final Widget title;
  final Widget body;
  final List<Widget> actions;
  final FDialogStyleDelta style;
  final Animation<double>? animation;

  @override
  Widget build(BuildContext context) => FDialog(
    style: style,
    animation: animation,
    builder: (context, dialogStyle) => Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: .stretch,
        mainAxisSize: .min,
        spacing: 12,
        children: [
          DefaultTextStyle.merge(
            style: dialogStyle.titleTextStyle,
            child: title,
          ),
          DefaultTextStyle.merge(
            style: dialogStyle.bodyTextStyle,
            child: body,
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: .end,
            spacing: 8,
            children: actions,
          ),
        ],
      ),
    ),
  );
}

Future<bool> showAppConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  String confirmLabel = 'Ya, Lanjutkan',
  String cancelLabel = 'Batal',
  bool destructive = false,
}) async {
  final result = await showFDialog<bool>(
    context: context,
    builder: (context, style, animation) => AppDialog(
      style: style,
      animation: animation,
      title: Text(title),
      body: Text(message),
      actions: [
        FButton(
          variant: .outline,
          size: .sm,
          mainAxisSize: .min,
          onPress: () => Navigator.of(context).pop(false),
          child: Text(cancelLabel),
        ),
        FButton(
          variant: destructive ? .destructive : .primary,
          size: .sm,
          mainAxisSize: .min,
          onPress: () => Navigator.of(context).pop(true),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return result ?? false;
}
