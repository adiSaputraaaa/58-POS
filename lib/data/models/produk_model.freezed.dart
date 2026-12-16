// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'produk_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SatuanOptionModel {

 String get kode; String get nama;@JsonKey(name: 'konversi_ke_kecil', fromJson: parseInt) int get konversiKeKecil;@JsonKey(name: 'harga_jual', fromJson: parseDouble) double get hargaJual;@JsonKey(name: 'harga_beli', fromJson: parseDouble) double get hargaBeli;
/// Create a copy of SatuanOptionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SatuanOptionModelCopyWith<SatuanOptionModel> get copyWith => _$SatuanOptionModelCopyWithImpl<SatuanOptionModel>(this as SatuanOptionModel, _$identity);

  /// Serializes this SatuanOptionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SatuanOptionModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SatuanOptionModel&&(identical(other.kode, _this.kode) || other.kode == _this.kode)&&(identical(other.nama, _this.nama) || other.nama == _this.nama)&&(identical(other.konversiKeKecil, _this.konversiKeKecil) || other.konversiKeKecil == _this.konversiKeKecil)&&(identical(other.hargaJual, _this.hargaJual) || other.hargaJual == _this.hargaJual)&&(identical(other.hargaBeli, _this.hargaBeli) || other.hargaBeli == _this.hargaBeli));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SatuanOptionModel;
  return Object.hash(runtimeType,_this.kode,_this.nama,_this.konversiKeKecil,_this.hargaJual,_this.hargaBeli);
}

@override
String toString() {
  final _this = this as SatuanOptionModel;
  return 'SatuanOptionModel(kode: ${_this.kode}, nama: ${_this.nama}, konversiKeKecil: ${_this.konversiKeKecil}, hargaJual: ${_this.hargaJual}, hargaBeli: ${_this.hargaBeli})';
}


}

