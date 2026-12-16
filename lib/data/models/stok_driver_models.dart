import 'package:freezed_annotation/freezed_annotation.dart';

import 'json_parsers.dart';
import 'pelanggan_model.dart';
import 'produk_model.dart';
import 'user_model.dart';

part 'stok_driver_models.freezed.dart';
part 'stok_driver_models.g.dart';

@freezed
abstract class DetailMutasiStokModel with _$DetailMutasiStokModel {
  const factory DetailMutasiStokModel({
    @JsonKey(fromJson: parseInt) required int id,
    @JsonKey(name: 'produk_id', fromJson: parseInt) @Default(0) int produkId,
    @JsonKey(fromJson: parseDouble) @Default(0) double jumlah,
    ProdukModel? produk,
  }) = _DetailMutasiStokModel;

  factory DetailMutasiStokModel.fromJson(Map<String, dynamic> json) =>
      _$DetailMutasiStokModelFromJson(json);
}

@freezed
abstract class MutasiStokModel with _$MutasiStokModel {
  const factory MutasiStokModel({
    @JsonKey(fromJson: parseInt) required int id,
    @JsonKey(name: 'nomor_mutasi') required String nomorMutasi,
    @JsonKey(name: 'dari_gudang_id', fromJson: parseNullableInt)
    int? dariGudangId,
    @JsonKey(name: 'ke_cabang_id', fromJson: parseNullableInt) int? keCabangId,
    String? tanggal,
    String? keterangan,
    @Default('dikirim') String status,
    @JsonKey(name: 'dari_gudang') LocationRefModel? dariGudang,
    @JsonKey(name: 'ke_cabang') LocationRefModel? keCabang,
    KendaraanModel? kendaraan,
    @Default([]) List<DetailMutasiStokModel> details,
  }) = _MutasiStokModel;

  factory MutasiStokModel.fromJson(Map<String, dynamic> json) =>
      _$MutasiStokModelFromJson(json);
}

@freezed
abstract class StokOpnameModel with _$StokOpnameModel {
  const factory StokOpnameModel({
    @JsonKey(fromJson: parseInt) required int id,
    @JsonKey(name: 'cabang_id', fromJson: parseNullableInt) int? cabangId,
    @JsonKey(name: 'gudang_id', fromJson: parseNullableInt) int? gudangId,
    @JsonKey(name: 'produk_id', fromJson: parseInt) @Default(0) int produkId,
    @JsonKey(name: 'stok_sistem', fromJson: parseDouble)
    @Default(0)
    double stokSistem,
    @JsonKey(name: 'stok_fisik', fromJson: parseDouble)
    @Default(0)
    double stokFisik,
    @JsonKey(fromJson: parseDouble) @Default(0) double selisih,
    String? tanggal,
    String? keterangan,
    LocationRefModel? cabang,
    LocationRefModel? gudang,
    ProdukModel? produk,
    DriverRefModel? user,
  }) = _StokOpnameModel;

  factory StokOpnameModel.fromJson(Map<String, dynamic> json) =>
      _$StokOpnameModelFromJson(json);
}

@freezed
abstract class BarangRusakExpiredModel with _$BarangRusakExpiredModel {
  const factory BarangRusakExpiredModel({
    @JsonKey(fromJson: parseInt) required int id,
    @JsonKey(name: 'kode_transaksi') String? kodeTransaksi,
    @JsonKey(name: 'produk_id', fromJson: parseInt) @Default(0) int produkId,
    @JsonKey(fromJson: parseDouble) @Default(0) double jumlah,
    @Default('rusak') String tipe,
    String? tanggal,
    @JsonKey(name: 'kerugian_rp', fromJson: parseDouble)
    @Default(0)
    double kerugianRp,
    String? keterangan,
    ProdukModel? produk,
    LocationRefModel? cabang,
    LocationRefModel? gudang,
  }) = _BarangRusakExpiredModel;

  factory BarangRusakExpiredModel.fromJson(Map<String, dynamic> json) =>
      _$BarangRusakExpiredModelFromJson(json);
}

@freezed
abstract class DataKirimBarangModel with _$DataKirimBarangModel {
  const factory DataKirimBarangModel({
    required String id,
    String? jenis,
    @JsonKey(name: 'nomor_dokumen') String? nomorDokumen,
    @JsonKey(name: 'driver_nama') String? driverNama,
    @JsonKey(name: 'kendaraan_nopol') String? kendaraanNopol,
    String? asal,
    String? tujuan,
    @JsonKey(name: 'alamat_tujuan') String? alamatTujuan,
    String? tanggal,
    String? status,
    String? catatan,
    @JsonKey(fromJson: parseStringList) @Default([]) List<String> items,
  }) = _DataKirimBarangModel;

  factory DataKirimBarangModel.fromJson(Map<String, dynamic> json) =>
      _$DataKirimBarangModelFromJson(json);
}

@freezed
abstract class RekapanItemModel with _$RekapanItemModel {
  const factory RekapanItemModel({
    @JsonKey(fromJson: parseInt) required int id,
    String? nama,
    String? name,
    @JsonKey(name: 'jumlah_transaksi', fromJson: parseInt)
    @Default(0)
    int jumlahTransaksi,
    @JsonKey(name: 'total_omzet', fromJson: parseDouble)
    @Default(0)
    double totalOmzet,
    @JsonKey(name: 'total_profit', fromJson: parseDouble)
    @Default(0)
    double totalProfit,
  }) = _RekapanItemModel;

  factory RekapanItemModel.fromJson(Map<String, dynamic> json) =>
      _$RekapanItemModelFromJson(json);
}

@freezed
abstract class LaporanRingkasanModel with _$LaporanRingkasanModel {
  const factory LaporanRingkasanModel({
    @JsonKey(name: 'total_transaksi', fromJson: parseInt)
    @Default(0)
    int totalTransaksi,
    @JsonKey(name: 'total_omzet', fromJson: parseDouble)
    @Default(0)
    double totalOmzet,
    @JsonKey(name: 'total_diskon', fromJson: parseDouble)
    @Default(0)
    double totalDiskon,
    @JsonKey(name: 'total_profit_kotor', fromJson: parseDouble)
    @Default(0)
    double totalProfitKotor,
    @JsonKey(name: 'total_restock', fromJson: parseDouble)
    @Default(0)
    double totalRestock,
    @JsonKey(name: 'total_kerugian_rusak', fromJson: parseDouble)
    @Default(0)
    double totalKerugianRusak,
    @JsonKey(name: 'laba_bersih_estimasi', fromJson: parseDouble)
    @Default(0)
    double labaBersihEstimasi,
    @Default([]) List<RekapanItemModel> rekapanCabang,
    @Default([]) List<RekapanItemModel> rekapanGudang,
    @Default([]) List<RekapanItemModel> rekapanSales,
  }) = _LaporanRingkasanModel;

  factory LaporanRingkasanModel.fromJson(Map<String, dynamic> json) =>
      _$LaporanRingkasanModelFromJson(json);
}
