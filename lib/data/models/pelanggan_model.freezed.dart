// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pelanggan_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PelangganModel {

@JsonKey(fromJson: parseInt) int get id; String get nama;@JsonKey(name: 'nomor_hp') String? get nomorHp; String? get alamat;@JsonKey(fromJson: parseNullableDouble) double? get latitude;@JsonKey(fromJson: parseNullableDouble) double? get longitude;@JsonKey(name: 'google_maps_link') String? get googleMapsLink;
/// Create a copy of PelangganModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PelangganModelCopyWith<PelangganModel> get copyWith => _$PelangganModelCopyWithImpl<PelangganModel>(this as PelangganModel, _$identity);

  /// Serializes this PelangganModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PelangganModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PelangganModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nama, _this.nama) || other.nama == _this.nama)&&(identical(other.nomorHp, _this.nomorHp) || other.nomorHp == _this.nomorHp)&&(identical(other.alamat, _this.alamat) || other.alamat == _this.alamat)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.googleMapsLink, _this.googleMapsLink) || other.googleMapsLink == _this.googleMapsLink));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PelangganModel;
  return Object.hash(runtimeType,_this.id,_this.nama,_this.nomorHp,_this.alamat,_this.latitude,_this.longitude,_this.googleMapsLink);
}

@override
String toString() {
  final _this = this as PelangganModel;
  return 'PelangganModel(id: ${_this.id}, nama: ${_this.nama}, nomorHp: ${_this.nomorHp}, alamat: ${_this.alamat}, latitude: ${_this.latitude}, longitude: ${_this.longitude}, googleMapsLink: ${_this.googleMapsLink})';
}


}

