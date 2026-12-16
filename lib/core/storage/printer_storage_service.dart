import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_thermal_printer/flutter_thermal_printer.dart';

enum ThermalPaperWidth {
  mm58('58', '58 mm (Kecil)'),
  mm80('80', '80 mm (Lebar)');

  const ThermalPaperWidth(this.code, this.label);

  final String code;
  final String label;

  PaperSize get escPosPaperSize =>
      this == ThermalPaperWidth.mm80 ? PaperSize.mm80 : PaperSize.mm58;

  static ThermalPaperWidth fromCode(String? code) =>
      code == '80' ? ThermalPaperWidth.mm80 : ThermalPaperWidth.mm58;
}

class SavedPrinterSettings {
  const SavedPrinterSettings({
    this.paperWidth = ThermalPaperWidth.mm58,
    this.printerName,
    this.printerAddress,
    this.connectionType,
  });

  final ThermalPaperWidth paperWidth;
  final String? printerName;
  final String? printerAddress;
  final String? connectionType;
}

abstract interface class PrinterSettingsStorage {
  Future<SavedPrinterSettings> load();
  Future<void> savePaperWidth(ThermalPaperWidth width);
  Future<void> savePrinter(Printer printer);
  Future<void> clearPrinter();
}

class PrinterStorageService implements PrinterSettingsStorage {
  PrinterStorageService({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  static const _paperWidthKey = 'printer_paper_width';
  static const _printerNameKey = 'printer_saved_name';
  static const _printerAddressKey = 'printer_saved_address';
  static const _printerConnTypeKey = 'printer_saved_conn_type';

  final FlutterSecureStorage _storage;

  @override
  Future<SavedPrinterSettings> load() async {
    final widthCode = await _storage.read(key: _paperWidthKey);
    final name = await _storage.read(key: _printerNameKey);
    final address = await _storage.read(key: _printerAddressKey);
    final connType = await _storage.read(key: _printerConnTypeKey);
    return SavedPrinterSettings(
      paperWidth: ThermalPaperWidth.fromCode(widthCode),
      printerName: name,
      printerAddress: address,
      connectionType: connType,
    );
  }

  @override
  Future<void> savePaperWidth(ThermalPaperWidth width) =>
      _storage.write(key: _paperWidthKey, value: width.code);

  @override
  Future<void> savePrinter(Printer printer) async {
    await _storage.write(key: _printerNameKey, value: printer.name ?? '');
    await _storage.write(key: _printerAddressKey, value: printer.address ?? '');
    await _storage.write(
      key: _printerConnTypeKey,
      value: printer.connectionType?.name ?? 'BLE',
    );
  }

  @override
  Future<void> clearPrinter() async {
    await _storage.delete(key: _printerNameKey);
    await _storage.delete(key: _printerAddressKey);
    await _storage.delete(key: _printerConnTypeKey);
  }
}
