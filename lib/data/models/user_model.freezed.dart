// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LocationRefModel {

@JsonKey(fromJson: parseInt) int get id; String get nama;
/// Create a copy of LocationRefModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationRefModelCopyWith<LocationRefModel> get copyWith => _$LocationRefModelCopyWithImpl<LocationRefModel>(this as LocationRefModel, _$identity);

  /// Serializes this LocationRefModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LocationRefModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationRefModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nama, _this.nama) || other.nama == _this.nama));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LocationRefModel;
  return Object.hash(runtimeType,_this.id,_this.nama);
}

@override
String toString() {
  final _this = this as LocationRefModel;
  return 'LocationRefModel(id: ${_this.id}, nama: ${_this.nama})';
}


}

/// @nodoc
abstract mixin class $LocationRefModelCopyWith<$Res>  {
  factory $LocationRefModelCopyWith(LocationRefModel value, $Res Function(LocationRefModel) _then) = _$LocationRefModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: parseInt) int id, String nama
});




}
/// @nodoc
class _$LocationRefModelCopyWithImpl<$Res>
    implements $LocationRefModelCopyWith<$Res> {
  _$LocationRefModelCopyWithImpl(this._self, this._then);

  final LocationRefModel _self;
  final $Res Function(LocationRefModel) _then;

/// Create a copy of LocationRefModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nama = null,}) {
  return _then(LocationRefModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LocationRefModel].
extension LocationRefModelPatterns on LocationRefModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationRefModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationRefModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationRefModel value)  $default,){
final _that = this;
switch (_that) {
case _LocationRefModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationRefModel value)?  $default,){
final _that = this;
switch (_that) {
case _LocationRefModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id,  String nama)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationRefModel() when $default != null:
return $default(_that.id,_that.nama);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id,  String nama)  $default,) {final _that = this;
switch (_that) {
case _LocationRefModel():
return $default(_that.id,_that.nama);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: parseInt)  int id,  String nama)?  $default,) {final _that = this;
switch (_that) {
case _LocationRefModel() when $default != null:
return $default(_that.id,_that.nama);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LocationRefModel implements LocationRefModel {
  const _LocationRefModel({@JsonKey(fromJson: parseInt) required this.id, required this.nama});
  factory _LocationRefModel.fromJson(Map<String, dynamic> json) => _$LocationRefModelFromJson(json);

@override@JsonKey(fromJson: parseInt) final  int id;
@override final  String nama;

/// Create a copy of LocationRefModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationRefModelCopyWith<_LocationRefModel> get copyWith => __$LocationRefModelCopyWithImpl<_LocationRefModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LocationRefModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationRefModel&&(identical(other.id, id) || other.id == id)&&(identical(other.nama, nama) || other.nama == nama));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nama);
}

@override
String toString() {
    return 'LocationRefModel(id: $id, nama: $nama)';
}


}

/// @nodoc
abstract mixin class _$LocationRefModelCopyWith<$Res> implements $LocationRefModelCopyWith<$Res> {
  factory _$LocationRefModelCopyWith(_LocationRefModel value, $Res Function(_LocationRefModel) _then) = __$LocationRefModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: parseInt) int id, String nama
});




}
/// @nodoc
class __$LocationRefModelCopyWithImpl<$Res>
    implements _$LocationRefModelCopyWith<$Res> {
  __$LocationRefModelCopyWithImpl(this._self, this._then);

  final _LocationRefModel _self;
  final $Res Function(_LocationRefModel) _then;

/// Create a copy of LocationRefModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nama = null,}) {
  return _then(_LocationRefModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$UserModel {

@JsonKey(fromJson: parseInt) int get id; String get name; String get email;@JsonKey(name: 'cabang_id', fromJson: parseNullableInt) int? get cabangId;@JsonKey(name: 'gudang_id', fromJson: parseNullableInt) int? get gudangId; LocationRefModel? get cabang; LocationRefModel? get gudang;@JsonKey(fromJson: parseNullableDouble) double? get latitude;@JsonKey(fromJson: parseNullableDouble) double? get longitude;@JsonKey(name: 'last_location_updated_at') String? get lastLocationUpdatedAt;@JsonKey(fromJson: parseStringList) List<String> get roles;@JsonKey(fromJson: parseStringList) List<String> get permissions;@JsonKey(name: 'direct_permissions', fromJson: parseStringList) List<String> get directPermissions;@JsonKey(name: 'created_at') String? get createdAt;
/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserModelCopyWith<UserModel> get copyWith => _$UserModelCopyWithImpl<UserModel>(this as UserModel, _$identity);

  /// Serializes this UserModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.cabangId, _this.cabangId) || other.cabangId == _this.cabangId)&&(identical(other.gudangId, _this.gudangId) || other.gudangId == _this.gudangId)&&(identical(other.cabang, _this.cabang) || other.cabang == _this.cabang)&&(identical(other.gudang, _this.gudang) || other.gudang == _this.gudang)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.lastLocationUpdatedAt, _this.lastLocationUpdatedAt) || other.lastLocationUpdatedAt == _this.lastLocationUpdatedAt)&&const DeepCollectionEquality().equals(other.roles, _this.roles)&&const DeepCollectionEquality().equals(other.permissions, _this.permissions)&&const DeepCollectionEquality().equals(other.directPermissions, _this.directPermissions)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.email,_this.cabangId,_this.gudangId,_this.cabang,_this.gudang,_this.latitude,_this.longitude,_this.lastLocationUpdatedAt,const DeepCollectionEquality().hash(_this.roles),const DeepCollectionEquality().hash(_this.permissions),const DeepCollectionEquality().hash(_this.directPermissions),_this.createdAt);
}

@override
String toString() {
  final _this = this as UserModel;
  return 'UserModel(id: ${_this.id}, name: ${_this.name}, email: ${_this.email}, cabangId: ${_this.cabangId}, gudangId: ${_this.gudangId}, cabang: ${_this.cabang}, gudang: ${_this.gudang}, latitude: ${_this.latitude}, longitude: ${_this.longitude}, lastLocationUpdatedAt: ${_this.lastLocationUpdatedAt}, roles: ${_this.roles}, permissions: ${_this.permissions}, directPermissions: ${_this.directPermissions}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $UserModelCopyWith<$Res>  {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) _then) = _$UserModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: parseInt) int id, String name, String email,@JsonKey(name: 'cabang_id', fromJson: parseNullableInt) int? cabangId,@JsonKey(name: 'gudang_id', fromJson: parseNullableInt) int? gudangId, LocationRefModel? cabang, LocationRefModel? gudang,@JsonKey(fromJson: parseNullableDouble) double? latitude,@JsonKey(fromJson: parseNullableDouble) double? longitude,@JsonKey(name: 'last_location_updated_at') String? lastLocationUpdatedAt,@JsonKey(fromJson: parseStringList) List<String> roles,@JsonKey(fromJson: parseStringList) List<String> permissions,@JsonKey(name: 'direct_permissions', fromJson: parseStringList) List<String> directPermissions,@JsonKey(name: 'created_at') String? createdAt
});


$LocationRefModelCopyWith<$Res>? get cabang;$LocationRefModelCopyWith<$Res>? get gudang;

}
/// @nodoc
class _$UserModelCopyWithImpl<$Res>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._self, this._then);

  final UserModel _self;
  final $Res Function(UserModel) _then;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? email = null,Object? cabangId = freezed,Object? gudangId = freezed,Object? cabang = freezed,Object? gudang = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? lastLocationUpdatedAt = freezed,Object? roles = null,Object? permissions = null,Object? directPermissions = null,Object? createdAt = freezed,}) {
  return _then(UserModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,cabangId: freezed == cabangId ? _self.cabangId : cabangId // ignore: cast_nullable_to_non_nullable
as int?,gudangId: freezed == gudangId ? _self.gudangId : gudangId // ignore: cast_nullable_to_non_nullable
as int?,cabang: freezed == cabang ? _self.cabang : cabang // ignore: cast_nullable_to_non_nullable
as LocationRefModel?,gudang: freezed == gudang ? _self.gudang : gudang // ignore: cast_nullable_to_non_nullable
as LocationRefModel?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,lastLocationUpdatedAt: freezed == lastLocationUpdatedAt ? _self.lastLocationUpdatedAt : lastLocationUpdatedAt // ignore: cast_nullable_to_non_nullable
as String?,roles: null == roles ? _self.roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>,permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<String>,directPermissions: null == directPermissions ? _self.directPermissions : directPermissions // ignore: cast_nullable_to_non_nullable
as List<String>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocationRefModelCopyWith<$Res>? get cabang {
    if (_self.cabang == null) {
    return null;
  }

  return $LocationRefModelCopyWith<$Res>(_self.cabang!, (value) {
    return _then(_self.copyWith(cabang: value));
  });
}/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocationRefModelCopyWith<$Res>? get gudang {
    if (_self.gudang == null) {
    return null;
  }

  return $LocationRefModelCopyWith<$Res>(_self.gudang!, (value) {
    return _then(_self.copyWith(gudang: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserModel].
extension UserModelPatterns on UserModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserModel value)  $default,){
final _that = this;
switch (_that) {
case _UserModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserModel value)?  $default,){
final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id,  String name,  String email, @JsonKey(name: 'cabang_id', fromJson: parseNullableInt)  int? cabangId, @JsonKey(name: 'gudang_id', fromJson: parseNullableInt)  int? gudangId,  LocationRefModel? cabang,  LocationRefModel? gudang, @JsonKey(fromJson: parseNullableDouble)  double? latitude, @JsonKey(fromJson: parseNullableDouble)  double? longitude, @JsonKey(name: 'last_location_updated_at')  String? lastLocationUpdatedAt, @JsonKey(fromJson: parseStringList)  List<String> roles, @JsonKey(fromJson: parseStringList)  List<String> permissions, @JsonKey(name: 'direct_permissions', fromJson: parseStringList)  List<String> directPermissions, @JsonKey(name: 'created_at')  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.cabangId,_that.gudangId,_that.cabang,_that.gudang,_that.latitude,_that.longitude,_that.lastLocationUpdatedAt,_that.roles,_that.permissions,_that.directPermissions,_that.createdAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id,  String name,  String email, @JsonKey(name: 'cabang_id', fromJson: parseNullableInt)  int? cabangId, @JsonKey(name: 'gudang_id', fromJson: parseNullableInt)  int? gudangId,  LocationRefModel? cabang,  LocationRefModel? gudang, @JsonKey(fromJson: parseNullableDouble)  double? latitude, @JsonKey(fromJson: parseNullableDouble)  double? longitude, @JsonKey(name: 'last_location_updated_at')  String? lastLocationUpdatedAt, @JsonKey(fromJson: parseStringList)  List<String> roles, @JsonKey(fromJson: parseStringList)  List<String> permissions, @JsonKey(name: 'direct_permissions', fromJson: parseStringList)  List<String> directPermissions, @JsonKey(name: 'created_at')  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _UserModel():
return $default(_that.id,_that.name,_that.email,_that.cabangId,_that.gudangId,_that.cabang,_that.gudang,_that.latitude,_that.longitude,_that.lastLocationUpdatedAt,_that.roles,_that.permissions,_that.directPermissions,_that.createdAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: parseInt)  int id,  String name,  String email, @JsonKey(name: 'cabang_id', fromJson: parseNullableInt)  int? cabangId, @JsonKey(name: 'gudang_id', fromJson: parseNullableInt)  int? gudangId,  LocationRefModel? cabang,  LocationRefModel? gudang, @JsonKey(fromJson: parseNullableDouble)  double? latitude, @JsonKey(fromJson: parseNullableDouble)  double? longitude, @JsonKey(name: 'last_location_updated_at')  String? lastLocationUpdatedAt, @JsonKey(fromJson: parseStringList)  List<String> roles, @JsonKey(fromJson: parseStringList)  List<String> permissions, @JsonKey(name: 'direct_permissions', fromJson: parseStringList)  List<String> directPermissions, @JsonKey(name: 'created_at')  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.cabangId,_that.gudangId,_that.cabang,_that.gudang,_that.latitude,_that.longitude,_that.lastLocationUpdatedAt,_that.roles,_that.permissions,_that.directPermissions,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserModel implements UserModel {
  const _UserModel({@JsonKey(fromJson: parseInt) required this.id, required this.name, required this.email, @JsonKey(name: 'cabang_id', fromJson: parseNullableInt) this.cabangId, @JsonKey(name: 'gudang_id', fromJson: parseNullableInt) this.gudangId, this.cabang, this.gudang, @JsonKey(fromJson: parseNullableDouble) this.latitude, @JsonKey(fromJson: parseNullableDouble) this.longitude, @JsonKey(name: 'last_location_updated_at') this.lastLocationUpdatedAt, @JsonKey(fromJson: parseStringList)  List<String> roles = const [], @JsonKey(fromJson: parseStringList)  List<String> permissions = const [], @JsonKey(name: 'direct_permissions', fromJson: parseStringList)  List<String> directPermissions = const [], @JsonKey(name: 'created_at') this.createdAt}): _roles = roles,_permissions = permissions,_directPermissions = directPermissions;
  factory _UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

@override@JsonKey(fromJson: parseInt) final  int id;
@override final  String name;
@override final  String email;
@override@JsonKey(name: 'cabang_id', fromJson: parseNullableInt) final  int? cabangId;
@override@JsonKey(name: 'gudang_id', fromJson: parseNullableInt) final  int? gudangId;
@override final  LocationRefModel? cabang;
@override final  LocationRefModel? gudang;
@override@JsonKey(fromJson: parseNullableDouble) final  double? latitude;
@override@JsonKey(fromJson: parseNullableDouble) final  double? longitude;
@override@JsonKey(name: 'last_location_updated_at') final  String? lastLocationUpdatedAt;
 final  List<String> _roles;
@override@JsonKey(fromJson: parseStringList) List<String> get roles {
  if (_roles is EqualUnmodifiableListView) return _roles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_roles);
}

 final  List<String> _permissions;
@override@JsonKey(fromJson: parseStringList) List<String> get permissions {
  if (_permissions is EqualUnmodifiableListView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_permissions);
}

 final  List<String> _directPermissions;
@override@JsonKey(name: 'direct_permissions', fromJson: parseStringList) List<String> get directPermissions {
  if (_directPermissions is EqualUnmodifiableListView) return _directPermissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_directPermissions);
}

@override@JsonKey(name: 'created_at') final  String? createdAt;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserModelCopyWith<_UserModel> get copyWith => __$UserModelCopyWithImpl<_UserModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.cabangId, cabangId) || other.cabangId == cabangId)&&(identical(other.gudangId, gudangId) || other.gudangId == gudangId)&&(identical(other.cabang, cabang) || other.cabang == cabang)&&(identical(other.gudang, gudang) || other.gudang == gudang)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.lastLocationUpdatedAt, lastLocationUpdatedAt) || other.lastLocationUpdatedAt == lastLocationUpdatedAt)&&const DeepCollectionEquality().equals(other.roles, _roles)&&const DeepCollectionEquality().equals(other.permissions, _permissions)&&const DeepCollectionEquality().equals(other.directPermissions, _directPermissions)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,email,cabangId,gudangId,cabang,gudang,latitude,longitude,lastLocationUpdatedAt,const DeepCollectionEquality().hash(_roles),const DeepCollectionEquality().hash(_permissions),const DeepCollectionEquality().hash(_directPermissions),createdAt);
}

