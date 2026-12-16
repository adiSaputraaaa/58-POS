// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'produk_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SatuanOptionModel _$SatuanOptionModelFromJson(
  Map<String, dynamic> json,
) => _SatuanOptionModel(
  kode: json['kode'] as String,
  nama: json['nama'] as String,
  konversiKeKecil: json['konversi_ke_kecil'] == null
      ? 1
      : parseInt(json['konversi_ke_kecil']),
  hargaJual: json['harga_jual'] == null ? 0 : parseDouble(json['harga_jual']),
  hargaBeli: json['harga_beli'] == null ? 0 : parseDouble(json['harga_beli']),
);

Map<String, dynamic> _$SatuanOptionModelToJson(_SatuanOptionModel instance) =>
    <String, dynamic>{
      'kode': instance.kode,
      'nama': instance.nama,
      'konversi_ke_kecil': instance.konversiKeKecil,
      'harga_jual': instance.hargaJual,
      'harga_beli': instance.hargaBeli,
    };

_SatuanModel _$SatuanModelFromJson(Map<String, dynamic> json) => _SatuanModel(
  id: parseInt(json['id']),
  nama: json['nama'] as String,
  tipe: json['tipe'] as String,
);

Map<String, dynamic> _$SatuanModelToJson(_SatuanModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nama': instance.nama,
      'tipe': instance.tipe,
    };

_LocationStokModel _$LocationStokModelFromJson(Map<String, dynamic> json) =>
    _LocationStokModel(
      cabangId: parseNullableInt(json['cabang_id']),
      gudangId: parseNullableInt(json['gudang_id']),
      nama: json['nama'] as String,
      stok: json['stok'] == null ? 0 : parseDouble(json['stok']),
      stokMinimal: json['stok_minimal'] == null
          ? 0
          : parseDouble(json['stok_minimal']),
    );

Map<String, dynamic> _$LocationStokModelToJson(_LocationStokModel instance) =>
    <String, dynamic>{
      'cabang_id': instance.cabangId,
      'gudang_id': instance.gudangId,
      'nama': instance.nama,
      'stok': instance.stok,
      'stok_minimal': instance.stokMinimal,
    };

_ProdukModel _$ProdukModelFromJson(Map<String, dynamic> json) => _ProdukModel(
  id: parseInt(json['id']),
  kodeProduk: json['kode_produk'] as String?,
  nama: json['nama'] as String,
  gambar: json['gambar'] as String?,
  gambarUrl: json['gambar_url'] as String?,
  namaSatuanBesar: json['nama_satuan_besar'] as String?,
  namaSatuanMenengah: json['nama_satuan_menengah'] as String?,
  namaSatuanKecil: json['nama_satuan_kecil'] as String?,
  konversi: parseNullableInt(json['konversi']),
  konversiMenengah: parseNullableInt(json['konversi_menengah']),
  hargaBeli: json['harga_beli'] == null ? 0 : parseDouble(json['harga_beli']),
  hargaBeliMenengah: parseNullableDouble(json['harga_beli_menengah']),
  hargaBeliBesar: parseNullableDouble(json['harga_beli_besar']),
  hargaJual: json['harga_jual'] == null ? 0 : parseDouble(json['harga_jual']),
  hargaJualMenengah: parseNullableDouble(json['harga_jual_menengah']),
  hargaJualBesar: parseNullableDouble(json['harga_jual_besar']),
  stok: json['stok'] == null ? 0 : parseDouble(json['stok']),
  totalStok: json['total_stok'] == null ? 0 : parseDouble(json['total_stok']),
  stokFormatted: json['stok_formatted'] as String?,
  ringkasanKonversi: json['ringkasan_konversi'] as String?,
  deskripsi: json['deskripsi'] as String?,
  isStokTersedia: json['is_stok_tersedia'] as bool?,
  statusStok: json['status_stok'] as String?,
  satuanOptions:
      (json['satuan_options'] as List<dynamic>?)
          ?.map((e) => SatuanOptionModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  stokCabang:
      (json['stok_cabang'] as List<dynamic>?)
          ?.map((e) => LocationStokModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  stokGudang:
      (json['stok_gudang'] as List<dynamic>?)
          ?.map((e) => LocationStokModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$ProdukModelToJson(_ProdukModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kode_produk': instance.kodeProduk,
      'nama': instance.nama,
      'gambar': instance.gambar,
      'gambar_url': instance.gambarUrl,
      'nama_satuan_besar': instance.namaSatuanBesar,
      'nama_satuan_menengah': instance.namaSatuanMenengah,
      'nama_satuan_kecil': instance.namaSatuanKecil,
      'konversi': instance.konversi,
      'konversi_menengah': instance.konversiMenengah,
      'harga_beli': instance.hargaBeli,
      'harga_beli_menengah': instance.hargaBeliMenengah,
      'harga_beli_besar': instance.hargaBeliBesar,
      'harga_jual': instance.hargaJual,
      'harga_jual_menengah': instance.hargaJualMenengah,
      'harga_jual_besar': instance.hargaJualBesar,
      'stok': instance.stok,
      'total_stok': instance.totalStok,
      'stok_formatted': instance.stokFormatted,
      'ringkasan_konversi': instance.ringkasanKonversi,
      'deskripsi': instance.deskripsi,
      'is_stok_tersedia': instance.isStokTersedia,
      'status_stok': instance.statusStok,
      'satuan_options': instance.satuanOptions,
      'stok_cabang': instance.stokCabang,
      'stok_gudang': instance.stokGudang,
    };
