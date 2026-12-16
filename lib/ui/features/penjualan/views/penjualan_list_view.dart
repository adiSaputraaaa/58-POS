import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../core/auth/rbac.dart';
import '../../../../core/router/route_observer.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../data/models/penjualan_model.dart';
import '../../../core/app_card.dart';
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
    final rbac = widget.authViewModel.rbac;
    final defaultTipe = (!rbac.isOwner && rbac.isSales) ? 'sales' : null;
    widget.viewModel.loadFilterOptions();
    widget.viewModel.load(tipe: defaultTipe, updateTipe: defaultTipe != null);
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

  Future<void> _openFilterSheet() async {
    final vm = widget.viewModel;
    final rbac = widget.authViewModel.rbac;
    final showSalesFilters = vm.tipeFilter != 'kasir';
    final canFilterLocation =
        rbac.isOwner || (!rbac.isKasir && !rbac.isSales);
    final canFilterSalesUser = !rbac.isSales || rbac.isOwner;

    String? statusPembayaran = vm.statusPembayaran;
    String? statusVerifikasi = vm.statusVerifikasi;
    String? metodePembayaran = vm.metodePembayaran;
    int? cabangId = vm.cabangId;
    int? gudangId = vm.gudangId;
    int? kendaraanId = vm.kendaraanId;
    int? salesUserId = vm.salesUserId;
    DateTime? startDate = vm.startDate;
    DateTime? endDate = vm.endDate;

    await showFSheet<void>(
      context: context,
      side: AppResponsive.hasPersistentSidebar(context) ? .rtl : .btt,
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setSheetState) => FScaffold(
          header: FHeader.nested(
            title: const Text('Filter Penjualan'),
            prefixes: [
              FHeaderAction.x(onPress: () => Navigator.of(sheetContext).pop()),
            ],
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: .stretch,
              spacing: 14,
              children: [
                // Status Pembayaran
                FSelect<String>.rich(
                  label: const Text('Status Pembayaran'),
                  hint: 'Semua Status',
                  clearable: true,
                  format: _formatStatusBayar,
                  control: .lifted(
                    value: statusPembayaran,
                    onChange: (val) =>
                        setSheetState(() => statusPembayaran = val),
                  ),
                  children: [
                    .item(title: const Text('Lunas'), value: 'lunas'),
                    .item(
                      title: const Text('Belum Lunas'),
                      value: 'belum_lunas',
                    ),
                  ],
                ),

                // Status Verifikasi (khusus Sales / Semua)
                if (showSalesFilters)
                  FSelect<String>.rich(
                    label: const Text('Status Verifikasi'),
                    hint: 'Semua Status',
                    clearable: true,
                    format: _formatVerifikasi,
                    control: .lifted(
                      value: statusVerifikasi,
                      onChange: (val) =>
                          setSheetState(() => statusVerifikasi = val),
                    ),
                    children: [
                      .item(
                        title: const Text('Menunggu Verifikasi'),
                        value: 'menunggu',
                      ),
                      .item(
                        title: const Text('Terverifikasi'),
                        value: 'diverifikasi',
                      ),
                      .item(title: const Text('Ditolak'), value: 'ditolak'),
                    ],
                  ),

                // Metode Pembayaran
                FSelect<String>.rich(
                  label: const Text('Metode Pembayaran'),
                  hint: 'Semua Metode',
                  clearable: true,
                  format: _formatMetode,
                  control: .lifted(
                    value: metodePembayaran,
                    onChange: (val) =>
                        setSheetState(() => metodePembayaran = val),
                  ),
                  children: [
                    .item(title: const Text('Tunai'), value: 'tunai'),
                    .item(title: const Text('Transfer'), value: 'transfer'),
                    .item(title: const Text('QRIS'), value: 'qris'),
                    .item(title: const Text('Tempo'), value: 'tempo'),
                  ],
                ),

                // Cabang & Gudang
                if (canFilterLocation && vm.cabangs.isNotEmpty)
                  FSelect<int>.rich(
                    label: const Text('Cabang'),
                    hint: 'Semua Cabang',
                    clearable: true,
                    format: (id) =>
                        vm.cabangs.where((c) => c.id == id).firstOrNull?.nama ??
                        'Cabang',
                    control: .lifted(
                      value: cabangId,
                      onChange: (val) => setSheetState(() => cabangId = val),
                    ),
                    children: [
                      for (final c in vm.cabangs)
                        .item(title: Text(c.nama), value: c.id),
                    ],
                  ),

                if (canFilterLocation && vm.gudangs.isNotEmpty)
                  FSelect<int>.rich(
                    label: const Text('Gudang'),
                    hint: 'Semua Gudang',
                    clearable: true,
                    format: (id) =>
                        vm.gudangs.where((g) => g.id == id).firstOrNull?.nama ??
                        'Gudang',
                    control: .lifted(
                      value: gudangId,
                      onChange: (val) => setSheetState(() => gudangId = val),
                    ),
                    children: [
                      for (final g in vm.gudangs)
                        .item(title: Text(g.nama), value: g.id),
                    ],
                  ),

                // Kendaraan (khusus Sales / Semua)
                if (showSalesFilters && vm.kendaraans.isNotEmpty)
                  FSelect<int>.rich(
                    label: const Text('Kendaraan'),
                    hint: 'Semua Kendaraan',
                    clearable: true,
                    format: (id) {
                      final k = vm.kendaraans
                          .where((e) => e.id == id)
                          .firstOrNull;
                      if (k == null) {
                        return 'Kendaraan';
                      }
                      final driver = k.driver?.name;
                      return driver != null ? '${k.nopol} ($driver)' : k.nopol;
                    },
                    control: .lifted(
                      value: kendaraanId,
                      onChange: (val) => setSheetState(() => kendaraanId = val),
                    ),
                    children: [
                      for (final k in vm.kendaraans)
                        .item(
                          title: Text(
                            k.driver?.name != null
                                ? '${k.nopol} · ${k.driver!.name}'
                                : k.nopol,
                          ),
                          value: k.id,
                        ),
                    ],
                  ),

                // Sales User (khusus Sales / Semua & bukan role Sales)
                if (showSalesFilters &&
                    canFilterSalesUser &&
                    vm.salesUsers.isNotEmpty)
                  FSelect<int>.rich(
                    label: const Text('Sales'),
                    hint: 'Semua Sales',
                    clearable: true,
                    format: (id) =>
                        vm.salesUsers
                            .where((u) => u.id == id)
                            .firstOrNull
                            ?.name ??
                        'Sales',
                    control: .lifted(
                      value: salesUserId,
                      onChange: (val) => setSheetState(() => salesUserId = val),
                    ),
                    children: [
                      for (final u in vm.salesUsers)
                        .item(title: Text(u.name), value: u.id),
                    ],
                  ),

                const FDivider(),

                // Rentang Tanggal (Dari Tanggal - Sampai Tanggal)
                FDateField.calendar(
                  label: const Text('Dari Tanggal'),
                  hint: 'Pilih tanggal mulai',
                  clearable: true,
                  selectionControl: .managedSingle(
                    initial: startDate,
                    onChange: (date) => setSheetState(() => startDate = date),
                  ),
                ),

                FDateField.calendar(
                  label: const Text('Sampai Tanggal'),
                  hint: 'Pilih tanggal akhir',
                  clearable: true,
                  selectionControl: .managedSingle(
                    initial: endDate,
                    onChange: (date) => setSheetState(() => endDate = date),
                  ),
                ),

                const FDivider(),

                Row(
                  spacing: 10,
                  children: [
                    Expanded(
                      child: FButton(
                        variant: .outline,
                        onPress: () async {
                          Navigator.of(sheetContext).pop();
                          await vm.resetFilters();
                        },
                        child: const Text('Reset'),
                      ),
                    ),
                    Expanded(
                      child: FButton(
                        onPress: () async {
                          Navigator.of(sheetContext).pop();
                          await vm.applyFilters(
                            statusPembayaran: statusPembayaran,
                            statusVerifikasi: showSalesFilters
                                ? statusVerifikasi
                                : null,
                            metodePembayaran: metodePembayaran,
                            cabangId: canFilterLocation ? cabangId : null,
                            gudangId: canFilterLocation ? gudangId : null,
                            kendaraanId: showSalesFilters ? kendaraanId : null,
                            salesUserId: (showSalesFilters && canFilterSalesUser)
                                ? salesUserId
                                : null,
                            startDate: startDate,
                            endDate: endDate,
                          );
                        },
                        child: const Text('Terapkan'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showDetail(PenjualanModel item) async {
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

    await showFSheet<void>(
      context: context,
      side: AppResponsive.hasPersistentSidebar(context) ? .rtl : .btt,
      builder: (sheetContext) => FScaffold(
        header: FHeader.nested(
          title: Text(item.nomorTransaksi),
          prefixes: [
            FHeaderAction.x(onPress: () => Navigator.of(sheetContext).pop()),
          ],
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: .stretch,
            spacing: 12,
            children: [
              AppCard(
                title: Text(item.pelanggan?.nama ?? 'Pelanggan Umum'),
                subtitle: Text(Formatters.dateTime(item.tanggal)),
                child: Column(
                  crossAxisAlignment: .start,
                  spacing: 8,
                  children: [
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        FBadge(child: Text(_formatTipe(item.tipe))),
                        FBadge(
                          variant: item.statusPembayaran == 'lunas'
                              ? .primary
                              : .destructive,
                          child: Text(_formatStatusBayar(item.statusPembayaran)),
                        ),
                        if (item.tipe == 'sales')
                          FBadge(
                            variant: item.statusVerifikasi == 'diverifikasi'
                                ? .secondary
                                : .outline,
                            child: Text(
                              _formatVerifikasi(item.statusVerifikasi),
                            ),
                          ),
                        FBadge(
                          variant: .outline,
                          child: Text(_formatMetode(item.metodePembayaran)),
                        ),
                      ],
                    ),
                    if (item.cabang != null || item.gudang != null)
                      Text(
                        'Lokasi: ${item.gudang?.nama ?? item.cabang?.nama ?? '-'}',
                        style: context.theme.typography.body.xs.copyWith(
                          color: context.theme.colors.mutedForeground,
                        ),
                      ),
                    if (item.nopolMobil != null &&
                        item.nopolMobil!.isNotEmpty)
                      Text(
                        'Kendaraan: ${item.nopolMobil}${item.namaDriver != null ? ' (${item.namaDriver})' : ''}',
                        style: context.theme.typography.body.xs.copyWith(
                          color: context.theme.colors.mutedForeground,
                        ),
                      ),
                  ],
                ),
              ),
              FCard(
                child: FItemGroup(
                  divider: .full,
                  children: [
                    for (final d in item.details)
                      FItem(
                        title: Text(d.produk?.nama ?? 'Produk'),
                        subtitle: Text(
                          '${d.qtySatuan} ${d.namaSatuan ?? d.satuan} × ${Formatters.rupiah(d.hargaSatuan)}',
                        ),
                        details: Text(Formatters.rupiah(d.subtotal)),
                      ),
                  ],
                ),
              ),
              AppCard(
                child: Column(
                  spacing: 6,
                  children: [
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        const Text('Total Harga'),
                        Text(Formatters.rupiah(item.totalHarga)),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        const Text('Diskon'),
                        Text(Formatters.rupiah(item.totalDiskon)),
                      ],
                    ),
                    const FDivider(),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text(
                          'Pembayaran',
                          style: context.theme.typography.body.md.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          Formatters.rupiah(item.pembayaran),
                          style: context.theme.typography.body.md.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (widget.printerViewModel != null)
                FButton(
                  variant: .outline,
                  prefix: const AppIcon(HugeIcons.strokeRoundedPrinter),
                  onPress: () async {
                    final ok = await widget.printerViewModel!.printPenjualan(
                      item,
                    );
                    if (!sheetContext.mounted) {
                      return;
                    }
                    showAppToast(
                      sheetContext,
                      title: ok ? 'Struk Dicetak' : 'Gagal Mencetak',
                      description: widget.printerViewModel!.statusMessage,
                      isError: !ok,
                    );
                  },
                  child: const Text('Cetak Struk'),
                ),
              if (canEdit)
                FButton(
                  variant: .outline,
                  prefix: const AppIcon(
                    HugeIcons.strokeRoundedCheckmarkCircle01,
                  ),
                  onPress: () async {
                    final nextStatus = item.statusPembayaran == 'lunas'
                        ? 'belum_lunas'
                        : 'lunas';
                    final ok = await widget.viewModel.updateStatusPembayaran(
                      item.id,
                      nextStatus,
                    );
                    if (sheetContext.mounted && ok) {
                      Navigator.of(sheetContext).pop();
                      if (mounted) {
                        showAppToast(
                          context,
                          title: 'Status Pembayaran Diperbarui',
                          description:
                              'Status diubah menjadi ${_formatStatusBayar(nextStatus)}.',
                        );
                      }
                    }
                  },
                  child: Text(
                    item.statusPembayaran == 'lunas'
                        ? 'Tandai Belum Lunas'
                        : 'Tandai Lunas',
                  ),
                ),
              if (canVerify)
                FButton(
                  prefix: const AppIcon(
                    HugeIcons.strokeRoundedCheckmarkCircle01,
                  ),
                  onPress: () async {
                    final ok = await widget.viewModel.verifikasi(item.id);
                    if (sheetContext.mounted && ok) {
                      Navigator.of(sheetContext).pop();
                      if (mounted) {
                        showAppToast(
                          context,
                          title: 'Pesanan Diverifikasi',
                          description: 'Stok berhasil dipotong.',
                        );
                      }
                    }
                  },
                  child: const Text('Verifikasi Pesanan Sales'),
                ),
              if (canDelete)
                FButton(
                  variant: .destructive,
                  prefix: const AppIcon(HugeIcons.strokeRoundedDelete01),
                  onPress: () async {
                    final confirmed = await showAppConfirmDialog(
                      sheetContext,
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
                    if (sheetContext.mounted && ok) {
                      Navigator.of(sheetContext).pop();
                      if (mounted) {
                        showAppToast(context, title: 'Transaksi Dihapus');
                      }
                    }
                  },
                  child: const Text('Hapus Transaksi'),
                ),
            ],
          ),
        ),
      ),
    );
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
                  style: context.theme.typography.body.sm.copyWith(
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
          header: AppPageHeader(
            title: const Text('Riwayat Penjualan'),
            suffixes: [
              FHeaderAction(
                icon: const AppIcon(HugeIcons.strokeRoundedFilterHorizontal),
                onPress: _openFilterSheet,
              ),
            ],
          ),
          child: Column(
            spacing: 10,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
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
                          FButton(
                            size: .sm,
                            mainAxisSize: .min,
                            variant: activeCount > 0 ? .secondary : .outline,
                            prefix: const AppIcon(
                              HugeIcons.strokeRoundedFilterHorizontal,
                            ),
                            onPress: _openFilterSheet,
                            child: Text(
                              activeCount > 0
                                  ? 'Filter ($activeCount)'
                                  : 'Filter',
                            ),
                          ),
                          if (activeCount > 0)
                            FButton(
                              size: .sm,
                              mainAxisSize: .min,
                              variant: .ghost,
                              onPress: vm.resetFilters,
                              child: const Text('Reset'),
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
                        child: SingleChildScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: AppResponsive.pagePadding(context),
                        child: AppResponsiveContainer(
                          maxWidth: 1120,
                          child: FCard(
                            child: FItemGroup(
                              divider: .full,
                              children: [
                                for (final item in vm.items)
                                  FItem(
                                    onPress: () => _showDetail(item),
                                    prefix: AppIcon(
                                      item.tipe == 'sales'
                                          ? HugeIcons.strokeRoundedTruck
                                          : HugeIcons
                                                .strokeRoundedShoppingCart01,
                                    ),
                                    title: Text(item.nomorTransaksi),
                                    subtitle: Column(
                                      crossAxisAlignment: .start,
                                      spacing: 4,
                                      children: [
                                        Text(
                                          '${item.pelanggan?.nama ?? 'Umum'} · ${Formatters.dateTime(item.tanggal)}',
                                          overflow: TextOverflow.ellipsis,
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
                                            if (item.cabang != null)
                                              FBadge(
                                                variant: .outline,
                                                child: Text(item.cabang!.nama),
                                              ),
                                            if (item.gudang != null)
                                              FBadge(
                                                variant: .outline,
                                                child: Text(item.gudang!.nama),
                                              ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    details: Text(
                                      Formatters.rupiah(item.totalHarga),
                                      style: context.theme.typography.body.sm
                                          .copyWith(
                                            fontWeight: FontWeight.w700,
                                            color: context.theme.colors.primary,
                                          ),
                                    ),
                                    suffix: _buildRowPopover(context, item),
                                  ),
                              ],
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
