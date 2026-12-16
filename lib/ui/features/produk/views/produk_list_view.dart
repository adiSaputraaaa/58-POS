import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../core/router/route_observer.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../data/models/produk_model.dart';
import '../../../core/action_menu.dart';
import '../../../core/app_card.dart';
import '../../../core/app_icon.dart';
import '../../../core/app_shell.dart';
import '../../../core/confirm_dialog.dart';
import '../../../core/product_image.dart';
import '../../../core/refresh_and_skeleton.dart';
import '../../../core/responsive.dart';
import '../../../core/state_widgets.dart';
import '../../auth/view_models/auth_view_model.dart';
import '../view_models/produk_view_model.dart';

class ProdukListView extends StatefulWidget {
  const ProdukListView({
    super.key,
    required this.viewModel,
    required this.authViewModel,
  });

  final ProdukViewModel viewModel;
  final AuthViewModel authViewModel;

  @override
  State<ProdukListView> createState() => _ProdukListViewState();
}

class _ProdukListViewState extends State<ProdukListView>
    with AutoRefreshRouteMixin {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    widget.viewModel.load();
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

  Future<void> _openForm({ProdukModel? existing}) async {
    final namaCtrl = TextEditingController(text: existing?.nama ?? '');
    final kodeCtrl = TextEditingController(text: existing?.kodeProduk ?? '');
    final satuanKecilCtrl = TextEditingController(
      text: existing?.namaSatuanKecil ?? 'Pcs',
    );
    final satuanBesarCtrl = TextEditingController(
      text: existing?.namaSatuanBesar ?? '',
    );
    final konversiCtrl = TextEditingController(
      text: existing?.konversi?.toString() ?? '1',
    );
    final hargaBeliCtrl = TextEditingController(
      text: existing != null ? existing.hargaBeli.toStringAsFixed(0) : '',
    );
    final hargaJualCtrl = TextEditingController(
      text: existing != null ? existing.hargaJual.toStringAsFixed(0) : '',
    );

    await showFSheet<void>(
      context: context,
      side: .btt,
      builder: (sheetContext) => FScaffold(
        header: FHeader.nested(
          title: Text(existing == null ? 'Tambah Produk' : 'Edit Produk'),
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
              FTextField(
                control: .managed(controller: namaCtrl),
                label: const Text('Nama Produk'),
                hint: 'Contoh: Beras 5kg',
              ),
              FTextField(
                control: .managed(controller: kodeCtrl),
                label: const Text('Kode Produk (Opsional)'),
                hint: 'Otomatis jika dikosongkan',
              ),
              Row(
                spacing: 12,
                children: [
                  Expanded(
                    child: FTextField(
                      control: .managed(controller: hargaBeliCtrl),
                      label: const Text('Harga Beli (Rp)'),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  Expanded(
                    child: FTextField(
                      control: .managed(controller: hargaJualCtrl),
                      label: const Text('Harga Jual (Rp)'),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              Row(
                spacing: 12,
                children: [
                  Expanded(
                    child: FTextField(
                      control: .managed(controller: satuanKecilCtrl),
                      label: const Text('Satuan Kecil'),
                      hint: 'Pcs / Kg',
                    ),
                  ),
                  Expanded(
                    child: FTextField(
                      control: .managed(controller: satuanBesarCtrl),
                      label: const Text('Satuan Besar'),
                      hint: 'Dus / Karung',
                    ),
                  ),
                ],
              ),
              FTextField(
                control: .managed(controller: konversiCtrl),
                label: const Text('Konversi (Isi per Satuan Besar)'),
                keyboardType: TextInputType.number,
              ),
              FButton(
                prefix: const AppIcon(HugeIcons.strokeRoundedFloppyDisk),
                onPress: () async {
                  if (namaCtrl.text.trim().isEmpty) {
                    return;
                  }
                  final ok = await widget.viewModel.saveProduk(
                    id: existing?.id,
                    payload: {
                      'nama': namaCtrl.text.trim(),
                      if (kodeCtrl.text.trim().isNotEmpty)
                        'kode_produk': kodeCtrl.text.trim(),
                      'nama_satuan_kecil': satuanKecilCtrl.text.trim(),
                      if (satuanBesarCtrl.text.trim().isNotEmpty)
                        'nama_satuan_besar': satuanBesarCtrl.text.trim(),
                      'konversi': int.tryParse(konversiCtrl.text) ?? 1,
                      'harga_beli': double.tryParse(hargaBeliCtrl.text) ?? 0,
                      'harga_jual': double.tryParse(hargaJualCtrl.text) ?? 0,
                    },
                  );
                  if (sheetContext.mounted && ok) {
                    Navigator.of(sheetContext).pop();
                    if (mounted) {
                      showAppToast(
                        context,
                        title: existing == null
                            ? 'Produk Ditambahkan'
                            : 'Produk Diperbarui',
                      );
                    }
                  }
                },
                child: const Text('Simpan Produk'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final canManage = widget.authViewModel.rbac.canManageProduk;

    return FScaffold(
      header: AppPageHeader(
        title: const Text('Produk'),
        suffixes: [
          if (canManage)
            FHeaderAction(
              icon: const AppIcon(HugeIcons.strokeRoundedAdd01),
              onPress: () => _openForm(),
            ),
        ],
      ),
      child: Column(
        spacing: 10,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: FTextField(
              control: .managed(controller: _searchController),
              hint: 'Cari nama atau kode produk...',
              onSubmit: (v) => widget.viewModel.load(search: v),
            ),
          ),
          const FDivider(style: .delta(padding: .value(.zero))),
          Expanded(
            child: ListenableBuilder(
              listenable: widget.viewModel,
              builder: (context, _) {
                if (widget.viewModel.isLoading) {
                  return const AppCardListSkeleton(showImage: true);
                }
                if (widget.viewModel.errorMessage != null) {
                  return AppRefreshableEmptyScroll(
                    onRefresh: _refresh,
                    child: AppErrorState(
                      message: widget.viewModel.errorMessage!,
                      onRetry: _refresh,
                    ),
                  );
                }
                if (widget.viewModel.items.isEmpty) {
                  return AppRefreshableEmptyScroll(
                    onRefresh: _refresh,
                    child: const AppEmptyState(
                      title: 'Belum Ada Produk',
                      subtitle: 'Tambahkan produk untuk mulai berjualan.',
                    ),
                  );
                }

                return AppRefreshable(
                  onRefresh: _refresh,
                  child: AppResponsiveCardList(
                    itemCount: widget.viewModel.items.length,
                    itemBuilder: (context, index) {
                    final p = widget.viewModel.items[index];
                    final satuanKecil = p.namaSatuanKecil ?? 'Pcs';
                    final totalStokKecil =
                        '${Formatters.number(p.totalStok)} $satuanKecil';
                    final stokUtama =
                        (p.stokFormatted != null &&
                            p.stokFormatted!.trim().isNotEmpty)
                        ? p.stokFormatted!
                        : totalStokKecil;
                    final showStokSub = stokUtama != totalStokKecil;

                    return AppCard(
                      child: Column(
                        crossAxisAlignment: .start,
                        spacing: 10,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 12,
                            children: [
                              AppProductImage(
                                gambarUrl: p.gambarUrl,
                                gambar: p.gambar,
                                size: 56,
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: .start,
                                  spacing: 2,
                                  children: [
                                    Text(
                                      p.nama,
                                      style: context.theme.typography.body.md
                                          .copyWith(
                                            fontWeight: FontWeight.w700,
                                            color:
                                                context.theme.colors.foreground,
                                          ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Text(
                                      p.kodeProduk ?? '-',
                                      style: context.theme.typography.body.xs
                                          .copyWith(
                                            color: context
                                                .theme
                                                .colors
                                                .mutedForeground,
                                          ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    if (p.ringkasanKonversi != null &&
                                        p.ringkasanKonversi!.isNotEmpty)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 2),
                                        child: Text(
                                          p.ringkasanKonversi!,
                                          style: context
                                              .theme
                                              .typography
                                              .body
                                              .xs
                                              .copyWith(
                                                color: context
                                                    .theme
                                                    .colors
                                                    .mutedForeground,
                                              ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              if (canManage)
                                AppActionMenu(
                                  onEdit: () => _openForm(existing: p),
                                  onDelete: () async {
                                    final ok = await showAppConfirmDialog(
                                      context,
                                      title: 'Hapus Produk?',
                                      message:
                                          'Produk "${p.nama}" akan dihapus.',
                                      confirmLabel: 'Hapus',
                                      destructive: true,
                                    );
                                    if (ok) {
                                      await widget.viewModel.deleteProduk(p.id);
                                    }
                                  },
                                ),
                            ],
                          ),
                          const FDivider(style: .delta(padding: .value(.zero))),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: .spaceBetween,
                            spacing: 8,
                            children: [
                              Text(
                                'Total Stok',
                                style: context.theme.typography.body.xs
                                    .copyWith(
                                      color:
                                          context.theme.colors.mutedForeground,
                                    ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: .end,
                                  children: [
                                    Text(
                                      stokUtama,
                                      style: context.theme.typography.body.sm
                                          .copyWith(
                                            fontWeight: FontWeight.w600,
                                            color:
                                                context.theme.colors.foreground,
                                          ),
                                      textAlign: TextAlign.end,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    if (showStokSub)
                                      Text(
                                        '($totalStokKecil)',
                                        style: context.theme.typography.body.xs
                                            .copyWith(
                                              color: context
                                                  .theme
                                                  .colors
                                                  .mutedForeground,
                                            ),
                                        textAlign: TextAlign.end,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: .start,
                            spacing: 4,
                            children: [
                              Text(
                                'Harga Jual',
                                style: context.theme.typography.body.xs
                                    .copyWith(
                                      color:
                                          context.theme.colors.mutedForeground,
                                    ),
                              ),
                              if (p.satuanOptions.isNotEmpty)
                                for (final opt in p.satuanOptions)
                                  Row(
                                    mainAxisAlignment: .spaceBetween,
                                    spacing: 8,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          '${Formatters.rupiah(opt.hargaJual)} / ${opt.nama}',
                                          style: context
                                              .theme
                                              .typography
                                              .body
                                              .sm
                                              .copyWith(
                                                fontWeight: FontWeight.w700,
                                                color: context
                                                    .theme
                                                    .colors
                                                    .primary,
                                              ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      Text(
                                        'Beli: ${Formatters.rupiah(opt.hargaBeli)}',
                                        style: context.theme.typography.body.xs
                                            .copyWith(
                                              color: context
                                                  .theme
                                                  .colors
                                                  .mutedForeground,
                                            ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  )
                              else
                                Row(
                                  mainAxisAlignment: .spaceBetween,
                                  spacing: 8,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        '${Formatters.rupiah(p.hargaJual)} / $satuanKecil',
                                        style: context.theme.typography.body.sm
                                            .copyWith(
                                              fontWeight: FontWeight.w700,
                                              color:
                                                  context.theme.colors.primary,
                                            ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Text(
                                      'Beli: ${Formatters.rupiah(p.hargaBeli)}',
                                      style: context.theme.typography.body.xs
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
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
