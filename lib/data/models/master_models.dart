import 'package:freezed_annotation/freezed_annotation.dart';

import 'json_parsers.dart';
import 'produk_model.dart';
import 'user_model.dart';

part 'master_models.freezed.dart';
part 'master_models.g.dart';

@freezed
abstract class SupplierModel with _$SupplierModel {
  const factory SupplierModel({
    @JsonKey(fromJson: parseInt) required int id,
    required String nama,
    @JsonKey(name: 'nomor_hp') String? nomorHp,
    String? alamat,
  }) = _SupplierModel;

  factory SupplierModel.fromJson(Map<String, dynamic> json) =>
      _$SupplierModelFromJson(json);
}

@freezed
abstract class DetailRestockModel with _$DetailRestockModel {
  const factory DetailRestockModel({
    @JsonKey(fromJson: parseInt) required int id,
    @JsonKey(name: 'produk_id', fromJson: parseInt) @Default(0) int produkId,
    @JsonKey(fromJson: parseDouble) @Default(0) double jumlah,
    @JsonKey(name: 'harga_beli', fromJson: parseDouble)
    @Default(0)
    double hargaBeli,
    @JsonKey(fromJson: parseDouble) @Default(0) double subtotal,
    @Default('kecil') String satuan,
    ProdukModel? produk,
  }) = _DetailRestockModel;

  factory DetailRestockModel.fromJson(Map<String, dynamic> json) =>
      _$DetailRestockModelFromJson(json);
}

@freezed
abstract class RestockModel with _$RestockModel {
  const factory RestockModel({
    @JsonKey(fromJson: parseInt) required int id,
    @JsonKey(name: 'nomor_restock') String? nomorRestock,
    @JsonKey(name: 'supplier_id', fromJson: parseNullableInt) int? supplierId,
    @JsonKey(name: 'gudang_id', fromJson: parseNullableInt) int? gudangId,
    @JsonKey(name: 'tanggal_restock') String? tanggalRestock,
    @JsonKey(name: 'total_harga', fromJson: parseDouble)
    @Default(0)
    double totalHarga,
    @JsonKey(name: 'status_pembayaran') String? statusPembayaran,
    @JsonKey(name: 'metode_pembayaran') String? metodePembayaran,
    String? catatan,
    SupplierModel? supplier,
    LocationRefModel? gudang,
    @Default([]) List<DetailRestockModel> detailrestocks,
  }) = _RestockModel;

  factory RestockModel.fromJson(Map<String, dynamic> json) =>
      _$RestockModelFromJson(json);
}

@freezed
abstract class CabangModel with _$CabangModel {
  const factory CabangModel({
    @JsonKey(fromJson: parseInt) required int id,
    required String nama,
    String? alamat,
    @JsonKey(name: 'no_telepon') String? noTelepon,
  }) = _CabangModel;

  factory CabangModel.fromJson(Map<String, dynamic> json) =>
      _$CabangModelFromJson(json);
}

@freezed
abstract class GudangModel with _$GudangModel {
  const factory GudangModel({
    @JsonKey(fromJson: parseInt) required int id,
    required String nama,
    String? alamat,
    @JsonKey(name: 'no_telepon') String? noTelepon,
  }) = _GudangModel;

  factory GudangModel.fromJson(Map<String, dynamic> json) =>
      _$GudangModelFromJson(json);
}
