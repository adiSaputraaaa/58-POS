import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../core/auth/rbac.dart';
import '../../../../data/models/user_model.dart';
import '../../../../data/services/master_api_service.dart';
import '../../../core/app_icon.dart';
import '../../../core/responsive.dart';
import '../../../core/state_widgets.dart';

/// Full-screen Tambah / Edit Pengguna form (all 6 roles & 29 permissions).
class UserFormView extends StatefulWidget {
  const UserFormView({
    super.key,
    required this.apiService,
    this.existing,
  });

  final MasterApiService apiService;
  final UserModel? existing;

  @override
  State<UserFormView> createState() => _UserFormViewState();
}

class _UserFormViewState extends State<UserFormView> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _passwordCtrl;
  late String _selectedRole;
  late Set<String> _selectedPerms;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _nameCtrl = TextEditingController(text: e?.name ?? '');
    _emailCtrl = TextEditingController(text: e?.email ?? '');
    _passwordCtrl = TextEditingController();
    _selectedRole = e?.roles.firstOrNull ?? AppRole.kasir.value;
    _selectedPerms = <String>{...?e?.directPermissions};
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_saving ||
        _nameCtrl.text.trim().isEmpty ||
        _emailCtrl.text.trim().isEmpty) {
      return;
    }
    setState(() => _saving = true);
    try {
      final payload = <String, dynamic>{
        'name': _nameCtrl.text.trim(),
        'email': _emailCtrl.text.trim(),
        'roles': [_selectedRole],
        'permissions': _selectedRole == AppRole.owner.value
            ? <String>[]
            : _selectedPerms.toList(),
        if (_passwordCtrl.text.isNotEmpty) ...{
          'password': _passwordCtrl.text,
          'password_confirmation': _passwordCtrl.text,
        },
      };
      if (widget.existing == null) {
        await widget.apiService.createUser(payload);
      } else {
        await widget.apiService.updateUser(widget.existing!.id, payload);
      }
      if (!mounted) {
        return;
      }
      showAppToast(
        context,
        title: widget.existing == null
            ? 'Pengguna Ditambahkan'
            : 'Pengguna Diperbarui',
      );
      context.pop(true);
    } catch (e) {
      if (mounted) {
        showAppToast(
          context,
          title: 'Gagal Menyimpan Pengguna',
          description: e.toString(),
          isError: true,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) => FScaffold(
    childPad: false,
    header: FHeader.nested(
      title: Text(
        widget.existing == null ? 'Tambah Pengguna' : 'Edit Pengguna',
      ),
      prefixes: [FHeaderAction.back(onPress: () => context.pop())],
    ),
    child: SingleChildScrollView(
      padding: AppResponsive.pagePadding(context),
      child: AppResponsiveContainer(
        maxWidth: 720,
        child: Column(
          crossAxisAlignment: .stretch,
          spacing: 14,
          children: [
            FTextField(
              control: .managed(controller: _nameCtrl),
              label: const Text('Nama Lengkap'),
            ),
            FTextField.email(
              control: .managed(controller: _emailCtrl),
              label: const Text('Email'),
            ),
            FTextField.password(
              control: .managed(controller: _passwordCtrl),
              label: Text(
                widget.existing == null
                    ? 'Kata Sandi (minimal 8 karakter)'
                    : 'Kata Sandi Baru (kosongkan jika tetap)',
              ),
            ),
            FSelect<String>.rich(
              label: const Text('Peran Pengguna'),
              format: (r) => r,
              control: .lifted(
                value: _selectedRole,
                onChange: (val) {
                  if (val != null) {
                    setState(() => _selectedRole = val);
                  }
                },
              ),
              children: [
                for (final role in AppRole.values)
                  .item(title: Text(role.value), value: role.value),
              ],
            ),
            if (_selectedRole != AppRole.owner.value) ...[
              const FDivider(),
              Text(
                'Izin Akses Menu',
                style: context.theme.typography.body.xs.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              for (final perm in AppPermission.values)
                FCheckbox(
                  label: Text(perm.label),
                  value: _selectedPerms.contains(perm.value),
                  onChange: (checked) {
                    setState(() {
                      if (checked) {
                        _selectedPerms.add(perm.value);
                      } else {
                        _selectedPerms.remove(perm.value);
                      }
                    });
                  },
                ),
            ],
            const FDivider(),
            FButton(
              prefix: _saving
                  ? const FCircularProgress()
                  : const AppIcon(HugeIcons.strokeRoundedFloppyDisk),
              onPress: _saving ? null : _submit,
              child: Text(_saving ? 'Menyimpan...' : 'Simpan Pengguna'),
            ),
          ],
        ),
      ),
    ),
  );
}
