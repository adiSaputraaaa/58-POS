import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../core/auth/rbac.dart';
import '../../core/router/app_routes.dart';
import '../features/auth/view_models/auth_view_model.dart';
import 'app_icon.dart';
import 'responsive.dart';

/// Inherited scope exposing sidebar controls to every page inside [AppShell].
class AppShellScope extends InheritedWidget {
  const AppShellScope({
    super.key,
    required this.hasPersistentSidebar,
    required this.isCollapsed,
    required this.openSidebar,
    required this.toggleCollapse,
    required super.child,
  });

  final bool hasPersistentSidebar;
  final bool isCollapsed;
  final VoidCallback openSidebar;
  final VoidCallback toggleCollapse;

  static AppShellScope? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppShellScope>();

  static void open(BuildContext context) => maybeOf(context)?.openSidebar();

  @override
  bool updateShouldNotify(AppShellScope oldWidget) =>
      hasPersistentSidebar != oldWidget.hasPersistentSidebar ||
      isCollapsed != oldWidget.isCollapsed;
}

/// Standard page header that adapts automatically across devices:
/// - Standalone pushed routes (`showBackButton: true`): Back button (`FHeader.nested`)
/// - Mobile / portrait tablet: Sidebar sheet trigger button (`FHeader.nested`)
/// - Landscape tablet / desktop: Collapse/expand sidebar toggle (`FHeader.nested`)
class AppPageHeader extends StatelessWidget {
  const AppPageHeader({
    super.key,
    required this.title,
    this.suffixes = const [],
    this.showBackButton = false,
  });

  final Widget title;
  final List<Widget> suffixes;
  final bool showBackButton;

  @override
  Widget build(BuildContext context) {
    final shell = AppShellScope.maybeOf(context);

    if (showBackButton) {
      return FHeader.nested(
        title: title,
        prefixes: [FHeaderAction.back(onPress: () => context.pop())],
        suffixes: suffixes,
      );
    }

    if (shell != null && !shell.hasPersistentSidebar) {
      return FHeader.nested(
        title: title,
        prefixes: [
          FHeaderAction(
            icon: const AppIcon(HugeIcons.strokeRoundedSidebarLeft),
            onPress: shell.openSidebar,
          ),
        ],
        suffixes: suffixes,
      );
    }

    if (shell != null && shell.hasPersistentSidebar) {
      return FHeader.nested(
        title: title,
        prefixes: [
          FHeaderAction(
            icon: AppIcon(
              shell.isCollapsed
                  ? HugeIcons.strokeRoundedPanelLeftOpen
                  : HugeIcons.strokeRoundedPanelLeftClose,
            ),
            onPress: shell.toggleCollapse,
          ),
        ],
        suffixes: suffixes,
      );
    }

    return FHeader(
      title: title,
      suffixes: suffixes,
    );
  }
}

class _NavItemSpec {
  const _NavItemSpec({
    required this.label,
    required this.route,
    required this.icon,
    this.push = false,
  });

  final String label;
  final String route;
  final List<List<dynamic>> icon;
  final bool push;
}

class _NavGroupSpec {
  const _NavGroupSpec({required this.label, required this.items});

  final String label;
  final List<_NavItemSpec> items;
}