/// @nodoc
abstract mixin class $PelangganModelCopyWith<$Res>  {
  factory $PelangganModelCopyWith(PelangganModel value, $Res Function(PelangganModel) _then) = _$PelangganModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: parseInt) int id, String nama,@JsonKey(name: 'nomor_hp') String? nomorHp, String? alamat,@JsonKey(fromJson: parseNullableDouble) double? latitude,@JsonKey(fromJson: parseNullableDouble) double? longitude,@JsonKey(name: 'google_maps_link') String? googleMapsLink
});




}
/// @nodoc
class _$PelangganModelCopyWithImpl<$Res>
    implements $PelangganModelCopyWith<$Res> {
  _$PelangganModelCopyWithImpl(this._self, this._then);

  final PelangganModel _self;
  final $Res Function(PelangganModel) _then;

/// Create a copy of PelangganModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nama = null,Object? nomorHp = freezed,Object? alamat = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? googleMapsLink = freezed,}) {
  return _then(PelangganModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,nomorHp: freezed == nomorHp ? _self.nomorHp : nomorHp // ignore: cast_nullable_to_non_nullable
as String?,alamat: freezed == alamat ? _self.alamat : alamat // ignore: cast_nullable_to_non_nullable
as String?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,googleMapsLink: freezed == googleMapsLink ? _self.googleMapsLink : googleMapsLink // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PelangganModel].
extension PelangganModelPatterns on PelangganModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PelangganModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PelangganModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PelangganModel value)  $default,){
final _that = this;
switch (_that) {
case _PelangganModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PelangganModel value)?  $default,){
final _that = this;
switch (_that) {
case _PelangganModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id,  String nama, @JsonKey(name: 'nomor_hp')  String? nomorHp,  String? alamat, @JsonKey(fromJson: parseNullableDouble)  double? latitude, @JsonKey(fromJson: parseNullableDouble)  double? longitude, @JsonKey(name: 'google_maps_link')  String? googleMapsLink)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PelangganModel() when $default != null:
return $default(_that.id,_that.nama,_that.nomorHp,_that.alamat,_that.latitude,_that.longitude,_that.googleMapsLink);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id,  String nama, @JsonKey(name: 'nomor_hp')  String? nomorHp,  String? alamat, @JsonKey(fromJson: parseNullableDouble)  double? latitude, @JsonKey(fromJson: parseNullableDouble)  double? longitude, @JsonKey(name: 'google_maps_link')  String? googleMapsLink)  $default,) {final _that = this;
switch (_that) {
case _PelangganModel():
return $default(_that.id,_that.nama,_that.nomorHp,_that.alamat,_that.latitude,_that.longitude,_that.googleMapsLink);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: parseInt)  int id,  String nama, @JsonKey(name: 'nomor_hp')  String? nomorHp,  String? alamat, @JsonKey(fromJson: parseNullableDouble)  double? latitude, @JsonKey(fromJson: parseNullableDouble)  double? longitude, @JsonKey(name: 'google_maps_link')  String? googleMapsLink)?  $default,) {final _that = this;
switch (_that) {
case _PelangganModel() when $default != null:
return $default(_that.id,_that.nama,_that.nomorHp,_that.alamat,_that.latitude,_that.longitude,_that.googleMapsLink);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PelangganModel implements PelangganModel {
  const _PelangganModel({@JsonKey(fromJson: parseInt) required this.id, required this.nama, @JsonKey(name: 'nomor_hp') this.nomorHp, this.alamat, @JsonKey(fromJson: parseNullableDouble) this.latitude, @JsonKey(fromJson: parseNullableDouble) this.longitude, @JsonKey(name: 'google_maps_link') this.googleMapsLink});
  factory _PelangganModel.fromJson(Map<String, dynamic> json) => _$PelangganModelFromJson(json);

@override@JsonKey(fromJson: parseInt) final  int id;
@override final  String nama;
@override@JsonKey(name: 'nomor_hp') final  String? nomorHp;
@override final  String? alamat;
@override@JsonKey(fromJson: parseNullableDouble) final  double? latitude;
@override@JsonKey(fromJson: parseNullableDouble) final  double? longitude;
@override@JsonKey(name: 'google_maps_link') final  String? googleMapsLink;

/// Create a copy of PelangganModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PelangganModelCopyWith<_PelangganModel> get copyWith => __$PelangganModelCopyWithImpl<_PelangganModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PelangganModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PelangganModel&&(identical(other.id, id) || other.id == id)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.nomorHp, nomorHp) || other.nomorHp == nomorHp)&&(identical(other.alamat, alamat) || other.alamat == alamat)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.googleMapsLink, googleMapsLink) || other.googleMapsLink == googleMapsLink));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nama,nomorHp,alamat,latitude,longitude,googleMapsLink);
}

@override
String toString() {
    return 'PelangganModel(id: $id, nama: $nama, nomorHp: $nomorHp, alamat: $alamat, latitude: $latitude, longitude: $longitude, googleMapsLink: $googleMapsLink)';
}


}

/// @nodoc
abstract mixin class _$PelangganModelCopyWith<$Res> implements $PelangganModelCopyWith<$Res> {
  factory _$PelangganModelCopyWith(_PelangganModel value, $Res Function(_PelangganModel) _then) = __$PelangganModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: parseInt) int id, String nama,@JsonKey(name: 'nomor_hp') String? nomorHp, String? alamat,@JsonKey(fromJson: parseNullableDouble) double? latitude,@JsonKey(fromJson: parseNullableDouble) double? longitude,@JsonKey(name: 'google_maps_link') String? googleMapsLink
});




}
/// @nodoc
class __$PelangganModelCopyWithImpl<$Res>
    implements _$PelangganModelCopyWith<$Res> {
  __$PelangganModelCopyWithImpl(this._self, this._then);

  final _PelangganModel _self;
  final $Res Function(_PelangganModel) _then;

/// Create a copy of PelangganModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nama = null,Object? nomorHp = freezed,Object? alamat = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? googleMapsLink = freezed,}) {
  return _then(_PelangganModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,nomorHp: freezed == nomorHp ? _self.nomorHp : nomorHp // ignore: cast_nullable_to_non_nullable
as String?,alamat: freezed == alamat ? _self.alamat : alamat // ignore: cast_nullable_to_non_nullable
as String?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,googleMapsLink: freezed == googleMapsLink ? _self.googleMapsLink : googleMapsLink // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DriverRefModel {

@JsonKey(fromJson: parseInt) int get id; String get name; String? get email;
/// Create a copy of DriverRefModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DriverRefModelCopyWith<DriverRefModel> get copyWith => _$DriverRefModelCopyWithImpl<DriverRefModel>(this as DriverRefModel, _$identity);

  /// Serializes this DriverRefModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DriverRefModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DriverRefModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DriverRefModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.email);
}

@override
String toString() {
  final _this = this as DriverRefModel;
  return 'DriverRefModel(id: ${_this.id}, name: ${_this.name}, email: ${_this.email})';
}


}

