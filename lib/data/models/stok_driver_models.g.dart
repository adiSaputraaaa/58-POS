// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stok_driver_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DetailMutasiStokModel _$DetailMutasiStokModelFromJson(
  Map<String, dynamic> json,
) => _DetailMutasiStokModel(
  id: parseInt(json['id']),
  produkId: json['produk_id'] == null ? 0 : parseInt(json['produk_id']),
  jumlah: json['jumlah'] == null ? 0 : parseDouble(json['jumlah']),
  produk: json['produk'] == null
      ? null
      : ProdukModel.fromJson(json['produk'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DetailMutasiStokModelToJson(
  _DetailMutasiStokModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'produk_id': instance.produkId,
  'jumlah': instance.jumlah,
  'produk': instance.produk,
};

_MutasiStokModel _$MutasiStokModelFromJson(
  Map<String, dynamic> json,
) => _MutasiStokModel(
  id: parseInt(json['id']),
  nomorMutasi: json['nomor_mutasi'] as String,
  dariGudangId: parseNullableInt(json['dari_gudang_id']),
  keCabangId: parseNullableInt(json['ke_cabang_id']),
  tanggal: json['tanggal'] as String?,
  keterangan: json['keterangan'] as String?,
  status: json['status'] as String? ?? 'dikirim',
  dariGudang: json['dari_gudang'] == null
      ? null
      : LocationRefModel.fromJson(json['dari_gudang'] as Map<String, dynamic>),
  keCabang: json['ke_cabang'] == null
      ? null
      : LocationRefModel.fromJson(json['ke_cabang'] as Map<String, dynamic>),
  kendaraan: json['kendaraan'] == null
      ? null
      : KendaraanModel.fromJson(json['kendaraan'] as Map<String, dynamic>),
  details:
      (json['details'] as List<dynamic>?)
          ?.map(
            (e) => DetailMutasiStokModel.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
);

Map<String, dynamic> _$MutasiStokModelToJson(_MutasiStokModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nomor_mutasi': instance.nomorMutasi,
      'dari_gudang_id': instance.dariGudangId,
      'ke_cabang_id': instance.keCabangId,
      'tanggal': instance.tanggal,
      'keterangan': instance.keterangan,
      'status': instance.status,
      'dari_gudang': instance.dariGudang,
      'ke_cabang': instance.keCabang,
      'kendaraan': instance.kendaraan,
      'details': instance.details,
    };

_StokOpnameModel _$StokOpnameModelFromJson(Map<String, dynamic> json) =>
    _StokOpnameModel(
      id: parseInt(json['id']),
      cabangId: parseNullableInt(json['cabang_id']),
      gudangId: parseNullableInt(json['gudang_id']),
      produkId: json['produk_id'] == null ? 0 : parseInt(json['produk_id']),
      stokSistem: json['stok_sistem'] == null
          ? 0
          : parseDouble(json['stok_sistem']),
      stokFisik: json['stok_fisik'] == null
          ? 0
          : parseDouble(json['stok_fisik']),
      selisih: json['selisih'] == null ? 0 : parseDouble(json['selisih']),
      tanggal: json['tanggal'] as String?,
      keterangan: json['keterangan'] as String?,
      cabang: json['cabang'] == null
          ? null
          : LocationRefModel.fromJson(json['cabang'] as Map<String, dynamic>),
      gudang: json['gudang'] == null
          ? null
          : LocationRefModel.fromJson(json['gudang'] as Map<String, dynamic>),
      produk: json['produk'] == null
          ? null
          : ProdukModel.fromJson(json['produk'] as Map<String, dynamic>),
      user: json['user'] == null
          ? null
          : DriverRefModel.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$StokOpnameModelToJson(_StokOpnameModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'cabang_id': instance.cabangId,
      'gudang_id': instance.gudangId,
      'produk_id': instance.produkId,
      'stok_sistem': instance.stokSistem,
      'stok_fisik': instance.stokFisik,
      'selisih': instance.selisih,
      'tanggal': instance.tanggal,
      'keterangan': instance.keterangan,
      'cabang': instance.cabang,
      'gudang': instance.gudang,
      'produk': instance.produk,
      'user': instance.user,
    };

_BarangRusakExpiredModel _$BarangRusakExpiredModelFromJson(
  Map<String, dynamic> json,
) => _BarangRusakExpiredModel(
  id: parseInt(json['id']),
  kodeTransaksi: json['kode_transaksi'] as String?,
  produkId: json['produk_id'] == null ? 0 : parseInt(json['produk_id']),
  jumlah: json['jumlah'] == null ? 0 : parseDouble(json['jumlah']),
  tipe: json['tipe'] as String? ?? 'rusak',
  tanggal: json['tanggal'] as String?,
  kerugianRp: json['kerugian_rp'] == null
      ? 0
      : parseDouble(json['kerugian_rp']),
  keterangan: json['keterangan'] as String?,
  produk: json['produk'] == null
      ? null
      : ProdukModel.fromJson(json['produk'] as Map<String, dynamic>),
  cabang: json['cabang'] == null
      ? null
      : LocationRefModel.fromJson(json['cabang'] as Map<String, dynamic>),
  gudang: json['gudang'] == null
      ? null
      : LocationRefModel.fromJson(json['gudang'] as Map<String, dynamic>),
);

Map<String, dynamic> _$BarangRusakExpiredModelToJson(
  _BarangRusakExpiredModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'kode_transaksi': instance.kodeTransaksi,
  'produk_id': instance.produkId,
  'jumlah': instance.jumlah,
  'tipe': instance.tipe,
  'tanggal': instance.tanggal,
  'kerugian_rp': instance.kerugianRp,
  'keterangan': instance.keterangan,
  'produk': instance.produk,
  'cabang': instance.cabang,
  'gudang': instance.gudang,
};

_DataKirimBarangModel _$DataKirimBarangModelFromJson(
  Map<String, dynamic> json,
) => _DataKirimBarangModel(
  id: json['id'] as String,
  jenis: json['jenis'] as String?,
  nomorDokumen: json['nomor_dokumen'] as String?,
  driverNama: json['driver_nama'] as String?,
  kendaraanNopol: json['kendaraan_nopol'] as String?,
  asal: json['asal'] as String?,
  tujuan: json['tujuan'] as String?,
  alamatTujuan: json['alamat_tujuan'] as String?,
  tanggal: json['tanggal'] as String?,
  status: json['status'] as String?,
  catatan: json['catatan'] as String?,
  items: json['items'] == null ? const [] : parseStringList(json['items']),
);

Map<String, dynamic> _$DataKirimBarangModelToJson(
  _DataKirimBarangModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'jenis': instance.jenis,
  'nomor_dokumen': instance.nomorDokumen,
  'driver_nama': instance.driverNama,
  'kendaraan_nopol': instance.kendaraanNopol,
  'asal': instance.asal,
  'tujuan': instance.tujuan,
  'alamat_tujuan': instance.alamatTujuan,
  'tanggal': instance.tanggal,
  'status': instance.status,
  'catatan': instance.catatan,
  'items': instance.items,
};

_RekapanItemModel _$RekapanItemModelFromJson(Map<String, dynamic> json) =>
    _RekapanItemModel(
      id: parseInt(json['id']),
      nama: json['nama'] as String?,
      name: json['name'] as String?,
      jumlahTransaksi: json['jumlah_transaksi'] == null
          ? 0
          : parseInt(json['jumlah_transaksi']),
      totalOmzet: json['total_omzet'] == null
          ? 0
          : parseDouble(json['total_omzet']),
      totalProfit: json['total_profit'] == null
          ? 0
          : parseDouble(json['total_profit']),
    );

Map<String, dynamic> _$RekapanItemModelToJson(_RekapanItemModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nama': instance.nama,
      'name': instance.name,
      'jumlah_transaksi': instance.jumlahTransaksi,
      'total_omzet': instance.totalOmzet,
      'total_profit': instance.totalProfit,
    };

_LaporanRingkasanModel _$LaporanRingkasanModelFromJson(
  Map<String, dynamic> json,
) => _LaporanRingkasanModel(
  totalTransaksi: json['total_transaksi'] == null
      ? 0
      : parseInt(json['total_transaksi']),
  totalOmzet: json['total_omzet'] == null
      ? 0
      : parseDouble(json['total_omzet']),
  totalDiskon: json['total_diskon'] == null
      ? 0
      : parseDouble(json['total_diskon']),
  totalProfitKotor: json['total_profit_kotor'] == null
      ? 0
      : parseDouble(json['total_profit_kotor']),
  totalRestock: json['total_restock'] == null
      ? 0
      : parseDouble(json['total_restock']),
  totalKerugianRusak: json['total_kerugian_rusak'] == null
      ? 0
      : parseDouble(json['total_kerugian_rusak']),
  labaBersihEstimasi: json['laba_bersih_estimasi'] == null
      ? 0
      : parseDouble(json['laba_bersih_estimasi']),
  rekapanCabang:
      (json['rekapanCabang'] as List<dynamic>?)
          ?.map((e) => RekapanItemModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  rekapanGudang:
      (json['rekapanGudang'] as List<dynamic>?)
          ?.map((e) => RekapanItemModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  rekapanSales:
      (json['rekapanSales'] as List<dynamic>?)
          ?.map((e) => RekapanItemModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$LaporanRingkasanModelToJson(
  _LaporanRingkasanModel instance,
) => <String, dynamic>{
  'total_transaksi': instance.totalTransaksi,
  'total_omzet': instance.totalOmzet,
  'total_diskon': instance.totalDiskon,
  'total_profit_kotor': instance.totalProfitKotor,
  'total_restock': instance.totalRestock,
  'total_kerugian_rusak': instance.totalKerugianRusak,
  'laba_bersih_estimasi': instance.labaBersihEstimasi,
  'rekapanCabang': instance.rekapanCabang,
  'rekapanGudang': instance.rekapanGudang,
  'rekapanSales': instance.rekapanSales,
};
