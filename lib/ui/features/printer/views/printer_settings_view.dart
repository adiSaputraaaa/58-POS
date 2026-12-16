import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../core/storage/printer_storage_service.dart';
import '../../../core/app_card.dart';
import '../../../core/app_icon.dart';
import '../../../core/app_shell.dart';
import '../../../core/responsive.dart';
import '../../../core/state_widgets.dart';
import '../view_models/printer_view_model.dart';

class PrinterSettingsView extends StatefulWidget {
  const PrinterSettingsView({super.key, required this.viewModel});

  final PrinterViewModel viewModel;

  @override
  State<PrinterSettingsView> createState() => _PrinterSettingsViewState();
}

class _PrinterSettingsViewState extends State<PrinterSettingsView> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.loadSettings();
  }

  @override
  void dispose() {
    widget.viewModel.stopScan();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.viewModel,
    builder: (context, _) {
      final vm = widget.viewModel;
      final active = vm.connectedPrinter;

      return FScaffold(
        childPad: false,
        header: AppPageHeader(
          title: const Text('Pengaturan Printer'),
          suffixes: [
            FHeaderAction(
              icon: const AppIcon(HugeIcons.strokeRoundedSearch01),
              onPress: vm.isScanning ? null : vm.startScan,
            ),
          ],
        ),
        child: SingleChildScrollView(
          padding: AppResponsive.pagePadding(context),
          child: AppResponsiveContainer(
            maxWidth: 800,
            child: Column(
              crossAxisAlignment: .stretch,
              spacing: 16,
              children: [
                // 1. Ukuran Kertas 58mm / 80mm
                AppCard(
                  title: const Text('Ukuran Kertas Struk'),
                  subtitle: const Text(
                    'Pilih lebar kertas sesuai printer thermal yang digunakan.',
                  ),
                  child: Row(
                    spacing: 10,
                    children: [
                      for (final width in ThermalPaperWidth.values)
                        Expanded(
                          child: FButton(
                            variant: vm.paperWidth == width
                                ? .primary
                                : .outline,
                            onPress: () async {
                              await vm.setPaperWidth(width);
                              if (!context.mounted) {
                                return;
                              }
                              showAppToast(
                                context,
                                title: 'Ukuran Kertas Disimpan',
                                description:
                                    'Menggunakan kertas ${width.label}',
                              );
                            },
                            child: Text(width.label),
                          ),
                        ),
                    ],
                  ),
                ),

                // 2. Status Printer Terhubung
                AppCard(
                  title: const Text('Status Printer'),
                  subtitle: Text(
                    active != null
                        ? 'Terhubung ke ${active.name ?? 'Printer'}'
                        : vm.savedSettings.printerName != null &&
                              vm.savedSettings.printerName!.isNotEmpty
                        ? 'Terakhir dipakai: ${vm.savedSettings.printerName}'
                        : 'Belum ada printer yang terhubung.',
                  ),
                  child: Column(
                    crossAxisAlignment: .stretch,
                    spacing: 10,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          FBadge(
                            variant: active != null ? .primary : .secondary,
                            child: Text(
                              active != null ? 'Terhubung' : 'Belum Terhubung',
                            ),
                          ),
                          FBadge(
                            variant: .outline,
                            child: Text('Kertas ${vm.paperWidth.code} mm'),
                          ),
                        ],
                      ),
                      if (active != null) ...[
                        const FDivider(style: .delta(padding: .value(.zero))),
                        Row(
                          spacing: 10,
                          children: [
                            Expanded(
                              child: FButton(
                                size: .sm,
                                prefix: const AppIcon(
                                  HugeIcons.strokeRoundedPrinter,
                                ),
                                onPress: vm.isBusy
                                    ? null
                                    : () async {
                                        final ok = await vm.printTest();
                                        if (!context.mounted) {
                                          return;
                                        }
                                        showAppToast(
                                          context,
                                          title: ok
                                              ? 'Berhasil Mencetak'
                                              : 'Gagal Mencetak',
                                          description: vm.statusMessage,
                                          isError: !ok,
                                        );
                                      },
                                child: const Text('Cetak Uji Coba'),
                              ),
                            ),
                            Expanded(
                              child: FButton(
                                variant: .destructive,
                                size: .sm,
                                prefix: const AppIcon(
                                  HugeIcons.strokeRoundedPlug01,
                                ),
                                onPress: vm.isBusy ? null : vm.disconnect,
                                child: const Text('Putuskan'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),

                // 3. Izin Bluetooth & Cari Printer
                AppCard(
                  title: const Text('Koneksi Bluetooth'),
                  subtitle: const Text(
                    'Pastikan Bluetooth dan printer sudah menyala sebelum mencari.',
                  ),
                  child: Column(
                    crossAxisAlignment: .stretch,
                    spacing: 10,
                    children: [
                      if (vm.statusMessage != null)
                        FAlert(
                          variant: vm.permissionPermanentlyDenied
                              ? .destructive
                              : .primary,
                          title: const Text('Informasi'),
                          subtitle: Text(vm.statusMessage!),
                        ),
                      Row(
                        spacing: 10,
                        children: [
                          Expanded(
                            child: FButton(
                              variant: .outline,
                              size: .sm,
                              prefix: const AppIcon(
                                HugeIcons.strokeRoundedBluetooth,
                              ),
                              onPress: vm.requestPermissions,
                              child: const Text('Izin Bluetooth'),
                            ),
                          ),
                          Expanded(
                            child: FButton(
                              size: .sm,
                              prefix: vm.isScanning
                                  ? const FCircularProgress.loader()
                                  : const AppIcon(
                                      HugeIcons.strokeRoundedSearch01,
                                    ),
                              onPress: vm.isScanning
                                  ? vm.stopScan
                                  : vm.startScan,
                              child: Text(
                                vm.isScanning ? 'Berhenti' : 'Cari Printer',
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (vm.permissionPermanentlyDenied)
                        FButton(
                          variant: .outline,
                          size: .sm,
                          prefix: const AppIcon(
                            HugeIcons.strokeRoundedSettings01,
                          ),
                          onPress: vm.openDeviceSettings,
                          child: const Text('Buka Pengaturan Perangkat'),
                        ),
                    ],
                  ),
                ),

                const FDivider(),

                // 4. Daftar Printer Ditemukan
                if (vm.devices.isEmpty)
                  const AppEmptyState(
                    title: 'Belum Ada Printer Ditemukan',
                    subtitle:
                        'Tekan tombol Cari Printer untuk memindai printer Bluetooth di sekitar.',
                  )
                else
                  FTileGroup(
                    label: const Text('Daftar Printer Tersedia'),
                    children: [
                      for (final printer in vm.devices)
                        .tile(
                          prefix: const AppIcon(HugeIcons.strokeRoundedPrinter),
                          title: Text(printer.name ?? 'Printer'),
                          subtitle: Text(printer.address ?? '-'),
                          suffix: FButton(
                            size: .sm,
                            mainAxisSize: .min,
                            variant: active?.address == printer.address
                                ? .secondary
                                : .primary,
                            onPress: vm.isBusy
                                ? null
                                : () async {
                                    final ok = await vm.connect(printer);
                                    if (!context.mounted) {
                                      return;
                                    }
                                    showAppToast(
                                      context,
                                      title: ok
                                          ? 'Printer Terhubung'
                                          : 'Gagal Menghubungkan',
                                      description: vm.statusMessage,
                                      isError: !ok,
                                    );
                                  },
                            child: Text(
                              active?.address == printer.address
                                  ? 'Terhubung'
                                  : 'Hubungkan',
                            ),
                          ),
                        ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
