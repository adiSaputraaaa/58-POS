import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';

import '../../../../core/router/route_observer.dart';
import '../../../../data/models/stok_driver_models.dart';
import '../../../../data/services/operasional_api_service.dart';
import '../../../core/app_card.dart';
import '../../../core/app_shell.dart';
import '../../../core/refresh_and_skeleton.dart';
import '../../../core/responsive.dart';
import '../../../core/state_widgets.dart';
import 'mutasi_stok_list_view.dart';

/// Kiriman Driver View with Infinite Scroll.
class KirimanDriverView extends StatefulWidget {
  const KirimanDriverView({super.key, required this.apiService});

  final OperasionalApiService apiService;

  @override
  State<KirimanDriverView> createState() => _KirimanDriverViewState();
}

class _KirimanDriverViewState extends State<KirimanDriverView>
    with AutoRefreshRouteMixin {
  List<DataKirimBarangModel> _items = const [];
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
      final res = await widget.apiService.fetchKirimanDriver(page: 1);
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
      final res = await widget.apiService.fetchKirimanDriver(page: _page + 1);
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
    header: const AppPageHeader(title: Text('Data Kiriman Driver')),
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
            child: const AppEmptyState(title: 'Belum Ada Data Kiriman'),
          )
        : AppRefreshable(
            onRefresh: _load,
            child: AppResponsiveCardList(
              itemCount: _items.length,
              hasMore: _hasMore,
              isLoadingMore: _loadingMore,
              onLoadMore: _loadMore,
              itemBuilder: (context, index) {
                final k = _items[index];
                return AppCard(
                  title: Text(k.nomorDokumen ?? 'Pengiriman'),
                  subtitle: Text(
                    '${k.asal ?? '-'} → ${k.tujuan ?? '-'} (${k.kendaraanNopol ?? '-'})',
                  ),
                  child: Column(
                    crossAxisAlignment: .start,
                    spacing: 6,
                    children: [
                      Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          Text('Driver: ${k.driverNama ?? '-'}'),
                          FBadge(
                            variant: .secondary,
                            child: Text(formatStatusMutasi(k.status ?? '-')),
                          ),
                        ],
                      ),
                      for (final item in k.items)
                        Text(
                          '• $item',
                          style: context.theme.typography.body.xs2.copyWith(
                            color: context.theme.colors.mutedForeground,
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
  );
}
