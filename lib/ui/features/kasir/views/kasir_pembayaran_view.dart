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
      text: widget.viewModel.totalDiskon > 0
          ? widget.viewModel.totalDiskon.toStringAsFixed(0)
          : '',
    );
    _bayarController = TextEditingController(
      text: widget.viewModel.totalBayar > 0
          ? widget.viewModel.totalBayar.toStringAsFixed(0)
          : '',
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
        final formatted = total.toStringAsFixed(0);
        if (_bayarController.text != formatted) {
          _bayarController.text = formatted;
        }
        widget.viewModel.setPembayaran(total);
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
                      style: context.theme.typography.body.md.copyWith(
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
                    padding: AppResponsive.pagePadding(context),
                    child: AppResponsiveContainer(
                      maxWidth: 680,
                      child: Column(
                        crossAxisAlignment: .stretch,
                        spacing: 14,
                        children: [
                          for (var i = 0; i < vm.cart.length; i++)
                            _CartItemCard(
                              item: vm.cart[i],
                              onDecrement: () => vm.updateCartQty(i, -1),
                              onIncrement: () => vm.updateCartQty(i, 1),
                              onChangeSatuan: (opt) =>
                                  vm.changeCartSatuan(i, opt),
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
                                      double.tryParse(val.text) ?? 0,
                                    ),
                                  ),
                                  label: const Text('Potongan (Rp)'),
                                  hint: '0',
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                              Expanded(
                                child: FTextField(
                                  control: .managed(
                                    controller: _bayarController,
                                    onChange: (val) => vm.setPembayaran(
                                      double.tryParse(val.text) ?? 0,
                                    ),
                                  ),
                                  label: const Text('Nominal Bayar (Rp)'),
                                  hint: '0',
                                  keyboardType: TextInputType.number,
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

class _CartItemCard extends StatelessWidget {
  const _CartItemCard({
    required this.item,
    required this.onDecrement,
    required this.onIncrement,
    required this.onChangeSatuan,
  });

  final CartItem item;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;
  final ValueChanged<SatuanOptionModel> onChangeSatuan;

  @override
  Widget build(BuildContext context) => AppCard(
    title: Text(item.produk.nama),
    subtitle: Text(
      '${Formatters.rupiah(item.hargaSatuan)} / ${item.satuanNama}',
    ),
    child: Column(
      crossAxisAlignment: .stretch,
      spacing: 10,
      children: [
        if (item.produk.satuanOptions.length > 1)
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final opt in item.produk.satuanOptions)
                FButton(
                  size: .sm,
                  mainAxisSize: .min,
                  variant: opt.kode == item.satuanKode ? .primary : .outline,
                  onPress: () => onChangeSatuan(opt),
                  child: Text(opt.nama),
                ),
            ],
          ),
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Row(
              spacing: 8,
              children: [
                FButton.icon(
                  variant: .outline,
                  size: .sm,
                  onPress: onDecrement,
                  child: const AppIcon(HugeIcons.strokeRoundedRemove01),
                ),
                Text(
                  '${item.qty}',
                  style: context.theme.typography.body.md.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                FButton.icon(
                  variant: .outline,
                  size: .sm,
                  onPress: onIncrement,
                  child: const AppIcon(HugeIcons.strokeRoundedAdd01),
                ),
              ],
            ),
            Text(
              Formatters.rupiah(item.subtotal),
              style: context.theme.typography.body.md.copyWith(
                fontWeight: FontWeight.w700,
                color: context.theme.colors.primary,
              ),
            ),
          ],
        ),
      ],
    ),
  );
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
                    ? context.theme.typography.body.md
                    : context.theme.typography.body.sm)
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
                    ? context.theme.typography.body.md
                    : context.theme.typography.body.sm)
                .copyWith(
                  fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
                  color: context.theme.colors.foreground,
                ),
      ),
    ],
  );
}
