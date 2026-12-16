import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../data/models/produk_model.dart';
import '../../../core/app_icon.dart';
import '../../../core/responsive.dart';
import '../../../core/state_widgets.dart';
import '../view_models/produk_view_model.dart';

/// Full-screen Tambah / Edit Produk form.
class ProdukFormView extends StatefulWidget {
  const ProdukFormView({
    super.key,
    required this.viewModel,
    this.existing,
  });

  final ProdukViewModel viewModel;
  final ProdukModel? existing;

  @override
  State<ProdukFormView> createState() => _ProdukFormViewState();
}

class _ProdukFormViewState extends State<ProdukFormView> {
  late final TextEditingController _namaCtrl;
  late final TextEditingController _kodeCtrl;
  late final TextEditingController _satuanKecilCtrl;
  late final TextEditingController _satuanBesarCtrl;
  late final TextEditingController _konversiCtrl;
  late final TextEditingController _hargaBeliCtrl;
  late final TextEditingController _hargaJualCtrl;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _namaCtrl = TextEditingController(text: e?.nama ?? '');
    _kodeCtrl = TextEditingController(text: e?.kodeProduk ?? '');
    _satuanKecilCtrl = TextEditingController(text: e?.namaSatuanKecil ?? 'Pcs');
    _satuanBesarCtrl = TextEditingController(text: e?.namaSatuanBesar ?? '');
    _konversiCtrl = TextEditingController(text: e?.konversi?.toString() ?? '1');
    _hargaBeliCtrl = TextEditingController(
      text: e != null ? e.hargaBeli.toStringAsFixed(0) : '',
    );
    _hargaJualCtrl = TextEditingController(
      text: e != null ? e.hargaJual.toStringAsFixed(0) : '',
    );
  }

  @override
  void dispose() {
    _namaCtrl.dispose();
    _kodeCtrl.dispose();
    _satuanKecilCtrl.dispose();
    _satuanBesarCtrl.dispose();
    _konversiCtrl.dispose();
    _hargaBeliCtrl.dispose();
    _hargaJualCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_saving || _namaCtrl.text.trim().isEmpty) {
      return;
    }
    setState(() => _saving = true);
    final ok = await widget.viewModel.saveProduk(
      id: widget.existing?.id,
      payload: {
        'nama': _namaCtrl.text.trim(),
        if (_kodeCtrl.text.trim().isNotEmpty)
          'kode_produk': _kodeCtrl.text.trim(),
        'nama_satuan_kecil': _satuanKecilCtrl.text.trim(),
        if (_satuanBesarCtrl.text.trim().isNotEmpty)
          'nama_satuan_besar': _satuanBesarCtrl.text.trim(),
        'konversi': int.tryParse(_konversiCtrl.text) ?? 1,
        'harga_beli': double.tryParse(_hargaBeliCtrl.text) ?? 0,
        'harga_jual': double.tryParse(_hargaJualCtrl.text) ?? 0,
      },
    );
    if (!mounted) {
      return;
    }
    setState(() => _saving = false);
    if (ok) {
      showAppToast(
        context,
        title: widget.existing == null
            ? 'Produk Ditambahkan'
            : 'Produk Diperbarui',
      );
      context.pop(true);
    } else if (widget.viewModel.errorMessage != null) {
      showAppToast(
        context,
        title: 'Gagal Menyimpan Produk',
        description: widget.viewModel.errorMessage,
        isError: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) => FScaffold(
    header: FHeader.nested(
      title: Text(widget.existing == null ? 'Tambah Produk' : 'Edit Produk'),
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
              label: const Text('Nama Produk'),
              hint: 'Contoh: Beras 5kg',
            ),
            FTextField(
              control: .managed(controller: _kodeCtrl),
              label: const Text('Kode Produk (Opsional)'),
              hint: 'Otomatis jika dikosongkan',
            ),
            Row(
              spacing: 12,
              children: [
                Expanded(
                  child: FTextField(
                    control: .managed(controller: _hargaBeliCtrl),
                    label: const Text('Harga Beli (Rp)'),
                    keyboardType: TextInputType.number,
                  ),
                ),
                Expanded(
                  child: FTextField(
                    control: .managed(controller: _hargaJualCtrl),
                    label: const Text('Harga Jual (Rp)'),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            Row(
              spacing: 12,
              children: [
                Expanded(
                  child: FTextField(
                    control: .managed(controller: _satuanKecilCtrl),
                    label: const Text('Satuan Kecil'),
                    hint: 'Pcs / Kg',
                  ),
                ),
                Expanded(
                  child: FTextField(
                    control: .managed(controller: _satuanBesarCtrl),
                    label: const Text('Satuan Besar'),
                    hint: 'Dus / Karung',
                  ),
                ),
              ],
            ),
            FTextField(
              control: .managed(controller: _konversiCtrl),
              label: const Text('Konversi (Isi per Satuan Besar)'),
              keyboardType: TextInputType.number,
            ),
            const FDivider(),
            FButton(
              prefix: _saving
                  ? const FCircularProgress()
                  : const AppIcon(HugeIcons.strokeRoundedFloppyDisk),
              onPress: _saving ? null : _submit,
              child: Text(_saving ? 'Menyimpan...' : 'Simpan Produk'),
            ),
          ],
        ),
      ),
    ),
  );
}
