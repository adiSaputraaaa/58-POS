import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../core/utils/formatters.dart';
import '../../../../data/models/produk_model.dart';
import '../../../core/app_card.dart';
import '../../../core/app_icon.dart';
import '../../../core/app_shell.dart';
import '../../../core/confirm_dialog.dart';
import '../../../core/product_image.dart';
import '../../../core/responsive.dart';
import '../../../core/state_widgets.dart';
import '../view_models/kasir_view_model.dart';

/// Full-screen checkout page used on mobile / portrait devices.
class KasirPembayaranView extends StatelessWidget {
  const KasirPembayaranView({super.key, required this.viewModel});

  final KasirViewModel viewModel;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: viewModel,
    builder: (context, _) => FScaffold(
      childPad: false,
      header: AppPageHeader(
        title: Text(
          viewModel.tipeTransaksi == 'sales'
              ? 'Pembayaran Sales'
              : 'Pembayaran Kasir',
        ),
        showBackButton: true,
      ),
      child: KasirPembayaranPanel(
        viewModel: viewModel,
        showPanelHeader: false,
        onCheckoutSuccess: () {
          if (context.mounted && context.canPop()) {
            context.pop();
          }
        },
      ),
    ),
  );
}

/// Reusable checkout & cart panel.
///
/// Rendered full-screen inside [KasirPembayaranView] on phones, and docked
/// on the right side inside `FResizable` on landscape tablets & desktops.
class KasirPembayaranPanel extends StatefulWidget {
  const KasirPembayaranPanel({
    super.key,
    required this.viewModel,
    this.showPanelHeader = false,
    this.onCheckoutSuccess,
  });

  final KasirViewModel viewModel;
  final bool showPanelHeader;
  final VoidCallback? onCheckoutSuccess;

  @override
  State<KasirPembayaranPanel> createState() => _KasirPembayaranPanelState();
}

class _KasirPembayaranPanelState extends State<KasirPembayaranPanel> {
  late final TextEditingController _diskonController;
  late final TextEditingController _bayarController;
  late final TextEditingController _catatanController;
  double _lastSyncedTotal = -1;

  @override
  void initState() {
    super.initState();
    _diskonController = TextEditingController(
      text: AppNumberUtils.thousands(
        widget.viewModel.totalDiskon,
        emptyIfZero: true,
      ),
    );
    _bayarController = TextEditingController(
      text: AppNumberUtils.thousands(
        widget.viewModel.totalBayar,
        emptyIfZero: true,
      ),
    );
    _catatanController = TextEditingController();
    _syncDefaultPayment();
    widget.viewModel.addListener(_onViewModelChanged);
  }

