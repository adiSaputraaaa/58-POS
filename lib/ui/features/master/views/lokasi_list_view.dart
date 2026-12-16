import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/router/route_observer.dart';
import '../../../../data/services/master_api_service.dart';
import '../../../core/app_card.dart';
import '../../../core/app_icon.dart';
import '../../../core/app_shell.dart';
import '../../../core/refresh_and_skeleton.dart';
import '../../../core/responsive.dart';
import '../../../core/state_widgets.dart';

/// Master Cabang & Gudang View (100% Forui + Theme-Only + Infinite Scroll).
class LokasiMasterView extends StatefulWidget {
  const LokasiMasterView({
    super.key,
    required this.apiService,
    required this.isGudang,
  });

  final MasterApiService apiService;
  final bool isGudang;

  @override
  State<LokasiMasterView> createState() => _LokasiMasterViewState();
}

class _LokasiMasterViewState extends State<LokasiMasterView>
    with AutoRefreshRouteMixin {
  List<({int id, String nama, String? alamat, String? telp})> _items = const [];
  bool _loading = true;
  bool _loadingMore = false;
  bool _hasMore = false;
  int _page = 1;
  String? _error;

  String get _title => widget.isGudang ? 'Master Gudang' : 'Master Cabang';

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant LokasiMasterView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isGudang != widget.isGudang) {
      _load();
    }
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
      if (widget.isGudang) {
        final res = await widget.apiService.fetchGudangs(page: 1);
        if (mounted) {
          setState(() {
            _items = res.items
                .map(
                  (e) => (
                    id: e.id,
                    nama: e.nama,
                    alamat: e.alamat,
                    telp: e.noTelepon,
                  ),
                )
                .toList();
            _page = res.currentPage;
            _hasMore = res.hasNextPage;
          });
        }
      } else {
        final res = await widget.apiService.fetchCabangs(page: 1);
        if (mounted) {
          setState(() {
            _items = res.items
                .map(
                  (e) => (
                    id: e.id,
                    nama: e.nama,
                    alamat: e.alamat,
                    telp: e.noTelepon,
                  ),
                )
                .toList();
            _page = res.currentPage;
            _hasMore = res.hasNextPage;
          });
        }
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
      if (widget.isGudang) {
        final res = await widget.apiService.fetchGudangs(page: _page + 1);
        if (mounted) {
          setState(() {
            _items = [
              ..._items,
              ...res.items.map(
                (e) => (
                  id: e.id,
                  nama: e.nama,
                  alamat: e.alamat,
                  telp: e.noTelepon,
                ),
              ),
            ];
            _page = res.currentPage;
            _hasMore = res.hasNextPage;
          });
        }
      } else {
        final res = await widget.apiService.fetchCabangs(page: _page + 1);
        if (mounted) {
          setState(() {
            _items = [
              ..._items,
              ...res.items.map(
                (e) => (
                  id: e.id,
                  nama: e.nama,
                  alamat: e.alamat,
                  telp: e.noTelepon,
                ),
              ),
            ];
            _page = res.currentPage;
            _hasMore = res.hasNextPage;
          });
        }
      }
    } catch (_) {
      // Keep existing items on load-more error
    } finally {
      if (mounted) {
        setState(() => _loadingMore = false);
      }
    }
  }

  Future<void> _openCreateScreen() async {
    await context.push<bool>(AppRoutes.lokasiForm, extra: widget.isGudang);
  }

  @override
  Widget build(BuildContext context) => FScaffold(
    childPad: false,
    header: AppPageHeader(
      title: Text(_title),
      suffixes: [
        FHeaderAction(
          icon: const AppIcon(HugeIcons.strokeRoundedAdd01),
          onPress: _openCreateScreen,
        ),
      ],
    ),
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
            child: AppEmptyState(title: 'Belum Ada $_title'),
          )
        : AppRefreshable(
            onRefresh: _load,
            child: AppResponsiveCardList(
              itemCount: _items.length,
              hasMore: _hasMore,
              isLoadingMore: _loadingMore,
              onLoadMore: _loadMore,
              itemBuilder: (context, index) {
                final item = _items[index];
                return AppCard(
                  title: Text(item.nama),
                  subtitle: Text('${item.alamat ?? '-'} · ${item.telp ?? '-'}'),
                );
              },
            ),
          ),
  );
}
