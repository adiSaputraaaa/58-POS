import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../core/router/route_observer.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../data/models/stok_driver_models.dart';
import '../../../../data/services/operasional_api_service.dart';
import '../../../core/app_card.dart';
import '../../../core/app_icon.dart';
import '../../../core/app_shell.dart';
import '../../../core/confirm_dialog.dart';
import '../../../core/refresh_and_skeleton.dart';
import '../../../core/responsive.dart';
import '../../../core/state_widgets.dart';

String formatStatusMutasi(String status) => switch (status) {
  'dikirim' => 'Dikirim',
  'diterima' => 'Diterima',
  'diterima_tidak_sesuai' => 'Diterima (Tidak Sesuai)',
  _ => status,
};

/// Mutasi Stok (Kirim & Terima Barang) View with Infinite Scroll.
class MutasiStokListView extends StatefulWidget {
  const MutasiStokListView({super.key, required this.apiService});

  final OperasionalApiService apiService;

  @override
  State<MutasiStokListView> createState() => _MutasiStokListViewState();
}

class _MutasiStokListViewState extends State<MutasiStokListView>
    with AutoRefreshRouteMixin {
  List<MutasiStokModel> _items = const [];
  bool _loading = true;
  bool _loadingMore = false;
  bool _hasMore = false;
  int _page = 1;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void onAutoRefresh() => _load();

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
      _page = 1;
      _hasMore = false;
    });
    try {
      final res = await widget.apiService.fetchMutasiStoks(page: 1);
      if (mounted) {
        setState(() {
          _items = res.items;
          _page = res.currentPage;
          _hasMore = res.hasNextPage;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _error = e.toString());
      }
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  Future<void> _loadMore() async {
    if (_loading || _loadingMore || !_hasMore) {
      return;
    }
    setState(() => _loadingMore = true);
    try {
      final res = await widget.apiService.fetchMutasiStoks(page: _page + 1);
      if (mounted) {
        setState(() {
          _items = [..._items, ...res.items];
          _page = res.currentPage;
          _hasMore = res.hasNextPage;
        });
      }
    } catch (_) {
      // Keep existing items on load-more error
    } finally {
      if (mounted) {
        setState(() => _loadingMore = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) => FScaffold(
    childPad: false,
    header: const AppPageHeader(title: Text('Mutasi & Terima Barang')),
    child: _loading
        ? const AppCardListSkeleton()
        : _error != null
        ? AppRefreshableEmptyScroll(
            onRefresh: _load,
            child: AppErrorState(message: _error!, onRetry: _load),
          )
        : _items.isEmpty
        ? AppRefreshableEmptyScroll(
            onRefresh: _load,
            child: const AppEmptyState(title: 'Belum Ada Mutasi Stok'),
          )
        : AppRefreshable(
            onRefresh: _load,
            child: AppResponsiveCardList(
              itemCount: _items.length,
              hasMore: _hasMore,
              isLoadingMore: _loadingMore,
              onLoadMore: _loadMore,
              itemBuilder: (context, index) {
                final m = _items[index];
                return AppCard(
                  title: Text(m.nomorMutasi),
                  subtitle: Text(
                    '${m.dariGudang?.nama ?? 'Gudang'} → ${m.keCabang?.nama ?? 'Cabang'} · ${Formatters.dateTime(m.tanggal)}',
                  ),
                  child: Column(
                    crossAxisAlignment: .start,
                    spacing: 8,
                    children: [
                      Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          FBadge(
                            variant: m.status == 'diterima'
                                ? .primary
                                : m.status == 'dikirim'
                                ? .secondary
                                : .destructive,
                            child: Text(formatStatusMutasi(m.status)),
                          ),
                          Text(
                            '${m.details.length} produk',
                            style: context.theme.typography.body.xs.copyWith(
                              color: context.theme.colors.mutedForeground,
                            ),
                          ),
                        ],
                      ),
                      if (m.status == 'dikirim')
                        FButton(
                          size: .sm,
                          prefix: const AppIcon(
                            HugeIcons.strokeRoundedPackageDelivered,
                          ),
                          onPress: () async {
                            final ok = await showAppConfirmDialog(
                              context,
                              title: 'Konfirmasi Terima Barang',
                              message:
                                  'Terima kiriman ${m.nomorMutasi} dan tambahkan ke stok cabang?',
                              confirmLabel: 'Terima Barang',
                            );
                            if (!ok) {
                              return;
                            }
                            await widget.apiService.terimaMutasi(
                              m.id,
                              status: 'diterima',
                            );
                            if (mounted) {
                              showAppToast(
                                this.context,
                                title: 'Barang Diterima',
                                description: 'Stok cabang telah diperbarui.',
                              );
                              await _load();
                            }
                          },
                          child: const Text('Terima Barang'),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
  );
}
