import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';

import '../../../../core/router/route_observer.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../data/models/master_models.dart';
import '../../../../data/services/master_api_service.dart';
import '../../../core/app_card.dart';
import '../../../core/app_shell.dart';
import '../../../core/refresh_and_skeleton.dart';
import '../../../core/responsive.dart';
import '../../../core/state_widgets.dart';

/// Restock List View (100% Forui + Theme-Only + Infinite Scroll).
class RestockListView extends StatefulWidget {
  const RestockListView({super.key, required this.apiService});

  final MasterApiService apiService;

  @override
  State<RestockListView> createState() => _RestockListViewState();
}

class _RestockListViewState extends State<RestockListView>
    with AutoRefreshRouteMixin {
  List<RestockModel> _items = const [];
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
      final res = await widget.apiService.fetchRestocks(page: 1);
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
      final res = await widget.apiService.fetchRestocks(page: _page + 1);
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
    header: const AppPageHeader(title: Text('Riwayat Restock')),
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
            child: const AppEmptyState(title: 'Belum Ada Data Restock'),
          )
        : AppRefreshable(
            onRefresh: _load,
            child: AppResponsiveCardList(
              itemCount: _items.length,
              hasMore: _hasMore,
              isLoadingMore: _loadingMore,
              onLoadMore: _loadMore,
              itemBuilder: (context, index) {
                final r = _items[index];
                return AppCard(
                  title: Text(r.nomorRestock ?? 'Restock'),
                  subtitle: Text(
                    '${r.supplier?.nama ?? '-'} · ${r.gudang?.nama ?? 'Gudang'} · ${Formatters.dateOnly(r.tanggalRestock)}',
                  ),
                  child: Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text(
                        Formatters.rupiah(r.totalHarga),
                        style: context.theme.typography.body.sm.copyWith(
                          fontWeight: FontWeight.w700,
                          color: context.theme.colors.primary,
                        ),
                      ),
                      FBadge(
                        variant: .secondary,
                        child: Text('${r.detailrestocks.length} item'),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
  );
}
