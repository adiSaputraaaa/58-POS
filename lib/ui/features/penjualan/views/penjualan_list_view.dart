import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../core/auth/rbac.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/router/route_observer.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../data/models/penjualan_model.dart';
import '../../../core/app_icon.dart';
import '../../../core/app_shell.dart';
import '../../../core/confirm_dialog.dart';
import '../../../core/refresh_and_skeleton.dart';
import '../../../core/responsive.dart';
import '../../../core/state_widgets.dart';
import '../../auth/view_models/auth_view_model.dart';
import '../../printer/view_models/printer_view_model.dart';
import '../view_models/penjualan_view_model.dart';

class PenjualanListView extends StatefulWidget {
  const PenjualanListView({
    super.key,
    required this.viewModel,
    required this.authViewModel,
    this.printerViewModel,
  });

  final PenjualanViewModel viewModel;
  final AuthViewModel authViewModel;
  final PrinterViewModel? printerViewModel;

  @override
  State<PenjualanListView> createState() => _PenjualanListViewState();
}

class _PenjualanListViewState extends State<PenjualanListView>
    with AutoRefreshRouteMixin {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      final rbac = widget.authViewModel.rbac;
      final defaultTipe = (!rbac.isOwner && rbac.isSales) ? 'sales' : null;
      widget.viewModel.loadFilterOptions();
      widget.viewModel.load(
        tipe: defaultTipe,
        updateTipe: defaultTipe != null,
      );
    });
  }

  @override
  void onAutoRefresh() {
    widget.viewModel.load(search: _searchController.text);
  }

  Future<void> _refresh() =>
      widget.viewModel.load(search: _searchController.text);

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _openFilterScreen() async {
    await context.push<void>(AppRoutes.penjualanFilter);
  }

  Future<void> _showDetail(PenjualanModel item) async {
    await context.push<bool>(AppRoutes.penjualanDetail, extra: item);
  }

  Widget _buildRowPopover(BuildContext context, PenjualanModel item) {
    final rbac = widget.authViewModel.rbac;
    final canVerify =
        item.statusVerifikasi == 'menunggu' &&
        (rbac.isOwner ||
            rbac.isKasir ||
            rbac.isAdmin ||
            rbac.hasPermission(AppPermission.penjualanSales));
    final canEdit =
        rbac.isOwner || rbac.hasPermission(AppPermission.editPenjualan);
    final canDelete =
        rbac.isOwner || rbac.hasPermission(AppPermission.deletePenjualan);

    return FPopoverMenu(
      menuAnchor: .topRight,
      childAnchor: .bottomRight,
      menuBuilder: (context, controller, _) => [
        .group(
          children: [
            .item(
              prefix: const AppIcon(HugeIcons.strokeRoundedView),
              title: const Text('Lihat Detail'),
              onPress: () {
                controller.hide();
                _showDetail(item);
              },
            ),
            if (widget.printerViewModel != null)
              .item(
                prefix: const AppIcon(HugeIcons.strokeRoundedPrinter),
                title: const Text('Cetak Struk'),
                onPress: () async {
                  controller.hide();
                  final ok = await widget.printerViewModel!.printPenjualan(
                    item,
                  );
                  if (!mounted) {
                    return;
                  }
                  showAppToast(
                    this.context,
                    title: ok ? 'Struk Dicetak' : 'Gagal Mencetak',
                    description: widget.printerViewModel!.statusMessage,
                    isError: !ok,
                  );
                },
              ),
            if (canVerify)
              .item(
                prefix: const AppIcon(HugeIcons.strokeRoundedCheckmarkCircle01),
                title: const Text('Verifikasi Pesanan'),
                onPress: () async {
                  controller.hide();
                  final ok = await widget.viewModel.verifikasi(item.id);
                  if (mounted && ok) {
                    showAppToast(
                      this.context,
                      title: 'Pesanan Diverifikasi',
                      description: 'Stok berhasil dipotong.',
                    );
                  }
                },
              ),
            if (canEdit)
              .item(
                prefix: const AppIcon(HugeIcons.strokeRoundedPencilEdit01),
                title: Text(
                  item.statusPembayaran == 'lunas'
                      ? 'Tandai Belum Lunas'
                      : 'Tandai Lunas',
                ),
                onPress: () async {
                  controller.hide();
                  final nextStatus = item.statusPembayaran == 'lunas'
                      ? 'belum_lunas'
                      : 'lunas';
                  final ok = await widget.viewModel.updateStatusPembayaran(
                    item.id,
                    nextStatus,
                  );
                  if (mounted && ok) {
                    showAppToast(
                      this.context,
                      title: 'Status Pembayaran Diperbarui',
                      description:
                          'Status diubah menjadi ${_formatStatusBayar(nextStatus)}.',
                    );
                  }
                },
              ),
            if (canDelete)
              .item(
                prefix: AppIcon(
                  HugeIcons.strokeRoundedDelete01,
                  color: context.theme.colors.destructive,
                ),
                title: Text(
                  'Hapus',
                  style: context.theme.typography.body.xs.copyWith(
                    color: context.theme.colors.destructive,
                  ),
                ),
                onPress: () async {
                  controller.hide();
                  final confirmed = await showAppConfirmDialog(
                    this.context,
                    title: 'Hapus Penjualan?',
                    message:
                        'Transaksi ${item.nomorTransaksi} akan dihapus permanen.',
                    confirmLabel: 'Hapus',
                    destructive: true,
                  );
                  if (!confirmed) {
                    return;
                  }
                  final ok = await widget.viewModel.delete(item.id);
                  if (mounted && ok) {
                    showAppToast(this.context, title: 'Transaksi Dihapus');
                  }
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

  @override
  Widget build(BuildContext context) {
    final rbac = widget.authViewModel.rbac;
    final canSwitchTipe = rbac.isOwner || !rbac.isSales;

    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        final vm = widget.viewModel;
        final activeCount = vm.activeFilterCount;

        return FScaffold(
          childPad: false,
          header: AppPageHeader(
            title: const Text('Riwayat Penjualan'),
            suffixes: [
              FHeaderAction(
                icon: const AppIcon(HugeIcons.strokeRoundedFilterHorizontal),
                onPress: _openFilterScreen,
              ),
            ],
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
                child: AppResponsiveContainer(
                  maxWidth: 1120,
                  child: Column(
                    crossAxisAlignment: .stretch,
                    spacing: 8,
                    children: [
                      FTextField(
                        control: .managed(controller: _searchController),
                        hint: 'Cari no. transaksi, surat jalan, pelanggan...',
                        onSubmit: (v) => vm.load(search: v),
                      ),
                      if (canSwitchTipe || activeCount > 0)
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            if (canSwitchTipe) ...[
                              FButton(
                                size: .sm,
                                mainAxisSize: .min,
                                variant: vm.tipeFilter == null
                                    ? .primary
                                    : .outline,
                                onPress: () => vm.load(
                                  search: _searchController.text,
                                  tipe: null,
                                  updateTipe: true,
                                ),
                                child: const Text('Semua'),
                              ),
                              FButton(
                                size: .sm,
                                mainAxisSize: .min,
                                variant: vm.tipeFilter == 'kasir'
                                    ? .primary
                                    : .outline,
                                onPress: () => vm.load(
                                  search: _searchController.text,
                                  tipe: 'kasir',
                                  updateTipe: true,
                                ),
                                child: const Text('Kasir'),
                              ),
                              FButton(
                                size: .sm,
                                mainAxisSize: .min,
                                variant: vm.tipeFilter == 'sales'
                                    ? .primary
                                    : .outline,
                                onPress: () => vm.load(
                                  search: _searchController.text,
                                  tipe: 'sales',
                                  updateTipe: true,
                                ),
                                child: const Text('Sales'),
                              ),
                            ],
                            if (activeCount > 0)
                              FButton(
                                size: .sm,
                                mainAxisSize: .min,
                                variant: .ghost,
                                onPress: vm.resetFilters,
                                child: Text('Reset Filter ($activeCount)'),
                              ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
              const FDivider(style: .delta(padding: .value(.zero))),
              Expanded(
                child: vm.isLoading
                    ? const AppItemListSkeleton()
                    : vm.errorMessage != null
                    ? AppRefreshableEmptyScroll(
                        onRefresh: _refresh,
                        child: AppErrorState(
                          message: vm.errorMessage!,
                          onRetry: _refresh,
                        ),
                      )
                    : vm.items.isEmpty
                    ? AppRefreshableEmptyScroll(
                        onRefresh: _refresh,
                        child: AppEmptyState(
                          title: 'Belum Ada Transaksi',
                          subtitle: activeCount > 0
                              ? 'Tidak ada transaksi yang cocok dengan filter aktif.'
                              : 'Riwayat transaksi penjualan akan tampil di sini.',
                          actionLabel: activeCount > 0 ? 'Reset Filter' : null,
                          onAction: activeCount > 0 ? vm.resetFilters : null,
                        ),
                      )
                    : AppRefreshable(
                        onRefresh: _refresh,
                        child: AppInfiniteScrollWrapper(
                          hasMore: vm.hasMore,
                          isLoadingMore: vm.isLoadingMore,
                          onLoadMore: vm.loadMore,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                            child: AppResponsiveContainer(
                              maxWidth: 1120,
                              child: FTileGroup.builder(
                                divider: .full,
                                physics: const AlwaysScrollableScrollPhysics(),
                                count:
                                    vm.items.length +
                                    (vm.isLoadingMore || !vm.hasMore ? 1 : 0),
                                tileBuilder: (context, index) {
                                  if (index == vm.items.length) {
                                    return FTile.raw(
                                      child: AppLoadMoreFooter(
                                        isLoadingMore: vm.isLoadingMore,
                                        hasMore: vm.hasMore,
                                      ),
                                    );
                                  }
                                  final item = vm.items[index];
                                  return FTile(
                                    onPress: () => _showDetail(item),
                                    prefix: AppIcon(
                                      item.tipe == 'sales'
                                          ? HugeIcons.strokeRoundedTruck
                                          : HugeIcons
                                                .strokeRoundedShoppingCart01,
                                    ),
                                    title: Text(
                                      item.nomorTransaksi,
                                      softWrap: true,
                                      maxLines: 2,
                                      overflow: TextOverflow.visible,
                                      style: context.theme.typography.body.sm
                                          .copyWith(
                                            fontWeight: FontWeight.w700,
                                            color:
                                                context.theme.colors.foreground,
                                          ),
                                    ),
                                    subtitle: Column(
                                      crossAxisAlignment: .start,
                                      spacing: 6,
                                      children: [
                                        Text(
                                          '${item.pelanggan?.nama ?? 'Umum'} · ${Formatters.dateTime(item.tanggal)}',
                                          softWrap: true,
                                          style: context
                                              .theme
                                              .typography
                                              .body
                                              .xs2
                                              .copyWith(
                                                color: context
                                                    .theme
                                                    .colors
                                                    .mutedForeground,
                                              ),
                                        ),
                                        if (item.cabang != null ||
                                            item.gudang != null)
                                          Text(
                                            [
                                              if (item.cabang != null)
                                                'Cabang: ${item.cabang!.nama}',
                                              if (item.gudang != null)
                                                'Gudang: ${item.gudang!.nama}',
                                            ].join(' · '),
                                            softWrap: true,
                                            style: context
                                                .theme
                                                .typography
                                                .body
                                                .xs2
                                                .copyWith(
                                                  color: context
                                                      .theme
                                                      .colors
                                                      .mutedForeground,
                                                ),
                                          ),
                                        if (item.details.isNotEmpty)
                                          Column(
                                            crossAxisAlignment: .start,
                                            spacing: 2,
                                            children: [
                                              for (final d in item.details.take(
                                                3,
                                              ))
                                                Text(
                                                  '• ${d.produk?.nama ?? 'Produk'} × ${d.qtySatuan} ${d.namaSatuan ?? d.satuan}${d.diskon > 0 ? ' (Diskon ${Formatters.rupiah(d.diskon)})' : ''} = ${Formatters.rupiah(d.subtotal)}',
                                                  softWrap: true,
                                                  style: context
                                                      .theme
                                                      .typography
                                                      .body
                                                      .xs2
                                                      .copyWith(
                                                        color: context
                                                            .theme
                                                            .colors
                                                            .foreground,
                                                      ),
                                                ),
                                              if (item.details.length > 3)
                                                Text(
                                                  '+${item.details.length - 3} item lainnya',
                                                  style: context
                                                      .theme
                                                      .typography
                                                      .body
                                                      .xs2
                                                      .copyWith(
                                                        color: context
                                                            .theme
                                                            .colors
                                                            .mutedForeground,
                                                      ),
                                                ),
                                            ],
                                          ),
                                        Wrap(
                                          spacing: 10,
                                          runSpacing: 4,
                                          crossAxisAlignment:
                                              WrapCrossAlignment.center,
                                          children: [
                                            Text(
                                              'Total: ${Formatters.rupiah(item.totalHarga)}',
                                              style: context
                                                  .theme
                                                  .typography
                                                  .body
                                                  .xs
                                                  .copyWith(
                                                    fontWeight: FontWeight.w700,
                                                    color: context
                                                        .theme
                                                        .colors
                                                        .primary,
                                                  ),
                                            ),
                                            if (item.totalProfit != 0)
                                              FBadge(
                                                variant: item.totalProfit >= 0
                                                    ? .secondary
                                                    : .destructive,
                                                child: Text(
                                                  'Profit: ${Formatters.rupiah(item.totalProfit)}',
                                                ),
                                              ),
                                          ],
                                        ),
                                        Wrap(
                                          spacing: 6,
                                          runSpacing: 4,
                                          children: [
                                            FBadge(
                                              variant: .secondary,
                                              child: Text(
                                                _formatTipe(item.tipe),
                                              ),
                                            ),
                                            FBadge(
                                              variant:
                                                  item.statusPembayaran ==
                                                      'lunas'
                                                  ? .primary
                                                  : .destructive,
                                              child: Text(
                                                _formatStatusBayar(
                                                  item.statusPembayaran,
                                                ),
                                              ),
                                            ),
                                            if (item.tipe == 'sales')
                                              FBadge(
                                                variant:
                                                    item.statusVerifikasi ==
                                                        'menunggu'
                                                    ? .destructive
                                                    : .outline,
                                                child: Text(
                                                  _formatVerifikasi(
                                                    item.statusVerifikasi,
                                                  ),
                                                ),
                                              ),
                                            FBadge(
                                              variant: .outline,
                                              child: Text(
                                                _formatMetode(
                                                  item.metodePembayaran,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    suffix: _buildRowPopover(context, item),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _formatTipe(String tipe) => switch (tipe) {
    'sales' => 'Sales',
    _ => 'Kasir',
  };

  String _formatStatusBayar(String status) => switch (status) {
    'lunas' => 'Lunas',
    'belum_lunas' => 'Belum Lunas',
    _ => status,
  };

  String _formatVerifikasi(String status) => switch (status) {
    'diverifikasi' => 'Terverifikasi',
    'menunggu' => 'Menunggu Verifikasi',
    'ditolak' => 'Ditolak',
    _ => status,
  };

  String _formatMetode(String metode) => switch (metode) {
    'tunai' => 'Tunai',
    'transfer' => 'Transfer',
    'qris' => 'QRIS',
    'tempo' => 'Tempo',
    _ => metode,
  };
}
