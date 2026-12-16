// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'master_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SupplierModel _$SupplierModelFromJson(Map<String, dynamic> json) =>
    _SupplierModel(
      id: parseInt(json['id']),
      nama: json['nama'] as String,
      nomorHp: json['nomor_hp'] as String?,
      alamat: json['alamat'] as String?,
    );

Map<String, dynamic> _$SupplierModelToJson(_SupplierModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nama': instance.nama,
      'nomor_hp': instance.nomorHp,
      'alamat': instance.alamat,
    };

_DetailRestockModel _$DetailRestockModelFromJson(Map<String, dynamic> json) =>
    _DetailRestockModel(
      id: parseInt(json['id']),
      produkId: json['produk_id'] == null ? 0 : parseInt(json['produk_id']),
      jumlah: json['jumlah'] == null ? 0 : parseDouble(json['jumlah']),
      hargaBeli: json['harga_beli'] == null
          ? 0
          : parseDouble(json['harga_beli']),
      subtotal: json['subtotal'] == null ? 0 : parseDouble(json['subtotal']),
      satuan: json['satuan'] as String? ?? 'kecil',
      produk: json['produk'] == null
          ? null
          : ProdukModel.fromJson(json['produk'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DetailRestockModelToJson(_DetailRestockModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'produk_id': instance.produkId,
      'jumlah': instance.jumlah,
      'harga_beli': instance.hargaBeli,
      'subtotal': instance.subtotal,
      'satuan': instance.satuan,
      'produk': instance.produk,
    };

_RestockModel _$RestockModelFromJson(Map<String, dynamic> json) =>
    _RestockModel(
      id: parseInt(json['id']),
      nomorRestock: json['nomor_restock'] as String?,
      supplierId: parseNullableInt(json['supplier_id']),
      gudangId: parseNullableInt(json['gudang_id']),
      tanggalRestock: json['tanggal_restock'] as String?,
      totalHarga: json['total_harga'] == null
          ? 0
          : parseDouble(json['total_harga']),
      statusPembayaran: json['status_pembayaran'] as String?,
      metodePembayaran: json['metode_pembayaran'] as String?,
      catatan: json['catatan'] as String?,
      supplier: json['supplier'] == null
          ? null
          : SupplierModel.fromJson(json['supplier'] as Map<String, dynamic>),
      gudang: json['gudang'] == null
          ? null
          : LocationRefModel.fromJson(json['gudang'] as Map<String, dynamic>),
      detailrestocks:
          (json['detailrestocks'] as List<dynamic>?)
              ?.map(
                (e) => DetailRestockModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );

Map<String, dynamic> _$RestockModelToJson(_RestockModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nomor_restock': instance.nomorRestock,
      'supplier_id': instance.supplierId,
      'gudang_id': instance.gudangId,
      'tanggal_restock': instance.tanggalRestock,
      'total_harga': instance.totalHarga,
      'status_pembayaran': instance.statusPembayaran,
      'metode_pembayaran': instance.metodePembayaran,
      'catatan': instance.catatan,
      'supplier': instance.supplier,
      'gudang': instance.gudang,
      'detailrestocks': instance.detailrestocks,
    };

_CabangModel _$CabangModelFromJson(Map<String, dynamic> json) => _CabangModel(
  id: parseInt(json['id']),
  nama: json['nama'] as String,
  alamat: json['alamat'] as String?,
  noTelepon: json['no_telepon'] as String?,
);

Map<String, dynamic> _$CabangModelToJson(_CabangModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nama': instance.nama,
      'alamat': instance.alamat,
      'no_telepon': instance.noTelepon,
    };

_GudangModel _$GudangModelFromJson(Map<String, dynamic> json) => _GudangModel(
  id: parseInt(json['id']),
  nama: json['nama'] as String,
  alamat: json['alamat'] as String?,
  noTelepon: json['no_telepon'] as String?,
);

Map<String, dynamic> _$GudangModelToJson(_GudangModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nama': instance.nama,
      'alamat': instance.alamat,
      'no_telepon': instance.noTelepon,
    };