/// @nodoc
abstract mixin class $SatuanOptionModelCopyWith<$Res>  {
  factory $SatuanOptionModelCopyWith(SatuanOptionModel value, $Res Function(SatuanOptionModel) _then) = _$SatuanOptionModelCopyWithImpl;
@useResult
$Res call({
 String kode, String nama,@JsonKey(name: 'konversi_ke_kecil', fromJson: parseInt) int konversiKeKecil,@JsonKey(name: 'harga_jual', fromJson: parseDouble) double hargaJual,@JsonKey(name: 'harga_beli', fromJson: parseDouble) double hargaBeli
});




}
/// @nodoc
class _$SatuanOptionModelCopyWithImpl<$Res>
    implements $SatuanOptionModelCopyWith<$Res> {
  _$SatuanOptionModelCopyWithImpl(this._self, this._then);

  final SatuanOptionModel _self;
  final $Res Function(SatuanOptionModel) _then;

/// Create a copy of SatuanOptionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kode = null,Object? nama = null,Object? konversiKeKecil = null,Object? hargaJual = null,Object? hargaBeli = null,}) {
  return _then(SatuanOptionModel(
kode: null == kode ? _self.kode : kode // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,konversiKeKecil: null == konversiKeKecil ? _self.konversiKeKecil : konversiKeKecil // ignore: cast_nullable_to_non_nullable
as int,hargaJual: null == hargaJual ? _self.hargaJual : hargaJual // ignore: cast_nullable_to_non_nullable
as double,hargaBeli: null == hargaBeli ? _self.hargaBeli : hargaBeli // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [SatuanOptionModel].
extension SatuanOptionModelPatterns on SatuanOptionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SatuanOptionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SatuanOptionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SatuanOptionModel value)  $default,){
final _that = this;
switch (_that) {
case _SatuanOptionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SatuanOptionModel value)?  $default,){
final _that = this;
switch (_that) {
case _SatuanOptionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kode,  String nama, @JsonKey(name: 'konversi_ke_kecil', fromJson: parseInt)  int konversiKeKecil, @JsonKey(name: 'harga_jual', fromJson: parseDouble)  double hargaJual, @JsonKey(name: 'harga_beli', fromJson: parseDouble)  double hargaBeli)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SatuanOptionModel() when $default != null:
return $default(_that.kode,_that.nama,_that.konversiKeKecil,_that.hargaJual,_that.hargaBeli);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kode,  String nama, @JsonKey(name: 'konversi_ke_kecil', fromJson: parseInt)  int konversiKeKecil, @JsonKey(name: 'harga_jual', fromJson: parseDouble)  double hargaJual, @JsonKey(name: 'harga_beli', fromJson: parseDouble)  double hargaBeli)  $default,) {final _that = this;
switch (_that) {
case _SatuanOptionModel():
return $default(_that.kode,_that.nama,_that.konversiKeKecil,_that.hargaJual,_that.hargaBeli);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kode,  String nama, @JsonKey(name: 'konversi_ke_kecil', fromJson: parseInt)  int konversiKeKecil, @JsonKey(name: 'harga_jual', fromJson: parseDouble)  double hargaJual, @JsonKey(name: 'harga_beli', fromJson: parseDouble)  double hargaBeli)?  $default,) {final _that = this;
switch (_that) {
case _SatuanOptionModel() when $default != null:
return $default(_that.kode,_that.nama,_that.konversiKeKecil,_that.hargaJual,_that.hargaBeli);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SatuanOptionModel implements SatuanOptionModel {
  const _SatuanOptionModel({required this.kode, required this.nama, @JsonKey(name: 'konversi_ke_kecil', fromJson: parseInt) this.konversiKeKecil = 1, @JsonKey(name: 'harga_jual', fromJson: parseDouble) this.hargaJual = 0, @JsonKey(name: 'harga_beli', fromJson: parseDouble) this.hargaBeli = 0});
  factory _SatuanOptionModel.fromJson(Map<String, dynamic> json) => _$SatuanOptionModelFromJson(json);

@override final  String kode;
@override final  String nama;
@override@JsonKey(name: 'konversi_ke_kecil', fromJson: parseInt) final  int konversiKeKecil;
@override@JsonKey(name: 'harga_jual', fromJson: parseDouble) final  double hargaJual;
@override@JsonKey(name: 'harga_beli', fromJson: parseDouble) final  double hargaBeli;

/// Create a copy of SatuanOptionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SatuanOptionModelCopyWith<_SatuanOptionModel> get copyWith => __$SatuanOptionModelCopyWithImpl<_SatuanOptionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SatuanOptionModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SatuanOptionModel&&(identical(other.kode, kode) || other.kode == kode)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.konversiKeKecil, konversiKeKecil) || other.konversiKeKecil == konversiKeKecil)&&(identical(other.hargaJual, hargaJual) || other.hargaJual == hargaJual)&&(identical(other.hargaBeli, hargaBeli) || other.hargaBeli == hargaBeli));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kode,nama,konversiKeKecil,hargaJual,hargaBeli);
}

@override
String toString() {
    return 'SatuanOptionModel(kode: $kode, nama: $nama, konversiKeKecil: $konversiKeKecil, hargaJual: $hargaJual, hargaBeli: $hargaBeli)';
}


}

/// @nodoc
abstract mixin class _$SatuanOptionModelCopyWith<$Res> implements $SatuanOptionModelCopyWith<$Res> {
  factory _$SatuanOptionModelCopyWith(_SatuanOptionModel value, $Res Function(_SatuanOptionModel) _then) = __$SatuanOptionModelCopyWithImpl;
@override @useResult
$Res call({
 String kode, String nama,@JsonKey(name: 'konversi_ke_kecil', fromJson: parseInt) int konversiKeKecil,@JsonKey(name: 'harga_jual', fromJson: parseDouble) double hargaJual,@JsonKey(name: 'harga_beli', fromJson: parseDouble) double hargaBeli
});




}
/// @nodoc
class __$SatuanOptionModelCopyWithImpl<$Res>
    implements _$SatuanOptionModelCopyWith<$Res> {
  __$SatuanOptionModelCopyWithImpl(this._self, this._then);

  final _SatuanOptionModel _self;
  final $Res Function(_SatuanOptionModel) _then;

/// Create a copy of SatuanOptionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kode = null,Object? nama = null,Object? konversiKeKecil = null,Object? hargaJual = null,Object? hargaBeli = null,}) {
  return _then(_SatuanOptionModel(
kode: null == kode ? _self.kode : kode // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,konversiKeKecil: null == konversiKeKecil ? _self.konversiKeKecil : konversiKeKecil // ignore: cast_nullable_to_non_nullable
as int,hargaJual: null == hargaJual ? _self.hargaJual : hargaJual // ignore: cast_nullable_to_non_nullable
as double,hargaBeli: null == hargaBeli ? _self.hargaBeli : hargaBeli // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$SatuanModel {

@JsonKey(fromJson: parseInt) int get id; String get nama; String get tipe;
/// Create a copy of SatuanModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SatuanModelCopyWith<SatuanModel> get copyWith => _$SatuanModelCopyWithImpl<SatuanModel>(this as SatuanModel, _$identity);

  /// Serializes this SatuanModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SatuanModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SatuanModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nama, _this.nama) || other.nama == _this.nama)&&(identical(other.tipe, _this.tipe) || other.tipe == _this.tipe));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SatuanModel;
  return Object.hash(runtimeType,_this.id,_this.nama,_this.tipe);
}

@override
String toString() {
  final _this = this as SatuanModel;
  return 'SatuanModel(id: ${_this.id}, nama: ${_this.nama}, tipe: ${_this.tipe})';
}


}

/// @nodoc
abstract mixin class $SatuanModelCopyWith<$Res>  {
  factory $SatuanModelCopyWith(SatuanModel value, $Res Function(SatuanModel) _then) = _$SatuanModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: parseInt) int id, String nama, String tipe
});




}
/// @nodoc
class _$SatuanModelCopyWithImpl<$Res>
    implements $SatuanModelCopyWith<$Res> {
  _$SatuanModelCopyWithImpl(this._self, this._then);

  final SatuanModel _self;
  final $Res Function(SatuanModel) _then;

/// Create a copy of SatuanModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nama = null,Object? tipe = null,}) {
  return _then(SatuanModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,tipe: null == tipe ? _self.tipe : tipe // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SatuanModel].
extension SatuanModelPatterns on SatuanModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SatuanModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SatuanModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SatuanModel value)  $default,){
final _that = this;
switch (_that) {
case _SatuanModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SatuanModel value)?  $default,){
final _that = this;
switch (_that) {
case _SatuanModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id,  String nama,  String tipe)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SatuanModel() when $default != null:
return $default(_that.id,_that.nama,_that.tipe);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id,  String nama,  String tipe)  $default,) {final _that = this;
switch (_that) {
case _SatuanModel():
return $default(_that.id,_that.nama,_that.tipe);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: parseInt)  int id,  String nama,  String tipe)?  $default,) {final _that = this;
switch (_that) {
case _SatuanModel() when $default != null:
return $default(_that.id,_that.nama,_that.tipe);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SatuanModel implements SatuanModel {
  const _SatuanModel({@JsonKey(fromJson: parseInt) required this.id, required this.nama, required this.tipe});
  factory _SatuanModel.fromJson(Map<String, dynamic> json) => _$SatuanModelFromJson(json);

@override@JsonKey(fromJson: parseInt) final  int id;
@override final  String nama;
@override final  String tipe;

/// Create a copy of SatuanModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SatuanModelCopyWith<_SatuanModel> get copyWith => __$SatuanModelCopyWithImpl<_SatuanModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SatuanModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SatuanModel&&(identical(other.id, id) || other.id == id)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.tipe, tipe) || other.tipe == tipe));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nama,tipe);
}

@override
String toString() {
    return 'SatuanModel(id: $id, nama: $nama, tipe: $tipe)';
}


}

/// @nodoc
abstract mixin class _$SatuanModelCopyWith<$Res> implements $SatuanModelCopyWith<$Res> {
  factory _$SatuanModelCopyWith(_SatuanModel value, $Res Function(_SatuanModel) _then) = __$SatuanModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: parseInt) int id, String nama, String tipe
});




}
/// @nodoc
class __$SatuanModelCopyWithImpl<$Res>
    implements _$SatuanModelCopyWith<$Res> {
  __$SatuanModelCopyWithImpl(this._self, this._then);

  final _SatuanModel _self;
  final $Res Function(_SatuanModel) _then;

/// Create a copy of SatuanModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nama = null,Object? tipe = null,}) {
  return _then(_SatuanModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,tipe: null == tipe ? _self.tipe : tipe // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$LocationStokModel {

@JsonKey(name: 'cabang_id', fromJson: parseNullableInt) int? get cabangId;@JsonKey(name: 'gudang_id', fromJson: parseNullableInt) int? get gudangId; String get nama;@JsonKey(fromJson: parseDouble) double get stok;@JsonKey(name: 'stok_minimal', fromJson: parseDouble) double get stokMinimal;
/// Create a copy of LocationStokModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationStokModelCopyWith<LocationStokModel> get copyWith => _$LocationStokModelCopyWithImpl<LocationStokModel>(this as LocationStokModel, _$identity);

  /// Serializes this LocationStokModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LocationStokModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationStokModel&&(identical(other.cabangId, _this.cabangId) || other.cabangId == _this.cabangId)&&(identical(other.gudangId, _this.gudangId) || other.gudangId == _this.gudangId)&&(identical(other.nama, _this.nama) || other.nama == _this.nama)&&(identical(other.stok, _this.stok) || other.stok == _this.stok)&&(identical(other.stokMinimal, _this.stokMinimal) || other.stokMinimal == _this.stokMinimal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LocationStokModel;
  return Object.hash(runtimeType,_this.cabangId,_this.gudangId,_this.nama,_this.stok,_this.stokMinimal);
}

@override
String toString() {
  final _this = this as LocationStokModel;
  return 'LocationStokModel(cabangId: ${_this.cabangId}, gudangId: ${_this.gudangId}, nama: ${_this.nama}, stok: ${_this.stok}, stokMinimal: ${_this.stokMinimal})';
}


}