@override
String toString() {
    return 'UserModel(id: $id, name: $name, email: $email, cabangId: $cabangId, gudangId: $gudangId, cabang: $cabang, gudang: $gudang, latitude: $latitude, longitude: $longitude, lastLocationUpdatedAt: $lastLocationUpdatedAt, roles: $roles, permissions: $permissions, directPermissions: $directPermissions, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$UserModelCopyWith<$Res> implements $UserModelCopyWith<$Res> {
  factory _$UserModelCopyWith(_UserModel value, $Res Function(_UserModel) _then) = __$UserModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: parseInt) int id, String name, String email,@JsonKey(name: 'cabang_id', fromJson: parseNullableInt) int? cabangId,@JsonKey(name: 'gudang_id', fromJson: parseNullableInt) int? gudangId, LocationRefModel? cabang, LocationRefModel? gudang,@JsonKey(fromJson: parseNullableDouble) double? latitude,@JsonKey(fromJson: parseNullableDouble) double? longitude,@JsonKey(name: 'last_location_updated_at') String? lastLocationUpdatedAt,@JsonKey(fromJson: parseStringList) List<String> roles,@JsonKey(fromJson: parseStringList) List<String> permissions,@JsonKey(name: 'direct_permissions', fromJson: parseStringList) List<String> directPermissions,@JsonKey(name: 'created_at') String? createdAt
});


