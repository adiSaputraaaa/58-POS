import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/router/route_observer.dart';
import '../../../../data/models/user_model.dart';
import '../../../../data/services/master_api_service.dart';
import '../../../core/action_menu.dart';
import '../../../core/app_card.dart';
import '../../../core/app_icon.dart';
import '../../../core/app_shell.dart';
import '../../../core/confirm_dialog.dart';
import '../../../core/refresh_and_skeleton.dart';
import '../../../core/responsive.dart';
import '../../../core/state_widgets.dart';

/// User Management View supporting all 6 Spatie roles and 29 granular permissions.
class UserListView extends StatefulWidget {
  const UserListView({super.key, required this.apiService});

  final MasterApiService apiService;

  @override
  State<UserListView> createState() => _UserListViewState();
}

class _UserListViewState extends State<UserListView>
    with AutoRefreshRouteMixin {
  List<UserModel> _items = const [];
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
      final res = await widget.apiService.fetchUsers(page: 1);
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
      final res = await widget.apiService.fetchUsers(page: _page + 1);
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

  Future<void> _openForm({UserModel? existing}) async {
    await context.push<bool>(AppRoutes.userForm, extra: existing);
  }

  @override
  Widget build(BuildContext context) => FScaffold(
    childPad: false,
    header: AppPageHeader(
      title: const Text('Kelola Akun Pengguna'),
      suffixes: [
        FHeaderAction(
          icon: const AppIcon(HugeIcons.strokeRoundedUserAdd01),
          onPress: () => _openForm(),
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
            child: const AppEmptyState(title: 'Belum Ada Pengguna'),
          )
        : AppRefreshable(
            onRefresh: _load,
            child: AppResponsiveCardList(
              itemCount: _items.length,
              hasMore: _hasMore,
              isLoadingMore: _loadingMore,
              onLoadMore: _loadMore,
              itemBuilder: (context, index) {
              final u = _items[index];
              return AppCard(
                child: Column(
                  crossAxisAlignment: .start,
                  spacing: 10,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 10,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: .start,
                            spacing: 2,
                            children: [
                              Text(
                                u.name,
                                style: context.theme.typography.body.sm
                                    .copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: context.theme.colors.foreground,
                                    ),
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                u.email,
                                style: context.theme.typography.body.xs2
                                    .copyWith(
                                      color:
                                          context.theme.colors.mutedForeground,
                                    ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        AppActionMenu(
                          onEdit: () => _openForm(existing: u),
                          onDelete: () async {
                            final ok = await showAppConfirmDialog(
                              context,
                              title: 'Hapus Pengguna?',
                              message: 'Akun ${u.name} akan dihapus permanen.',
                              confirmLabel: 'Hapus',
                              destructive: true,
                            );
                            if (ok) {
                              await widget.apiService.deleteUser(u.id);
                              await _load();
                            }
                          },
                        ),
                      ],
                    ),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        for (final r in u.roles) FBadge(child: Text(r)),
                        if (u.cabang != null)
                          FBadge(
                            variant: .secondary,
                            child: Text('Cabang: ${u.cabang!.nama}'),
                          ),
                        if (u.gudang != null)
                          FBadge(
                            variant: .outline,
                            child: Text('Gudang: ${u.gudang!.nama}'),
                          ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
          ),
  );
}