/// @nodoc
abstract mixin class $DriverRefModelCopyWith<$Res>  {
  factory $DriverRefModelCopyWith(DriverRefModel value, $Res Function(DriverRefModel) _then) = _$DriverRefModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: parseInt) int id, String name, String? email
});




}
/// @nodoc
class _$DriverRefModelCopyWithImpl<$Res>
    implements $DriverRefModelCopyWith<$Res> {
  _$DriverRefModelCopyWithImpl(this._self, this._then);

  final DriverRefModel _self;
  final $Res Function(DriverRefModel) _then;

/// Create a copy of DriverRefModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? email = freezed,}) {
  return _then(DriverRefModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DriverRefModel].
extension DriverRefModelPatterns on DriverRefModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DriverRefModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DriverRefModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DriverRefModel value)  $default,){
final _that = this;
switch (_that) {
case _DriverRefModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DriverRefModel value)?  $default,){
final _that = this;
switch (_that) {
case _DriverRefModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id,  String name,  String? email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DriverRefModel() when $default != null:
return $default(_that.id,_that.name,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id,  String name,  String? email)  $default,) {final _that = this;
switch (_that) {
case _DriverRefModel():
return $default(_that.id,_that.name,_that.email);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: parseInt)  int id,  String name,  String? email)?  $default,) {final _that = this;
switch (_that) {
case _DriverRefModel() when $default != null:
return $default(_that.id,_that.name,_that.email);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DriverRefModel implements DriverRefModel {
  const _DriverRefModel({@JsonKey(fromJson: parseInt) required this.id, required this.name, this.email});
  factory _DriverRefModel.fromJson(Map<String, dynamic> json) => _$DriverRefModelFromJson(json);

@override@JsonKey(fromJson: parseInt) final  int id;
@override final  String name;
@override final  String? email;

/// Create a copy of DriverRefModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DriverRefModelCopyWith<_DriverRefModel> get copyWith => __$DriverRefModelCopyWithImpl<_DriverRefModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DriverRefModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DriverRefModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,email);
}

@override
String toString() {
    return 'DriverRefModel(id: $id, name: $name, email: $email)';
}


}

/// @nodoc
abstract mixin class _$DriverRefModelCopyWith<$Res> implements $DriverRefModelCopyWith<$Res> {
  factory _$DriverRefModelCopyWith(_DriverRefModel value, $Res Function(_DriverRefModel) _then) = __$DriverRefModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: parseInt) int id, String name, String? email
});




}
/// @nodoc
class __$DriverRefModelCopyWithImpl<$Res>
    implements _$DriverRefModelCopyWith<$Res> {
  __$DriverRefModelCopyWithImpl(this._self, this._then);

  final _DriverRefModel _self;
  final $Res Function(_DriverRefModel) _then;

/// Create a copy of DriverRefModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? email = freezed,}) {
  return _then(_DriverRefModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$KendaraanModel {

@JsonKey(fromJson: parseInt) int get id;@JsonKey(name: 'user_id', fromJson: parseNullableInt) int? get userId; String get nopol; String? get jenis; String? get merek;@JsonKey(fromJson: parseNullableInt) int? get tahun; String get status; String? get keterangan; DriverRefModel? get driver;
/// Create a copy of KendaraanModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KendaraanModelCopyWith<KendaraanModel> get copyWith => _$KendaraanModelCopyWithImpl<KendaraanModel>(this as KendaraanModel, _$identity);

  /// Serializes this KendaraanModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as KendaraanModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KendaraanModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.nopol, _this.nopol) || other.nopol == _this.nopol)&&(identical(other.jenis, _this.jenis) || other.jenis == _this.jenis)&&(identical(other.merek, _this.merek) || other.merek == _this.merek)&&(identical(other.tahun, _this.tahun) || other.tahun == _this.tahun)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.keterangan, _this.keterangan) || other.keterangan == _this.keterangan)&&(identical(other.driver, _this.driver) || other.driver == _this.driver));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as KendaraanModel;
  return Object.hash(runtimeType,_this.id,_this.userId,_this.nopol,_this.jenis,_this.merek,_this.tahun,_this.status,_this.keterangan,_this.driver);
}

@override
String toString() {
  final _this = this as KendaraanModel;
  return 'KendaraanModel(id: ${_this.id}, userId: ${_this.userId}, nopol: ${_this.nopol}, jenis: ${_this.jenis}, merek: ${_this.merek}, tahun: ${_this.tahun}, status: ${_this.status}, keterangan: ${_this.keterangan}, driver: ${_this.driver})';
}


}

/// @nodoc
abstract mixin class $KendaraanModelCopyWith<$Res>  {
  factory $KendaraanModelCopyWith(KendaraanModel value, $Res Function(KendaraanModel) _then) = _$KendaraanModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: parseInt) int id,@JsonKey(name: 'user_id', fromJson: parseNullableInt) int? userId, String nopol, String? jenis, String? merek,@JsonKey(fromJson: parseNullableInt) int? tahun, String status, String? keterangan, DriverRefModel? driver
});


