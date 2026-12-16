import 'package:freezed_annotation/freezed_annotation.dart';

import 'json_parsers.dart';
import 'pelanggan_model.dart';
import 'produk_model.dart';
import 'user_model.dart';

part 'penjualan_model.freezed.dart';
part 'penjualan_model.g.dart';

@freezed
abstract class DetailPenjualanModel with _$DetailPenjualanModel {
  const factory DetailPenjualanModel({
    @JsonKey(fromJson: parseInt) required int id,
    @JsonKey(name: 'penjualan_id', fromJson: parseInt)
    @Default(0)
    int penjualanId,
    @JsonKey(name: 'produk_id', fromJson: parseInt) @Default(0) int produkId,
    @Default('kecil') String satuan,
    @JsonKey(name: 'nama_satuan') String? namaSatuan,
    @JsonKey(name: 'qty_satuan', fromJson: parseInt) @Default(1) int qtySatuan,
    @JsonKey(fromJson: parseDouble) @Default(0) double jumlah,
    @JsonKey(name: 'harga_unit', fromJson: parseDouble)
    @Default(0)
    double hargaUnit,
    @JsonKey(name: 'harga_satuan', fromJson: parseDouble)
    @Default(0)
    double hargaSatuan,
    @JsonKey(fromJson: parseDouble) @Default(0) double diskon,
    @JsonKey(fromJson: parseDouble) @Default(0) double subtotal,
    @JsonKey(fromJson: parseDouble) @Default(0) double profit,
    ProdukModel? produk,
  }) = _DetailPenjualanModel;

  factory DetailPenjualanModel.fromJson(Map<String, dynamic> json) =>
      _$DetailPenjualanModelFromJson(json);
}

@freezed
abstract class PenjualanModel with _$PenjualanModel {
  const factory PenjualanModel({
    @JsonKey(fromJson: parseInt) required int id,
    @Default('kasir') String tipe,
    @JsonKey(name: 'nomor_transaksi') required String nomorTransaksi,
    @JsonKey(name: 'nomor_faktur_jalan') String? nomorFakturJalan,
    @JsonKey(name: 'pelanggan_id', fromJson: parseNullableInt) int? pelangganId,
    @JsonKey(name: 'cabang_id', fromJson: parseNullableInt) int? cabangId,
    @JsonKey(name: 'gudang_id', fromJson: parseNullableInt) int? gudangId,
    @JsonKey(name: 'user_id', fromJson: parseNullableInt) int? userId,
    String? tanggal,
    @JsonKey(name: 'total_harga', fromJson: parseDouble)
    @Default(0)
    double totalHarga,
    @JsonKey(name: 'total_diskon', fromJson: parseDouble)
    @Default(0)
    double totalDiskon,
    @JsonKey(name: 'total_profit', fromJson: parseDouble)
    @Default(0)
    double totalProfit,
    @JsonKey(fromJson: parseDouble) @Default(0) double pembayaran,
    @JsonKey(fromJson: parseDouble) @Default(0) double kembalian,
    @JsonKey(name: 'status_pembayaran') @Default('lunas') String statusPembayaran,
    @JsonKey(name: 'metode_pembayaran') @Default('tunai') String metodePembayaran,
    @JsonKey(name: 'status_verifikasi')
    @Default('diverifikasi')
    String statusVerifikasi,
    @JsonKey(name: 'nopol_mobil') String? nopolMobil,
    @JsonKey(name: 'nama_driver') String? namaDriver,
    String? catatan,
    PelangganModel? pelanggan,
    LocationRefModel? cabang,
    LocationRefModel? gudang,
    @Default([]) List<DetailPenjualanModel> details,
  }) = _PenjualanModel;

  factory PenjualanModel.fromJson(Map<String, dynamic> json) =>
      _$PenjualanModelFromJson(json);
}
