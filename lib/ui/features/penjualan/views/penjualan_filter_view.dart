import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:go_router/go_router.dart';

import '../../../core/responsive.dart';
import '../../auth/view_models/auth_view_model.dart';
import '../view_models/penjualan_view_model.dart';
import 'penjualan_detail_view.dart';

/// Full-screen Filter Riwayat Penjualan matching Filament PenjualansTable & PenjualanSalesTable.
class PenjualanFilterView extends StatefulWidget {
  const PenjualanFilterView({
    super.key,
    required this.viewModel,
    required this.authViewModel,
  });

  final PenjualanViewModel viewModel;
  final AuthViewModel authViewModel;

  @override
  State<PenjualanFilterView> createState() => _PenjualanFilterViewState();
}

class _PenjualanFilterViewState extends State<PenjualanFilterView> {
  String? _statusPembayaran;
  String? _statusVerifikasi;
  String? _metodePembayaran;
  int? _cabangId;
  int? _gudangId;
  int? _kendaraanId;
  int? _salesUserId;
  DateTime? _startDate;
  DateTime? _endDate;

  @override
  void initState() {
    super.initState();
    final vm = widget.viewModel;
    _statusPembayaran = vm.statusPembayaran;
    _statusVerifikasi = vm.statusVerifikasi;
    _metodePembayaran = vm.metodePembayaran;
    _cabangId = vm.cabangId;
    _gudangId = vm.gudangId;
    _kendaraanId = vm.kendaraanId;
    _salesUserId = vm.salesUserId;
    _startDate = vm.startDate;
    _endDate = vm.endDate;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        vm.loadFilterOptions();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = widget.viewModel;
    final rbac = widget.authViewModel.rbac;
    final showSalesFilters = vm.tipeFilter != 'kasir';
    final canFilterLocation =
        rbac.isOwner || rbac.isAdmin || rbac.isSales;
    final canFilterSalesUser = rbac.isOwner || rbac.isAdmin || rbac.isKasir;

    return ListenableBuilder(
      listenable: vm,
      builder: (context, _) => FScaffold(
        childPad: false,
        header: FHeader.nested(
          title: const Text('Filter Penjualan'),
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
                FSelect<String>.rich(
                  label: const Text('Status Pembayaran'),
                  hint: 'Semua Status',
                  clearable: true,
                  format: formatPenjualanStatusBayar,
                  control: .lifted(
                    value: _statusPembayaran,
                    onChange: (val) =>
                        setState(() => _statusPembayaran = val),
                  ),
                  children: [
                    .item(title: const Text('Lunas'), value: 'lunas'),
                    .item(
                      title: const Text('Belum Lunas'),
                      value: 'belum_lunas',
                    ),
                  ],
                ),
                if (showSalesFilters)
                  FSelect<String>.rich(
                    label: const Text('Status Verifikasi'),
                    hint: 'Semua Status',
                    clearable: true,
                    format: formatPenjualanVerifikasi,
                    control: .lifted(
                      value: _statusVerifikasi,
                      onChange: (val) =>
                          setState(() => _statusVerifikasi = val),
                    ),
                    children: [
                      .item(
                        title: const Text('Menunggu Verifikasi'),
                        value: 'menunggu',
                      ),
                      .item(
                        title: const Text('Terverifikasi'),
                        value: 'diverifikasi',
                      ),
                      .item(title: const Text('Ditolak'), value: 'ditolak'),
                    ],
                  ),
                FSelect<String>.rich(
                  label: const Text('Metode Pembayaran'),
                  hint: 'Semua Metode',
                  clearable: true,
                  format: formatPenjualanMetode,
                  control: .lifted(
                    value: _metodePembayaran,
                    onChange: (val) =>
                        setState(() => _metodePembayaran = val),
                  ),
                  children: [
                    .item(title: const Text('Tunai'), value: 'tunai'),
                    .item(title: const Text('Transfer'), value: 'transfer'),
                    .item(title: const Text('QRIS'), value: 'qris'),
                    .item(title: const Text('Tempo'), value: 'tempo'),
                  ],
                ),
                if (canFilterLocation && vm.cabangs.isNotEmpty)
                  FSelect<int>.rich(
                    label: const Text('Cabang'),
                    hint: 'Semua Cabang',
                    clearable: true,
                    format: (id) =>
                        vm.cabangs.where((c) => c.id == id).firstOrNull?.nama ??
                        'Cabang',
                    control: .lifted(
                      value: _cabangId,
                      onChange: (val) => setState(() => _cabangId = val),
                    ),
                    children: [
                      for (final c in vm.cabangs)
                        .item(title: Text(c.nama), value: c.id),
                    ],
                  ),
                if (canFilterLocation && vm.gudangs.isNotEmpty)
                  FSelect<int>.rich(
                    label: const Text('Gudang'),
                    hint: 'Semua Gudang',
                    clearable: true,
                    format: (id) =>
                        vm.gudangs.where((g) => g.id == id).firstOrNull?.nama ??
                        'Gudang',
                    control: .lifted(
                      value: _gudangId,
                      onChange: (val) => setState(() => _gudangId = val),
                    ),
                    children: [
                      for (final g in vm.gudangs)
                        .item(title: Text(g.nama), value: g.id),
                    ],
                  ),
                if (showSalesFilters && vm.kendaraans.isNotEmpty)
                  FSelect<int>.rich(
                    label: const Text('Kendaraan'),
                    hint: 'Semua Kendaraan',
                    clearable: true,
                    format: (id) {
                      final k = vm.kendaraans
                          .where((e) => e.id == id)
                          .firstOrNull;
                      if (k == null) {
                        return 'Kendaraan';
                      }
                      final driver = k.driver?.name;
                      return driver != null ? '${k.nopol} ($driver)' : k.nopol;
                    },
                    control: .lifted(
                      value: _kendaraanId,
                      onChange: (val) => setState(() => _kendaraanId = val),
                    ),
                    children: [
                      for (final k in vm.kendaraans)
                        .item(
                          title: Text(
                            k.driver?.name != null
                                ? '${k.nopol} · ${k.driver!.name}'
                                : k.nopol,
                          ),
                          value: k.id,
                        ),
                    ],
                  ),
                if (showSalesFilters &&
                    canFilterSalesUser &&
                    vm.salesUsers.isNotEmpty)
                  FSelect<int>.rich(
                    label: const Text('Sales'),
                    hint: 'Semua Sales',
                    clearable: true,
                    format: (id) =>
                        vm.salesUsers
                            .where((u) => u.id == id)
                            .firstOrNull
                            ?.name ??
                        'Sales',
                    control: .lifted(
                      value: _salesUserId,
                      onChange: (val) => setState(() => _salesUserId = val),
                    ),
                    children: [
                      for (final u in vm.salesUsers)
                        .item(title: Text(u.name), value: u.id),
                    ],
                  ),
                const FDivider(),
                FDateField.calendar(
                  label: const Text('Dari Tanggal'),
                  hint: 'Pilih tanggal mulai',
                  clearable: true,
                  selectionControl: .managedSingle(
                    initial: _startDate,
                    onChange: (date) => setState(() => _startDate = date),
                  ),
                ),
                FDateField.calendar(
                  label: const Text('Sampai Tanggal'),
                  hint: 'Pilih tanggal akhir',
                  clearable: true,
                  selectionControl: .managedSingle(
                    initial: _endDate,
                    onChange: (date) => setState(() => _endDate = date),
                  ),
                ),
                const FDivider(),
                Row(
                  spacing: 10,
                  children: [
                    Expanded(
                      child: FButton(
                        variant: .outline,
                        onPress: () async {
                          await vm.resetFilters();
                          if (mounted) {
                            this.context.pop();
                          }
                        },
                        child: const Text('Reset'),
                      ),
                    ),
                    Expanded(
                      child: FButton(
                        onPress: () async {
                          await vm.applyFilters(
                            statusPembayaran: _statusPembayaran,
                            statusVerifikasi: showSalesFilters
                                ? _statusVerifikasi
                                : null,
                            metodePembayaran: _metodePembayaran,
                            cabangId: canFilterLocation ? _cabangId : null,
                            gudangId: canFilterLocation ? _gudangId : null,
                            kendaraanId: showSalesFilters ? _kendaraanId : null,
                            salesUserId:
                                (showSalesFilters && canFilterSalesUser)
                                ? _salesUserId
                                : null,
                            startDate: _startDate,
                            endDate: _endDate,
                          );
                          if (mounted) {
                            this.context.pop();
                          }
                        },
                        child: const Text('Terapkan'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