@override $LocationRefModelCopyWith<$Res>? get cabang;@override $LocationRefModelCopyWith<$Res>? get gudang;

}
/// @nodoc
class __$UserModelCopyWithImpl<$Res>
    implements _$UserModelCopyWith<$Res> {
  __$UserModelCopyWithImpl(this._self, this._then);

  final _UserModel _self;
  final $Res Function(_UserModel) _then;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? email = null,Object? cabangId = freezed,Object? gudangId = freezed,Object? cabang = freezed,Object? gudang = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? lastLocationUpdatedAt = freezed,Object? roles = null,Object? permissions = null,Object? directPermissions = null,Object? createdAt = freezed,}) {
  return _then(_UserModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,cabangId: freezed == cabangId ? _self.cabangId : cabangId // ignore: cast_nullable_to_non_nullable
as int?,gudangId: freezed == gudangId ? _self.gudangId : gudangId // ignore: cast_nullable_to_non_nullable
as int?,cabang: freezed == cabang ? _self.cabang : cabang // ignore: cast_nullable_to_non_nullable
as LocationRefModel?,gudang: freezed == gudang ? _self.gudang : gudang // ignore: cast_nullable_to_non_nullable
as LocationRefModel?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,lastLocationUpdatedAt: freezed == lastLocationUpdatedAt ? _self.lastLocationUpdatedAt : lastLocationUpdatedAt // ignore: cast_nullable_to_non_nullable
as String?,roles: null == roles ? _self._roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<String>,directPermissions: null == directPermissions ? _self._directPermissions : directPermissions // ignore: cast_nullable_to_non_nullable
as List<String>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocationRefModelCopyWith<$Res>? get cabang {
    if (_self.cabang == null) {
    return null;
  }

  return $LocationRefModelCopyWith<$Res>(_self.cabang!, (value) {
    return _then(_self.copyWith(cabang: value));
  });
}/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocationRefModelCopyWith<$Res>? get gudang {
    if (_self.gudang == null) {
    return null;
  }

  return $LocationRefModelCopyWith<$Res>(_self.gudang!, (value) {
    return _then(_self.copyWith(gudang: value));
  });
}
}


/// @nodoc
mixin _$LoginResponseModel {

 String get token; UserModel get user;
/// Create a copy of LoginResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginResponseModelCopyWith<LoginResponseModel> get copyWith => _$LoginResponseModelCopyWithImpl<LoginResponseModel>(this as LoginResponseModel, _$identity);

  /// Serializes this LoginResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LoginResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginResponseModel&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.user, _this.user) || other.user == _this.user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LoginResponseModel;
  return Object.hash(runtimeType,_this.token,_this.user);
}

@override
String toString() {
  final _this = this as LoginResponseModel;
  return 'LoginResponseModel(token: ${_this.token}, user: ${_this.user})';
}


}

