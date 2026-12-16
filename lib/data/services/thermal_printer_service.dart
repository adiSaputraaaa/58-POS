import 'package:flutter/foundation.dart';
import 'package:flutter_thermal_printer/flutter_thermal_printer.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../core/storage/printer_storage_service.dart';
import '../../core/utils/formatters.dart';
import '../models/penjualan_model.dart';

class BluetoothPermissionResult {
  const BluetoothPermissionResult({
    required this.granted,
    required this.permanentlyDenied,
    required this.message,
  });

  final bool granted;
  final bool permanentlyDenied;
  final String message;
}

class ThermalPrinterService {
  ThermalPrinterService({FlutterThermalPrinter? plugin})
    : _plugin = plugin ?? FlutterThermalPrinter.instance;

  final FlutterThermalPrinter _plugin;

  Stream<List<Printer>> get devicesStream => _plugin.devicesStream;

  Future<BluetoothPermissionResult> requestBluetoothPermissions() async {
    if (kIsWeb ||
        (defaultTargetPlatform != TargetPlatform.android &&
            defaultTargetPlatform != TargetPlatform.iOS)) {
      return const BluetoothPermissionResult(
        granted: true,
        permanentlyDenied: false,
        message: 'Izin Bluetooth aktif.',
      );
    }

    final statuses = await <Permission>[
      Permission.bluetoothScan,
      Permission.bluetoothConnect,
      Permission.locationWhenInUse,
    ].request();

    final scanStatus = statuses[Permission.bluetoothScan];
    final connectStatus = statuses[Permission.bluetoothConnect];

    final isPermanentlyDenied =
        (scanStatus?.isPermanentlyDenied ?? false) ||
        (connectStatus?.isPermanentlyDenied ?? false);

    if (isPermanentlyDenied) {
      return const BluetoothPermissionResult(
        granted: false,
        permanentlyDenied: true,
        message:
            'Izin Bluetooth ditolak permanen. Aktifkan lewat Pengaturan perangkat.',
      );
    }

    final scanOk = scanStatus?.isGranted ?? false;
    final connectOk = connectStatus?.isGranted ?? false;

    if (scanOk && connectOk) {
      return const BluetoothPermissionResult(
        granted: true,
        permanentlyDenied: false,
        message: 'Izin Bluetooth berhasil diberikan.',
      );
    }

    // Fallback for Android 11 and below where legacy Bluetooth + location is used.
    final locationOk = statuses[Permission.locationWhenInUse]?.isGranted ?? false;
    if (locationOk &&
        !(scanStatus?.isDenied ?? false) &&
        !(connectStatus?.isDenied ?? false)) {
      return const BluetoothPermissionResult(
        granted: true,
        permanentlyDenied: false,
        message: 'Izin Bluetooth dan lokasi aktif.',
      );
    }

    return const BluetoothPermissionResult(
      granted: false,
      permanentlyDenied: false,
      message: 'Izin Bluetooth diperlukan untuk mencari dan menghubungkan printer.',
    );
  }

  Future<void> openDeviceSettings() => openAppSettings();

  Future<void> startScan() async {
    await _plugin.getPrinters(
      connectionTypes: const [
        ConnectionType.BLE,
        ConnectionType.USB,
      ],
    );
  }

  Future<void> stopScan() => _plugin.stopScan();

  Future<bool> connect(Printer printer) async {
    await _plugin.stopScan();
    return _plugin.connect(printer);
  }

  Future<void> disconnect(Printer printer) => _plugin.disconnect(printer);

