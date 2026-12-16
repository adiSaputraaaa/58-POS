import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:hugeicons/hugeicons.dart';

import 'app_icon.dart';

void showAppToast(
  BuildContext context, {
  required String title,
  String? description,
  bool isError = false,
}) {
  showFToast(
    context: context,
    alignment: .topCenter,
    icon: AppIcon(
      isError
          ? HugeIcons.strokeRoundedAlertCircle
          : HugeIcons.strokeRoundedCheckmarkCircle01,
    ),
    title: Text(title),
    description: description != null ? Text(description) : null,
  );
}

class AppLoadingState extends StatelessWidget {
  const AppLoadingState({super.key, this.message = 'Memuat data...'});

  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: Column(
      mainAxisSize: .min,
      spacing: 12,
      children: [
        const FCircularProgress(),
        Text(
          message,
          style: context.theme.typography.body.xs.copyWith(
            color: context.theme.colors.mutedForeground,
          ),
        ),
      ],
    ),
  );
}

class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    super.key,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: .min,
        spacing: 12,
        children: [
          AppIcon(
            HugeIcons.strokeRoundedInbox,
            size: 40,
            color: context.theme.colors.mutedForeground,
          ),
          Text(
            title,
            style: context.theme.typography.body.sm.copyWith(
              fontWeight: FontWeight.w600,
              color: context.theme.colors.foreground,
            ),
            textAlign: TextAlign.center,
          ),
          if (subtitle != null)
            Text(
              subtitle!,
              style: context.theme.typography.body.xs.copyWith(
                color: context.theme.colors.mutedForeground,
              ),
              textAlign: TextAlign.center,
            ),
          if (actionLabel != null && onAction != null)
            FButton(
              variant: .outline,
              size: .sm,
              mainAxisSize: .min,
              onPress: onAction,
              child: Text(actionLabel!),
            ),
        ],
      ),
    ),
  );
}

class AppErrorState extends StatelessWidget {
  const AppErrorState({
    super.key,
    required this.message,
    this.onRetry,
  });

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: .min,
        spacing: 16,
        children: [
          FAlert(
            variant: .destructive,
            title: const Text('Terjadi Kesalahan'),
            subtitle: Text(message),
          ),
          if (onRetry != null)
            FButton(
              variant: .outline,
              size: .sm,
              mainAxisSize: .min,
              prefix: const AppIcon(HugeIcons.strokeRoundedRefresh),
              onPress: onRetry,
              child: const Text('Coba Lagi'),
            ),
        ],
      ),
    ),
  );
}
