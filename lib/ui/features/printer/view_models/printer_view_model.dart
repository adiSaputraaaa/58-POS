import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_thermal_printer/flutter_thermal_printer.dart';

import '../../../../core/storage/printer_storage_service.dart';
import '../../../../data/models/penjualan_model.dart';
import '../../../../data/services/thermal_printer_service.dart';

class PrinterViewModel extends ChangeNotifier {
  PrinterViewModel({
    required this._printerService,
    required this._storage,
  });

  final ThermalPrinterService _printerService;
  final PrinterSettingsStorage _storage;

  StreamSubscription<List<Printer>>? _devicesSub;

  ThermalPaperWidth _paperWidth = ThermalPaperWidth.mm58;
  ThermalPaperWidth get paperWidth => _paperWidth;

  List<Printer> _devices = const [];
  List<Printer> get devices => _devices;

  Printer? _connectedPrinter;
  Printer? get connectedPrinter => _connectedPrinter;

  SavedPrinterSettings _savedSettings = const SavedPrinterSettings();
  SavedPrinterSettings get savedSettings => _savedSettings;

  bool _isScanning = false;
  bool get isScanning => _isScanning;

  bool _isBusy = false;
  bool get isBusy => _isBusy;

  bool _permissionGranted = false;
  bool get permissionGranted => _permissionGranted;

  bool _permissionPermanentlyDenied = false;
  bool get permissionPermanentlyDenied => _permissionPermanentlyDenied;

  String? _statusMessage;
  String? get statusMessage => _statusMessage;

  Future<void> loadSettings() async {
    _savedSettings = await _storage.load();
    _paperWidth = _savedSettings.paperWidth;
    notifyListeners();
  }

  Future<void> setPaperWidth(ThermalPaperWidth width) async {
    _paperWidth = width;
    await _storage.savePaperWidth(width);
    _savedSettings = await _storage.load();
    notifyListeners();
  }

  Future<bool> requestPermissions() async {
    final result = await _printerService.requestBluetoothPermissions();
    _permissionGranted = result.granted;
    _permissionPermanentlyDenied = result.permanentlyDenied;
    _statusMessage = result.message;
    notifyListeners();
    return result.granted;
  }

  Future<void> openDeviceSettings() => _printerService.openDeviceSettings();

  Future<void> startScan() async {
    final permitted = await requestPermissions();
    if (!permitted) {
      return;
    }

    _isScanning = true;
    _statusMessage = 'Mencari printer di sekitar...';
    notifyListeners();

    await _devicesSub?.cancel();
    _devicesSub = _printerService.devicesStream.listen((list) {
      _devices = list
          .where((p) => (p.name ?? '').trim().isNotEmpty)
          .toList();
      notifyListeners();
    });

    try {
      await _printerService.startScan();
    } catch (_) {
      _statusMessage =
          'Gagal mencari printer. Pastikan Bluetooth perangkat sudah aktif.';
    } finally {
      _isScanning = false;
      notifyListeners();
    }
  }

  Future<void> stopScan() async {
    await _printerService.stopScan();
    _isScanning = false;
    notifyListeners();
  }

  Future<bool> connect(Printer printer) async {
    _isBusy = true;
    _statusMessage = 'Menghubungkan ke ${printer.name ?? 'printer'}...';
    notifyListeners();

    try {
      final ok = await _printerService.connect(printer);
      if (ok) {
        _connectedPrinter = printer;
        await _storage.savePrinter(printer);
        _savedSettings = await _storage.load();
        _statusMessage = 'Terhubung ke ${printer.name ?? 'printer'}.';
      } else {
        _statusMessage = 'Tidak dapat terhubung ke printer yang dipilih.';
      }
      return ok;
    } catch (_) {
      _statusMessage = 'Gagal menghubungkan ke printer. Coba lagi.';
      return false;
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }

  Future<void> disconnect() async {
    final active = _connectedPrinter;
    if (active == null) {
      return;
    }
    _isBusy = true;
    notifyListeners();

    try {
      await _printerService.disconnect(active);
      _connectedPrinter = null;
      _statusMessage = 'Koneksi printer diputus.';
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }

  Future<bool> printTest() async {
    final active = _connectedPrinter;
    if (active == null) {
      _statusMessage = 'Hubungkan printer terlebih dahulu sebelum mencetak.';
      notifyListeners();
      return false;
    }

    _isBusy = true;
    notifyListeners();

    try {
      final ok = await _printerService.printTestPage(
        printer: active,
        paperWidth: _paperWidth,
      );
      _statusMessage = ok
          ? 'Struk uji coba berhasil dicetak (${_paperWidth.label}).'
          : 'Gagal mencetak struk uji coba.';
      return ok;
    } catch (_) {
      _statusMessage = 'Gagal mencetak. Periksa kertas dan koneksi printer.';
      return false;
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }

  Future<bool> printPenjualan(PenjualanModel penjualan) async {
    final active = _connectedPrinter;
    if (active == null) {
      _statusMessage = 'Belum ada printer terhubung. Atur di Pengaturan Printer.';
      notifyListeners();
      return false;
    }

    _isBusy = true;
    notifyListeners();

    try {
      final ok = await _printerService.printPenjualanReceipt(
        printer: active,
        penjualan: penjualan,
        paperWidth: _paperWidth,
      );
      _statusMessage = ok
          ? 'Struk transaksi berhasil dicetak.'
          : 'Gagal mencetak struk transaksi.';
      return ok;
    } catch (_) {
      _statusMessage = 'Gagal mencetak struk. Periksa koneksi printer.';
      return false;
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _devicesSub?.cancel();
    super.dispose();
  }
}