/// @nodoc
abstract mixin class $LocationStokModelCopyWith<$Res>  {
  factory $LocationStokModelCopyWith(LocationStokModel value, $Res Function(LocationStokModel) _then) = _$LocationStokModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'cabang_id', fromJson: parseNullableInt) int? cabangId,@JsonKey(name: 'gudang_id', fromJson: parseNullableInt) int? gudangId, String nama,@JsonKey(fromJson: parseDouble) double stok,@JsonKey(name: 'stok_minimal', fromJson: parseDouble) double stokMinimal
});




}
/// @nodoc
class _$LocationStokModelCopyWithImpl<$Res>
    implements $LocationStokModelCopyWith<$Res> {
  _$LocationStokModelCopyWithImpl(this._self, this._then);

  final LocationStokModel _self;
  final $Res Function(LocationStokModel) _then;

/// Create a copy of LocationStokModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cabangId = freezed,Object? gudangId = freezed,Object? nama = null,Object? stok = null,Object? stokMinimal = null,}) {
  return _then(LocationStokModel(
cabangId: freezed == cabangId ? _self.cabangId : cabangId // ignore: cast_nullable_to_non_nullable
as int?,gudangId: freezed == gudangId ? _self.gudangId : gudangId // ignore: cast_nullable_to_non_nullable
as int?,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,stok: null == stok ? _self.stok : stok // ignore: cast_nullable_to_non_nullable
as double,stokMinimal: null == stokMinimal ? _self.stokMinimal : stokMinimal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [LocationStokModel].
extension LocationStokModelPatterns on LocationStokModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationStokModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationStokModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationStokModel value)  $default,){
final _that = this;
switch (_that) {
case _LocationStokModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationStokModel value)?  $default,){
final _that = this;
switch (_that) {
case _LocationStokModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'cabang_id', fromJson: parseNullableInt)  int? cabangId, @JsonKey(name: 'gudang_id', fromJson: parseNullableInt)  int? gudangId,  String nama, @JsonKey(fromJson: parseDouble)  double stok, @JsonKey(name: 'stok_minimal', fromJson: parseDouble)  double stokMinimal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationStokModel() when $default != null:
return $default(_that.cabangId,_that.gudangId,_that.nama,_that.stok,_that.stokMinimal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'cabang_id', fromJson: parseNullableInt)  int? cabangId, @JsonKey(name: 'gudang_id', fromJson: parseNullableInt)  int? gudangId,  String nama, @JsonKey(fromJson: parseDouble)  double stok, @JsonKey(name: 'stok_minimal', fromJson: parseDouble)  double stokMinimal)  $default,) {final _that = this;
switch (_that) {
case _LocationStokModel():
return $default(_that.cabangId,_that.gudangId,_that.nama,_that.stok,_that.stokMinimal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'cabang_id', fromJson: parseNullableInt)  int? cabangId, @JsonKey(name: 'gudang_id', fromJson: parseNullableInt)  int? gudangId,  String nama, @JsonKey(fromJson: parseDouble)  double stok, @JsonKey(name: 'stok_minimal', fromJson: parseDouble)  double stokMinimal)?  $default,) {final _that = this;
switch (_that) {
case _LocationStokModel() when $default != null:
return $default(_that.cabangId,_that.gudangId,_that.nama,_that.stok,_that.stokMinimal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LocationStokModel implements LocationStokModel {
  const _LocationStokModel({@JsonKey(name: 'cabang_id', fromJson: parseNullableInt) this.cabangId, @JsonKey(name: 'gudang_id', fromJson: parseNullableInt) this.gudangId, required this.nama, @JsonKey(fromJson: parseDouble) this.stok = 0, @JsonKey(name: 'stok_minimal', fromJson: parseDouble) this.stokMinimal = 0});
  factory _LocationStokModel.fromJson(Map<String, dynamic> json) => _$LocationStokModelFromJson(json);

@override@JsonKey(name: 'cabang_id', fromJson: parseNullableInt) final  int? cabangId;
@override@JsonKey(name: 'gudang_id', fromJson: parseNullableInt) final  int? gudangId;
@override final  String nama;
@override@JsonKey(fromJson: parseDouble) final  double stok;
@override@JsonKey(name: 'stok_minimal', fromJson: parseDouble) final  double stokMinimal;

/// Create a copy of LocationStokModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationStokModelCopyWith<_LocationStokModel> get copyWith => __$LocationStokModelCopyWithImpl<_LocationStokModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LocationStokModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationStokModel&&(identical(other.cabangId, cabangId) || other.cabangId == cabangId)&&(identical(other.gudangId, gudangId) || other.gudangId == gudangId)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.stok, stok) || other.stok == stok)&&(identical(other.stokMinimal, stokMinimal) || other.stokMinimal == stokMinimal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,cabangId,gudangId,nama,stok,stokMinimal);
}

@override
String toString() {
    return 'LocationStokModel(cabangId: $cabangId, gudangId: $gudangId, nama: $nama, stok: $stok, stokMinimal: $stokMinimal)';
}


}

/// @nodoc
abstract mixin class _$LocationStokModelCopyWith<$Res> implements $LocationStokModelCopyWith<$Res> {
  factory _$LocationStokModelCopyWith(_LocationStokModel value, $Res Function(_LocationStokModel) _then) = __$LocationStokModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'cabang_id', fromJson: parseNullableInt) int? cabangId,@JsonKey(name: 'gudang_id', fromJson: parseNullableInt) int? gudangId, String nama,@JsonKey(fromJson: parseDouble) double stok,@JsonKey(name: 'stok_minimal', fromJson: parseDouble) double stokMinimal
});




}
/// @nodoc
class __$LocationStokModelCopyWithImpl<$Res>
    implements _$LocationStokModelCopyWith<$Res> {
  __$LocationStokModelCopyWithImpl(this._self, this._then);

  final _LocationStokModel _self;
  final $Res Function(_LocationStokModel) _then;

/// Create a copy of LocationStokModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cabangId = freezed,Object? gudangId = freezed,Object? nama = null,Object? stok = null,Object? stokMinimal = null,}) {
  return _then(_LocationStokModel(
cabangId: freezed == cabangId ? _self.cabangId : cabangId // ignore: cast_nullable_to_non_nullable
as int?,gudangId: freezed == gudangId ? _self.gudangId : gudangId // ignore: cast_nullable_to_non_nullable
as int?,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,stok: null == stok ? _self.stok : stok // ignore: cast_nullable_to_non_nullable
as double,stokMinimal: null == stokMinimal ? _self.stokMinimal : stokMinimal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$ProdukModel {

@JsonKey(fromJson: parseInt) int get id;@JsonKey(name: 'kode_produk') String? get kodeProduk; String get nama; String? get gambar;@JsonKey(name: 'gambar_url') String? get gambarUrl;@JsonKey(name: 'nama_satuan_besar') String? get namaSatuanBesar;@JsonKey(name: 'nama_satuan_menengah') String? get namaSatuanMenengah;@JsonKey(name: 'nama_satuan_kecil') String? get namaSatuanKecil;@JsonKey(fromJson: parseNullableInt) int? get konversi;@JsonKey(name: 'konversi_menengah', fromJson: parseNullableInt) int? get konversiMenengah;@JsonKey(name: 'harga_beli', fromJson: parseDouble) double get hargaBeli;@JsonKey(name: 'harga_beli_menengah', fromJson: parseNullableDouble) double? get hargaBeliMenengah;@JsonKey(name: 'harga_beli_besar', fromJson: parseNullableDouble) double? get hargaBeliBesar;@JsonKey(name: 'harga_jual', fromJson: parseDouble) double get hargaJual;@JsonKey(name: 'harga_jual_menengah', fromJson: parseNullableDouble) double? get hargaJualMenengah;@JsonKey(name: 'harga_jual_besar', fromJson: parseNullableDouble) double? get hargaJualBesar;@JsonKey(fromJson: parseDouble) double get stok;@JsonKey(name: 'total_stok', fromJson: parseDouble) double get totalStok;@JsonKey(name: 'stok_formatted') String? get stokFormatted;@JsonKey(name: 'ringkasan_konversi') String? get ringkasanKonversi; String? get deskripsi;@JsonKey(name: 'is_stok_tersedia') bool? get isStokTersedia;@JsonKey(name: 'status_stok') String? get statusStok;@JsonKey(name: 'satuan_options') List<SatuanOptionModel> get satuanOptions;@JsonKey(name: 'stok_cabang') List<LocationStokModel> get stokCabang;@JsonKey(name: 'stok_gudang') List<LocationStokModel> get stokGudang;
/// Create a copy of ProdukModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProdukModelCopyWith<ProdukModel> get copyWith => _$ProdukModelCopyWithImpl<ProdukModel>(this as ProdukModel, _$identity);

  /// Serializes this ProdukModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProdukModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProdukModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kodeProduk, _this.kodeProduk) || other.kodeProduk == _this.kodeProduk)&&(identical(other.nama, _this.nama) || other.nama == _this.nama)&&(identical(other.gambar, _this.gambar) || other.gambar == _this.gambar)&&(identical(other.gambarUrl, _this.gambarUrl) || other.gambarUrl == _this.gambarUrl)&&(identical(other.namaSatuanBesar, _this.namaSatuanBesar) || other.namaSatuanBesar == _this.namaSatuanBesar)&&(identical(other.namaSatuanMenengah, _this.namaSatuanMenengah) || other.namaSatuanMenengah == _this.namaSatuanMenengah)&&(identical(other.namaSatuanKecil, _this.namaSatuanKecil) || other.namaSatuanKecil == _this.namaSatuanKecil)&&(identical(other.konversi, _this.konversi) || other.konversi == _this.konversi)&&(identical(other.konversiMenengah, _this.konversiMenengah) || other.konversiMenengah == _this.konversiMenengah)&&(identical(other.hargaBeli, _this.hargaBeli) || other.hargaBeli == _this.hargaBeli)&&(identical(other.hargaBeliMenengah, _this.hargaBeliMenengah) || other.hargaBeliMenengah == _this.hargaBeliMenengah)&&(identical(other.hargaBeliBesar, _this.hargaBeliBesar) || other.hargaBeliBesar == _this.hargaBeliBesar)&&(identical(other.hargaJual, _this.hargaJual) || other.hargaJual == _this.hargaJual)&&(identical(other.hargaJualMenengah, _this.hargaJualMenengah) || other.hargaJualMenengah == _this.hargaJualMenengah)&&(identical(other.hargaJualBesar, _this.hargaJualBesar) || other.hargaJualBesar == _this.hargaJualBesar)&&(identical(other.stok, _this.stok) || other.stok == _this.stok)&&(identical(other.totalStok, _this.totalStok) || other.totalStok == _this.totalStok)&&(identical(other.stokFormatted, _this.stokFormatted) || other.stokFormatted == _this.stokFormatted)&&(identical(other.ringkasanKonversi, _this.ringkasanKonversi) || other.ringkasanKonversi == _this.ringkasanKonversi)&&(identical(other.deskripsi, _this.deskripsi) || other.deskripsi == _this.deskripsi)&&(identical(other.isStokTersedia, _this.isStokTersedia) || other.isStokTersedia == _this.isStokTersedia)&&(identical(other.statusStok, _this.statusStok) || other.statusStok == _this.statusStok)&&const DeepCollectionEquality().equals(other.satuanOptions, _this.satuanOptions)&&const DeepCollectionEquality().equals(other.stokCabang, _this.stokCabang)&&const DeepCollectionEquality().equals(other.stokGudang, _this.stokGudang));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProdukModel;
  return Object.hashAll([runtimeType,_this.id,_this.kodeProduk,_this.nama,_this.gambar,_this.gambarUrl,_this.namaSatuanBesar,_this.namaSatuanMenengah,_this.namaSatuanKecil,_this.konversi,_this.konversiMenengah,_this.hargaBeli,_this.hargaBeliMenengah,_this.hargaBeliBesar,_this.hargaJual,_this.hargaJualMenengah,_this.hargaJualBesar,_this.stok,_this.totalStok,_this.stokFormatted,_this.ringkasanKonversi,_this.deskripsi,_this.isStokTersedia,_this.statusStok,const DeepCollectionEquality().hash(_this.satuanOptions),const DeepCollectionEquality().hash(_this.stokCabang),const DeepCollectionEquality().hash(_this.stokGudang)]);
}

@override
String toString() {
  final _this = this as ProdukModel;
  return 'ProdukModel(id: ${_this.id}, kodeProduk: ${_this.kodeProduk}, nama: ${_this.nama}, gambar: ${_this.gambar}, gambarUrl: ${_this.gambarUrl}, namaSatuanBesar: ${_this.namaSatuanBesar}, namaSatuanMenengah: ${_this.namaSatuanMenengah}, namaSatuanKecil: ${_this.namaSatuanKecil}, konversi: ${_this.konversi}, konversiMenengah: ${_this.konversiMenengah}, hargaBeli: ${_this.hargaBeli}, hargaBeliMenengah: ${_this.hargaBeliMenengah}, hargaBeliBesar: ${_this.hargaBeliBesar}, hargaJual: ${_this.hargaJual}, hargaJualMenengah: ${_this.hargaJualMenengah}, hargaJualBesar: ${_this.hargaJualBesar}, stok: ${_this.stok}, totalStok: ${_this.totalStok}, stokFormatted: ${_this.stokFormatted}, ringkasanKonversi: ${_this.ringkasanKonversi}, deskripsi: ${_this.deskripsi}, isStokTersedia: ${_this.isStokTersedia}, statusStok: ${_this.statusStok}, satuanOptions: ${_this.satuanOptions}, stokCabang: ${_this.stokCabang}, stokGudang: ${_this.stokGudang})';
}


}

/// @nodoc
abstract mixin class $ProdukModelCopyWith<$Res>  {
  factory $ProdukModelCopyWith(ProdukModel value, $Res Function(ProdukModel) _then) = _$ProdukModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: parseInt) int id,@JsonKey(name: 'kode_produk') String? kodeProduk, String nama, String? gambar,@JsonKey(name: 'gambar_url') String? gambarUrl,@JsonKey(name: 'nama_satuan_besar') String? namaSatuanBesar,@JsonKey(name: 'nama_satuan_menengah') String? namaSatuanMenengah,@JsonKey(name: 'nama_satuan_kecil') String? namaSatuanKecil,@JsonKey(fromJson: parseNullableInt) int? konversi,@JsonKey(name: 'konversi_menengah', fromJson: parseNullableInt) int? konversiMenengah,@JsonKey(name: 'harga_beli', fromJson: parseDouble) double hargaBeli,@JsonKey(name: 'harga_beli_menengah', fromJson: parseNullableDouble) double? hargaBeliMenengah,@JsonKey(name: 'harga_beli_besar', fromJson: parseNullableDouble) double? hargaBeliBesar,@JsonKey(name: 'harga_jual', fromJson: parseDouble) double hargaJual,@JsonKey(name: 'harga_jual_menengah', fromJson: parseNullableDouble) double? hargaJualMenengah,@JsonKey(name: 'harga_jual_besar', fromJson: parseNullableDouble) double? hargaJualBesar,@JsonKey(fromJson: parseDouble) double stok,@JsonKey(name: 'total_stok', fromJson: parseDouble) double totalStok,@JsonKey(name: 'stok_formatted') String? stokFormatted,@JsonKey(name: 'ringkasan_konversi') String? ringkasanKonversi, String? deskripsi,@JsonKey(name: 'is_stok_tersedia') bool? isStokTersedia,@JsonKey(name: 'status_stok') String? statusStok,@JsonKey(name: 'satuan_options') List<SatuanOptionModel> satuanOptions,@JsonKey(name: 'stok_cabang') List<LocationStokModel> stokCabang,@JsonKey(name: 'stok_gudang') List<LocationStokModel> stokGudang
});




}
/// @nodoc
class _$ProdukModelCopyWithImpl<$Res>
    implements $ProdukModelCopyWith<$Res> {
  _$ProdukModelCopyWithImpl(this._self, this._then);

  final ProdukModel _self;
  final $Res Function(ProdukModel) _then;

/// Create a copy of ProdukModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kodeProduk = freezed,Object? nama = null,Object? gambar = freezed,Object? gambarUrl = freezed,Object? namaSatuanBesar = freezed,Object? namaSatuanMenengah = freezed,Object? namaSatuanKecil = freezed,Object? konversi = freezed,Object? konversiMenengah = freezed,Object? hargaBeli = null,Object? hargaBeliMenengah = freezed,Object? hargaBeliBesar = freezed,Object? hargaJual = null,Object? hargaJualMenengah = freezed,Object? hargaJualBesar = freezed,Object? stok = null,Object? totalStok = null,Object? stokFormatted = freezed,Object? ringkasanKonversi = freezed,Object? deskripsi = freezed,Object? isStokTersedia = freezed,Object? statusStok = freezed,Object? satuanOptions = null,Object? stokCabang = null,Object? stokGudang = null,}) {
  return _then(ProdukModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,kodeProduk: freezed == kodeProduk ? _self.kodeProduk : kodeProduk // ignore: cast_nullable_to_non_nullable
as String?,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,gambar: freezed == gambar ? _self.gambar : gambar // ignore: cast_nullable_to_non_nullable
as String?,gambarUrl: freezed == gambarUrl ? _self.gambarUrl : gambarUrl // ignore: cast_nullable_to_non_nullable
as String?,namaSatuanBesar: freezed == namaSatuanBesar ? _self.namaSatuanBesar : namaSatuanBesar // ignore: cast_nullable_to_non_nullable
as String?,namaSatuanMenengah: freezed == namaSatuanMenengah ? _self.namaSatuanMenengah : namaSatuanMenengah // ignore: cast_nullable_to_non_nullable
as String?,namaSatuanKecil: freezed == namaSatuanKecil ? _self.namaSatuanKecil : namaSatuanKecil // ignore: cast_nullable_to_non_nullable
as String?,konversi: freezed == konversi ? _self.konversi : konversi // ignore: cast_nullable_to_non_nullable
as int?,konversiMenengah: freezed == konversiMenengah ? _self.konversiMenengah : konversiMenengah // ignore: cast_nullable_to_non_nullable
as int?,hargaBeli: null == hargaBeli ? _self.hargaBeli : hargaBeli // ignore: cast_nullable_to_non_nullable
as double,hargaBeliMenengah: freezed == hargaBeliMenengah ? _self.hargaBeliMenengah : hargaBeliMenengah // ignore: cast_nullable_to_non_nullable
as double?,hargaBeliBesar: freezed == hargaBeliBesar ? _self.hargaBeliBesar : hargaBeliBesar // ignore: cast_nullable_to_non_nullable
as double?,hargaJual: null == hargaJual ? _self.hargaJual : hargaJual // ignore: cast_nullable_to_non_nullable
as double,hargaJualMenengah: freezed == hargaJualMenengah ? _self.hargaJualMenengah : hargaJualMenengah // ignore: cast_nullable_to_non_nullable
as double?,hargaJualBesar: freezed == hargaJualBesar ? _self.hargaJualBesar : hargaJualBesar // ignore: cast_nullable_to_non_nullable
as double?,stok: null == stok ? _self.stok : stok // ignore: cast_nullable_to_non_nullable
as double,totalStok: null == totalStok ? _self.totalStok : totalStok // ignore: cast_nullable_to_non_nullable
as double,stokFormatted: freezed == stokFormatted ? _self.stokFormatted : stokFormatted // ignore: cast_nullable_to_non_nullable
as String?,ringkasanKonversi: freezed == ringkasanKonversi ? _self.ringkasanKonversi : ringkasanKonversi // ignore: cast_nullable_to_non_nullable
as String?,deskripsi: freezed == deskripsi ? _self.deskripsi : deskripsi // ignore: cast_nullable_to_non_nullable
as String?,isStokTersedia: freezed == isStokTersedia ? _self.isStokTersedia : isStokTersedia // ignore: cast_nullable_to_non_nullable
as bool?,statusStok: freezed == statusStok ? _self.statusStok : statusStok // ignore: cast_nullable_to_non_nullable
as String?,satuanOptions: null == satuanOptions ? _self.satuanOptions : satuanOptions // ignore: cast_nullable_to_non_nullable
as List<SatuanOptionModel>,stokCabang: null == stokCabang ? _self.stokCabang : stokCabang // ignore: cast_nullable_to_non_nullable
as List<LocationStokModel>,stokGudang: null == stokGudang ? _self.stokGudang : stokGudang // ignore: cast_nullable_to_non_nullable
as List<LocationStokModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [ProdukModel].
extension ProdukModelPatterns on ProdukModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProdukModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProdukModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProdukModel value)  $default,){
final _that = this;
switch (_that) {
case _ProdukModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProdukModel value)?  $default,){
final _that = this;
switch (_that) {
case _ProdukModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'kode_produk')  String? kodeProduk,  String nama,  String? gambar, @JsonKey(name: 'gambar_url')  String? gambarUrl, @JsonKey(name: 'nama_satuan_besar')  String? namaSatuanBesar, @JsonKey(name: 'nama_satuan_menengah')  String? namaSatuanMenengah, @JsonKey(name: 'nama_satuan_kecil')  String? namaSatuanKecil, @JsonKey(fromJson: parseNullableInt)  int? konversi, @JsonKey(name: 'konversi_menengah', fromJson: parseNullableInt)  int? konversiMenengah, @JsonKey(name: 'harga_beli', fromJson: parseDouble)  double hargaBeli, @JsonKey(name: 'harga_beli_menengah', fromJson: parseNullableDouble)  double? hargaBeliMenengah, @JsonKey(name: 'harga_beli_besar', fromJson: parseNullableDouble)  double? hargaBeliBesar, @JsonKey(name: 'harga_jual', fromJson: parseDouble)  double hargaJual, @JsonKey(name: 'harga_jual_menengah', fromJson: parseNullableDouble)  double? hargaJualMenengah, @JsonKey(name: 'harga_jual_besar', fromJson: parseNullableDouble)  double? hargaJualBesar, @JsonKey(fromJson: parseDouble)  double stok, @JsonKey(name: 'total_stok', fromJson: parseDouble)  double totalStok, @JsonKey(name: 'stok_formatted')  String? stokFormatted, @JsonKey(name: 'ringkasan_konversi')  String? ringkasanKonversi,  String? deskripsi, @JsonKey(name: 'is_stok_tersedia')  bool? isStokTersedia, @JsonKey(name: 'status_stok')  String? statusStok, @JsonKey(name: 'satuan_options')  List<SatuanOptionModel> satuanOptions, @JsonKey(name: 'stok_cabang')  List<LocationStokModel> stokCabang, @JsonKey(name: 'stok_gudang')  List<LocationStokModel> stokGudang)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProdukModel() when $default != null:
return $default(_that.id,_that.kodeProduk,_that.nama,_that.gambar,_that.gambarUrl,_that.namaSatuanBesar,_that.namaSatuanMenengah,_that.namaSatuanKecil,_that.konversi,_that.konversiMenengah,_that.hargaBeli,_that.hargaBeliMenengah,_that.hargaBeliBesar,_that.hargaJual,_that.hargaJualMenengah,_that.hargaJualBesar,_that.stok,_that.totalStok,_that.stokFormatted,_that.ringkasanKonversi,_that.deskripsi,_that.isStokTersedia,_that.statusStok,_that.satuanOptions,_that.stokCabang,_that.stokGudang);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'kode_produk')  String? kodeProduk,  String nama,  String? gambar, @JsonKey(name: 'gambar_url')  String? gambarUrl, @JsonKey(name: 'nama_satuan_besar')  String? namaSatuanBesar, @JsonKey(name: 'nama_satuan_menengah')  String? namaSatuanMenengah, @JsonKey(name: 'nama_satuan_kecil')  String? namaSatuanKecil, @JsonKey(fromJson: parseNullableInt)  int? konversi, @JsonKey(name: 'konversi_menengah', fromJson: parseNullableInt)  int? konversiMenengah, @JsonKey(name: 'harga_beli', fromJson: parseDouble)  double hargaBeli, @JsonKey(name: 'harga_beli_menengah', fromJson: parseNullableDouble)  double? hargaBeliMenengah, @JsonKey(name: 'harga_beli_besar', fromJson: parseNullableDouble)  double? hargaBeliBesar, @JsonKey(name: 'harga_jual', fromJson: parseDouble)  double hargaJual, @JsonKey(name: 'harga_jual_menengah', fromJson: parseNullableDouble)  double? hargaJualMenengah, @JsonKey(name: 'harga_jual_besar', fromJson: parseNullableDouble)  double? hargaJualBesar, @JsonKey(fromJson: parseDouble)  double stok, @JsonKey(name: 'total_stok', fromJson: parseDouble)  double totalStok, @JsonKey(name: 'stok_formatted')  String? stokFormatted, @JsonKey(name: 'ringkasan_konversi')  String? ringkasanKonversi,  String? deskripsi, @JsonKey(name: 'is_stok_tersedia')  bool? isStokTersedia, @JsonKey(name: 'status_stok')  String? statusStok, @JsonKey(name: 'satuan_options')  List<SatuanOptionModel> satuanOptions, @JsonKey(name: 'stok_cabang')  List<LocationStokModel> stokCabang, @JsonKey(name: 'stok_gudang')  List<LocationStokModel> stokGudang)  $default,) {final _that = this;
switch (_that) {
case _ProdukModel():
return $default(_that.id,_that.kodeProduk,_that.nama,_that.gambar,_that.gambarUrl,_that.namaSatuanBesar,_that.namaSatuanMenengah,_that.namaSatuanKecil,_that.konversi,_that.konversiMenengah,_that.hargaBeli,_that.hargaBeliMenengah,_that.hargaBeliBesar,_that.hargaJual,_that.hargaJualMenengah,_that.hargaJualBesar,_that.stok,_that.totalStok,_that.stokFormatted,_that.ringkasanKonversi,_that.deskripsi,_that.isStokTersedia,_that.statusStok,_that.satuanOptions,_that.stokCabang,_that.stokGudang);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'kode_produk')  String? kodeProduk,  String nama,  String? gambar, @JsonKey(name: 'gambar_url')  String? gambarUrl, @JsonKey(name: 'nama_satuan_besar')  String? namaSatuanBesar, @JsonKey(name: 'nama_satuan_menengah')  String? namaSatuanMenengah, @JsonKey(name: 'nama_satuan_kecil')  String? namaSatuanKecil, @JsonKey(fromJson: parseNullableInt)  int? konversi, @JsonKey(name: 'konversi_menengah', fromJson: parseNullableInt)  int? konversiMenengah, @JsonKey(name: 'harga_beli', fromJson: parseDouble)  double hargaBeli, @JsonKey(name: 'harga_beli_menengah', fromJson: parseNullableDouble)  double? hargaBeliMenengah, @JsonKey(name: 'harga_beli_besar', fromJson: parseNullableDouble)  double? hargaBeliBesar, @JsonKey(name: 'harga_jual', fromJson: parseDouble)  double hargaJual, @JsonKey(name: 'harga_jual_menengah', fromJson: parseNullableDouble)  double? hargaJualMenengah, @JsonKey(name: 'harga_jual_besar', fromJson: parseNullableDouble)  double? hargaJualBesar, @JsonKey(fromJson: parseDouble)  double stok, @JsonKey(name: 'total_stok', fromJson: parseDouble)  double totalStok, @JsonKey(name: 'stok_formatted')  String? stokFormatted, @JsonKey(name: 'ringkasan_konversi')  String? ringkasanKonversi,  String? deskripsi, @JsonKey(name: 'is_stok_tersedia')  bool? isStokTersedia, @JsonKey(name: 'status_stok')  String? statusStok, @JsonKey(name: 'satuan_options')  List<SatuanOptionModel> satuanOptions, @JsonKey(name: 'stok_cabang')  List<LocationStokModel> stokCabang, @JsonKey(name: 'stok_gudang')  List<LocationStokModel> stokGudang)?  $default,) {final _that = this;
switch (_that) {
case _ProdukModel() when $default != null:
return $default(_that.id,_that.kodeProduk,_that.nama,_that.gambar,_that.gambarUrl,_that.namaSatuanBesar,_that.namaSatuanMenengah,_that.namaSatuanKecil,_that.konversi,_that.konversiMenengah,_that.hargaBeli,_that.hargaBeliMenengah,_that.hargaBeliBesar,_that.hargaJual,_that.hargaJualMenengah,_that.hargaJualBesar,_that.stok,_that.totalStok,_that.stokFormatted,_that.ringkasanKonversi,_that.deskripsi,_that.isStokTersedia,_that.statusStok,_that.satuanOptions,_that.stokCabang,_that.stokGudang);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProdukModel implements ProdukModel {
  const _ProdukModel({@JsonKey(fromJson: parseInt) required this.id, @JsonKey(name: 'kode_produk') this.kodeProduk, required this.nama, this.gambar, @JsonKey(name: 'gambar_url') this.gambarUrl, @JsonKey(name: 'nama_satuan_besar') this.namaSatuanBesar, @JsonKey(name: 'nama_satuan_menengah') this.namaSatuanMenengah, @JsonKey(name: 'nama_satuan_kecil') this.namaSatuanKecil, @JsonKey(fromJson: parseNullableInt) this.konversi, @JsonKey(name: 'konversi_menengah', fromJson: parseNullableInt) this.konversiMenengah, @JsonKey(name: 'harga_beli', fromJson: parseDouble) this.hargaBeli = 0, @JsonKey(name: 'harga_beli_menengah', fromJson: parseNullableDouble) this.hargaBeliMenengah, @JsonKey(name: 'harga_beli_besar', fromJson: parseNullableDouble) this.hargaBeliBesar, @JsonKey(name: 'harga_jual', fromJson: parseDouble) this.hargaJual = 0, @JsonKey(name: 'harga_jual_menengah', fromJson: parseNullableDouble) this.hargaJualMenengah, @JsonKey(name: 'harga_jual_besar', fromJson: parseNullableDouble) this.hargaJualBesar, @JsonKey(fromJson: parseDouble) this.stok = 0, @JsonKey(name: 'total_stok', fromJson: parseDouble) this.totalStok = 0, @JsonKey(name: 'stok_formatted') this.stokFormatted, @JsonKey(name: 'ringkasan_konversi') this.ringkasanKonversi, this.deskripsi, @JsonKey(name: 'is_stok_tersedia') this.isStokTersedia, @JsonKey(name: 'status_stok') this.statusStok, @JsonKey(name: 'satuan_options')  List<SatuanOptionModel> satuanOptions = const [], @JsonKey(name: 'stok_cabang')  List<LocationStokModel> stokCabang = const [], @JsonKey(name: 'stok_gudang')  List<LocationStokModel> stokGudang = const []}): _satuanOptions = satuanOptions,_stokCabang = stokCabang,_stokGudang = stokGudang;
  factory _ProdukModel.fromJson(Map<String, dynamic> json) => _$ProdukModelFromJson(json);

@override@JsonKey(fromJson: parseInt) final  int id;
@override@JsonKey(name: 'kode_produk') final  String? kodeProduk;
@override final  String nama;
@override final  String? gambar;
@override@JsonKey(name: 'gambar_url') final  String? gambarUrl;
@override@JsonKey(name: 'nama_satuan_besar') final  String? namaSatuanBesar;
@override@JsonKey(name: 'nama_satuan_menengah') final  String? namaSatuanMenengah;
@override@JsonKey(name: 'nama_satuan_kecil') final  String? namaSatuanKecil;
@override@JsonKey(fromJson: parseNullableInt) final  int? konversi;
@override@JsonKey(name: 'konversi_menengah', fromJson: parseNullableInt) final  int? konversiMenengah;
@override@JsonKey(name: 'harga_beli', fromJson: parseDouble) final  double hargaBeli;
@override@JsonKey(name: 'harga_beli_menengah', fromJson: parseNullableDouble) final  double? hargaBeliMenengah;
@override@JsonKey(name: 'harga_beli_besar', fromJson: parseNullableDouble) final  double? hargaBeliBesar;
@override@JsonKey(name: 'harga_jual', fromJson: parseDouble) final  double hargaJual;
@override@JsonKey(name: 'harga_jual_menengah', fromJson: parseNullableDouble) final  double? hargaJualMenengah;
@override@JsonKey(name: 'harga_jual_besar', fromJson: parseNullableDouble) final  double? hargaJualBesar;
@override@JsonKey(fromJson: parseDouble) final  double stok;
@override@JsonKey(name: 'total_stok', fromJson: parseDouble) final  double totalStok;
@override@JsonKey(name: 'stok_formatted') final  String? stokFormatted;
@override@JsonKey(name: 'ringkasan_konversi') final  String? ringkasanKonversi;
@override final  String? deskripsi;
@override@JsonKey(name: 'is_stok_tersedia') final  bool? isStokTersedia;
@override@JsonKey(name: 'status_stok') final  String? statusStok;
 final  List<SatuanOptionModel> _satuanOptions;
@override@JsonKey(name: 'satuan_options') List<SatuanOptionModel> get satuanOptions {
  if (_satuanOptions is EqualUnmodifiableListView) return _satuanOptions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_satuanOptions);
}

 final  List<LocationStokModel> _stokCabang;
@override@JsonKey(name: 'stok_cabang') List<LocationStokModel> get stokCabang {
  if (_stokCabang is EqualUnmodifiableListView) return _stokCabang;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stokCabang);
}

 final  List<LocationStokModel> _stokGudang;
@override@JsonKey(name: 'stok_gudang') List<LocationStokModel> get stokGudang {
  if (_stokGudang is EqualUnmodifiableListView) return _stokGudang;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stokGudang);
}


