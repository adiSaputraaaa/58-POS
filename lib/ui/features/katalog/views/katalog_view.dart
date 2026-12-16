import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';

import '../../../../core/router/route_observer.dart';
import '../../../../core/utils/formatters.dart';
import '../../../core/app_card.dart';
import '../../../core/app_shell.dart';
import '../../../core/product_image.dart';
import '../../../core/refresh_and_skeleton.dart';
import '../../../core/responsive.dart';
import '../../../core/state_widgets.dart';
import '../view_models/katalog_view_model.dart';

class KatalogView extends StatefulWidget {
  const KatalogView({
    super.key,
    required this.viewModel,
    this.showBackButton = false,
  });

  final KatalogViewModel viewModel;
  final bool showBackButton;

  @override
  State<KatalogView> createState() => _KatalogViewState();
}

class _KatalogViewState extends State<KatalogView> with AutoRefreshRouteMixin {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        widget.viewModel.loadKatalog();
      }
    });
  }

  @override
  void onAutoRefresh() {
    widget.viewModel.loadKatalog(search: _searchController.text);
  }

  Future<void> _refresh() =>
      widget.viewModel.loadKatalog(search: _searchController.text);

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FScaffold(
    childPad: false,
    header: AppPageHeader(
      title: const Text('Katalog Produk'),
      showBackButton: widget.showBackButton,
    ),
    child: Column(
      spacing: 12,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: AppResponsiveContainer(
            maxWidth: 1200,
            child: FTextField(
              control: .managed(controller: _searchController),
              hint: 'Cari nama atau kode produk...',
              onSubmit: (value) => widget.viewModel.loadKatalog(search: value),
            ),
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
              if (widget.viewModel.produks.isEmpty) {
                return AppRefreshableEmptyScroll(
                  onRefresh: _refresh,
                  child: const AppEmptyState(
                    title: 'Produk Tidak Ditemukan',
                    subtitle: 'Coba gunakan kata kunci pencarian lain.',
                  ),
                );
              }

              return AppRefreshable(
                onRefresh: _refresh,
                child: AppResponsiveCardList(
                  itemCount: widget.viewModel.produks.length,
                  hasMore: widget.viewModel.hasMore,
                  isLoadingMore: widget.viewModel.isLoadingMore,
                  onLoadMore: widget.viewModel.loadMore,
                  itemBuilder: (context, index) {
                  final produk = widget.viewModel.produks[index];
                  final tersedia = produk.isStokTersedia ?? true;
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
                              gambarUrl: produk.gambarUrl,
                              gambar: produk.gambar,
                              size: 72,
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: .start,
                                spacing: 4,
                                children: [
                                  Text(
                                    produk.nama,
                                    style: context.theme.typography.body.sm
                                        .copyWith(
                                          fontWeight: FontWeight.w600,
                                          color:
                                              context.theme.colors.foreground,
                                        ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text(
                                    produk.kodeProduk ?? '-',
                                    style: context.theme.typography.body.xs2
                                        .copyWith(
                                          color: context
                                              .theme
                                              .colors
                                              .mutedForeground,
                                        ),
                                  ),
                                  Row(
                                    mainAxisAlignment: .spaceBetween,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          Formatters.rupiah(produk.hargaJual),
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
                                      FBadge(
                                        variant: tersedia
                                            ? .primary
                                            : .destructive,
                                        child: Text(
                                          produk.statusStok ??
                                              (tersedia
                                                  ? 'Tersedia'
                                                  : 'Stok Habis'),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        if (produk.satuanOptions.isNotEmpty)
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: [
                              for (final opt in produk.satuanOptions)
                                FBadge(
                                  variant: .secondary,
                                  child: Text(
                                    '${opt.nama}: ${Formatters.rupiah(opt.hargaJual)}',
                                  ),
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
