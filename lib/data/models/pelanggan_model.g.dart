// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pelanggan_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PelangganModel _$PelangganModelFromJson(Map<String, dynamic> json) =>
    _PelangganModel(
      id: parseInt(json['id']),
      nama: json['nama'] as String,
      nomorHp: json['nomor_hp'] as String?,
      alamat: json['alamat'] as String?,
      latitude: parseNullableDouble(json['latitude']),
      longitude: parseNullableDouble(json['longitude']),
      googleMapsLink: json['google_maps_link'] as String?,
    );

Map<String, dynamic> _$PelangganModelToJson(_PelangganModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nama': instance.nama,
      'nomor_hp': instance.nomorHp,
      'alamat': instance.alamat,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'google_maps_link': instance.googleMapsLink,
    };

_DriverRefModel _$DriverRefModelFromJson(Map<String, dynamic> json) =>
    _DriverRefModel(
      id: parseInt(json['id']),
      name: json['name'] as String,
      email: json['email'] as String?,
    );

Map<String, dynamic> _$DriverRefModelToJson(_DriverRefModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
    };

_KendaraanModel _$KendaraanModelFromJson(Map<String, dynamic> json) =>
    _KendaraanModel(
      id: parseInt(json['id']),
      userId: parseNullableInt(json['user_id']),
      nopol: json['nopol'] as String,
      jenis: json['jenis'] as String?,
      merek: json['merek'] as String?,
      tahun: parseNullableInt(json['tahun']),
      status: json['status'] as String? ?? 'aktif',
      keterangan: json['keterangan'] as String?,
      driver: json['driver'] == null
          ? null
          : DriverRefModel.fromJson(json['driver'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$KendaraanModelToJson(_KendaraanModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'nopol': instance.nopol,
      'jenis': instance.jenis,
      'merek': instance.merek,
      'tahun': instance.tahun,
      'status': instance.status,
      'keterangan': instance.keterangan,
      'driver': instance.driver,
    };
