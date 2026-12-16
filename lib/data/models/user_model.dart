import 'package:freezed_annotation/freezed_annotation.dart';

import 'json_parsers.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class LocationRefModel with _$LocationRefModel {
  const factory LocationRefModel({
    @JsonKey(fromJson: parseInt) required int id,
    required String nama,
  }) = _LocationRefModel;

  factory LocationRefModel.fromJson(Map<String, dynamic> json) =>
      _$LocationRefModelFromJson(json);
}

@freezed
abstract class UserModel with _$UserModel {
  const factory UserModel({
    @JsonKey(fromJson: parseInt) required int id,
    required String name,
    required String email,
    @JsonKey(name: 'cabang_id', fromJson: parseNullableInt) int? cabangId,
    @JsonKey(name: 'gudang_id', fromJson: parseNullableInt) int? gudangId,
    LocationRefModel? cabang,
    LocationRefModel? gudang,
    @JsonKey(fromJson: parseNullableDouble) double? latitude,
    @JsonKey(fromJson: parseNullableDouble) double? longitude,
    @JsonKey(name: 'last_location_updated_at') String? lastLocationUpdatedAt,
    @JsonKey(fromJson: parseStringList) @Default([]) List<String> roles,
    @JsonKey(fromJson: parseStringList) @Default([]) List<String> permissions,
    @JsonKey(name: 'direct_permissions', fromJson: parseStringList)
    @Default([])
    List<String> directPermissions,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}

@freezed
abstract class LoginResponseModel with _$LoginResponseModel {
  const factory LoginResponseModel({
    required String token,
    required UserModel user,
  }) = _LoginResponseModel;

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseModelFromJson(json);
}