  Future<bool> printTestPage({
    required Printer printer,
    required ThermalPaperWidth paperWidth,
  }) async {
    final profile = await CapabilityProfile.load();
    final generator = Generator(paperWidth.escPosPaperSize, profile);
    final bytes = <int>[
      ...generator.text(
        'SEMBAKO 58 GRUP',
        styles: const PosStyles(
          align: PosAlign.center,
          bold: true,
          height: PosTextSize.size2,
          width: PosTextSize.size1,
        ),
      ),
      ...generator.text(
        'Uji Cetak Printer (${paperWidth.label})',
        styles: const PosStyles(align: PosAlign.center),
      ),
      ...generator.hr(),
      ...generator.text(
        'Printer terhubung dengan baik.',
        styles: const PosStyles(align: PosAlign.center),
      ),
      ...generator.text(
        'Ukuran Kertas: ${paperWidth.code} mm',
        styles: const PosStyles(align: PosAlign.center),
      ),
      ...generator.hr(),
      ...generator.text(
        'Terima kasih!',
        styles: const PosStyles(align: PosAlign.center, bold: true),
      ),
      ...generator.feed(2),
      ...generator.cut(),
    ];

    return _plugin.printData(printer, bytes, longData: true);
  }

  Future<bool> printPenjualanReceipt({
    required Printer printer,
    required PenjualanModel penjualan,
    required ThermalPaperWidth paperWidth,
  }) async {
    final profile = await CapabilityProfile.load();
    final generator = Generator(paperWidth.escPosPaperSize, profile);
    final bytes = <int>[
      ...generator.text(
        'SEMBAKO 58 GRUP',
        styles: const PosStyles(
          align: PosAlign.center,
          bold: true,
          height: PosTextSize.size2,
          width: PosTextSize.size1,
        ),
      ),
      if (penjualan.cabang != null)
        ...generator.text(
          penjualan.cabang!.nama,
          styles: const PosStyles(align: PosAlign.center),
        ),
      ...generator.hr(),
      ...generator.text('No: ${penjualan.nomorTransaksi}'),
      ...generator.text('Tgl: ${Formatters.dateTime(penjualan.tanggal)}'),
      ...generator.text(
        'Pelanggan: ${penjualan.pelanggan?.nama ?? 'Umum'}',
      ),
      ...generator.hr(),
    ];

    for (final detail in penjualan.details) {
      final nama = detail.produk?.nama ?? 'Produk';
      final qtyLabel =
          '${detail.qtySatuan} ${detail.namaSatuan ?? detail.satuan}';
      bytes.addAll(
        generator.text(
          nama,
          styles: const PosStyles(bold: true),
        ),
      );
      bytes.addAll(
        generator.row([
          PosColumn(
            text: '$qtyLabel x ${Formatters.rupiah(detail.hargaSatuan)}',
            width: 7,
          ),
          PosColumn(
            text: Formatters.rupiah(detail.subtotal),
            width: 5,
            styles: const PosStyles(align: PosAlign.right),
          ),
        ]),
      );
    }

    bytes.addAll([
      ...generator.hr(),
      ...generator.row([
        PosColumn(text: 'Total', width: 6, styles: const PosStyles(bold: true)),
        PosColumn(
          text: Formatters.rupiah(penjualan.totalHarga),
          width: 6,
          styles: const PosStyles(align: PosAlign.right, bold: true),
        ),
      ]),
      if (penjualan.totalDiskon > 0)
        ...generator.row([
          PosColumn(text: 'Potongan', width: 6),
          PosColumn(
            text: '- ${Formatters.rupiah(penjualan.totalDiskon)}',
            width: 6,
            styles: const PosStyles(align: PosAlign.right),
          ),
        ]),
      ...generator.row([
        PosColumn(text: 'Bayar', width: 6),
        PosColumn(
          text: Formatters.rupiah(penjualan.pembayaran),
          width: 6,
          styles: const PosStyles(align: PosAlign.right),
        ),
      ]),
      ...generator.row([
        PosColumn(text: 'Kembali', width: 6),
        PosColumn(
          text: Formatters.rupiah(penjualan.kembalian),
          width: 6,
          styles: const PosStyles(align: PosAlign.right),
        ),
      ]),
      ...generator.hr(),
      ...generator.text(
        'Terima kasih telah berbelanja!',
        styles: const PosStyles(align: PosAlign.center),
      ),
      ...generator.feed(2),
      ...generator.cut(),
    ]);

    return _plugin.printData(printer, bytes, longData: true);
  }
}