/// Create a copy of ProdukModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProdukModelCopyWith<_ProdukModel> get copyWith => __$ProdukModelCopyWithImpl<_ProdukModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProdukModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProdukModel&&(identical(other.id, id) || other.id == id)&&(identical(other.kodeProduk, kodeProduk) || other.kodeProduk == kodeProduk)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.gambar, gambar) || other.gambar == gambar)&&(identical(other.gambarUrl, gambarUrl) || other.gambarUrl == gambarUrl)&&(identical(other.namaSatuanBesar, namaSatuanBesar) || other.namaSatuanBesar == namaSatuanBesar)&&(identical(other.namaSatuanMenengah, namaSatuanMenengah) || other.namaSatuanMenengah == namaSatuanMenengah)&&(identical(other.namaSatuanKecil, namaSatuanKecil) || other.namaSatuanKecil == namaSatuanKecil)&&(identical(other.konversi, konversi) || other.konversi == konversi)&&(identical(other.konversiMenengah, konversiMenengah) || other.konversiMenengah == konversiMenengah)&&(identical(other.hargaBeli, hargaBeli) || other.hargaBeli == hargaBeli)&&(identical(other.hargaBeliMenengah, hargaBeliMenengah) || other.hargaBeliMenengah == hargaBeliMenengah)&&(identical(other.hargaBeliBesar, hargaBeliBesar) || other.hargaBeliBesar == hargaBeliBesar)&&(identical(other.hargaJual, hargaJual) || other.hargaJual == hargaJual)&&(identical(other.hargaJualMenengah, hargaJualMenengah) || other.hargaJualMenengah == hargaJualMenengah)&&(identical(other.hargaJualBesar, hargaJualBesar) || other.hargaJualBesar == hargaJualBesar)&&(identical(other.stok, stok) || other.stok == stok)&&(identical(other.totalStok, totalStok) || other.totalStok == totalStok)&&(identical(other.stokFormatted, stokFormatted) || other.stokFormatted == stokFormatted)&&(identical(other.ringkasanKonversi, ringkasanKonversi) || other.ringkasanKonversi == ringkasanKonversi)&&(identical(other.deskripsi, deskripsi) || other.deskripsi == deskripsi)&&(identical(other.isStokTersedia, isStokTersedia) || other.isStokTersedia == isStokTersedia)&&(identical(other.statusStok, statusStok) || other.statusStok == statusStok)&&const DeepCollectionEquality().equals(other.satuanOptions, _satuanOptions)&&const DeepCollectionEquality().equals(other.stokCabang, _stokCabang)&&const DeepCollectionEquality().equals(other.stokGudang, _stokGudang));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,kodeProduk,nama,gambar,gambarUrl,namaSatuanBesar,namaSatuanMenengah,namaSatuanKecil,konversi,konversiMenengah,hargaBeli,hargaBeliMenengah,hargaBeliBesar,hargaJual,hargaJualMenengah,hargaJualBesar,stok,totalStok,stokFormatted,ringkasanKonversi,deskripsi,isStokTersedia,statusStok,const DeepCollectionEquality().hash(_satuanOptions),const DeepCollectionEquality().hash(_stokCabang),const DeepCollectionEquality().hash(_stokGudang)]);
}

