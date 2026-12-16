import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:hugeicons/hugeicons.dart';

import 'app_icon.dart';

/// Reusable Edit / Delete action menu built with Forui [FPopoverMenu].
class AppActionMenu extends StatelessWidget {
  const AppActionMenu({
    super.key,
    this.onEdit,
    this.onDelete,
    this.editLabel = 'Ubah',
    this.deleteLabel = 'Hapus',
  });

  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final String editLabel;
  final String deleteLabel;

  @override
  Widget build(BuildContext context) => FPopoverMenu(
    menuAnchor: .topRight,
    childAnchor: .bottomRight,
    menuBuilder: (context, controller, _) => [
      .group(
        children: [
          if (onEdit != null)
            .item(
              prefix: const AppIcon(HugeIcons.strokeRoundedPencilEdit01),
              title: Text(editLabel),
              onPress: () {
                controller.hide();
                onEdit!();
              },
            ),
          if (onDelete != null)
            .item(
              prefix: AppIcon(
                HugeIcons.strokeRoundedDelete01,
                color: context.theme.colors.destructive,
              ),
              title: Text(
                deleteLabel,
                style: context.theme.typography.body.sm.copyWith(
                  color: context.theme.colors.destructive,
                ),
              ),
              onPress: () {
                controller.hide();
                onDelete!();
              },
            ),
        ],
      ),
    ],
    builder: (_, controller, _) => FButton.icon(
      variant: .ghost,
      size: .sm,
      onPress: controller.toggle,
      child: const AppIcon(HugeIcons.strokeRoundedMoreHorizontal),
    ),
  );
}