$DriverRefModelCopyWith<$Res>? get driver;

}
/// @nodoc
class _$KendaraanModelCopyWithImpl<$Res>
    implements $KendaraanModelCopyWith<$Res> {
  _$KendaraanModelCopyWithImpl(this._self, this._then);

  final KendaraanModel _self;
  final $Res Function(KendaraanModel) _then;

/// Create a copy of KendaraanModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = freezed,Object? nopol = null,Object? jenis = freezed,Object? merek = freezed,Object? tahun = freezed,Object? status = null,Object? keterangan = freezed,Object? driver = freezed,}) {
  return _then(KendaraanModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int?,nopol: null == nopol ? _self.nopol : nopol // ignore: cast_nullable_to_non_nullable
as String,jenis: freezed == jenis ? _self.jenis : jenis // ignore: cast_nullable_to_non_nullable
as String?,merek: freezed == merek ? _self.merek : merek // ignore: cast_nullable_to_non_nullable
as String?,tahun: freezed == tahun ? _self.tahun : tahun // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,keterangan: freezed == keterangan ? _self.keterangan : keterangan // ignore: cast_nullable_to_non_nullable
as String?,driver: freezed == driver ? _self.driver : driver // ignore: cast_nullable_to_non_nullable
as DriverRefModel?,
  ));
}
/// Create a copy of KendaraanModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DriverRefModelCopyWith<$Res>? get driver {
    if (_self.driver == null) {
    return null;
  }

  return $DriverRefModelCopyWith<$Res>(_self.driver!, (value) {
    return _then(_self.copyWith(driver: value));
  });
}
}


