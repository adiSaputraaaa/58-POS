// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LocationRefModel _$LocationRefModelFromJson(Map<String, dynamic> json) =>
    _LocationRefModel(id: parseInt(json['id']), nama: json['nama'] as String);

Map<String, dynamic> _$LocationRefModelToJson(_LocationRefModel instance) =>
    <String, dynamic>{'id': instance.id, 'nama': instance.nama};

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
  id: parseInt(json['id']),
  name: json['name'] as String,
  email: json['email'] as String,
  cabangId: parseNullableInt(json['cabang_id']),
  gudangId: parseNullableInt(json['gudang_id']),
  cabang: json['cabang'] == null
      ? null
      : LocationRefModel.fromJson(json['cabang'] as Map<String, dynamic>),
  gudang: json['gudang'] == null
      ? null
      : LocationRefModel.fromJson(json['gudang'] as Map<String, dynamic>),
  latitude: parseNullableDouble(json['latitude']),
  longitude: parseNullableDouble(json['longitude']),
  lastLocationUpdatedAt: json['last_location_updated_at'] as String?,
  roles: json['roles'] == null ? const [] : parseStringList(json['roles']),
  permissions: json['permissions'] == null
      ? const []
      : parseStringList(json['permissions']),
  directPermissions: json['direct_permissions'] == null
      ? const []
      : parseStringList(json['direct_permissions']),
  createdAt: json['created_at'] as String?,
);

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'cabang_id': instance.cabangId,
      'gudang_id': instance.gudangId,
      'cabang': instance.cabang,
      'gudang': instance.gudang,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'last_location_updated_at': instance.lastLocationUpdatedAt,
      'roles': instance.roles,
      'permissions': instance.permissions,
      'direct_permissions': instance.directPermissions,
      'created_at': instance.createdAt,
    };

_LoginResponseModel _$LoginResponseModelFromJson(Map<String, dynamic> json) =>
    _LoginResponseModel(
      token: json['token'] as String,
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoginResponseModelToJson(_LoginResponseModel instance) =>
    <String, dynamic>{'token': instance.token, 'user': instance.user};
