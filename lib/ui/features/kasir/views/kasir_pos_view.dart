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
import '../../../../theme/theme.dart';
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
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      final user = widget.authViewModel.user;
      final rbac = widget.authViewModel.rbac;
      widget.viewModel.initialize(
        isOwner: rbac.isOwner,
        isSalesUser: rbac.isSales,
        userCabangId: user?.cabangId,
        userGudangId: user?.gudangId,
      );
    });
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

  Widget _buildProductCard(BuildContext context, ProdukModel product) {
    final colors = context.theme.colors;
    final typo = context.theme.typography.body;
    final cartQty = widget.viewModel.cart
        .where((item) => item.produk.id == product.id)
        .fold<int>(0, (sum, item) => sum + item.qty);
    final inCart = cartQty > 0;
    final satuanKecil = product.namaSatuanKecil ?? 'Pcs';
    final stokTotal = product.stok;
    final stokLabel = stokTotal > 0
        ? 'Total: ${Formatters.number(stokTotal)} $satuanKecil'
        : 'Stok Habis';

    return FTappable(
      onPress: () => _addProduct(product),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.card,
          borderRadius: context.theme.style.borderRadius.lg,
          border: Border.all(
            color: inCart ? colors.app.success : colors.border,
            width: inCart ? 1.5 : 1,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: .stretch,
            spacing: 6,
            children: [
              // Square Thumbnail + Top-Right Status / Add Indicator
              AspectRatio(
                aspectRatio: 1,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    AppProductImage(
                      gambarUrl: product.gambarUrl,
                      gambar: product.gambar,
                      size: null,
                    ),
                    Positioned(
                      top: 6,
                      right: 6,
                      child: inCart
                          ? DecoratedBox(
                              decoration: BoxDecoration(
                                color: colors.app.success,
                                borderRadius:
                                    context.theme.style.borderRadius.pill,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 3,
                                ),
                                child: Row(
                                  mainAxisSize: .min,
                                  spacing: 3,
                                  children: [
                                    AppIcon(
                                      HugeIcons.strokeRoundedCheckmarkCircle01,
                                      size: 13,
                                      color: colors.app.successForeground,
                                    ),
                                    Text(
                                      '${cartQty}x',
                                      style: typo.xs3.copyWith(
                                        fontWeight: FontWeight.w700,
                                        color: colors.app.successForeground,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          : DecoratedBox(
                              decoration: BoxDecoration(
                                color: colors.primary,
                                borderRadius:
                                    context.theme.style.borderRadius.pill,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(4),
                                child: AppIcon(
                                  HugeIcons.strokeRoundedAdd01,
                                  size: 14,
                                  color: colors.primaryForeground,
                                ),
                              ),
                            ),
                    ),
                  ],
                ),
              ),

              // Product Info
              Column(
                crossAxisAlignment: .start,
                spacing: 2,
                children: [
                  Text(
                    product.nama,
                    style: typo.xs.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colors.foreground,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    product.kodeProduk ?? '-',
                    style: typo.xs3.copyWith(
                      color: colors.mutedForeground,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (product.ringkasanKonversi != null &&
                      product.satuanOptions.length > 1)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: FBadge(
                        variant: .secondary,
                        child: Text(
                          product.ringkasanKonversi!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                ],
              ),

              const FDivider(style: .delta(padding: .value(.zero))),

              // Stock Status + Tiered Prices (matching product-grid.blade.php)
              Column(
                crossAxisAlignment: .start,
                spacing: 3,
                children: [
                  Text(
                    stokLabel,
                    style: typo.xs3.copyWith(
                      fontWeight: FontWeight.w700,
                      color: stokTotal > 0
                          ? colors.app.success
                          : colors.destructive,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (product.satuanOptions.isNotEmpty)
                    for (final opt in product.satuanOptions)
                      Row(
                        mainAxisAlignment: .spaceBetween,
                        spacing: 4,
                        children: [
                          Flexible(
                            child: Text(
                              Formatters.rupiah(opt.hargaJual),
                              style: typo.xs2.copyWith(
                                fontWeight: FontWeight.w700,
                                color: colors.primary,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(
                            '/ ${opt.nama}',
                            style: typo.xs3.copyWith(
                              color: colors.mutedForeground,
                            ),
                          ),
                        ],
                      )
                  else
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      spacing: 4,
                      children: [
                        Flexible(
                          child: Text(
                            Formatters.rupiah(product.hargaJual),
                            style: typo.xs2.copyWith(
                              fontWeight: FontWeight.w700,
                              color: colors.primary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          '/ $satuanKecil',
                          style: typo.xs3.copyWith(
                            color: colors.mutedForeground,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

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
                      final w = constraints.maxWidth;
                      final columns = w >= 900
                          ? 4
                          : w >= 600
                          ? 3
                          : 2;
                      final products = widget.viewModel.products;
                      final showFooter =
                          products.isNotEmpty &&
                          (widget.viewModel.isLoadingMoreProducts ||
                              !widget.viewModel.hasMoreProducts);

                      final rowCount =
                          (products.length + columns - 1) ~/ columns;
                      return ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
                        itemCount: rowCount + (showFooter ? 1 : 0),
                        separatorBuilder: (_, _) => const SizedBox(height: 10),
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
                            spacing: 10,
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
                      style: context.theme.typography.body.xs2.copyWith(
                        color: context.theme.colors.mutedForeground,
                      ),
                    ),
                    Text(
                      Formatters.rupiah(widget.viewModel.totalBayar),
                      style: context.theme.typography.body.md.copyWith(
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