  @override
  void didUpdateWidget(covariant KasirPembayaranPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.viewModel != widget.viewModel) {
      oldWidget.viewModel.removeListener(_onViewModelChanged);
      widget.viewModel.addListener(_onViewModelChanged);
      _syncDefaultPayment();
    }
  }

  @override
  void dispose() {
    widget.viewModel.removeListener(_onViewModelChanged);
    _diskonController.dispose();
    _bayarController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  void _onViewModelChanged() {
    if (!mounted) {
      return;
    }
    _syncDefaultPayment();
  }

  void _syncDefaultPayment() {
    final total = widget.viewModel.totalBayar;
    if (total != _lastSyncedTotal) {
      _lastSyncedTotal = total;
      if (widget.viewModel.cart.isEmpty) {
        _diskonController.text = '';
        _bayarController.text = '';
        _catatanController.text = '';
      } else {
        final formatted = AppNumberUtils.thousands(total);
        if (_bayarController.text != formatted) {
          _bayarController.text = formatted;
        }
        if (widget.viewModel.pembayaran != total) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && widget.viewModel.totalBayar == total) {
              widget.viewModel.setPembayaran(total);
            }
          });
        }
      }
    }
  }

  Future<void> _openQuickAddCustomerDialog() async {
    final namaCtrl = TextEditingController();
    final hpCtrl = TextEditingController();
    final alamatCtrl = TextEditingController();

    await showFDialog<void>(
      context: context,
      builder: (dialogContext, style, animation) => AppDialog(
        style: style,
        animation: animation,
        title: const Text('Tambah Pelanggan Baru'),
        body: Column(
          mainAxisSize: .min,
          spacing: 12,
          children: [
            FTextField(
              control: .managed(controller: namaCtrl),
              label: const Text('Nama Pelanggan'),
              hint: 'Masukkan nama',
            ),
            FTextField(
              control: .managed(controller: hpCtrl),
              label: const Text('Nomor HP'),
              hint: '08xxxx',
            ),
            FTextField(
              control: .managed(controller: alamatCtrl),
              label: const Text('Alamat'),
              hint: 'Alamat pelanggan',
            ),
          ],
        ),
        actions: [
          FButton(
            variant: .outline,
            size: .sm,
            onPress: () => Navigator.of(dialogContext).pop(),
            child: const Text('Batal'),
          ),
          FButton(
            size: .sm,
            onPress: () async {
              if (namaCtrl.text.trim().isEmpty) {
                return;
              }
              final created = await widget.viewModel.quickAddCustomer(
                nama: namaCtrl.text.trim(),
                nomorHp: hpCtrl.text.trim(),
                alamat: alamatCtrl.text.trim(),
              );
              if (dialogContext.mounted && created != null) {
                Navigator.of(dialogContext).pop();
                if (mounted) {
                  showAppToast(
                    context,
                    title: 'Pelanggan Ditambahkan',
                    description: created.nama,
                  );
                }
              }
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  Future<void> _handleCheckout() async {
    final trx = await widget.viewModel.checkout(
      catatan: _catatanController.text,
    );
    if (!mounted) {
      return;
    }
    if (trx != null) {
      _diskonController.clear();
      _bayarController.clear();
      _catatanController.clear();
      showAppToast(
        context,
        title: 'Transaksi Berhasil',
        description:
            'No: ${trx.nomorTransaksi} · ${Formatters.rupiah(trx.totalHarga)}',
      );
      widget.onCheckoutSuccess?.call();
    } else if (widget.viewModel.errorMessage != null) {
      showAppToast(
        context,
        title: 'Transaksi Gagal',
        description: widget.viewModel.errorMessage,
        isError: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.viewModel,
    builder: (context, _) {
      final vm = widget.viewModel;

      return Column(
        crossAxisAlignment: .stretch,
        children: [
          if (widget.showPanelHeader) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      vm.tipeTransaksi == 'sales'
                          ? 'Pembayaran Sales'
                          : 'Pembayaran Kasir',
                      style: context.theme.typography.body.sm.copyWith(
                        fontWeight: FontWeight.w700,
                        color: context.theme.colors.foreground,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (vm.cart.isNotEmpty)
                    FBadge(
                      variant: .secondary,
                      child: Text('${vm.totalItemsCount} item'),
                    ),
                ],
              ),
            ),
            const FDivider(style: .delta(padding: .value(.zero))),
          ],
          Expanded(
            child: vm.cart.isEmpty
                ? const AppEmptyState(
                    title: 'Keranjang Masih Kosong',
                    subtitle: 'Ketuk produk di sebelah kiri untuk mulai transaksi.',
                  )
                : SingleChildScrollView(
                    padding: widget.showPanelHeader
                        ? const EdgeInsets.fromLTRB(16, 12, 16, 16)
                        : EdgeInsets.fromLTRB(
                            AppResponsive.pagePadding(context).left,
                            12,
                            AppResponsive.pagePadding(context).right,
                            AppResponsive.pagePadding(context).bottom,
                          ),
                    child: AppResponsiveContainer(
                      maxWidth: 680,
                      child: Column(
                        crossAxisAlignment: .stretch,
                        spacing: 12,
                        children: [
                          FTileGroup(
                            divider: .full,
                            children: [
                              for (var i = 0; i < vm.cart.length; i++)
                                FTile.raw(
                                  child: _CompactCartItemRow(
                                    item: vm.cart[i],
                                    onDecrement: () => vm.updateCartQty(i, -1),
                                    onIncrement: () => vm.updateCartQty(i, 1),
                                    onRemove: () => vm.removeFromCart(i),
                                    onChangeSatuan: (opt) =>
                                        vm.changeCartSatuan(i, opt),
                                  ),
                                ),
                            ],
                          ),

                          const FDivider(),

                          Row(
                            spacing: 8,
                            children: [
                              Expanded(
                                child: FSelect<int>.rich(
                                  label: const Text('Pelanggan (Opsional)'),
                                  hint: 'Pelanggan Umum',
                                  format: (id) {
                                    final match = vm.customers
                                        .where((c) => c.id == id)
                                        .firstOrNull;
                                    return match?.nama ?? 'Pelanggan Umum';
                                  },
                                  control: .lifted(
                                    value: vm.selectedCustomer?.id,
                                    onChange: (id) {
                                      final match = vm.customers
                                          .where((c) => c.id == id)
                                          .firstOrNull;
                                      vm.selectCustomer(match);
                                    },
                                  ),
                                  children: [
                                    for (final c in vm.customers)
                                      .item(title: Text(c.nama), value: c.id),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 22),
                                child: FButton.icon(
                                  variant: .outline,
                                  onPress: _openQuickAddCustomerDialog,
                                  child: const AppIcon(
                                    HugeIcons.strokeRoundedUserAdd01,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          if (vm.tipeTransaksi == 'sales' &&
                              vm.kendaraans.isNotEmpty)
                            FSelect<int>.rich(
                              label: const Text('Kendaraan Pengiriman'),
                              hint: 'Pilih kendaraan',
                              format: (id) {
                                final k = vm.kendaraans
                                    .where((e) => e.id == id)
                                    .firstOrNull;
                                return k != null
                                    ? '${k.nopol} (${k.driver?.name ?? '-'})'
                                    : '-';
                              },
                              control: .lifted(
                                value: vm.selectedKendaraan?.id,
                                onChange: (id) {
                                  final k = vm.kendaraans
                                      .where((e) => e.id == id)
                                      .firstOrNull;
                                  vm.selectKendaraan(k);
                                },
                              ),
                              children: [
                                for (final k in vm.kendaraans)
                                  .item(
                                    title: Text(
                                      '${k.nopol} - ${k.driver?.name ?? '-'}',
                                    ),
                                    value: k.id,
                                  ),
                              ],
                            ),

                          FSelect<String>.rich(
                            label: const Text('Metode Pembayaran'),
                            format: (m) => switch (m) {
                              'tunai' => 'Tunai',
                              'transfer' => 'Transfer',
                              'qris' => 'QRIS',
                              'tempo' => 'Tempo / Hutang',
                              _ => m,
                            },
                            control: .lifted(
                              value: vm.metodePembayaran,
                              onChange: (val) {
                                if (val != null) {
                                  vm.setMetodePembayaran(val);
                                }
                              },
                            ),
                            children: [
                              .item(title: const Text('Tunai'), value: 'tunai'),
                              .item(
                                title: const Text('Transfer'),
                                value: 'transfer',
                              ),
                              .item(title: const Text('QRIS'), value: 'qris'),
                              .item(
                                title: const Text('Tempo / Hutang'),
                                value: 'tempo',
                              ),
                            ],
                          ),

                          Row(
                            spacing: 12,
                            children: [
                              Expanded(
                                child: FTextField(
                                  control: .managed(
                                    controller: _diskonController,
                                    onChange: (val) => vm.setTotalDiskon(
                                      AppNumberUtils.parseDouble(val.text),
                                    ),
                                  ),
                                  label: const Text('Potongan (Rp)'),
                                  hint: '0',
                                  keyboardType: TextInputType.number,
                                  inputFormatters: AppInputFormatters.rupiah(),
                                ),
                              ),
                              Expanded(
                                child: FTextField(
                                  control: .managed(
                                    controller: _bayarController,
                                    onChange: (val) => vm.setPembayaran(
                                      AppNumberUtils.parseDouble(val.text),
                                    ),
                                  ),
                                  label: const Text('Nominal Bayar (Rp)'),
                                  hint: '0',
                                  keyboardType: TextInputType.number,
                                  inputFormatters: AppInputFormatters.rupiah(),
                                ),
                              ),
                            ],
                          ),

                          FTextField(
                            control: .managed(controller: _catatanController),
                            label: const Text('Catatan (Opsional)'),
                            hint: 'Tulis catatan transaksi...',
                          ),

                          AppCard(
                            child: Column(
                              spacing: 6,
                              children: [
                                _SummaryRow(
                                  label: 'Subtotal',
                                  value: Formatters.rupiah(vm.totalHarga),
                                ),
                                _SummaryRow(
                                  label: 'Diskon',
                                  value:
                                      '- ${Formatters.rupiah(vm.totalDiskon)}',
                                ),
                                const FDivider(),
                                _SummaryRow(
                                  label: 'Total Bayar',
                                  value: Formatters.rupiah(vm.totalBayar),
                                  bold: true,
                                ),
                                _SummaryRow(
                                  label: 'Kembalian',
                                  value: Formatters.rupiah(vm.kembalian),
                                ),
                              ],
                            ),
                          ),

                          FButton(
                            onPress: vm.isCheckingOut ? null : _handleCheckout,
                            prefix: vm.isCheckingOut
                                ? const FCircularProgress.loader()
                                : const AppIcon(HugeIcons.strokeRoundedTick01),
                            child: Text(
                              vm.isCheckingOut
                                  ? 'Menyimpan...'
                                  : 'Selesaikan Transaksi',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
          ),
        ],
      );
    },
  );
}

class _CompactCartItemRow extends StatelessWidget {
  const _CompactCartItemRow({
    required this.item,
    required this.onDecrement,
    required this.onIncrement,
    required this.onRemove,
    required this.onChangeSatuan,
  });

  final CartItem item;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;
  final VoidCallback onRemove;
  final ValueChanged<SatuanOptionModel> onChangeSatuan;

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;
    final typo = context.theme.typography.body;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Column(
        crossAxisAlignment: .stretch,
        spacing: 6,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 8,
            children: [
              AppProductImage(
                gambarUrl: item.produk.gambarUrl,
                gambar: item.produk.gambar,
                size: 36,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  spacing: 1,
                  children: [
                    Text(
                      item.produk.nama,
                      style: typo.xs.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colors.foreground,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      '@ ${Formatters.rupiah(item.hargaSatuan)} / ${item.satuanNama}',
                      style: typo.xs2.copyWith(color: colors.mutedForeground),
                    ),
                  ],
                ),
              ),
              Text(
                Formatters.rupiah(item.subtotal),
                style: typo.xs.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colors.primary,
                ),
              ),
              FTappable(
                onPress: onRemove,
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: AppIcon(
                    HugeIcons.strokeRoundedDelete01,
                    size: 16,
                    color: colors.destructive,
                  ),
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: .spaceBetween,
            spacing: 8,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.card,
                  borderRadius: context.theme.style.borderRadius.sm,
                  border: Border.all(color: colors.border),
                ),
                child: Row(
                  mainAxisSize: .min,
                  children: [
                    FTappable(
                      onPress: onDecrement,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        child: AppIcon(
                          HugeIcons.strokeRoundedRemove01,
                          size: 14,
                          color: colors.foreground,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Text(
                        '${item.qty}',
                        style: typo.xs.copyWith(
                          fontWeight: FontWeight.w700,
                          color: colors.foreground,
                        ),
                      ),
                    ),
                    FTappable(
                      onPress: onIncrement,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        child: AppIcon(
                          HugeIcons.strokeRoundedAdd01,
                          size: 14,
                          color: colors.foreground,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (item.produk.satuanOptions.length > 1)
                Flexible(
                  child: Wrap(
                    spacing: 4,
                    runSpacing: 4,
                    alignment: WrapAlignment.end,
                    children: [
                      for (final opt in item.produk.satuanOptions)
                        FTappable(
                          onPress: () => onChangeSatuan(opt),
                          child: FBadge(
                            variant: opt.kode == item.satuanKode
                                ? .primary
                                : .outline,
                            child: Text(opt.nama),
                          ),
                        ),
                    ],
                  ),
                )
              else
                FBadge(variant: .outline, child: Text(item.satuanNama)),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.bold = false,
  });

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: .spaceBetween,
    children: [
      Text(
        label,
        style:
            (bold
                    ? context.theme.typography.body.sm
                    : context.theme.typography.body.xs)
                .copyWith(
                  fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
                  color: bold
                      ? context.theme.colors.foreground
                      : context.theme.colors.mutedForeground,
                ),
      ),
      Text(
        value,
        style:
            (bold
                    ? context.theme.typography.body.sm
                    : context.theme.typography.body.xs)
                .copyWith(
                  fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
                  color: context.theme.colors.foreground,
                ),
      ),
    ],
  );
}