/// @nodoc
abstract mixin class $LoginResponseModelCopyWith<$Res>  {
  factory $LoginResponseModelCopyWith(LoginResponseModel value, $Res Function(LoginResponseModel) _then) = _$LoginResponseModelCopyWithImpl;
@useResult
$Res call({
 String token, UserModel user
});


$UserModelCopyWith<$Res> get user;

}
/// @nodoc
class _$LoginResponseModelCopyWithImpl<$Res>
    implements $LoginResponseModelCopyWith<$Res> {
  _$LoginResponseModelCopyWithImpl(this._self, this._then);

  final LoginResponseModel _self;
  final $Res Function(LoginResponseModel) _then;

/// Create a copy of LoginResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = null,Object? user = null,}) {
  return _then(LoginResponseModel(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,
  ));
}
/// Create a copy of LoginResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res> get user {
  
  return $UserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [LoginResponseModel].
extension LoginResponseModelPatterns on LoginResponseModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoginResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoginResponseModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoginResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _LoginResponseModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoginResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _LoginResponseModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String token,  UserModel user)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoginResponseModel() when $default != null:
return $default(_that.token,_that.user);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String token,  UserModel user)  $default,) {final _that = this;
switch (_that) {
case _LoginResponseModel():
return $default(_that.token,_that.user);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String token,  UserModel user)?  $default,) {final _that = this;
switch (_that) {
case _LoginResponseModel() when $default != null:
return $default(_that.token,_that.user);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LoginResponseModel implements LoginResponseModel {
  const _LoginResponseModel({required this.token, required this.user});
  factory _LoginResponseModel.fromJson(Map<String, dynamic> json) => _$LoginResponseModelFromJson(json);

@override final  String token;
@override final  UserModel user;

/// Create a copy of LoginResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginResponseModelCopyWith<_LoginResponseModel> get copyWith => __$LoginResponseModelCopyWithImpl<_LoginResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoginResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginResponseModel&&(identical(other.token, token) || other.token == token)&&(identical(other.user, user) || other.user == user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,token,user);
}

@override
String toString() {
    return 'LoginResponseModel(token: $token, user: $user)';
}


}

/// @nodoc
abstract mixin class _$LoginResponseModelCopyWith<$Res> implements $LoginResponseModelCopyWith<$Res> {
  factory _$LoginResponseModelCopyWith(_LoginResponseModel value, $Res Function(_LoginResponseModel) _then) = __$LoginResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String token, UserModel user
});


@override $UserModelCopyWith<$Res> get user;

}
/// @nodoc
class __$LoginResponseModelCopyWithImpl<$Res>
    implements _$LoginResponseModelCopyWith<$Res> {
  __$LoginResponseModelCopyWithImpl(this._self, this._then);

  final _LoginResponseModel _self;
  final $Res Function(_LoginResponseModel) _then;

/// Create a copy of LoginResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = null,Object? user = null,}) {
  return _then(_LoginResponseModel(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,
  ));
}

/// Create a copy of LoginResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res> get user {
  
  return $UserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

// dart format on
