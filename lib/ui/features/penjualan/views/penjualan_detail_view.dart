import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../core/auth/rbac.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../data/models/penjualan_model.dart';
import '../../../core/app_card.dart';
import '../../../core/app_icon.dart';
import '../../../core/confirm_dialog.dart';
import '../../../core/responsive.dart';
import '../../../core/state_widgets.dart';
import '../../auth/view_models/auth_view_model.dart';
import '../../printer/view_models/printer_view_model.dart';
import '../view_models/penjualan_view_model.dart';

String formatPenjualanTipe(String tipe) =>
    tipe == 'sales' ? 'Sales' : 'Kasir';

String formatPenjualanStatusBayar(String status) => switch (status) {
  'lunas' => 'Lunas',
  'belum_lunas' => 'Belum Lunas',
  _ => status,
};

String formatPenjualanVerifikasi(String? status) => switch (status) {
  'menunggu' => 'Menunggu Verifikasi',
  'diverifikasi' => 'Terverifikasi',
  'ditolak' => 'Ditolak',
  _ => status ?? '-',
};

String formatPenjualanMetode(String metode) => switch (metode) {
  'tunai' => 'Tunai',
  'transfer' => 'Transfer',
  'qris' => 'QRIS',
  'tempo' => 'Tempo',
  _ => metode,
};

/// Full-screen Detail Transaksi Penjualan.
class PenjualanDetailView extends StatefulWidget {
  const PenjualanDetailView({
    super.key,
    required this.item,
    required this.viewModel,
    required this.authViewModel,
    this.printerViewModel,
  });

  final PenjualanModel item;
  final PenjualanViewModel viewModel;
  final AuthViewModel authViewModel;
  final PrinterViewModel? printerViewModel;

  @override
  State<PenjualanDetailView> createState() => _PenjualanDetailViewState();
}

class _PenjualanDetailViewState extends State<PenjualanDetailView> {
  bool _processing = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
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

    return FScaffold(
      childPad: false,
      header: FHeader.nested(
        title: Text(item.nomorTransaksi),
        prefixes: [FHeaderAction.back(onPress: () => context.pop())],
      ),
      child: SingleChildScrollView(
        padding: AppResponsive.pagePadding(context),
        child: AppResponsiveContainer(
          maxWidth: 760,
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
                        FBadge(child: Text(formatPenjualanTipe(item.tipe))),
                        FBadge(
                          variant: item.statusPembayaran == 'lunas'
                              ? .primary
                              : .destructive,
                          child: Text(
                            formatPenjualanStatusBayar(item.statusPembayaran),
                          ),
                        ),
                        if (item.tipe == 'sales')
                          FBadge(
                            variant: item.statusVerifikasi == 'diverifikasi'
                                ? .secondary
                                : .outline,
                            child: Text(
                              formatPenjualanVerifikasi(item.statusVerifikasi),
                            ),
                          ),
                        FBadge(
                          variant: .outline,
                          child: Text(
                            formatPenjualanMetode(item.metodePembayaran),
                          ),
                        ),
                      ],
                    ),
                    if (item.cabang != null || item.gudang != null)
                      Text(
                        'Lokasi: ${item.gudang?.nama ?? item.cabang?.nama ?? '-'}',
                        style: context.theme.typography.body.xs2.copyWith(
                          color: context.theme.colors.mutedForeground,
                        ),
                      ),
                    if (item.nopolMobil != null && item.nopolMobil!.isNotEmpty)
                      Text(
                        'Kendaraan: ${item.nopolMobil}${item.namaDriver != null ? ' (${item.namaDriver})' : ''}',
                        style: context.theme.typography.body.xs2.copyWith(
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
                          style: context.theme.typography.body.sm.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          Formatters.rupiah(item.pembayaran),
                          style: context.theme.typography.body.sm.copyWith(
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
                  onPress: _processing
                      ? null
                      : () async {
                          final ok = await widget.printerViewModel!
                              .printPenjualan(item);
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
                  child: const Text('Cetak Struk'),
                ),
              if (canEdit)
                FButton(
                  variant: .outline,
                  prefix: const AppIcon(
                    HugeIcons.strokeRoundedCheckmarkCircle01,
                  ),
                  onPress: _processing
                      ? null
                      : () async {
                          setState(() => _processing = true);
                          final nextStatus = item.statusPembayaran == 'lunas'
                              ? 'belum_lunas'
                              : 'lunas';
                          final ok = await widget.viewModel
                              .updateStatusPembayaran(item.id, nextStatus);
                          if (!mounted) {
                            return;
                          }
                          setState(() => _processing = false);
                          if (ok) {
                            showAppToast(
                              this.context,
                              title: 'Status Pembayaran Diperbarui',
                              description:
                                  'Status diubah menjadi ${formatPenjualanStatusBayar(nextStatus)}.',
                            );
                            this.context.pop(true);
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
                  onPress: _processing
                      ? null
                      : () async {
                          setState(() => _processing = true);
                          final ok = await widget.viewModel.verifikasi(item.id);
                          if (!mounted) {
                            return;
                          }
                          setState(() => _processing = false);
                          if (ok) {
                            showAppToast(
                              this.context,
                              title: 'Pesanan Diverifikasi',
                              description: 'Stok berhasil dipotong.',
                            );
                            this.context.pop(true);
                          }
                        },
                  child: const Text('Verifikasi Pesanan Sales'),
                ),
              if (canDelete)
                FButton(
                  variant: .destructive,
                  prefix: const AppIcon(HugeIcons.strokeRoundedDelete01),
                  onPress: _processing
                      ? null
                      : () async {
                          final confirmed = await showAppConfirmDialog(
                            context,
                            title: 'Hapus Penjualan?',
                            message:
                                'Transaksi ${item.nomorTransaksi} akan dihapus permanen.',
                            confirmLabel: 'Hapus',
                            destructive: true,
                          );
                          if (!confirmed || !mounted) {
                            return;
                          }
                          setState(() => _processing = true);
                          final ok = await widget.viewModel.delete(item.id);
                          if (!mounted) {
                            return;
                          }
                          setState(() => _processing = false);
                          if (ok) {
                            showAppToast(
                              this.context,
                              title: 'Transaksi Dihapus',
                            );
                            this.context.pop(true);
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
}
