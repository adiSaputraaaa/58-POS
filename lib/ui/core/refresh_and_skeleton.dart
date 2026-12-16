import 'package:material_ui/material_ui.dart' show RefreshIndicator;
import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'app_card.dart';
import 'responsive.dart';

/// Pull-to-refresh wrapper styled strictly with Forui theme colors.
class AppRefreshable extends StatelessWidget {
  const AppRefreshable({
    super.key,
    required this.onRefresh,
    required this.child,
  });

  final Future<void> Function() onRefresh;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;
    return RefreshIndicator(
      onRefresh: onRefresh,
      color: colors.primary,
      backgroundColor: colors.card,
      child: child,
    );
  }
}

/// Makes non-scrollable states (empty / error) pull-to-refreshable.
class AppRefreshableEmptyScroll extends StatelessWidget {
  const AppRefreshableEmptyScroll({
    super.key,
    required this.onRefresh,
    required this.child,
  });

  final Future<void> Function() onRefresh;
  final Widget child;

  @override
  Widget build(BuildContext context) => AppRefreshable(
    onRefresh: onRefresh,
    child: LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: child,
        ),
      ),
    ),
  );
}

ShimmerEffect _foruiShimmer(BuildContext context) {
  final colors = context.theme.colors;
  return ShimmerEffect(
    baseColor: colors.muted,
    highlightColor: colors.card,
  );
}

/// Responsive skeleton placeholder for card-grid screens (Produk, Kasir, Katalog, Master, etc.).
class AppCardListSkeleton extends StatelessWidget {
  const AppCardListSkeleton({
    super.key,
    this.itemCount = 6,
    this.showImage = false,
    this.columnsOverride,
  });

  final int itemCount;
  final bool showImage;
  final int? columnsOverride;

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;
    final radius = context.theme.style.borderRadius.md;

    Widget buildCard(BuildContext context, int _) => AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          if (showImage)
            Bone(
              width: 60,
              height: 60,
              borderRadius: radius,
            ),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              spacing: 8,
              children: [
                Text(
                  'Nama Produk Contoh',
                  style: context.theme.typography.body.md.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.foreground,
                  ),
                ),
                Text(
                  'PRD-00001 · Stok tersedia 100 Pcs',
                  style: context.theme.typography.body.xs.copyWith(
                    color: colors.mutedForeground,
                  ),
                ),
                Text(
                  'Rp 25.000',
                  style: context.theme.typography.body.md.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colors.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    return Skeletonizer(
      enabled: true,
      effect: _foruiShimmer(context),
      child: columnsOverride != null
          ? ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              itemCount: itemCount,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: buildCard,
            )
          : AppResponsiveCardList(
              physics: const NeverScrollableScrollPhysics(),
              itemCount: itemCount,
              itemBuilder: buildCard,
            ),
    );
  }
}

/// Skeleton placeholder for [FItemGroup] / [FItem] lists (Riwayat Penjualan).
class AppItemListSkeleton extends StatelessWidget {
  const AppItemListSkeleton({super.key, this.itemCount = 6});

  final int itemCount;

  @override
  Widget build(BuildContext context) => Skeletonizer(
    enabled: true,
    effect: _foruiShimmer(context),
    child: SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      padding: AppResponsive.pagePadding(context),
      child: AppResponsiveContainer(
        maxWidth: 1120,
        child: FCard(
          child: FItemGroup(
            divider: .full,
            children: [
              for (var i = 0; i < itemCount; i++)
                FItem(
                  prefix: Bone.square(
                    size: 20,
                    borderRadius: context.theme.style.borderRadius.sm,
                  ),
                  title: const Text('TRX-20260101-0001'),
                  subtitle: const Text('Pelanggan Umum · 01 Jan 2026, 10:00'),
                  details: const Text('Rp 150.000'),
                ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// Skeleton placeholder for report summary screens (LaporanView).
class AppReportSkeleton extends StatelessWidget {
  const AppReportSkeleton({super.key});

  @override
  Widget build(BuildContext context) => Skeletonizer(
    enabled: true,
    effect: _foruiShimmer(context),
    child: SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      padding: AppResponsive.pagePadding(context),
      child: AppResponsiveContainer(
        maxWidth: 960,
        child: Column(
          crossAxisAlignment: .stretch,
          spacing: 14,
          children: [
            AppCard(
              title: const Text('Ringkasan Bulan Ini'),
              subtitle: const Text('120 Transaksi'),
              child: Column(
                spacing: 10,
                children: const [
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [Text('Total Omzet'), Text('Rp 12.500.000')],
                  ),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [Text('Total Profit Kotor'), Text('Rp 2.400.000')],
                  ),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [Text('Total Restock'), Text('Rp 8.000.000')],
                  ),
                  FDivider(),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [Text('Estimasi Laba Bersih'), Text('Rp 2.100.000')],
                  ),
                ],
              ),
            ),
            FCard(
              child: FItemGroup(
                divider: .full,
                children: [
                  for (var i = 0; i < 3; i++)
                    FItem(
                      title: const Text('Cabang Utama'),
                      subtitle: const Text('45 transaksi'),
                      details: const Text('Rp 4.500.000'),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
