import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../data/services/master_api_service.dart';
import '../../../core/app_icon.dart';
import '../../../core/responsive.dart';
import '../../../core/state_widgets.dart';

/// Full-screen Tambah Cabang / Gudang form.
class LokasiFormView extends StatefulWidget {
  const LokasiFormView({
    super.key,
    required this.apiService,
    required this.isGudang,
  });

  final MasterApiService apiService;
  final bool isGudang;

  @override
  State<LokasiFormView> createState() => _LokasiFormViewState();
}

class _LokasiFormViewState extends State<LokasiFormView> {
  final _namaCtrl = TextEditingController();
  final _alamatCtrl = TextEditingController();
  final _telpCtrl = TextEditingController();
  bool _saving = false;

  String get _label => widget.isGudang ? 'Gudang' : 'Cabang';

  @override
  void dispose() {
    _namaCtrl.dispose();
    _alamatCtrl.dispose();
    _telpCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_saving || _namaCtrl.text.trim().isEmpty) {
      return;
    }
    setState(() => _saving = true);
    try {
      final data = {
        'nama': _namaCtrl.text.trim(),
        'alamat': _alamatCtrl.text.trim(),
        'no_telepon': _telpCtrl.text.trim(),
      };
      if (widget.isGudang) {
        await widget.apiService.createGudang(data);
      } else {
        await widget.apiService.createCabang(data);
      }
      if (!mounted) {
        return;
      }
      showAppToast(context, title: '$_label Ditambahkan');
      context.pop(true);
    } catch (e) {
      if (mounted) {
        showAppToast(
          context,
          title: 'Gagal Menyimpan $_label',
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
      title: Text('Tambah $_label'),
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
              control: .managed(controller: _namaCtrl),
              label: Text('Nama $_label'),
            ),
            FTextField(
              control: .managed(controller: _alamatCtrl),
              label: const Text('Alamat'),
            ),
            FTextField(
              control: .managed(controller: _telpCtrl),
              label: const Text('No. Telepon'),
              keyboardType: TextInputType.phone,
            ),
            const FDivider(),
            FButton(
              prefix: _saving
                  ? const FCircularProgress()
                  : const AppIcon(HugeIcons.strokeRoundedFloppyDisk),
              onPress: _saving ? null : _submit,
              child: Text(_saving ? 'Menyimpan...' : 'Simpan $_label'),
            ),
          ],
        ),
      ),
    ),
  );
}
