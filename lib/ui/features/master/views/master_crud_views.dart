import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../core/router/route_observer.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../data/models/master_models.dart';
import '../../../../data/models/pelanggan_model.dart';
import '../../../../data/services/master_api_service.dart';
import '../../../core/action_menu.dart';
import '../../../core/app_card.dart';
import '../../../core/app_icon.dart';
import '../../../core/app_shell.dart';
import '../../../core/confirm_dialog.dart';
import '../../../core/refresh_and_skeleton.dart';
import '../../../core/responsive.dart';
import '../../../core/state_widgets.dart';

/// Reusable Supplier CRUD View (100% Forui + Theme-Only).
class SupplierListView extends StatefulWidget {
  const SupplierListView({super.key, required this.apiService});

  final MasterApiService apiService;

  @override
  State<SupplierListView> createState() => _SupplierListViewState();
}

class _SupplierListViewState extends State<SupplierListView>
    with AutoRefreshRouteMixin {
  List<SupplierModel> _items = const [];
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
      final res = await widget.apiService.fetchSuppliers();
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

  Future<void> _openForm({SupplierModel? item}) async {
    final namaCtrl = TextEditingController(text: item?.nama ?? '');
    final hpCtrl = TextEditingController(text: item?.nomorHp ?? '');
    final alamatCtrl = TextEditingController(text: item?.alamat ?? '');

    await showFDialog<void>(
      context: context,
      builder: (dialogCtx, style, animation) => AppDialog(
        style: style,
        animation: animation,
        title: Text(item == null ? 'Tambah Supplier' : 'Edit Supplier'),
        body: Column(
          mainAxisSize: .min,
          spacing: 10,
          children: [
            FTextField(
              control: .managed(controller: namaCtrl),
              label: const Text('Nama Supplier'),
            ),
            FTextField(
              control: .managed(controller: hpCtrl),
              label: const Text('Nomor HP'),
            ),
            FTextField(
              control: .managed(controller: alamatCtrl),
              label: const Text('Alamat'),
            ),
          ],
        ),
        actions: [
          FButton(
            variant: .outline,
            size: .sm,
            onPress: () => Navigator.of(dialogCtx).pop(),
            child: const Text('Batal'),
          ),
          FButton(
            size: .sm,
            onPress: () async {
              if (namaCtrl.text.trim().isEmpty) {
                return;
              }
              final payload = {
                'nama': namaCtrl.text.trim(),
                'nomor_hp': hpCtrl.text.trim(),
                'alamat': alamatCtrl.text.trim(),
              };
              if (item == null) {
                await widget.apiService.createSupplier(payload);
              } else {
                await widget.apiService.updateSupplier(item.id, payload);
              }
              if (dialogCtx.mounted) {
                Navigator.of(dialogCtx).pop();
                await _load();
              }
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => FScaffold(
    header: AppPageHeader(
      title: const Text('Kelola Supplier'),
      suffixes: [
        FHeaderAction(
          icon: const AppIcon(HugeIcons.strokeRoundedAdd01),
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
            child: const AppEmptyState(title: 'Belum Ada Supplier'),
          )
        : AppRefreshable(
            onRefresh: _load,
            child: AppResponsiveCardList(
              itemCount: _items.length,
              itemBuilder: (context, index) {
                final s = _items[index];
                return AppCard(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 10,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: .start,
                          spacing: 4,
                          children: [
                            Text(
                              s.nama,
                              style: context.theme.typography.body.md.copyWith(
                                fontWeight: FontWeight.w600,
                                color: context.theme.colors.foreground,
                              ),
                            ),
                            Text(
                              s.nomorHp ?? s.alamat ?? '-',
                              style: context.theme.typography.body.xs.copyWith(
                                color: context.theme.colors.mutedForeground,
                              ),
                            ),
                          ],
                        ),
                      ),
                      AppActionMenu(
                        onEdit: () => _openForm(item: s),
                        onDelete: () async {
                          final ok = await showAppConfirmDialog(
                            context,
                            title: 'Hapus Supplier?',
                            message: 'Hapus ${s.nama}?',
                            confirmLabel: 'Hapus',
                            destructive: true,
                          );
                          if (ok) {
                            await widget.apiService.deleteSupplier(s.id);
                            await _load();
                          }
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
  );
}

/// Pelanggan CRUD View (100% Forui + Theme-Only).
class PelangganListView extends StatefulWidget {
  const PelangganListView({super.key, required this.apiService});

  final MasterApiService apiService;

  @override
  State<PelangganListView> createState() => _PelangganListViewState();
}

class _PelangganListViewState extends State<PelangganListView>
    with AutoRefreshRouteMixin {
  List<PelangganModel> _items = const [];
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
      final res = await widget.apiService.fetchPelanggans();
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

  Future<void> _openForm({PelangganModel? item}) async {
    final namaCtrl = TextEditingController(text: item?.nama ?? '');
    final hpCtrl = TextEditingController(text: item?.nomorHp ?? '');
    final alamatCtrl = TextEditingController(text: item?.alamat ?? '');

    await showFDialog<void>(
      context: context,
      builder: (dialogCtx, style, animation) => AppDialog(
        style: style,
        animation: animation,
        title: Text(item == null ? 'Tambah Pelanggan' : 'Edit Pelanggan'),
        body: Column(
          mainAxisSize: .min,
          spacing: 10,
          children: [
            FTextField(
              control: .managed(controller: namaCtrl),
              label: const Text('Nama Pelanggan'),
            ),
            FTextField(
              control: .managed(controller: hpCtrl),
              label: const Text('Nomor HP'),
            ),
            FTextField(
              control: .managed(controller: alamatCtrl),
              label: const Text('Alamat'),
            ),
          ],
        ),
        actions: [
          FButton(
            variant: .outline,
            size: .sm,
            onPress: () => Navigator.of(dialogCtx).pop(),
            child: const Text('Batal'),
          ),
          FButton(
            size: .sm,
            onPress: () async {
              if (namaCtrl.text.trim().isEmpty) {
                return;
              }
              final payload = {
                'nama': namaCtrl.text.trim(),
                'nomor_hp': hpCtrl.text.trim(),
                'alamat': alamatCtrl.text.trim(),
              };
              if (item == null) {
                await widget.apiService.createPelanggan(payload);
              } else {
                await widget.apiService.updatePelanggan(item.id, payload);
              }
              if (dialogCtx.mounted) {
                Navigator.of(dialogCtx).pop();
                await _load();
              }
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => FScaffold(
    header: AppPageHeader(
      title: const Text('Kelola Pelanggan'),
      suffixes: [
        FHeaderAction(
          icon: const AppIcon(HugeIcons.strokeRoundedAdd01),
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
            child: const AppEmptyState(title: 'Belum Ada Pelanggan'),
          )
        : AppRefreshable(
            onRefresh: _load,
            child: AppResponsiveCardList(
              itemCount: _items.length,
              itemBuilder: (context, index) {
                final p = _items[index];
                return AppCard(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 10,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: .start,
                          spacing: 4,
                          children: [
                            Text(
                              p.nama,
                              style: context.theme.typography.body.md.copyWith(
                                fontWeight: FontWeight.w600,
                                color: context.theme.colors.foreground,
                              ),
                            ),
                            Text(
                              '${p.nomorHp ?? '-'} · ${p.alamat ?? '-'}',
                              style: context.theme.typography.body.xs.copyWith(
                                color: context.theme.colors.mutedForeground,
                              ),
                            ),
                          ],
                        ),
                      ),
                      AppActionMenu(
                        onEdit: () => _openForm(item: p),
                        onDelete: () async {
                          final ok = await showAppConfirmDialog(
                            context,
                            title: 'Hapus Pelanggan?',
                            message: 'Hapus ${p.nama}?',
                            confirmLabel: 'Hapus',
                            destructive: true,
                          );
                          if (ok) {
                            await widget.apiService.deletePelanggan(p.id);
                            await _load();
                          }
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
  );
}

/// Restock List View (100% Forui + Theme-Only).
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
      final res = await widget.apiService.fetchRestocks();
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

  @override
  Widget build(BuildContext context) => FScaffold(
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
              itemBuilder: (context, index) {
                final r = _items[index];
                return AppCard(
                  title: Text(r.nomorRestock ?? 'RST-#${r.id}'),
                  subtitle: Text(
                    '${r.supplier?.nama ?? '-'} · ${r.gudang?.nama ?? 'Gudang'} · ${Formatters.dateOnly(r.tanggalRestock)}',
                  ),
                  child: Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text(
                        Formatters.rupiah(r.totalHarga),
                        style: context.theme.typography.body.md.copyWith(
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

/// Master Cabang & Gudang View (100% Forui + Theme-Only).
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
    });
    try {
      if (widget.isGudang) {
        final res = await widget.apiService.fetchGudangs();
        _items = res.items
            .map((e) => (id: e.id, nama: e.nama, alamat: e.alamat, telp: e.noTelepon))
            .toList();
      } else {
        final res = await widget.apiService.fetchCabangs();
        _items = res.items
            .map((e) => (id: e.id, nama: e.nama, alamat: e.alamat, telp: e.noTelepon))
            .toList();
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  Future<void> _openCreateDialog() async {
    final namaCtrl = TextEditingController();
    final alamatCtrl = TextEditingController();
    final telpCtrl = TextEditingController();

    await showFDialog<void>(
      context: context,
      builder: (dialogCtx, style, animation) => AppDialog(
        style: style,
        animation: animation,
        title: Text('Tambah ${widget.isGudang ? 'Gudang' : 'Cabang'}'),
        body: Column(
          mainAxisSize: .min,
          spacing: 10,
          children: [
            FTextField(
              control: .managed(controller: namaCtrl),
              label: const Text('Nama'),
            ),
            FTextField(
              control: .managed(controller: alamatCtrl),
              label: const Text('Alamat'),
            ),
            FTextField(
              control: .managed(controller: telpCtrl),
              label: const Text('No. Telepon'),
            ),
          ],
        ),
        actions: [
          FButton(
            variant: .outline,
            size: .sm,
            onPress: () => Navigator.of(dialogCtx).pop(),
            child: const Text('Batal'),
          ),
          FButton(
            size: .sm,
            onPress: () async {
              if (namaCtrl.text.trim().isEmpty) {
                return;
              }
              final data = {
                'nama': namaCtrl.text.trim(),
                'alamat': alamatCtrl.text.trim(),
                'no_telepon': telpCtrl.text.trim(),
              };
              if (widget.isGudang) {
                await widget.apiService.createGudang(data);
              } else {
                await widget.apiService.createCabang(data);
              }
              if (dialogCtx.mounted) {
                Navigator.of(dialogCtx).pop();
                await _load();
              }
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => FScaffold(
    header: AppPageHeader(
      title: Text(_title),
      suffixes: [
        FHeaderAction(
          icon: const AppIcon(HugeIcons.strokeRoundedAdd01),
          onPress: _openCreateDialog,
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