/// Application shell using Forui's official [FSidebar] pattern:
/// - Persistent collapsible [FScaffold.sidebar] on desktop (`>= lg`) and
///   landscape tablet (`>= md` landscape), collapsing to an icon-only rail.
/// - Slide-out [showFSheet] with [FSidebar] on mobile & portrait tablet.
class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    required this.currentLocation,
    required this.authViewModel,
    required this.child,
  });

  final String currentLocation;
  final AuthViewModel authViewModel;
  final Widget child;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  bool _isCollapsed = false;

  void _toggleCollapse() {
    setState(() => _isCollapsed = !_isCollapsed);
  }

  void _openSidebarSheet(BuildContext context) {
    showFSheet<void>(
      context: context,
      side: .ltr,
      builder: (sheetContext) => DecoratedBox(
        decoration: BoxDecoration(color: context.theme.colors.background),
        child: _buildExpandedSidebar(
          context,
          sheetContext: sheetContext,
          isSheet: true,
        ),
      ),
    );
  }

  void _navigate(
    BuildContext rootContext,
    String route, {
    BuildContext? sheetContext,
    bool push = false,
  }) {
    if (sheetContext != null && sheetContext.mounted) {
      Navigator.of(sheetContext).pop();
    }
    if (push) {
      rootContext.push(route);
    } else if (widget.currentLocation != route) {
      rootContext.go(route);
    }
  }

  List<_NavGroupSpec> _buildNavGroups(RbacEvaluator rbac) {
    final canPelanggan =
        rbac.hasPermission(AppPermission.pelanggan) ||
        rbac.isKasir ||
        rbac.isSales;
    final canMutasi =
        rbac.hasAnyPermission([
          AppPermission.kirimBarang,
          AppPermission.terimaBarang,
          AppPermission.mutasiStok,
        ]) ||
        rbac.isAdmin ||
        rbac.isKasir;
    final canDriver =
        rbac.hasPermission(AppPermission.dataKirimanDriver) ||
        rbac.isDriver ||
        rbac.isAdmin;
    final canLaporan =
        rbac.hasAnyPermission([
          AppPermission.analisis,
          AppPermission.analisisLabaRugi,
          AppPermission.rekapanPenjualanCabang,
          AppPermission.rekapanPenjualanGudang,
          AppPermission.rekapanPenjualanSales,
        ]) ||
        rbac.isAdmin;

    final canSupplier =
        rbac.hasPermission(AppPermission.supplier) || rbac.isAdmin;
    final canRestock =
        rbac.hasPermission(AppPermission.restock) || rbac.isAdmin;
    final canCabang =
        rbac.hasPermission(AppPermission.masterCabang) || rbac.isAdmin;
    final canGudang =
        rbac.hasPermission(AppPermission.masterGudang) || rbac.isAdmin;
    final canUsers =
        rbac.isOwner || rbac.hasPermission(AppPermission.kelolaUser);

    final operasionalItems = <_NavItemSpec>[
      if (canPelanggan)
        const _NavItemSpec(
          label: 'Pelanggan',
          route: AppRoutes.pelanggans,
          icon: HugeIcons.strokeRoundedUserMultiple,
        ),
      if (canMutasi)
        const _NavItemSpec(
          label: 'Mutasi & Terima',
          route: AppRoutes.mutasiStok,
          icon: HugeIcons.strokeRoundedExchange01,
        ),
      if (canDriver)
        const _NavItemSpec(
          label: 'Kiriman Driver',
          route: AppRoutes.kirimanDriver,
          icon: HugeIcons.strokeRoundedTruck,
        ),
      if (canLaporan)
        const _NavItemSpec(
          label: 'Analisis & Laporan',
          route: AppRoutes.laporan,
          icon: HugeIcons.strokeRoundedAnalytics01,
        ),
    ];

    final masterItems = <_NavItemSpec>[
      if (canSupplier)
        const _NavItemSpec(
          label: 'Supplier',
          route: AppRoutes.suppliers,
          icon: HugeIcons.strokeRoundedFactory,
        ),
      if (canRestock)
        const _NavItemSpec(
          label: 'Riwayat Restock',
          route: AppRoutes.restocks,
          icon: HugeIcons.strokeRoundedPackageAdd,
        ),
      if (canCabang)
        const _NavItemSpec(
          label: 'Master Cabang',
          route: AppRoutes.cabangs,
          icon: HugeIcons.strokeRoundedBuilding01,
        ),
      if (canGudang)
        const _NavItemSpec(
          label: 'Master Gudang',
          route: AppRoutes.gudangs,
          icon: HugeIcons.strokeRoundedWarehouse,
        ),
      if (canUsers)
        const _NavItemSpec(
          label: 'Akun Pengguna',
          route: AppRoutes.users,
          icon: HugeIcons.strokeRoundedShield01,
        ),
    ];

    return [
      const _NavGroupSpec(
        label: 'Utama',
        items: [
          _NavItemSpec(
            label: 'Kasir',
            route: AppRoutes.kasir,
            icon: HugeIcons.strokeRoundedShoppingCart01,
          ),
          _NavItemSpec(
            label: 'Riwayat Penjualan',
            route: AppRoutes.penjualan,
            icon: HugeIcons.strokeRoundedInvoice01,
          ),
          _NavItemSpec(
            label: 'Produk',
            route: AppRoutes.produk,
            icon: HugeIcons.strokeRoundedPackage,
          ),
          _NavItemSpec(
            label: 'Katalog Konsumen',
            route: AppRoutes.katalog,
            icon: HugeIcons.strokeRoundedShoppingBag01,
            push: true,
          ),
        ],
      ),
      if (operasionalItems.isNotEmpty)
        _NavGroupSpec(label: 'Operasional', items: operasionalItems),
      if (masterItems.isNotEmpty)
        _NavGroupSpec(label: 'Master Data', items: masterItems),
      const _NavGroupSpec(
        label: 'Pengaturan',
        items: [
          _NavItemSpec(
            label: 'Printer Struk',
            route: AppRoutes.printerSettings,
            icon: HugeIcons.strokeRoundedPrinter,
          ),
          _NavItemSpec(
            label: 'Profil Akun',
            route: AppRoutes.profile,
            icon: HugeIcons.strokeRoundedUser,
          ),
        ],
      ),
    ];
  }

  /// Builds a sidebar header whose top padding, inner height, and bottom divider
  /// align pixel-for-pixel with [FHeader.nested] (`AppPageHeader`) across
  /// expanded, collapsed, and portrait sheet modes.
  Widget _buildSidebarHeader(
    BuildContext context, {
    required bool collapsed,
    String? locationSubtitle,
  }) {
    final headerPadding = context.theme.style.pagePadding.resolve(
      Directionality.of(context),
    );
    final isTouch = switch (defaultTargetPlatform) {
      TargetPlatform.android ||
      TargetPlatform.iOS ||
      TargetPlatform.fuchsia => true,
      TargetPlatform.linux ||
      TargetPlatform.macOS ||
      TargetPlatform.windows => false,
    };
    final innerHeight = isTouch ? 46.0 : 40.0;

    return SafeArea(
      bottom: false,
      left: false,
      right: false,
      child: Column(
        mainAxisSize: .min,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              collapsed ? 10 : headerPadding.left + 4,
              headerPadding.top,
              collapsed ? 10 : headerPadding.right + 4,
              10,
            ),
            child: SizedBox(
              height: innerHeight,
              child: collapsed
                  ? Center(
                      child: FTooltip(
                        tipBuilder: (_, _) => const Text('Perluas Menu'),
                        child: FTappable(
                          onPress: _toggleCollapse,
                          child: Image.asset(
                            'assets/images/logo.png',
                            height: 30,
                            width: 30,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: 10,
                      children: [
                        Image.asset(
                          'assets/images/logo.png',
                          height: 30,
                          width: 30,
                          fit: BoxFit.contain,
                        ),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: .center,
                            crossAxisAlignment: .start,
                            spacing: 1,
                            children: [
                              Text(
                                '58 POS',
                                style: context.theme.typography.body.sm
                                    .copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: context.theme.colors.foreground,
                                    ),
                                overflow: TextOverflow.ellipsis,
                              ),
                              if (locationSubtitle != null &&
                                  locationSubtitle.isNotEmpty)
                                Text(
                                  locationSubtitle,
                                  style: context.theme.typography.body.xs2
                                      .copyWith(
                                        color: context
                                            .theme
                                            .colors
                                            .mutedForeground,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
            ),
          ),
          const FDivider(style: .delta(padding: .value(.zero))),
        ],
      ),
    );
  }

  Widget _buildCollapsedSidebar(BuildContext rootContext) => ListenableBuilder(
    listenable: widget.authViewModel,
    builder: (context, _) {
      final user = widget.authViewModel.user;
      final groups = _buildNavGroups(widget.authViewModel.rbac);

      return FSidebar.raw(
        style: const .delta(
          constraints: BoxConstraints(minWidth: 72, maxWidth: 72),
          headerPadding: .value(.zero),
        ),
        header: _buildSidebarHeader(context, collapsed: true),
        footer: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            mainAxisSize: .min,
            spacing: 10,
            children: [
              const FDivider(style: .delta(padding: .value(.zero))),
              FTooltip(
                tipBuilder: (_, _) => Text(user?.name ?? 'Profil Akun'),
                child: FTappable(
                  onPress: () => _navigate(rootContext, AppRoutes.profile),
                  child: FAvatar.raw(
                    child: AppIcon(
                      HugeIcons.strokeRoundedUser,
                      size: 18,
                      color: context.theme.colors.mutedForeground,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          child: Column(
            spacing: 6,
            children: [
              for (var g = 0; g < groups.length; g++) ...[
                if (g > 0)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 4),
                    child: FDivider(style: .delta(padding: .value(.zero))),
                  ),
                for (final item in groups[g].items)
                  FTooltip(
                    tipBuilder: (_, _) => Text(item.label),
                    child: FButton.icon(
                      size: .sm,
                      variant: widget.currentLocation == item.route
                          ? .primary
                          : .ghost,
                      onPress: () => _navigate(
                        rootContext,
                        item.route,
                        push: item.push,
                      ),
                      child: AppIcon(item.icon),
                    ),
                  ),
              ],
            ],
          ),
        ),
      );
    },
  );

  Widget _buildExpandedSidebar(
    BuildContext rootContext, {
    BuildContext? sheetContext,
    required bool isSheet,
  }) => ListenableBuilder(
    listenable: widget.authViewModel,
    builder: (context, _) {
      final user = widget.authViewModel.user;
      final groups = _buildNavGroups(widget.authViewModel.rbac);
      final locationSubtitle = user?.cabang?.nama ?? user?.gudang?.nama;

      return FSidebar(
        style: isSheet
            ? const .delta(
                constraints: BoxConstraints(minWidth: 280, maxWidth: 300),
                headerPadding: .value(.zero),
              )
            : const .delta(headerPadding: .value(.zero)),
        header: _buildSidebarHeader(
          context,
          collapsed: false,
          locationSubtitle: locationSubtitle,
        ),
        footer: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            mainAxisSize: .min,
            spacing: 12,
            children: [
              const FDivider(style: .delta(padding: .value(.zero))),
              FTappable(
                onPress: () => _navigate(
                  rootContext,
                  AppRoutes.profile,
                  sheetContext: sheetContext,
                ),
                child: FCard(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 12,
                    ),
                    child: Row(
                      spacing: 10,
                      children: [
                        FAvatar.raw(
                          child: AppIcon(
                            HugeIcons.strokeRoundedUser,
                            size: 18,
                            color: context.theme.colors.mutedForeground,
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: .start,
                            spacing: 2,
                            children: [
                              Text(
                                user?.name ?? 'Pengguna',
                                style: context.theme.typography.body.xs
                                    .copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: context.theme.colors.foreground,
                                    ),
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                user?.email ?? '-',
                                style: context.theme.typography.body.xs2
                                    .copyWith(
                                      color:
                                          context.theme.colors.mutedForeground,
                                    ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        children: [
          for (final group in groups)
            FSidebarGroup(
              label: Text(group.label),
              children: [
                for (final item in group.items)
                  FSidebarItem(
                    icon: AppIcon(item.icon),
                    label: Text(item.label),
                    selected: widget.currentLocation == item.route,
                    onPress: () => _navigate(
                      rootContext,
                      item.route,
                      sheetContext: sheetContext,
                      push: item.push,
                    ),
                  ),
              ],
            ),
        ],
      );
    },
  );

  @override
  Widget build(BuildContext context) {
    final hasPersistent = AppResponsive.hasPersistentSidebar(context);

    return AppShellScope(
      hasPersistentSidebar: hasPersistent,
      isCollapsed: _isCollapsed,
      openSidebar: () => _openSidebarSheet(context),
      toggleCollapse: _toggleCollapse,
      child: FScaffold(
        childPad: false,
        resizeToAvoidBottomInset: false,
        sidebar: hasPersistent
            ? (_isCollapsed
                  ? _buildCollapsedSidebar(context)
                  : _buildExpandedSidebar(context, isSheet: false))
            : null,
        child: widget.child,
      ),
    );
  }
}
