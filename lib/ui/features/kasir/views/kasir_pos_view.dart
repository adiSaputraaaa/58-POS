import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/router/route_observer.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../data/models/produk_model.dart';
import '../../../core/app_card.dart';
import '../../../core/app_icon.dart';
import '../../../core/app_shell.dart';
import '../../../core/product_image.dart';
import '../../../core/refresh_and_skeleton.dart';
import '../../../core/responsive.dart';
import '../../../core/state_widgets.dart';
import '../../auth/view_models/auth_view_model.dart';
import '../view_models/kasir_view_model.dart';
import 'kasir_pembayaran_view.dart';

class KasirPosView extends StatefulWidget {
  const KasirPosView({
    super.key,
    required this.viewModel,
    required this.authViewModel,
  });

  final KasirViewModel viewModel;
  final AuthViewModel authViewModel;

  @override
  State<KasirPosView> createState() => _KasirPosViewState();
}

class _KasirPosViewState extends State<KasirPosView>
    with AutoRefreshRouteMixin {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final user = widget.authViewModel.user;
    final rbac = widget.authViewModel.rbac;
    widget.viewModel.initialize(
      isOwner: rbac.isOwner,
      isSalesUser: rbac.isSales,
      userCabangId: user?.cabangId,
      userGudangId: user?.gudangId,
    );
  }

  @override
  void onAutoRefresh() {
    widget.viewModel.loadProducts(search: _searchController.text);
  }

  Future<void> _refresh() =>
      widget.viewModel.loadProducts(search: _searchController.text);

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _addProduct(ProdukModel product) {
    widget.viewModel.addToCart(product);
    showAppToast(
      context,
      title: 'Masuk Keranjang',
      description: product.nama,
    );
  }

  Widget _buildProductCard(BuildContext context, ProdukModel product) =>
      FTappable(
        onPress: () => _addProduct(product),
        child: AppCard(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 12,
            children: [
              AppProductImage(
                gambarUrl: product.gambarUrl,
                gambar: product.gambar,
                size: 68,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  spacing: 4,
                  children: [
                    Text(
                      product.nama,
                      style: context.theme.typography.body.md.copyWith(
                        fontWeight: FontWeight.w600,
                        color: context.theme.colors.foreground,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      '${product.kodeProduk ?? '-'} · Stok: ${product.stokFormatted ?? Formatters.number(product.stok)}',
                      style: context.theme.typography.body.xs.copyWith(
                        color: context.theme.colors.mutedForeground,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      Formatters.rupiah(product.hargaJual),
                      style: context.theme.typography.body.md.copyWith(
                        fontWeight: FontWeight.w700,
                        color: context.theme.colors.primary,
                      ),
                    ),
                    if (product.ringkasanKonversi != null)
                      Text(
                        product.ringkasanKonversi!,
                        style: context.theme.typography.body.xs.copyWith(
                          color: context.theme.colors.mutedForeground,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
              FButton.icon(
                size: .sm,
                onPress: () => _addProduct(product),
                child: const AppIcon(HugeIcons.strokeRoundedAdd01),
              ),
            ],
          ),
        ),
      );

  Widget _buildCatalogPane(
    BuildContext context, {
    required bool isOwner,
    required bool showBottomCartBar,
  }) => Column(
    spacing: 10,
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: Column(
          spacing: 8,
          children: [
            if (isOwner &&
                (widget.viewModel.cabangs.isNotEmpty ||
                    widget.viewModel.gudangs.isNotEmpty))
              Row(
                spacing: 8,
                children: [
                  if (widget.viewModel.cabangs.isNotEmpty)
                    Expanded(
                      child: FSelect<int>.rich(
                        hint: 'Pilih Cabang',
                        format: (id) =>
                            widget.viewModel.cabangs
                                .where((c) => c.id == id)
                                .firstOrNull
                                ?.nama ??
                            'Cabang',
                        control: .lifted(
                          value: widget.viewModel.selectedCabangId,
                          onChange: (id) {
                            if (id != null) {
                              widget.viewModel.selectCabang(id);
                            }
                          },
                        ),
                        children: [
                          for (final c in widget.viewModel.cabangs)
                            .item(title: Text(c.nama), value: c.id),
                        ],
                      ),
                    ),
                  if (widget.viewModel.gudangs.isNotEmpty)
                    Expanded(
                      child: FSelect<int>.rich(
                        hint: 'Pilih Gudang',
                        format: (id) =>
                            widget.viewModel.gudangs
                                .where((g) => g.id == id)
                                .firstOrNull
                                ?.nama ??
                            'Gudang',
                        control: .lifted(
                          value: widget.viewModel.selectedGudangId,
                          onChange: (id) {
                            if (id != null) {
                              widget.viewModel.selectGudang(id);
                            }
                          },
                        ),
                        children: [
                          for (final g in widget.viewModel.gudangs)
                            .item(title: Text(g.nama), value: g.id),
                        ],
                      ),
                    ),
                ],
              ),
            FTextField(
              control: .managed(controller: _searchController),
              hint: 'Cari produk atau scan kode...',
              onSubmit: (value) =>
                  widget.viewModel.loadProducts(search: value),
            ),
          ],
        ),
      ),
      const FDivider(style: .delta(padding: .value(.zero))),
      Expanded(
        child: widget.viewModel.isLoading
            ? const AppCardListSkeleton(showImage: true)
            : widget.viewModel.errorMessage != null
            ? AppRefreshableEmptyScroll(
                onRefresh: _refresh,
                child: AppErrorState(
                  message: widget.viewModel.errorMessage!,
                  onRetry: _refresh,
                ),
              )
            : widget.viewModel.products.isEmpty
            ? AppRefreshableEmptyScroll(
                onRefresh: _refresh,
                child: const AppEmptyState(
                  title: 'Stok Produk Kosong',
                  subtitle:
                      'Tidak ada produk dengan stok tersedia di lokasi aktif.',
                ),
              )
            : AppRefreshable(
                onRefresh: _refresh,
                child: AppInfiniteScrollWrapper(
                  hasMore: widget.viewModel.hasMoreProducts,
                  isLoadingMore: widget.viewModel.isLoadingMoreProducts,
                  onLoadMore: widget.viewModel.loadMoreProducts,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final bp = context.theme.breakpoints;
                      final columns = constraints.maxWidth >= bp.sm ? 2 : 1;
                      final products = widget.viewModel.products;
                      final showFooter =
                          products.isNotEmpty &&
                          (widget.viewModel.isLoadingMoreProducts ||
                              !widget.viewModel.hasMoreProducts);

                      if (columns <= 1) {
                        return ListView.separated(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.all(16),
                          itemCount: products.length + (showFooter ? 1 : 0),
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            if (showFooter && index == products.length) {
                              return AppLoadMoreFooter(
                                isLoadingMore:
                                    widget.viewModel.isLoadingMoreProducts,
                                hasMore: widget.viewModel.hasMoreProducts,
                              );
                            }
                            return _buildProductCard(context, products[index]);
                          },
                        );
                      }

                      final rowCount =
                          (products.length + columns - 1) ~/ columns;
                      return ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.all(16),
                        itemCount: rowCount + (showFooter ? 1 : 0),
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, rowIndex) {
                          if (showFooter && rowIndex == rowCount) {
                            return AppLoadMoreFooter(
                              isLoadingMore:
                                  widget.viewModel.isLoadingMoreProducts,
                              hasMore: widget.viewModel.hasMoreProducts,
                            );
                          }
                          final start = rowIndex * columns;
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 12,
                            children: [
                              for (var col = 0; col < columns; col++)
                                Expanded(
                                  child: start + col < products.length
                                      ? _buildProductCard(
                                          context,
                                          products[start + col],
                                        )
                                      : const SizedBox.shrink(),
                                ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
      ),
      if (showBottomCartBar && widget.viewModel.cart.isNotEmpty)
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: AppCard(
            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: .start,
                  spacing: 2,
                  children: [
                    Text(
                      '${widget.viewModel.totalItemsCount} item di keranjang',
                      style: context.theme.typography.body.xs.copyWith(
                        color: context.theme.colors.mutedForeground,
                      ),
                    ),
                    Text(
                      Formatters.rupiah(widget.viewModel.totalBayar),
                      style: context.theme.typography.body.lg.copyWith(
                        fontWeight: FontWeight.w700,
                        color: context.theme.colors.foreground,
                      ),
                    ),
                  ],
                ),
                FButton(
                  mainAxisSize: .min,
                  prefix: const AppIcon(HugeIcons.strokeRoundedShoppingBag01),
                  onPress: () => context.push(AppRoutes.kasirPembayaran),
                  child: const Text('Bayar'),
                ),
              ],
            ),
          ),
        ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final isOwner = widget.authViewModel.rbac.isOwner;
    final useSplitLayout = AppResponsive.hasPersistentSidebar(context);

    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) => FScaffold(
        childPad: false,
        header: AppPageHeader(
          title: Text(
            widget.viewModel.tipeTransaksi == 'sales'
                ? 'Transaksi Sales'
                : 'Kasir',
          ),
          suffixes: [
            if (isOwner)
              FHeaderAction(
                icon: AppIcon(
                  widget.viewModel.tipeTransaksi == 'sales'
                      ? HugeIcons.strokeRoundedTruck
                      : HugeIcons.strokeRoundedShoppingCart01,
                ),
                onPress: () => widget.viewModel.setTipeTransaksi(
                  widget.viewModel.tipeTransaksi == 'kasir' ? 'sales' : 'kasir',
                ),
              ),
          ],
        ),
        child: useSplitLayout
            ? LayoutBuilder(
                builder: (context, constraints) => FResizable(
                  axis: .horizontal,
                  divider: .dividerWithThumb,
                  crossAxisExtent: constraints.maxHeight,
                  children: [
                    .flex(
                      flex: 3,
                      minFlex: 2,
                      builder: (context, _, _) => _buildCatalogPane(
                        context,
                        isOwner: isOwner,
                        showBottomCartBar: false,
                      ),
                    ),
                    .flex(
                      flex: 2,
                      minFlex: 1,
                      builder: (context, _, _) => KasirPembayaranPanel(
                        viewModel: widget.viewModel,
                        showPanelHeader: true,
                      ),
                    ),
                  ],
                ),
              )
            : _buildCatalogPane(
                context,
                isOwner: isOwner,
                showBottomCartBar: true,
              ),
      ),
    );
  }
}
