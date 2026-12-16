import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../data/models/pelanggan_model.dart';
import '../../../../data/services/master_api_service.dart';
import '../../../core/app_icon.dart';
import '../../../core/responsive.dart';
import '../../../core/state_widgets.dart';

/// Full-screen Tambah / Edit Pelanggan form.
class PelangganFormView extends StatefulWidget {
  const PelangganFormView({
    super.key,
    required this.apiService,
    this.existing,
  });

  final MasterApiService apiService;
  final PelangganModel? existing;

  @override
  State<PelangganFormView> createState() => _PelangganFormViewState();
}

class _PelangganFormViewState extends State<PelangganFormView> {
  late final TextEditingController _namaCtrl;
  late final TextEditingController _hpCtrl;
  late final TextEditingController _alamatCtrl;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _namaCtrl = TextEditingController(text: widget.existing?.nama ?? '');
    _hpCtrl = TextEditingController(text: widget.existing?.nomorHp ?? '');
    _alamatCtrl = TextEditingController(text: widget.existing?.alamat ?? '');
  }

  @override
  void dispose() {
    _namaCtrl.dispose();
    _hpCtrl.dispose();
    _alamatCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_saving || _namaCtrl.text.trim().isEmpty) {
      return;
    }
    setState(() => _saving = true);
    try {
      final payload = {
        'nama': _namaCtrl.text.trim(),
        'nomor_hp': _hpCtrl.text.trim(),
        'alamat': _alamatCtrl.text.trim(),
      };
      if (widget.existing == null) {
        await widget.apiService.createPelanggan(payload);
      } else {
        await widget.apiService.updatePelanggan(widget.existing!.id, payload);
      }
      if (!mounted) {
        return;
      }
      showAppToast(
        context,
        title: widget.existing == null
            ? 'Pelanggan Ditambahkan'
            : 'Pelanggan Diperbarui',
      );
      context.pop(true);
    } catch (e) {
      if (mounted) {
        showAppToast(
          context,
          title: 'Gagal Menyimpan Pelanggan',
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
        widget.existing == null ? 'Tambah Pelanggan' : 'Edit Pelanggan',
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
              control: .managed(controller: _namaCtrl),
              label: const Text('Nama Pelanggan'),
            ),
            FTextField(
              control: .managed(controller: _hpCtrl),
              label: const Text('Nomor HP'),
              keyboardType: TextInputType.phone,
            ),
            FTextField(
              control: .managed(controller: _alamatCtrl),
              label: const Text('Alamat'),
            ),
            const FDivider(),
            FButton(
              prefix: _saving
                  ? const FCircularProgress()
                  : const AppIcon(HugeIcons.strokeRoundedFloppyDisk),
              onPress: _saving ? null : _submit,
              child: Text(_saving ? 'Menyimpan...' : 'Simpan Pelanggan'),
            ),
          ],
        ),
      ),
    ),
  );
}
