import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../core/router/app_routes.dart';
import '../../../core/app_card.dart';
import '../../../core/app_icon.dart';
import '../../../core/app_shell.dart';
import '../../../core/confirm_dialog.dart';
import '../../../core/responsive.dart';
import '../../auth/view_models/auth_view_model.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key, required this.authViewModel});

  final AuthViewModel authViewModel;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: authViewModel,
    builder: (context, _) {
      final user = authViewModel.user;

      return FScaffold(
        childPad: false,
        header: const AppPageHeader(title: Text('Profil Akun')),
        child: SingleChildScrollView(
          padding: AppResponsive.pagePadding(context),
          child: AppResponsiveContainer(
            maxWidth: 720,
            child: Column(
              crossAxisAlignment: .stretch,
              spacing: 16,
              children: [
                AppCard(
                  title: Row(
                    spacing: 12,
                    children: [
                      FAvatar.raw(
                        child: AppIcon(
                          HugeIcons.strokeRoundedUser,
                          size: 20,
                          color: context.theme.colors.mutedForeground,
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: .start,
                          spacing: 2,
                          children: [
                            Text(user?.name ?? 'Pengguna'),
                            Text(
                              user?.email ?? '-',
                              style: context.theme.typography.body.xs.copyWith(
                                color: context.theme.colors.mutedForeground,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: .start,
                    spacing: 12,
                    children: [
                      const FDivider(style: .delta(padding: .value(.zero))),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          for (final role in user?.roles ?? const <String>[])
                            FBadge(child: Text(role)),
                          if (user?.cabang != null)
                            FBadge(
                              variant: .secondary,
                              child: Text('Cabang: ${user!.cabang!.nama}'),
                            ),
                          if (user?.gudang != null)
                            FBadge(
                              variant: .outline,
                              child: Text('Gudang: ${user!.gudang!.nama}'),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),

                FTileGroup(
                  label: const Text('Akses Cepat'),
                  children: [
                    .tile(
                      prefix: const AppIcon(HugeIcons.strokeRoundedPrinter),
                      title: const Text('Pengaturan Printer Struk'),
                      subtitle: const Text(
                        'Atur Bluetooth dan kertas 58 mm / 80 mm',
                      ),
                      suffix: const AppIcon(
                        HugeIcons.strokeRoundedArrowRight01,
                      ),
                      onPress: () => context.go(AppRoutes.printerSettings),
                    ),
                    .tile(
                      prefix: const AppIcon(
                        HugeIcons.strokeRoundedShoppingBag01,
                      ),
                      title: const Text('Katalog Produk Konsumen'),
                      suffix: const AppIcon(
                        HugeIcons.strokeRoundedArrowRight01,
                      ),
                      onPress: () => context.push(AppRoutes.katalog),
                    ),
                  ],
                ),

                const FDivider(),

                FButton(
                  variant: .destructive,
                  prefix: const AppIcon(HugeIcons.strokeRoundedLogout01),
                  onPress: () async {
                    final ok = await showAppConfirmDialog(
                      context,
                      title: 'Keluar dari Akun?',
                      message: 'Anda yakin ingin keluar dari aplikasi?',
                      confirmLabel: 'Keluar',
                      destructive: true,
                    );
                    if (ok) {
                      await authViewModel.logout();
                    }
                  },
                  child: const Text('Keluar'),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