/// Adds pattern-matching-related methods to [KendaraanModel].
extension KendaraanModelPatterns on KendaraanModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KendaraanModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KendaraanModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KendaraanModel value)  $default,){
final _that = this;
switch (_that) {
case _KendaraanModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KendaraanModel value)?  $default,){
final _that = this;
switch (_that) {
case _KendaraanModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'user_id', fromJson: parseNullableInt)  int? userId,  String nopol,  String? jenis,  String? merek, @JsonKey(fromJson: parseNullableInt)  int? tahun,  String status,  String? keterangan,  DriverRefModel? driver)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KendaraanModel() when $default != null:
return $default(_that.id,_that.userId,_that.nopol,_that.jenis,_that.merek,_that.tahun,_that.status,_that.keterangan,_that.driver);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'user_id', fromJson: parseNullableInt)  int? userId,  String nopol,  String? jenis,  String? merek, @JsonKey(fromJson: parseNullableInt)  int? tahun,  String status,  String? keterangan,  DriverRefModel? driver)  $default,) {final _that = this;
switch (_that) {
case _KendaraanModel():
return $default(_that.id,_that.userId,_that.nopol,_that.jenis,_that.merek,_that.tahun,_that.status,_that.keterangan,_that.driver);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'user_id', fromJson: parseNullableInt)  int? userId,  String nopol,  String? jenis,  String? merek, @JsonKey(fromJson: parseNullableInt)  int? tahun,  String status,  String? keterangan,  DriverRefModel? driver)?  $default,) {final _that = this;
switch (_that) {
case _KendaraanModel() when $default != null:
return $default(_that.id,_that.userId,_that.nopol,_that.jenis,_that.merek,_that.tahun,_that.status,_that.keterangan,_that.driver);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _KendaraanModel implements KendaraanModel {
  const _KendaraanModel({@JsonKey(fromJson: parseInt) required this.id, @JsonKey(name: 'user_id', fromJson: parseNullableInt) this.userId, required this.nopol, this.jenis, this.merek, @JsonKey(fromJson: parseNullableInt) this.tahun, this.status = 'aktif', this.keterangan, this.driver});
  factory _KendaraanModel.fromJson(Map<String, dynamic> json) => _$KendaraanModelFromJson(json);

@override@JsonKey(fromJson: parseInt) final  int id;
@override@JsonKey(name: 'user_id', fromJson: parseNullableInt) final  int? userId;
@override final  String nopol;
@override final  String? jenis;
@override final  String? merek;
@override@JsonKey(fromJson: parseNullableInt) final  int? tahun;
@override@JsonKey() final  String status;
@override final  String? keterangan;
@override final  DriverRefModel? driver;

/// Create a copy of KendaraanModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KendaraanModelCopyWith<_KendaraanModel> get copyWith => __$KendaraanModelCopyWithImpl<_KendaraanModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KendaraanModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _KendaraanModel&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.nopol, nopol) || other.nopol == nopol)&&(identical(other.jenis, jenis) || other.jenis == jenis)&&(identical(other.merek, merek) || other.merek == merek)&&(identical(other.tahun, tahun) || other.tahun == tahun)&&(identical(other.status, status) || other.status == status)&&(identical(other.keterangan, keterangan) || other.keterangan == keterangan)&&(identical(other.driver, driver) || other.driver == driver));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,userId,nopol,jenis,merek,tahun,status,keterangan,driver);
}

@override
String toString() {
    return 'KendaraanModel(id: $id, userId: $userId, nopol: $nopol, jenis: $jenis, merek: $merek, tahun: $tahun, status: $status, keterangan: $keterangan, driver: $driver)';
}


}

/// @nodoc
abstract mixin class _$KendaraanModelCopyWith<$Res> implements $KendaraanModelCopyWith<$Res> {
  factory _$KendaraanModelCopyWith(_KendaraanModel value, $Res Function(_KendaraanModel) _then) = __$KendaraanModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: parseInt) int id,@JsonKey(name: 'user_id', fromJson: parseNullableInt) int? userId, String nopol, String? jenis, String? merek,@JsonKey(fromJson: parseNullableInt) int? tahun, String status, String? keterangan, DriverRefModel? driver
});


@override $DriverRefModelCopyWith<$Res>? get driver;

}
/// @nodoc
class __$KendaraanModelCopyWithImpl<$Res>
    implements _$KendaraanModelCopyWith<$Res> {
  __$KendaraanModelCopyWithImpl(this._self, this._then);

  final _KendaraanModel _self;
  final $Res Function(_KendaraanModel) _then;

/// Create a copy of KendaraanModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = freezed,Object? nopol = null,Object? jenis = freezed,Object? merek = freezed,Object? tahun = freezed,Object? status = null,Object? keterangan = freezed,Object? driver = freezed,}) {
  return _then(_KendaraanModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int?,nopol: null == nopol ? _self.nopol : nopol // ignore: cast_nullable_to_non_nullable
as String,jenis: freezed == jenis ? _self.jenis : jenis // ignore: cast_nullable_to_non_nullable
as String?,merek: freezed == merek ? _self.merek : merek // ignore: cast_nullable_to_non_nullable
as String?,tahun: freezed == tahun ? _self.tahun : tahun // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,keterangan: freezed == keterangan ? _self.keterangan : keterangan // ignore: cast_nullable_to_non_nullable
as String?,driver: freezed == driver ? _self.driver : driver // ignore: cast_nullable_to_non_nullable
as DriverRefModel?,
  ));
}

/// Create a copy of KendaraanModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DriverRefModelCopyWith<$Res>? get driver {
    if (_self.driver == null) {
    return null;
  }

  return $DriverRefModelCopyWith<$Res>(_self.driver!, (value) {
    return _then(_self.copyWith(driver: value));
  });
}
}

// dart format on
