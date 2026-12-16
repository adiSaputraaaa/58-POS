import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../core/router/app_routes.dart';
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
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        widget.viewModel.load();
      }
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

  Future<void> _openForm({ProdukModel? existing}) async {
    await context.push<bool>(AppRoutes.produkForm, extra: existing);
  }

  @override
  Widget build(BuildContext context) {
    final canManage = widget.authViewModel.rbac.canManageProduk;

    return FScaffold(
      childPad: false,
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
                    hasMore: widget.viewModel.hasMore,
                    isLoadingMore: widget.viewModel.isLoadingMore,
                    onLoadMore: widget.viewModel.loadMore,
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
                                      style: context.theme.typography.body.sm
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
                                      style: context.theme.typography.body.xs2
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
                                              .xs2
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
                                style: context.theme.typography.body.xs2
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
                                      style: context.theme.typography.body.xs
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
                                        style: context.theme.typography.body.xs2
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
                                style: context.theme.typography.body.xs2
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
                                              .xs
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
                                  )
                              else
                                Row(
                                  mainAxisAlignment: .spaceBetween,
                                  spacing: 8,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        '${Formatters.rupiah(p.hargaJual)} / $satuanKecil',
                                        style: context.theme.typography.body.xs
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
