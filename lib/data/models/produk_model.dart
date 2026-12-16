import 'package:freezed_annotation/freezed_annotation.dart';

import 'json_parsers.dart';

part 'produk_model.freezed.dart';
part 'produk_model.g.dart';

@freezed
abstract class SatuanOptionModel with _$SatuanOptionModel {
  const factory SatuanOptionModel({
    required String kode,
    required String nama,
    @JsonKey(name: 'konversi_ke_kecil', fromJson: parseInt)
    @Default(1)
    int konversiKeKecil,
    @JsonKey(name: 'harga_jual', fromJson: parseDouble)
    @Default(0)
    double hargaJual,
    @JsonKey(name: 'harga_beli', fromJson: parseDouble)
    @Default(0)
    double hargaBeli,
  }) = _SatuanOptionModel;

  factory SatuanOptionModel.fromJson(Map<String, dynamic> json) =>
      _$SatuanOptionModelFromJson(json);
}

@freezed
abstract class SatuanModel with _$SatuanModel {
  const factory SatuanModel({
    @JsonKey(fromJson: parseInt) required int id,
    required String nama,
    required String tipe,
  }) = _SatuanModel;

  factory SatuanModel.fromJson(Map<String, dynamic> json) =>
      _$SatuanModelFromJson(json);
}

@freezed
abstract class LocationStokModel with _$LocationStokModel {
  const factory LocationStokModel({
    @JsonKey(name: 'cabang_id', fromJson: parseNullableInt) int? cabangId,
    @JsonKey(name: 'gudang_id', fromJson: parseNullableInt) int? gudangId,
    required String nama,
    @JsonKey(fromJson: parseDouble) @Default(0) double stok,
    @JsonKey(name: 'stok_minimal', fromJson: parseDouble)
    @Default(0)
    double stokMinimal,
  }) = _LocationStokModel;

  factory LocationStokModel.fromJson(Map<String, dynamic> json) =>
      _$LocationStokModelFromJson(json);
}

@freezed
abstract class ProdukModel with _$ProdukModel {
  const factory ProdukModel({
    @JsonKey(fromJson: parseInt) required int id,
    @JsonKey(name: 'kode_produk') String? kodeProduk,
    required String nama,
    String? gambar,
    @JsonKey(name: 'gambar_url') String? gambarUrl,
    @JsonKey(name: 'nama_satuan_besar') String? namaSatuanBesar,
    @JsonKey(name: 'nama_satuan_menengah') String? namaSatuanMenengah,
    @JsonKey(name: 'nama_satuan_kecil') String? namaSatuanKecil,
    @JsonKey(fromJson: parseNullableInt) int? konversi,
    @JsonKey(name: 'konversi_menengah', fromJson: parseNullableInt)
    int? konversiMenengah,
    @JsonKey(name: 'harga_beli', fromJson: parseDouble)
    @Default(0)
    double hargaBeli,
    @JsonKey(name: 'harga_beli_menengah', fromJson: parseNullableDouble)
    double? hargaBeliMenengah,
    @JsonKey(name: 'harga_beli_besar', fromJson: parseNullableDouble)
    double? hargaBeliBesar,
    @JsonKey(name: 'harga_jual', fromJson: parseDouble)
    @Default(0)
    double hargaJual,
    @JsonKey(name: 'harga_jual_menengah', fromJson: parseNullableDouble)
    double? hargaJualMenengah,
    @JsonKey(name: 'harga_jual_besar', fromJson: parseNullableDouble)
    double? hargaJualBesar,
    @JsonKey(fromJson: parseDouble) @Default(0) double stok,
    @JsonKey(name: 'total_stok', fromJson: parseDouble)
    @Default(0)
    double totalStok,
    @JsonKey(name: 'stok_formatted') String? stokFormatted,
    @JsonKey(name: 'ringkasan_konversi') String? ringkasanKonversi,
    String? deskripsi,
    @JsonKey(name: 'is_stok_tersedia') bool? isStokTersedia,
    @JsonKey(name: 'status_stok') String? statusStok,
    @JsonKey(name: 'satuan_options')
    @Default([])
    List<SatuanOptionModel> satuanOptions,
    @JsonKey(name: 'stok_cabang')
    @Default([])
    List<LocationStokModel> stokCabang,
    @JsonKey(name: 'stok_gudang')
    @Default([])
    List<LocationStokModel> stokGudang,
  }) = _ProdukModel;

  factory ProdukModel.fromJson(Map<String, dynamic> json) =>
      _$ProdukModelFromJson(json);
}
