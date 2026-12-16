// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'penjualan_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DetailPenjualanModel _$DetailPenjualanModelFromJson(
  Map<String, dynamic> json,
) => _DetailPenjualanModel(
  id: parseInt(json['id']),
  penjualanId: json['penjualan_id'] == null
      ? 0
      : parseInt(json['penjualan_id']),
  produkId: json['produk_id'] == null ? 0 : parseInt(json['produk_id']),
  satuan: json['satuan'] as String? ?? 'kecil',
  namaSatuan: json['nama_satuan'] as String?,
  qtySatuan: json['qty_satuan'] == null ? 1 : parseInt(json['qty_satuan']),
  jumlah: json['jumlah'] == null ? 0 : parseDouble(json['jumlah']),
  hargaUnit: json['harga_unit'] == null ? 0 : parseDouble(json['harga_unit']),
  hargaSatuan: json['harga_satuan'] == null
      ? 0
      : parseDouble(json['harga_satuan']),
  diskon: json['diskon'] == null ? 0 : parseDouble(json['diskon']),
  subtotal: json['subtotal'] == null ? 0 : parseDouble(json['subtotal']),
  profit: json['profit'] == null ? 0 : parseDouble(json['profit']),
  produk: json['produk'] == null
      ? null
      : ProdukModel.fromJson(json['produk'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DetailPenjualanModelToJson(
  _DetailPenjualanModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'penjualan_id': instance.penjualanId,
  'produk_id': instance.produkId,
  'satuan': instance.satuan,
  'nama_satuan': instance.namaSatuan,
  'qty_satuan': instance.qtySatuan,
  'jumlah': instance.jumlah,
  'harga_unit': instance.hargaUnit,
  'harga_satuan': instance.hargaSatuan,
  'diskon': instance.diskon,
  'subtotal': instance.subtotal,
  'profit': instance.profit,
  'produk': instance.produk,
};

_PenjualanModel _$PenjualanModelFromJson(
  Map<String, dynamic> json,
) => _PenjualanModel(
  id: parseInt(json['id']),
  tipe: json['tipe'] as String? ?? 'kasir',
  nomorTransaksi: json['nomor_transaksi'] as String,
  nomorFakturJalan: json['nomor_faktur_jalan'] as String?,
  pelangganId: parseNullableInt(json['pelanggan_id']),
  cabangId: parseNullableInt(json['cabang_id']),
  gudangId: parseNullableInt(json['gudang_id']),
  userId: parseNullableInt(json['user_id']),
  tanggal: json['tanggal'] as String?,
  totalHarga: json['total_harga'] == null
      ? 0
      : parseDouble(json['total_harga']),
  totalDiskon: json['total_diskon'] == null
      ? 0
      : parseDouble(json['total_diskon']),
  totalProfit: json['total_profit'] == null
      ? 0
      : parseDouble(json['total_profit']),
  pembayaran: json['pembayaran'] == null ? 0 : parseDouble(json['pembayaran']),
  kembalian: json['kembalian'] == null ? 0 : parseDouble(json['kembalian']),
  statusPembayaran: json['status_pembayaran'] as String? ?? 'lunas',
  metodePembayaran: json['metode_pembayaran'] as String? ?? 'tunai',
  statusVerifikasi: json['status_verifikasi'] as String? ?? 'diverifikasi',
  nopolMobil: json['nopol_mobil'] as String?,
  namaDriver: json['nama_driver'] as String?,
  catatan: json['catatan'] as String?,
  pelanggan: json['pelanggan'] == null
      ? null
      : PelangganModel.fromJson(json['pelanggan'] as Map<String, dynamic>),
  cabang: json['cabang'] == null
      ? null
      : LocationRefModel.fromJson(json['cabang'] as Map<String, dynamic>),
  gudang: json['gudang'] == null
      ? null
      : LocationRefModel.fromJson(json['gudang'] as Map<String, dynamic>),
  details:
      (json['details'] as List<dynamic>?)
          ?.map((e) => DetailPenjualanModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$PenjualanModelToJson(_PenjualanModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tipe': instance.tipe,
      'nomor_transaksi': instance.nomorTransaksi,
      'nomor_faktur_jalan': instance.nomorFakturJalan,
      'pelanggan_id': instance.pelangganId,
      'cabang_id': instance.cabangId,
      'gudang_id': instance.gudangId,
      'user_id': instance.userId,
      'tanggal': instance.tanggal,
      'total_harga': instance.totalHarga,
      'total_diskon': instance.totalDiskon,
      'total_profit': instance.totalProfit,
      'pembayaran': instance.pembayaran,
      'kembalian': instance.kembalian,
      'status_pembayaran': instance.statusPembayaran,
      'metode_pembayaran': instance.metodePembayaran,
      'status_verifikasi': instance.statusVerifikasi,
      'nopol_mobil': instance.nopolMobil,
      'nama_driver': instance.namaDriver,
      'catatan': instance.catatan,
      'pelanggan': instance.pelanggan,
      'cabang': instance.cabang,
      'gudang': instance.gudang,
      'details': instance.details,
    };