@override
String toString() {
    return 'ProdukModel(id: $id, kodeProduk: $kodeProduk, nama: $nama, gambar: $gambar, gambarUrl: $gambarUrl, namaSatuanBesar: $namaSatuanBesar, namaSatuanMenengah: $namaSatuanMenengah, namaSatuanKecil: $namaSatuanKecil, konversi: $konversi, konversiMenengah: $konversiMenengah, hargaBeli: $hargaBeli, hargaBeliMenengah: $hargaBeliMenengah, hargaBeliBesar: $hargaBeliBesar, hargaJual: $hargaJual, hargaJualMenengah: $hargaJualMenengah, hargaJualBesar: $hargaJualBesar, stok: $stok, totalStok: $totalStok, stokFormatted: $stokFormatted, ringkasanKonversi: $ringkasanKonversi, deskripsi: $deskripsi, isStokTersedia: $isStokTersedia, statusStok: $statusStok, satuanOptions: $satuanOptions, stokCabang: $stokCabang, stokGudang: $stokGudang)';
}


}

/// @nodoc
abstract mixin class _$ProdukModelCopyWith<$Res> implements $ProdukModelCopyWith<$Res> {
  factory _$ProdukModelCopyWith(_ProdukModel value, $Res Function(_ProdukModel) _then) = __$ProdukModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: parseInt) int id,@JsonKey(name: 'kode_produk') String? kodeProduk, String nama, String? gambar,@JsonKey(name: 'gambar_url') String? gambarUrl,@JsonKey(name: 'nama_satuan_besar') String? namaSatuanBesar,@JsonKey(name: 'nama_satuan_menengah') String? namaSatuanMenengah,@JsonKey(name: 'nama_satuan_kecil') String? namaSatuanKecil,@JsonKey(fromJson: parseNullableInt) int? konversi,@JsonKey(name: 'konversi_menengah', fromJson: parseNullableInt) int? konversiMenengah,@JsonKey(name: 'harga_beli', fromJson: parseDouble) double hargaBeli,@JsonKey(name: 'harga_beli_menengah', fromJson: parseNullableDouble) double? hargaBeliMenengah,@JsonKey(name: 'harga_beli_besar', fromJson: parseNullableDouble) double? hargaBeliBesar,@JsonKey(name: 'harga_jual', fromJson: parseDouble) double hargaJual,@JsonKey(name: 'harga_jual_menengah', fromJson: parseNullableDouble) double? hargaJualMenengah,@JsonKey(name: 'harga_jual_besar', fromJson: parseNullableDouble) double? hargaJualBesar,@JsonKey(fromJson: parseDouble) double stok,@JsonKey(name: 'total_stok', fromJson: parseDouble) double totalStok,@JsonKey(name: 'stok_formatted') String? stokFormatted,@JsonKey(name: 'ringkasan_konversi') String? ringkasanKonversi, String? deskripsi,@JsonKey(name: 'is_stok_tersedia') bool? isStokTersedia,@JsonKey(name: 'status_stok') String? statusStok,@JsonKey(name: 'satuan_options') List<SatuanOptionModel> satuanOptions,@JsonKey(name: 'stok_cabang') List<LocationStokModel> stokCabang,@JsonKey(name: 'stok_gudang') List<LocationStokModel> stokGudang
});




}
/// @nodoc
class __$ProdukModelCopyWithImpl<$Res>
    implements _$ProdukModelCopyWith<$Res> {
  __$ProdukModelCopyWithImpl(this._self, this._then);

  final _ProdukModel _self;
  final $Res Function(_ProdukModel) _then;

/// Create a copy of ProdukModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kodeProduk = freezed,Object? nama = null,Object? gambar = freezed,Object? gambarUrl = freezed,Object? namaSatuanBesar = freezed,Object? namaSatuanMenengah = freezed,Object? namaSatuanKecil = freezed,Object? konversi = freezed,Object? konversiMenengah = freezed,Object? hargaBeli = null,Object? hargaBeliMenengah = freezed,Object? hargaBeliBesar = freezed,Object? hargaJual = null,Object? hargaJualMenengah = freezed,Object? hargaJualBesar = freezed,Object? stok = null,Object? totalStok = null,Object? stokFormatted = freezed,Object? ringkasanKonversi = freezed,Object? deskripsi = freezed,Object? isStokTersedia = freezed,Object? statusStok = freezed,Object? satuanOptions = null,Object? stokCabang = null,Object? stokGudang = null,}) {
  return _then(_ProdukModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,kodeProduk: freezed == kodeProduk ? _self.kodeProduk : kodeProduk // ignore: cast_nullable_to_non_nullable
as String?,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,gambar: freezed == gambar ? _self.gambar : gambar // ignore: cast_nullable_to_non_nullable
as String?,gambarUrl: freezed == gambarUrl ? _self.gambarUrl : gambarUrl // ignore: cast_nullable_to_non_nullable
as String?,namaSatuanBesar: freezed == namaSatuanBesar ? _self.namaSatuanBesar : namaSatuanBesar // ignore: cast_nullable_to_non_nullable
as String?,namaSatuanMenengah: freezed == namaSatuanMenengah ? _self.namaSatuanMenengah : namaSatuanMenengah // ignore: cast_nullable_to_non_nullable
as String?,namaSatuanKecil: freezed == namaSatuanKecil ? _self.namaSatuanKecil : namaSatuanKecil // ignore: cast_nullable_to_non_nullable
as String?,konversi: freezed == konversi ? _self.konversi : konversi // ignore: cast_nullable_to_non_nullable
as int?,konversiMenengah: freezed == konversiMenengah ? _self.konversiMenengah : konversiMenengah // ignore: cast_nullable_to_non_nullable
as int?,hargaBeli: null == hargaBeli ? _self.hargaBeli : hargaBeli // ignore: cast_nullable_to_non_nullable
as double,hargaBeliMenengah: freezed == hargaBeliMenengah ? _self.hargaBeliMenengah : hargaBeliMenengah // ignore: cast_nullable_to_non_nullable
as double?,hargaBeliBesar: freezed == hargaBeliBesar ? _self.hargaBeliBesar : hargaBeliBesar // ignore: cast_nullable_to_non_nullable
as double?,hargaJual: null == hargaJual ? _self.hargaJual : hargaJual // ignore: cast_nullable_to_non_nullable
as double,hargaJualMenengah: freezed == hargaJualMenengah ? _self.hargaJualMenengah : hargaJualMenengah // ignore: cast_nullable_to_non_nullable
as double?,hargaJualBesar: freezed == hargaJualBesar ? _self.hargaJualBesar : hargaJualBesar // ignore: cast_nullable_to_non_nullable
as double?,stok: null == stok ? _self.stok : stok // ignore: cast_nullable_to_non_nullable
as double,totalStok: null == totalStok ? _self.totalStok : totalStok // ignore: cast_nullable_to_non_nullable
as double,stokFormatted: freezed == stokFormatted ? _self.stokFormatted : stokFormatted // ignore: cast_nullable_to_non_nullable
as String?,ringkasanKonversi: freezed == ringkasanKonversi ? _self.ringkasanKonversi : ringkasanKonversi // ignore: cast_nullable_to_non_nullable
as String?,deskripsi: freezed == deskripsi ? _self.deskripsi : deskripsi // ignore: cast_nullable_to_non_nullable
as String?,isStokTersedia: freezed == isStokTersedia ? _self.isStokTersedia : isStokTersedia // ignore: cast_nullable_to_non_nullable
as bool?,statusStok: freezed == statusStok ? _self.statusStok : statusStok // ignore: cast_nullable_to_non_nullable
as String?,satuanOptions: null == satuanOptions ? _self._satuanOptions : satuanOptions // ignore: cast_nullable_to_non_nullable
as List<SatuanOptionModel>,stokCabang: null == stokCabang ? _self._stokCabang : stokCabang // ignore: cast_nullable_to_non_nullable
as List<LocationStokModel>,stokGudang: null == stokGudang ? _self._stokGudang : stokGudang // ignore: cast_nullable_to_non_nullable
as List<LocationStokModel>,
  ));
}


}

// dart format on
