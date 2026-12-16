import 'package:freezed_annotation/freezed_annotation.dart';

import 'json_parsers.dart';

part 'pelanggan_model.freezed.dart';
part 'pelanggan_model.g.dart';

@freezed
abstract class PelangganModel with _$PelangganModel {
  const factory PelangganModel({
    @JsonKey(fromJson: parseInt) required int id,
    required String nama,
    @JsonKey(name: 'nomor_hp') String? nomorHp,
    String? alamat,
    @JsonKey(fromJson: parseNullableDouble) double? latitude,
    @JsonKey(fromJson: parseNullableDouble) double? longitude,
    @JsonKey(name: 'google_maps_link') String? googleMapsLink,
  }) = _PelangganModel;

  factory PelangganModel.fromJson(Map<String, dynamic> json) =>
      _$PelangganModelFromJson(json);
}

@freezed
abstract class DriverRefModel with _$DriverRefModel {
  const factory DriverRefModel({
    @JsonKey(fromJson: parseInt) required int id,
    required String name,
    String? email,
  }) = _DriverRefModel;

  factory DriverRefModel.fromJson(Map<String, dynamic> json) =>
      _$DriverRefModelFromJson(json);
}

@freezed
abstract class KendaraanModel with _$KendaraanModel {
  const factory KendaraanModel({
    @JsonKey(fromJson: parseInt) required int id,
    @JsonKey(name: 'user_id', fromJson: parseNullableInt) int? userId,
    required String nopol,
    String? jenis,
    String? merek,
    @JsonKey(fromJson: parseNullableInt) int? tahun,
    @Default('aktif') String status,
    String? keterangan,
    DriverRefModel? driver,
  }) = _KendaraanModel;

  factory KendaraanModel.fromJson(Map<String, dynamic> json) =>
      _$KendaraanModelFromJson(json);
}
