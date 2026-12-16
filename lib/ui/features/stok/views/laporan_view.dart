import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';

import '../../../../core/router/route_observer.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../data/models/stok_driver_models.dart';
import '../../../../data/services/operasional_api_service.dart';
import '../../../core/app_card.dart';
import '../../../core/app_shell.dart';
import '../../../core/refresh_and_skeleton.dart';
import '../../../core/responsive.dart';
import '../../../core/state_widgets.dart';

/// Laporan & Rekapan View.
class LaporanView extends StatefulWidget {
  const LaporanView({super.key, required this.apiService});

  final OperasionalApiService apiService;

  @override
  State<LaporanView> createState() => _LaporanViewState();
}

class _LaporanViewState extends State<LaporanView> with AutoRefreshRouteMixin {
  LaporanRingkasanModel? _laporan;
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
      final res = await widget.apiService.fetchLaporan();
      if (mounted) {
        setState(() => _laporan = res);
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

  @override
  Widget build(BuildContext context) => FScaffold(
    childPad: false,
    header: const AppPageHeader(title: Text('Analisis & Laporan')),
    child: _loading
        ? const AppReportSkeleton()
        : _error != null
        ? AppRefreshableEmptyScroll(
            onRefresh: _load,
            child: AppErrorState(message: _error!, onRetry: _load),
          )
        : _laporan == null
        ? AppRefreshableEmptyScroll(
            onRefresh: _load,
            child: const AppEmptyState(title: 'Data Laporan Kosong'),
          )
        : AppRefreshable(
            onRefresh: _load,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: AppResponsive.pagePadding(context),
              child: AppResponsiveContainer(
                maxWidth: 960,
                child: Column(
                  crossAxisAlignment: .stretch,
                  spacing: 14,
                  children: [
                    AppCard(
                      title: const Text('Ringkasan Bulan Ini'),
                      subtitle: Text('${_laporan!.totalTransaksi} Transaksi'),
                      child: Column(
                        spacing: 8,
                        children: [
                          _MetricRow(
                            'Total Omzet',
                            Formatters.rupiah(_laporan!.totalOmzet),
                          ),
                          _MetricRow(
                            'Total Profit Kotor',
                            Formatters.rupiah(_laporan!.totalProfitKotor),
                          ),
                          _MetricRow(
                            'Total Restock',
                            Formatters.rupiah(_laporan!.totalRestock),
                          ),
                          _MetricRow(
                            'Kerugian Rusak/Kedaluwarsa',
                            Formatters.rupiah(_laporan!.totalKerugianRusak),
                          ),
                          const FDivider(),
                          _MetricRow(
                            'Estimasi Laba Bersih',
                            Formatters.rupiah(_laporan!.labaBersihEstimasi),
                            bold: true,
                          ),
                        ],
                      ),
                    ),
                    if (_laporan!.rekapanCabang.isNotEmpty)
                      FTileGroup(
                        label: const Text('Rekapan per Cabang'),
                        children: [
                          for (final c in _laporan!.rekapanCabang)
                            .tile(
                              title: Text(c.nama ?? 'Cabang'),
                              subtitle: Text('${c.jumlahTransaksi} transaksi'),
                              details: Text(Formatters.rupiah(c.totalOmzet)),
                            ),
                        ],
                      ),
                    if (_laporan!.rekapanSales.isNotEmpty)
                      FTileGroup(
                        label: const Text('Rekapan per Sales'),
                        children: [
                          for (final s in _laporan!.rekapanSales)
                            .tile(
                              title: Text(s.name ?? 'Sales'),
                              subtitle: Text('${s.jumlahTransaksi} transaksi'),
                              details: Text(Formatters.rupiah(s.totalOmzet)),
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

class _MetricRow extends StatelessWidget {
  const _MetricRow(this.label, this.value, {this.bold = false});

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: .spaceBetween,
    children: [
      Text(
        label,
        style: context.theme.typography.body.xs.copyWith(
          color: bold
              ? context.theme.colors.foreground
              : context.theme.colors.mutedForeground,
          fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
        ),
      ),
      Text(
        value,
        style: context.theme.typography.body.xs.copyWith(
          color: bold
              ? context.theme.colors.primary
              : context.theme.colors.foreground,
          fontWeight: bold ? FontWeight.w700 : FontWeight.w600,
        ),
      ),
    ],
  );
}
