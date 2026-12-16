import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../core/auth/rbac.dart';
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
    });
    try {
      final res = await widget.apiService.fetchUsers();
      if (mounted) {
        setState(() => _items = res.items);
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

  Future<void> _openForm({UserModel? existing}) async {
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final emailCtrl = TextEditingController(text: existing?.email ?? '');
    final passwordCtrl = TextEditingController();
    String selectedRole = existing?.roles.firstOrNull ?? AppRole.kasir.value;
    final selectedPerms = <String>{...?existing?.directPermissions};

    await showFSheet<void>(
      context: context,
      side: .btt,
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setSheetState) => FScaffold(
          header: FHeader.nested(
            title: Text(existing == null ? 'Tambah Pengguna' : 'Edit Pengguna'),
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
                  control: .managed(controller: nameCtrl),
                  label: const Text('Nama Lengkap'),
                ),
                FTextField.email(
                  control: .managed(controller: emailCtrl),
                  label: const Text('Email'),
                ),
                FTextField.password(
                  control: .managed(controller: passwordCtrl),
                  label: Text(
                    existing == null
                        ? 'Kata Sandi (minimal 8 karakter)'
                        : 'Kata Sandi Baru (kosongkan jika tetap)',
                  ),
                ),
                FSelect<String>.rich(
                  label: const Text('Peran Pengguna'),
                  format: (r) => r,
                  control: .lifted(
                    value: selectedRole,
                    onChange: (val) {
                      if (val != null) {
                        setSheetState(() => selectedRole = val);
                      }
                    },
                  ),
                  children: [
                    for (final role in AppRole.values)
                      .item(title: Text(role.value), value: role.value),
                  ],
                ),
                if (selectedRole != AppRole.owner.value) ...[
                  const FDivider(),
                  Text(
                    'Izin Akses Menu',
                    style: context.theme.typography.body.sm.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  for (final perm in AppPermission.values)
                    FCheckbox(
                      label: Text(perm.label),
                      value: selectedPerms.contains(perm.value),
                      onChange: (checked) {
                        setSheetState(() {
                          if (checked) {
                            selectedPerms.add(perm.value);
                          } else {
                            selectedPerms.remove(perm.value);
                          }
                        });
                      },
                    ),
                ],
                FButton(
                  prefix: const AppIcon(HugeIcons.strokeRoundedFloppyDisk),
                  onPress: () async {
                    if (nameCtrl.text.trim().isEmpty ||
                        emailCtrl.text.trim().isEmpty) {
                      return;
                    }
                    final payload = <String, dynamic>{
                      'name': nameCtrl.text.trim(),
                      'email': emailCtrl.text.trim(),
                      'roles': [selectedRole],
                      'permissions': selectedRole == AppRole.owner.value
                          ? <String>[]
                          : selectedPerms.toList(),
                      if (passwordCtrl.text.isNotEmpty) ...{
                        'password': passwordCtrl.text,
                        'password_confirmation': passwordCtrl.text,
                      },
                    };
                    if (existing == null) {
                      await widget.apiService.createUser(payload);
                    } else {
                      await widget.apiService.updateUser(existing.id, payload);
                    }
                    if (sheetContext.mounted) {
                      Navigator.of(sheetContext).pop();
                      await _load();
                    }
                  },
                  child: const Text('Simpan Pengguna'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => FScaffold(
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
                                style: context.theme.typography.body.md
                                    .copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: context.theme.colors.foreground,
                                    ),
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                u.email,
                                style: context.theme.typography.body.xs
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
