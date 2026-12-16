// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stok_driver_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DetailMutasiStokModel {

@JsonKey(fromJson: parseInt) int get id;@JsonKey(name: 'produk_id', fromJson: parseInt) int get produkId;@JsonKey(fromJson: parseDouble) double get jumlah; ProdukModel? get produk;
/// Create a copy of DetailMutasiStokModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetailMutasiStokModelCopyWith<DetailMutasiStokModel> get copyWith => _$DetailMutasiStokModelCopyWithImpl<DetailMutasiStokModel>(this as DetailMutasiStokModel, _$identity);

  /// Serializes this DetailMutasiStokModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DetailMutasiStokModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailMutasiStokModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.produkId, _this.produkId) || other.produkId == _this.produkId)&&(identical(other.jumlah, _this.jumlah) || other.jumlah == _this.jumlah)&&(identical(other.produk, _this.produk) || other.produk == _this.produk));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DetailMutasiStokModel;
  return Object.hash(runtimeType,_this.id,_this.produkId,_this.jumlah,_this.produk);
}

@override
String toString() {
  final _this = this as DetailMutasiStokModel;
  return 'DetailMutasiStokModel(id: ${_this.id}, produkId: ${_this.produkId}, jumlah: ${_this.jumlah}, produk: ${_this.produk})';
}


}

/// @nodoc
abstract mixin class $DetailMutasiStokModelCopyWith<$Res>  {
  factory $DetailMutasiStokModelCopyWith(DetailMutasiStokModel value, $Res Function(DetailMutasiStokModel) _then) = _$DetailMutasiStokModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: parseInt) int id,@JsonKey(name: 'produk_id', fromJson: parseInt) int produkId,@JsonKey(fromJson: parseDouble) double jumlah, ProdukModel? produk
});


$ProdukModelCopyWith<$Res>? get produk;

}
/// @nodoc
class _$DetailMutasiStokModelCopyWithImpl<$Res>
    implements $DetailMutasiStokModelCopyWith<$Res> {
  _$DetailMutasiStokModelCopyWithImpl(this._self, this._then);

  final DetailMutasiStokModel _self;
  final $Res Function(DetailMutasiStokModel) _then;

/// Create a copy of DetailMutasiStokModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? produkId = null,Object? jumlah = null,Object? produk = freezed,}) {
  return _then(DetailMutasiStokModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,produkId: null == produkId ? _self.produkId : produkId // ignore: cast_nullable_to_non_nullable
as int,jumlah: null == jumlah ? _self.jumlah : jumlah // ignore: cast_nullable_to_non_nullable
as double,produk: freezed == produk ? _self.produk : produk // ignore: cast_nullable_to_non_nullable
as ProdukModel?,
  ));
}
/// Create a copy of DetailMutasiStokModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProdukModelCopyWith<$Res>? get produk {
    if (_self.produk == null) {
    return null;
  }

  return $ProdukModelCopyWith<$Res>(_self.produk!, (value) {
    return _then(_self.copyWith(produk: value));
  });
}
}


/// Adds pattern-matching-related methods to [DetailMutasiStokModel].
extension DetailMutasiStokModelPatterns on DetailMutasiStokModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DetailMutasiStokModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DetailMutasiStokModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DetailMutasiStokModel value)  $default,){
final _that = this;
switch (_that) {
case _DetailMutasiStokModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DetailMutasiStokModel value)?  $default,){
final _that = this;
switch (_that) {
case _DetailMutasiStokModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'produk_id', fromJson: parseInt)  int produkId, @JsonKey(fromJson: parseDouble)  double jumlah,  ProdukModel? produk)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DetailMutasiStokModel() when $default != null:
return $default(_that.id,_that.produkId,_that.jumlah,_that.produk);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'produk_id', fromJson: parseInt)  int produkId, @JsonKey(fromJson: parseDouble)  double jumlah,  ProdukModel? produk)  $default,) {final _that = this;
switch (_that) {
case _DetailMutasiStokModel():
return $default(_that.id,_that.produkId,_that.jumlah,_that.produk);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'produk_id', fromJson: parseInt)  int produkId, @JsonKey(fromJson: parseDouble)  double jumlah,  ProdukModel? produk)?  $default,) {final _that = this;
switch (_that) {
case _DetailMutasiStokModel() when $default != null:
return $default(_that.id,_that.produkId,_that.jumlah,_that.produk);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DetailMutasiStokModel implements DetailMutasiStokModel {
  const _DetailMutasiStokModel({@JsonKey(fromJson: parseInt) required this.id, @JsonKey(name: 'produk_id', fromJson: parseInt) this.produkId = 0, @JsonKey(fromJson: parseDouble) this.jumlah = 0, this.produk});
  factory _DetailMutasiStokModel.fromJson(Map<String, dynamic> json) => _$DetailMutasiStokModelFromJson(json);

@override@JsonKey(fromJson: parseInt) final  int id;
@override@JsonKey(name: 'produk_id', fromJson: parseInt) final  int produkId;
@override@JsonKey(fromJson: parseDouble) final  double jumlah;
@override final  ProdukModel? produk;

/// Create a copy of DetailMutasiStokModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DetailMutasiStokModelCopyWith<_DetailMutasiStokModel> get copyWith => __$DetailMutasiStokModelCopyWithImpl<_DetailMutasiStokModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DetailMutasiStokModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DetailMutasiStokModel&&(identical(other.id, id) || other.id == id)&&(identical(other.produkId, produkId) || other.produkId == produkId)&&(identical(other.jumlah, jumlah) || other.jumlah == jumlah)&&(identical(other.produk, produk) || other.produk == produk));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,produkId,jumlah,produk);
}

@override
String toString() {
    return 'DetailMutasiStokModel(id: $id, produkId: $produkId, jumlah: $jumlah, produk: $produk)';
}


}

/// @nodoc
abstract mixin class _$DetailMutasiStokModelCopyWith<$Res> implements $DetailMutasiStokModelCopyWith<$Res> {
  factory _$DetailMutasiStokModelCopyWith(_DetailMutasiStokModel value, $Res Function(_DetailMutasiStokModel) _then) = __$DetailMutasiStokModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: parseInt) int id,@JsonKey(name: 'produk_id', fromJson: parseInt) int produkId,@JsonKey(fromJson: parseDouble) double jumlah, ProdukModel? produk
});


@override $ProdukModelCopyWith<$Res>? get produk;

}
/// @nodoc
class __$DetailMutasiStokModelCopyWithImpl<$Res>
    implements _$DetailMutasiStokModelCopyWith<$Res> {
  __$DetailMutasiStokModelCopyWithImpl(this._self, this._then);

  final _DetailMutasiStokModel _self;
  final $Res Function(_DetailMutasiStokModel) _then;

/// Create a copy of DetailMutasiStokModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? produkId = null,Object? jumlah = null,Object? produk = freezed,}) {
  return _then(_DetailMutasiStokModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,produkId: null == produkId ? _self.produkId : produkId // ignore: cast_nullable_to_non_nullable
as int,jumlah: null == jumlah ? _self.jumlah : jumlah // ignore: cast_nullable_to_non_nullable
as double,produk: freezed == produk ? _self.produk : produk // ignore: cast_nullable_to_non_nullable
as ProdukModel?,
  ));
}

/// Create a copy of DetailMutasiStokModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProdukModelCopyWith<$Res>? get produk {
    if (_self.produk == null) {
    return null;
  }

  return $ProdukModelCopyWith<$Res>(_self.produk!, (value) {
    return _then(_self.copyWith(produk: value));
  });
}
}


/// @nodoc
mixin _$MutasiStokModel {

@JsonKey(fromJson: parseInt) int get id;@JsonKey(name: 'nomor_mutasi') String get nomorMutasi;@JsonKey(name: 'dari_gudang_id', fromJson: parseNullableInt) int? get dariGudangId;@JsonKey(name: 'ke_cabang_id', fromJson: parseNullableInt) int? get keCabangId; String? get tanggal; String? get keterangan; String get status;@JsonKey(name: 'dari_gudang') LocationRefModel? get dariGudang;@JsonKey(name: 'ke_cabang') LocationRefModel? get keCabang; KendaraanModel? get kendaraan; List<DetailMutasiStokModel> get details;
/// Create a copy of MutasiStokModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MutasiStokModelCopyWith<MutasiStokModel> get copyWith => _$MutasiStokModelCopyWithImpl<MutasiStokModel>(this as MutasiStokModel, _$identity);

  /// Serializes this MutasiStokModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MutasiStokModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MutasiStokModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nomorMutasi, _this.nomorMutasi) || other.nomorMutasi == _this.nomorMutasi)&&(identical(other.dariGudangId, _this.dariGudangId) || other.dariGudangId == _this.dariGudangId)&&(identical(other.keCabangId, _this.keCabangId) || other.keCabangId == _this.keCabangId)&&(identical(other.tanggal, _this.tanggal) || other.tanggal == _this.tanggal)&&(identical(other.keterangan, _this.keterangan) || other.keterangan == _this.keterangan)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.dariGudang, _this.dariGudang) || other.dariGudang == _this.dariGudang)&&(identical(other.keCabang, _this.keCabang) || other.keCabang == _this.keCabang)&&(identical(other.kendaraan, _this.kendaraan) || other.kendaraan == _this.kendaraan)&&const DeepCollectionEquality().equals(other.details, _this.details));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MutasiStokModel;
  return Object.hash(runtimeType,_this.id,_this.nomorMutasi,_this.dariGudangId,_this.keCabangId,_this.tanggal,_this.keterangan,_this.status,_this.dariGudang,_this.keCabang,_this.kendaraan,const DeepCollectionEquality().hash(_this.details));
}

@override
String toString() {
  final _this = this as MutasiStokModel;
  return 'MutasiStokModel(id: ${_this.id}, nomorMutasi: ${_this.nomorMutasi}, dariGudangId: ${_this.dariGudangId}, keCabangId: ${_this.keCabangId}, tanggal: ${_this.tanggal}, keterangan: ${_this.keterangan}, status: ${_this.status}, dariGudang: ${_this.dariGudang}, keCabang: ${_this.keCabang}, kendaraan: ${_this.kendaraan}, details: ${_this.details})';
}


}

/// @nodoc
abstract mixin class $MutasiStokModelCopyWith<$Res>  {
  factory $MutasiStokModelCopyWith(MutasiStokModel value, $Res Function(MutasiStokModel) _then) = _$MutasiStokModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: parseInt) int id,@JsonKey(name: 'nomor_mutasi') String nomorMutasi,@JsonKey(name: 'dari_gudang_id', fromJson: parseNullableInt) int? dariGudangId,@JsonKey(name: 'ke_cabang_id', fromJson: parseNullableInt) int? keCabangId, String? tanggal, String? keterangan, String status,@JsonKey(name: 'dari_gudang') LocationRefModel? dariGudang,@JsonKey(name: 'ke_cabang') LocationRefModel? keCabang, KendaraanModel? kendaraan, List<DetailMutasiStokModel> details
});


$LocationRefModelCopyWith<$Res>? get dariGudang;$LocationRefModelCopyWith<$Res>? get keCabang;$KendaraanModelCopyWith<$Res>? get kendaraan;

}
/// @nodoc
class _$MutasiStokModelCopyWithImpl<$Res>
    implements $MutasiStokModelCopyWith<$Res> {
  _$MutasiStokModelCopyWithImpl(this._self, this._then);

  final MutasiStokModel _self;
  final $Res Function(MutasiStokModel) _then;

/// Create a copy of MutasiStokModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nomorMutasi = null,Object? dariGudangId = freezed,Object? keCabangId = freezed,Object? tanggal = freezed,Object? keterangan = freezed,Object? status = null,Object? dariGudang = freezed,Object? keCabang = freezed,Object? kendaraan = freezed,Object? details = null,}) {
  return _then(MutasiStokModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nomorMutasi: null == nomorMutasi ? _self.nomorMutasi : nomorMutasi // ignore: cast_nullable_to_non_nullable
as String,dariGudangId: freezed == dariGudangId ? _self.dariGudangId : dariGudangId // ignore: cast_nullable_to_non_nullable
as int?,keCabangId: freezed == keCabangId ? _self.keCabangId : keCabangId // ignore: cast_nullable_to_non_nullable
as int?,tanggal: freezed == tanggal ? _self.tanggal : tanggal // ignore: cast_nullable_to_non_nullable
as String?,keterangan: freezed == keterangan ? _self.keterangan : keterangan // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,dariGudang: freezed == dariGudang ? _self.dariGudang : dariGudang // ignore: cast_nullable_to_non_nullable
as LocationRefModel?,keCabang: freezed == keCabang ? _self.keCabang : keCabang // ignore: cast_nullable_to_non_nullable
as LocationRefModel?,kendaraan: freezed == kendaraan ? _self.kendaraan : kendaraan // ignore: cast_nullable_to_non_nullable
as KendaraanModel?,details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as List<DetailMutasiStokModel>,
  ));
}
/// Create a copy of MutasiStokModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocationRefModelCopyWith<$Res>? get dariGudang {
    if (_self.dariGudang == null) {
    return null;
  }

  return $LocationRefModelCopyWith<$Res>(_self.dariGudang!, (value) {
    return _then(_self.copyWith(dariGudang: value));
  });
}/// Create a copy of MutasiStokModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocationRefModelCopyWith<$Res>? get keCabang {
    if (_self.keCabang == null) {
    return null;
  }

  return $LocationRefModelCopyWith<$Res>(_self.keCabang!, (value) {
    return _then(_self.copyWith(keCabang: value));
  });
}/// Create a copy of MutasiStokModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$KendaraanModelCopyWith<$Res>? get kendaraan {
    if (_self.kendaraan == null) {
    return null;
  }

  return $KendaraanModelCopyWith<$Res>(_self.kendaraan!, (value) {
    return _then(_self.copyWith(kendaraan: value));
  });
}
}


/// Adds pattern-matching-related methods to [MutasiStokModel].
extension MutasiStokModelPatterns on MutasiStokModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MutasiStokModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MutasiStokModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MutasiStokModel value)  $default,){
final _that = this;
switch (_that) {
case _MutasiStokModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MutasiStokModel value)?  $default,){
final _that = this;
switch (_that) {
case _MutasiStokModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'nomor_mutasi')  String nomorMutasi, @JsonKey(name: 'dari_gudang_id', fromJson: parseNullableInt)  int? dariGudangId, @JsonKey(name: 'ke_cabang_id', fromJson: parseNullableInt)  int? keCabangId,  String? tanggal,  String? keterangan,  String status, @JsonKey(name: 'dari_gudang')  LocationRefModel? dariGudang, @JsonKey(name: 'ke_cabang')  LocationRefModel? keCabang,  KendaraanModel? kendaraan,  List<DetailMutasiStokModel> details)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MutasiStokModel() when $default != null:
return $default(_that.id,_that.nomorMutasi,_that.dariGudangId,_that.keCabangId,_that.tanggal,_that.keterangan,_that.status,_that.dariGudang,_that.keCabang,_that.kendaraan,_that.details);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'nomor_mutasi')  String nomorMutasi, @JsonKey(name: 'dari_gudang_id', fromJson: parseNullableInt)  int? dariGudangId, @JsonKey(name: 'ke_cabang_id', fromJson: parseNullableInt)  int? keCabangId,  String? tanggal,  String? keterangan,  String status, @JsonKey(name: 'dari_gudang')  LocationRefModel? dariGudang, @JsonKey(name: 'ke_cabang')  LocationRefModel? keCabang,  KendaraanModel? kendaraan,  List<DetailMutasiStokModel> details)  $default,) {final _that = this;
switch (_that) {
case _MutasiStokModel():
return $default(_that.id,_that.nomorMutasi,_that.dariGudangId,_that.keCabangId,_that.tanggal,_that.keterangan,_that.status,_that.dariGudang,_that.keCabang,_that.kendaraan,_that.details);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'nomor_mutasi')  String nomorMutasi, @JsonKey(name: 'dari_gudang_id', fromJson: parseNullableInt)  int? dariGudangId, @JsonKey(name: 'ke_cabang_id', fromJson: parseNullableInt)  int? keCabangId,  String? tanggal,  String? keterangan,  String status, @JsonKey(name: 'dari_gudang')  LocationRefModel? dariGudang, @JsonKey(name: 'ke_cabang')  LocationRefModel? keCabang,  KendaraanModel? kendaraan,  List<DetailMutasiStokModel> details)?  $default,) {final _that = this;
switch (_that) {
case _MutasiStokModel() when $default != null:
return $default(_that.id,_that.nomorMutasi,_that.dariGudangId,_that.keCabangId,_that.tanggal,_that.keterangan,_that.status,_that.dariGudang,_that.keCabang,_that.kendaraan,_that.details);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MutasiStokModel implements MutasiStokModel {
  const _MutasiStokModel({@JsonKey(fromJson: parseInt) required this.id, @JsonKey(name: 'nomor_mutasi') required this.nomorMutasi, @JsonKey(name: 'dari_gudang_id', fromJson: parseNullableInt) this.dariGudangId, @JsonKey(name: 'ke_cabang_id', fromJson: parseNullableInt) this.keCabangId, this.tanggal, this.keterangan, this.status = 'dikirim', @JsonKey(name: 'dari_gudang') this.dariGudang, @JsonKey(name: 'ke_cabang') this.keCabang, this.kendaraan,  List<DetailMutasiStokModel> details = const []}): _details = details;
  factory _MutasiStokModel.fromJson(Map<String, dynamic> json) => _$MutasiStokModelFromJson(json);

@override@JsonKey(fromJson: parseInt) final  int id;
@override@JsonKey(name: 'nomor_mutasi') final  String nomorMutasi;
@override@JsonKey(name: 'dari_gudang_id', fromJson: parseNullableInt) final  int? dariGudangId;
@override@JsonKey(name: 'ke_cabang_id', fromJson: parseNullableInt) final  int? keCabangId;
@override final  String? tanggal;
@override final  String? keterangan;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'dari_gudang') final  LocationRefModel? dariGudang;
@override@JsonKey(name: 'ke_cabang') final  LocationRefModel? keCabang;
@override final  KendaraanModel? kendaraan;
 final  List<DetailMutasiStokModel> _details;
@override@JsonKey() List<DetailMutasiStokModel> get details {
  if (_details is EqualUnmodifiableListView) return _details;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_details);
}


/// Create a copy of MutasiStokModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MutasiStokModelCopyWith<_MutasiStokModel> get copyWith => __$MutasiStokModelCopyWithImpl<_MutasiStokModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MutasiStokModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MutasiStokModel&&(identical(other.id, id) || other.id == id)&&(identical(other.nomorMutasi, nomorMutasi) || other.nomorMutasi == nomorMutasi)&&(identical(other.dariGudangId, dariGudangId) || other.dariGudangId == dariGudangId)&&(identical(other.keCabangId, keCabangId) || other.keCabangId == keCabangId)&&(identical(other.tanggal, tanggal) || other.tanggal == tanggal)&&(identical(other.keterangan, keterangan) || other.keterangan == keterangan)&&(identical(other.status, status) || other.status == status)&&(identical(other.dariGudang, dariGudang) || other.dariGudang == dariGudang)&&(identical(other.keCabang, keCabang) || other.keCabang == keCabang)&&(identical(other.kendaraan, kendaraan) || other.kendaraan == kendaraan)&&const DeepCollectionEquality().equals(other.details, _details));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nomorMutasi,dariGudangId,keCabangId,tanggal,keterangan,status,dariGudang,keCabang,kendaraan,const DeepCollectionEquality().hash(_details));
}

@override
String toString() {
    return 'MutasiStokModel(id: $id, nomorMutasi: $nomorMutasi, dariGudangId: $dariGudangId, keCabangId: $keCabangId, tanggal: $tanggal, keterangan: $keterangan, status: $status, dariGudang: $dariGudang, keCabang: $keCabang, kendaraan: $kendaraan, details: $details)';
}


}

/// @nodoc
abstract mixin class _$MutasiStokModelCopyWith<$Res> implements $MutasiStokModelCopyWith<$Res> {
  factory _$MutasiStokModelCopyWith(_MutasiStokModel value, $Res Function(_MutasiStokModel) _then) = __$MutasiStokModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: parseInt) int id,@JsonKey(name: 'nomor_mutasi') String nomorMutasi,@JsonKey(name: 'dari_gudang_id', fromJson: parseNullableInt) int? dariGudangId,@JsonKey(name: 'ke_cabang_id', fromJson: parseNullableInt) int? keCabangId, String? tanggal, String? keterangan, String status,@JsonKey(name: 'dari_gudang') LocationRefModel? dariGudang,@JsonKey(name: 'ke_cabang') LocationRefModel? keCabang, KendaraanModel? kendaraan, List<DetailMutasiStokModel> details
});


@override $LocationRefModelCopyWith<$Res>? get dariGudang;@override $LocationRefModelCopyWith<$Res>? get keCabang;@override $KendaraanModelCopyWith<$Res>? get kendaraan;

}
/// @nodoc
class __$MutasiStokModelCopyWithImpl<$Res>
    implements _$MutasiStokModelCopyWith<$Res> {
  __$MutasiStokModelCopyWithImpl(this._self, this._then);

  final _MutasiStokModel _self;
  final $Res Function(_MutasiStokModel) _then;

/// Create a copy of MutasiStokModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nomorMutasi = null,Object? dariGudangId = freezed,Object? keCabangId = freezed,Object? tanggal = freezed,Object? keterangan = freezed,Object? status = null,Object? dariGudang = freezed,Object? keCabang = freezed,Object? kendaraan = freezed,Object? details = null,}) {
  return _then(_MutasiStokModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nomorMutasi: null == nomorMutasi ? _self.nomorMutasi : nomorMutasi // ignore: cast_nullable_to_non_nullable
as String,dariGudangId: freezed == dariGudangId ? _self.dariGudangId : dariGudangId // ignore: cast_nullable_to_non_nullable
as int?,keCabangId: freezed == keCabangId ? _self.keCabangId : keCabangId // ignore: cast_nullable_to_non_nullable
as int?,tanggal: freezed == tanggal ? _self.tanggal : tanggal // ignore: cast_nullable_to_non_nullable
as String?,keterangan: freezed == keterangan ? _self.keterangan : keterangan // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,dariGudang: freezed == dariGudang ? _self.dariGudang : dariGudang // ignore: cast_nullable_to_non_nullable
as LocationRefModel?,keCabang: freezed == keCabang ? _self.keCabang : keCabang // ignore: cast_nullable_to_non_nullable
as LocationRefModel?,kendaraan: freezed == kendaraan ? _self.kendaraan : kendaraan // ignore: cast_nullable_to_non_nullable
as KendaraanModel?,details: null == details ? _self._details : details // ignore: cast_nullable_to_non_nullable
as List<DetailMutasiStokModel>,
  ));
}

/// Create a copy of MutasiStokModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocationRefModelCopyWith<$Res>? get dariGudang {
    if (_self.dariGudang == null) {
    return null;
  }

  return $LocationRefModelCopyWith<$Res>(_self.dariGudang!, (value) {
    return _then(_self.copyWith(dariGudang: value));
  });
}/// Create a copy of MutasiStokModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocationRefModelCopyWith<$Res>? get keCabang {
    if (_self.keCabang == null) {
    return null;
  }

  return $LocationRefModelCopyWith<$Res>(_self.keCabang!, (value) {
    return _then(_self.copyWith(keCabang: value));
  });
}/// Create a copy of MutasiStokModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$KendaraanModelCopyWith<$Res>? get kendaraan {
    if (_self.kendaraan == null) {
    return null;
  }

  return $KendaraanModelCopyWith<$Res>(_self.kendaraan!, (value) {
    return _then(_self.copyWith(kendaraan: value));
  });
}
}


/// @nodoc
mixin _$StokOpnameModel {

@JsonKey(fromJson: parseInt) int get id;@JsonKey(name: 'cabang_id', fromJson: parseNullableInt) int? get cabangId;@JsonKey(name: 'gudang_id', fromJson: parseNullableInt) int? get gudangId;@JsonKey(name: 'produk_id', fromJson: parseInt) int get produkId;@JsonKey(name: 'stok_sistem', fromJson: parseDouble) double get stokSistem;@JsonKey(name: 'stok_fisik', fromJson: parseDouble) double get stokFisik;@JsonKey(fromJson: parseDouble) double get selisih; String? get tanggal; String? get keterangan; LocationRefModel? get cabang; LocationRefModel? get gudang; ProdukModel? get produk; DriverRefModel? get user;
/// Create a copy of StokOpnameModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StokOpnameModelCopyWith<StokOpnameModel> get copyWith => _$StokOpnameModelCopyWithImpl<StokOpnameModel>(this as StokOpnameModel, _$identity);

  /// Serializes this StokOpnameModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StokOpnameModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StokOpnameModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.cabangId, _this.cabangId) || other.cabangId == _this.cabangId)&&(identical(other.gudangId, _this.gudangId) || other.gudangId == _this.gudangId)&&(identical(other.produkId, _this.produkId) || other.produkId == _this.produkId)&&(identical(other.stokSistem, _this.stokSistem) || other.stokSistem == _this.stokSistem)&&(identical(other.stokFisik, _this.stokFisik) || other.stokFisik == _this.stokFisik)&&(identical(other.selisih, _this.selisih) || other.selisih == _this.selisih)&&(identical(other.tanggal, _this.tanggal) || other.tanggal == _this.tanggal)&&(identical(other.keterangan, _this.keterangan) || other.keterangan == _this.keterangan)&&(identical(other.cabang, _this.cabang) || other.cabang == _this.cabang)&&(identical(other.gudang, _this.gudang) || other.gudang == _this.gudang)&&(identical(other.produk, _this.produk) || other.produk == _this.produk)&&(identical(other.user, _this.user) || other.user == _this.user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StokOpnameModel;
  return Object.hash(runtimeType,_this.id,_this.cabangId,_this.gudangId,_this.produkId,_this.stokSistem,_this.stokFisik,_this.selisih,_this.tanggal,_this.keterangan,_this.cabang,_this.gudang,_this.produk,_this.user);
}

@override
String toString() {
  final _this = this as StokOpnameModel;
  return 'StokOpnameModel(id: ${_this.id}, cabangId: ${_this.cabangId}, gudangId: ${_this.gudangId}, produkId: ${_this.produkId}, stokSistem: ${_this.stokSistem}, stokFisik: ${_this.stokFisik}, selisih: ${_this.selisih}, tanggal: ${_this.tanggal}, keterangan: ${_this.keterangan}, cabang: ${_this.cabang}, gudang: ${_this.gudang}, produk: ${_this.produk}, user: ${_this.user})';
}


}

/// @nodoc
abstract mixin class $StokOpnameModelCopyWith<$Res>  {
  factory $StokOpnameModelCopyWith(StokOpnameModel value, $Res Function(StokOpnameModel) _then) = _$StokOpnameModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: parseInt) int id,@JsonKey(name: 'cabang_id', fromJson: parseNullableInt) int? cabangId,@JsonKey(name: 'gudang_id', fromJson: parseNullableInt) int? gudangId,@JsonKey(name: 'produk_id', fromJson: parseInt) int produkId,@JsonKey(name: 'stok_sistem', fromJson: parseDouble) double stokSistem,@JsonKey(name: 'stok_fisik', fromJson: parseDouble) double stokFisik,@JsonKey(fromJson: parseDouble) double selisih, String? tanggal, String? keterangan, LocationRefModel? cabang, LocationRefModel? gudang, ProdukModel? produk, DriverRefModel? user
});


$LocationRefModelCopyWith<$Res>? get cabang;$LocationRefModelCopyWith<$Res>? get gudang;$ProdukModelCopyWith<$Res>? get produk;$DriverRefModelCopyWith<$Res>? get user;

}
/// @nodoc
class _$StokOpnameModelCopyWithImpl<$Res>
    implements $StokOpnameModelCopyWith<$Res> {
  _$StokOpnameModelCopyWithImpl(this._self, this._then);

  final StokOpnameModel _self;
  final $Res Function(StokOpnameModel) _then;

/// Create a copy of StokOpnameModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? cabangId = freezed,Object? gudangId = freezed,Object? produkId = null,Object? stokSistem = null,Object? stokFisik = null,Object? selisih = null,Object? tanggal = freezed,Object? keterangan = freezed,Object? cabang = freezed,Object? gudang = freezed,Object? produk = freezed,Object? user = freezed,}) {
  return _then(StokOpnameModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,cabangId: freezed == cabangId ? _self.cabangId : cabangId // ignore: cast_nullable_to_non_nullable
as int?,gudangId: freezed == gudangId ? _self.gudangId : gudangId // ignore: cast_nullable_to_non_nullable
as int?,produkId: null == produkId ? _self.produkId : produkId // ignore: cast_nullable_to_non_nullable
as int,stokSistem: null == stokSistem ? _self.stokSistem : stokSistem // ignore: cast_nullable_to_non_nullable
as double,stokFisik: null == stokFisik ? _self.stokFisik : stokFisik // ignore: cast_nullable_to_non_nullable
as double,selisih: null == selisih ? _self.selisih : selisih // ignore: cast_nullable_to_non_nullable
as double,tanggal: freezed == tanggal ? _self.tanggal : tanggal // ignore: cast_nullable_to_non_nullable
as String?,keterangan: freezed == keterangan ? _self.keterangan : keterangan // ignore: cast_nullable_to_non_nullable
as String?,cabang: freezed == cabang ? _self.cabang : cabang // ignore: cast_nullable_to_non_nullable
as LocationRefModel?,gudang: freezed == gudang ? _self.gudang : gudang // ignore: cast_nullable_to_non_nullable
as LocationRefModel?,produk: freezed == produk ? _self.produk : produk // ignore: cast_nullable_to_non_nullable
as ProdukModel?,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as DriverRefModel?,
  ));
}
/// Create a copy of StokOpnameModel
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
}/// Create a copy of StokOpnameModel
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
}/// Create a copy of StokOpnameModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProdukModelCopyWith<$Res>? get produk {
    if (_self.produk == null) {
    return null;
  }

  return $ProdukModelCopyWith<$Res>(_self.produk!, (value) {
    return _then(_self.copyWith(produk: value));
  });
}/// Create a copy of StokOpnameModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DriverRefModelCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $DriverRefModelCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [StokOpnameModel].
extension StokOpnameModelPatterns on StokOpnameModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StokOpnameModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StokOpnameModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StokOpnameModel value)  $default,){
final _that = this;
switch (_that) {
case _StokOpnameModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StokOpnameModel value)?  $default,){
final _that = this;
switch (_that) {
case _StokOpnameModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'cabang_id', fromJson: parseNullableInt)  int? cabangId, @JsonKey(name: 'gudang_id', fromJson: parseNullableInt)  int? gudangId, @JsonKey(name: 'produk_id', fromJson: parseInt)  int produkId, @JsonKey(name: 'stok_sistem', fromJson: parseDouble)  double stokSistem, @JsonKey(name: 'stok_fisik', fromJson: parseDouble)  double stokFisik, @JsonKey(fromJson: parseDouble)  double selisih,  String? tanggal,  String? keterangan,  LocationRefModel? cabang,  LocationRefModel? gudang,  ProdukModel? produk,  DriverRefModel? user)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StokOpnameModel() when $default != null:
return $default(_that.id,_that.cabangId,_that.gudangId,_that.produkId,_that.stokSistem,_that.stokFisik,_that.selisih,_that.tanggal,_that.keterangan,_that.cabang,_that.gudang,_that.produk,_that.user);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'cabang_id', fromJson: parseNullableInt)  int? cabangId, @JsonKey(name: 'gudang_id', fromJson: parseNullableInt)  int? gudangId, @JsonKey(name: 'produk_id', fromJson: parseInt)  int produkId, @JsonKey(name: 'stok_sistem', fromJson: parseDouble)  double stokSistem, @JsonKey(name: 'stok_fisik', fromJson: parseDouble)  double stokFisik, @JsonKey(fromJson: parseDouble)  double selisih,  String? tanggal,  String? keterangan,  LocationRefModel? cabang,  LocationRefModel? gudang,  ProdukModel? produk,  DriverRefModel? user)  $default,) {final _that = this;
switch (_that) {
case _StokOpnameModel():
return $default(_that.id,_that.cabangId,_that.gudangId,_that.produkId,_that.stokSistem,_that.stokFisik,_that.selisih,_that.tanggal,_that.keterangan,_that.cabang,_that.gudang,_that.produk,_that.user);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'cabang_id', fromJson: parseNullableInt)  int? cabangId, @JsonKey(name: 'gudang_id', fromJson: parseNullableInt)  int? gudangId, @JsonKey(name: 'produk_id', fromJson: parseInt)  int produkId, @JsonKey(name: 'stok_sistem', fromJson: parseDouble)  double stokSistem, @JsonKey(name: 'stok_fisik', fromJson: parseDouble)  double stokFisik, @JsonKey(fromJson: parseDouble)  double selisih,  String? tanggal,  String? keterangan,  LocationRefModel? cabang,  LocationRefModel? gudang,  ProdukModel? produk,  DriverRefModel? user)?  $default,) {final _that = this;
switch (_that) {
case _StokOpnameModel() when $default != null:
return $default(_that.id,_that.cabangId,_that.gudangId,_that.produkId,_that.stokSistem,_that.stokFisik,_that.selisih,_that.tanggal,_that.keterangan,_that.cabang,_that.gudang,_that.produk,_that.user);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StokOpnameModel implements StokOpnameModel {
  const _StokOpnameModel({@JsonKey(fromJson: parseInt) required this.id, @JsonKey(name: 'cabang_id', fromJson: parseNullableInt) this.cabangId, @JsonKey(name: 'gudang_id', fromJson: parseNullableInt) this.gudangId, @JsonKey(name: 'produk_id', fromJson: parseInt) this.produkId = 0, @JsonKey(name: 'stok_sistem', fromJson: parseDouble) this.stokSistem = 0, @JsonKey(name: 'stok_fisik', fromJson: parseDouble) this.stokFisik = 0, @JsonKey(fromJson: parseDouble) this.selisih = 0, this.tanggal, this.keterangan, this.cabang, this.gudang, this.produk, this.user});
  factory _StokOpnameModel.fromJson(Map<String, dynamic> json) => _$StokOpnameModelFromJson(json);

@override@JsonKey(fromJson: parseInt) final  int id;
@override@JsonKey(name: 'cabang_id', fromJson: parseNullableInt) final  int? cabangId;
@override@JsonKey(name: 'gudang_id', fromJson: parseNullableInt) final  int? gudangId;
@override@JsonKey(name: 'produk_id', fromJson: parseInt) final  int produkId;
@override@JsonKey(name: 'stok_sistem', fromJson: parseDouble) final  double stokSistem;
@override@JsonKey(name: 'stok_fisik', fromJson: parseDouble) final  double stokFisik;
@override@JsonKey(fromJson: parseDouble) final  double selisih;
@override final  String? tanggal;
@override final  String? keterangan;
@override final  LocationRefModel? cabang;
@override final  LocationRefModel? gudang;
@override final  ProdukModel? produk;
@override final  DriverRefModel? user;

/// Create a copy of StokOpnameModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StokOpnameModelCopyWith<_StokOpnameModel> get copyWith => __$StokOpnameModelCopyWithImpl<_StokOpnameModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StokOpnameModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StokOpnameModel&&(identical(other.id, id) || other.id == id)&&(identical(other.cabangId, cabangId) || other.cabangId == cabangId)&&(identical(other.gudangId, gudangId) || other.gudangId == gudangId)&&(identical(other.produkId, produkId) || other.produkId == produkId)&&(identical(other.stokSistem, stokSistem) || other.stokSistem == stokSistem)&&(identical(other.stokFisik, stokFisik) || other.stokFisik == stokFisik)&&(identical(other.selisih, selisih) || other.selisih == selisih)&&(identical(other.tanggal, tanggal) || other.tanggal == tanggal)&&(identical(other.keterangan, keterangan) || other.keterangan == keterangan)&&(identical(other.cabang, cabang) || other.cabang == cabang)&&(identical(other.gudang, gudang) || other.gudang == gudang)&&(identical(other.produk, produk) || other.produk == produk)&&(identical(other.user, user) || other.user == user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,cabangId,gudangId,produkId,stokSistem,stokFisik,selisih,tanggal,keterangan,cabang,gudang,produk,user);
}

@override
String toString() {
    return 'StokOpnameModel(id: $id, cabangId: $cabangId, gudangId: $gudangId, produkId: $produkId, stokSistem: $stokSistem, stokFisik: $stokFisik, selisih: $selisih, tanggal: $tanggal, keterangan: $keterangan, cabang: $cabang, gudang: $gudang, produk: $produk, user: $user)';
}


}

/// @nodoc
abstract mixin class _$StokOpnameModelCopyWith<$Res> implements $StokOpnameModelCopyWith<$Res> {
  factory _$StokOpnameModelCopyWith(_StokOpnameModel value, $Res Function(_StokOpnameModel) _then) = __$StokOpnameModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: parseInt) int id,@JsonKey(name: 'cabang_id', fromJson: parseNullableInt) int? cabangId,@JsonKey(name: 'gudang_id', fromJson: parseNullableInt) int? gudangId,@JsonKey(name: 'produk_id', fromJson: parseInt) int produkId,@JsonKey(name: 'stok_sistem', fromJson: parseDouble) double stokSistem,@JsonKey(name: 'stok_fisik', fromJson: parseDouble) double stokFisik,@JsonKey(fromJson: parseDouble) double selisih, String? tanggal, String? keterangan, LocationRefModel? cabang, LocationRefModel? gudang, ProdukModel? produk, DriverRefModel? user
});


@override $LocationRefModelCopyWith<$Res>? get cabang;@override $LocationRefModelCopyWith<$Res>? get gudang;@override $ProdukModelCopyWith<$Res>? get produk;@override $DriverRefModelCopyWith<$Res>? get user;

}
/// @nodoc
class __$StokOpnameModelCopyWithImpl<$Res>
    implements _$StokOpnameModelCopyWith<$Res> {
  __$StokOpnameModelCopyWithImpl(this._self, this._then);

  final _StokOpnameModel _self;
  final $Res Function(_StokOpnameModel) _then;

/// Create a copy of StokOpnameModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? cabangId = freezed,Object? gudangId = freezed,Object? produkId = null,Object? stokSistem = null,Object? stokFisik = null,Object? selisih = null,Object? tanggal = freezed,Object? keterangan = freezed,Object? cabang = freezed,Object? gudang = freezed,Object? produk = freezed,Object? user = freezed,}) {
  return _then(_StokOpnameModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,cabangId: freezed == cabangId ? _self.cabangId : cabangId // ignore: cast_nullable_to_non_nullable
as int?,gudangId: freezed == gudangId ? _self.gudangId : gudangId // ignore: cast_nullable_to_non_nullable
as int?,produkId: null == produkId ? _self.produkId : produkId // ignore: cast_nullable_to_non_nullable
as int,stokSistem: null == stokSistem ? _self.stokSistem : stokSistem // ignore: cast_nullable_to_non_nullable
as double,stokFisik: null == stokFisik ? _self.stokFisik : stokFisik // ignore: cast_nullable_to_non_nullable
as double,selisih: null == selisih ? _self.selisih : selisih // ignore: cast_nullable_to_non_nullable
as double,tanggal: freezed == tanggal ? _self.tanggal : tanggal // ignore: cast_nullable_to_non_nullable
as String?,keterangan: freezed == keterangan ? _self.keterangan : keterangan // ignore: cast_nullable_to_non_nullable
as String?,cabang: freezed == cabang ? _self.cabang : cabang // ignore: cast_nullable_to_non_nullable
as LocationRefModel?,gudang: freezed == gudang ? _self.gudang : gudang // ignore: cast_nullable_to_non_nullable
as LocationRefModel?,produk: freezed == produk ? _self.produk : produk // ignore: cast_nullable_to_non_nullable
as ProdukModel?,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as DriverRefModel?,
  ));
}

/// Create a copy of StokOpnameModel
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
}/// Create a copy of StokOpnameModel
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
}/// Create a copy of StokOpnameModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProdukModelCopyWith<$Res>? get produk {
    if (_self.produk == null) {
    return null;
  }

  return $ProdukModelCopyWith<$Res>(_self.produk!, (value) {
    return _then(_self.copyWith(produk: value));
  });
}/// Create a copy of StokOpnameModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DriverRefModelCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $DriverRefModelCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// @nodoc
mixin _$BarangRusakExpiredModel {

@JsonKey(fromJson: parseInt) int get id;@JsonKey(name: 'kode_transaksi') String? get kodeTransaksi;@JsonKey(name: 'produk_id', fromJson: parseInt) int get produkId;@JsonKey(fromJson: parseDouble) double get jumlah; String get tipe; String? get tanggal;@JsonKey(name: 'kerugian_rp', fromJson: parseDouble) double get kerugianRp; String? get keterangan; ProdukModel? get produk; LocationRefModel? get cabang; LocationRefModel? get gudang;
/// Create a copy of BarangRusakExpiredModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BarangRusakExpiredModelCopyWith<BarangRusakExpiredModel> get copyWith => _$BarangRusakExpiredModelCopyWithImpl<BarangRusakExpiredModel>(this as BarangRusakExpiredModel, _$identity);

  /// Serializes this BarangRusakExpiredModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BarangRusakExpiredModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BarangRusakExpiredModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kodeTransaksi, _this.kodeTransaksi) || other.kodeTransaksi == _this.kodeTransaksi)&&(identical(other.produkId, _this.produkId) || other.produkId == _this.produkId)&&(identical(other.jumlah, _this.jumlah) || other.jumlah == _this.jumlah)&&(identical(other.tipe, _this.tipe) || other.tipe == _this.tipe)&&(identical(other.tanggal, _this.tanggal) || other.tanggal == _this.tanggal)&&(identical(other.kerugianRp, _this.kerugianRp) || other.kerugianRp == _this.kerugianRp)&&(identical(other.keterangan, _this.keterangan) || other.keterangan == _this.keterangan)&&(identical(other.produk, _this.produk) || other.produk == _this.produk)&&(identical(other.cabang, _this.cabang) || other.cabang == _this.cabang)&&(identical(other.gudang, _this.gudang) || other.gudang == _this.gudang));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BarangRusakExpiredModel;
  return Object.hash(runtimeType,_this.id,_this.kodeTransaksi,_this.produkId,_this.jumlah,_this.tipe,_this.tanggal,_this.kerugianRp,_this.keterangan,_this.produk,_this.cabang,_this.gudang);
}

@override
String toString() {
  final _this = this as BarangRusakExpiredModel;
  return 'BarangRusakExpiredModel(id: ${_this.id}, kodeTransaksi: ${_this.kodeTransaksi}, produkId: ${_this.produkId}, jumlah: ${_this.jumlah}, tipe: ${_this.tipe}, tanggal: ${_this.tanggal}, kerugianRp: ${_this.kerugianRp}, keterangan: ${_this.keterangan}, produk: ${_this.produk}, cabang: ${_this.cabang}, gudang: ${_this.gudang})';
}


}

/// @nodoc
abstract mixin class $BarangRusakExpiredModelCopyWith<$Res>  {
  factory $BarangRusakExpiredModelCopyWith(BarangRusakExpiredModel value, $Res Function(BarangRusakExpiredModel) _then) = _$BarangRusakExpiredModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: parseInt) int id,@JsonKey(name: 'kode_transaksi') String? kodeTransaksi,@JsonKey(name: 'produk_id', fromJson: parseInt) int produkId,@JsonKey(fromJson: parseDouble) double jumlah, String tipe, String? tanggal,@JsonKey(name: 'kerugian_rp', fromJson: parseDouble) double kerugianRp, String? keterangan, ProdukModel? produk, LocationRefModel? cabang, LocationRefModel? gudang
});


$ProdukModelCopyWith<$Res>? get produk;$LocationRefModelCopyWith<$Res>? get cabang;$LocationRefModelCopyWith<$Res>? get gudang;

}
/// @nodoc
class _$BarangRusakExpiredModelCopyWithImpl<$Res>
    implements $BarangRusakExpiredModelCopyWith<$Res> {
  _$BarangRusakExpiredModelCopyWithImpl(this._self, this._then);

  final BarangRusakExpiredModel _self;
  final $Res Function(BarangRusakExpiredModel) _then;

/// Create a copy of BarangRusakExpiredModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kodeTransaksi = freezed,Object? produkId = null,Object? jumlah = null,Object? tipe = null,Object? tanggal = freezed,Object? kerugianRp = null,Object? keterangan = freezed,Object? produk = freezed,Object? cabang = freezed,Object? gudang = freezed,}) {
  return _then(BarangRusakExpiredModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,kodeTransaksi: freezed == kodeTransaksi ? _self.kodeTransaksi : kodeTransaksi // ignore: cast_nullable_to_non_nullable
as String?,produkId: null == produkId ? _self.produkId : produkId // ignore: cast_nullable_to_non_nullable
as int,jumlah: null == jumlah ? _self.jumlah : jumlah // ignore: cast_nullable_to_non_nullable
as double,tipe: null == tipe ? _self.tipe : tipe // ignore: cast_nullable_to_non_nullable
as String,tanggal: freezed == tanggal ? _self.tanggal : tanggal // ignore: cast_nullable_to_non_nullable
as String?,kerugianRp: null == kerugianRp ? _self.kerugianRp : kerugianRp // ignore: cast_nullable_to_non_nullable
as double,keterangan: freezed == keterangan ? _self.keterangan : keterangan // ignore: cast_nullable_to_non_nullable
as String?,produk: freezed == produk ? _self.produk : produk // ignore: cast_nullable_to_non_nullable
as ProdukModel?,cabang: freezed == cabang ? _self.cabang : cabang // ignore: cast_nullable_to_non_nullable
as LocationRefModel?,gudang: freezed == gudang ? _self.gudang : gudang // ignore: cast_nullable_to_non_nullable
as LocationRefModel?,
  ));
}
/// Create a copy of BarangRusakExpiredModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProdukModelCopyWith<$Res>? get produk {
    if (_self.produk == null) {
    return null;
  }

  return $ProdukModelCopyWith<$Res>(_self.produk!, (value) {
    return _then(_self.copyWith(produk: value));
  });
}/// Create a copy of BarangRusakExpiredModel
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
}/// Create a copy of BarangRusakExpiredModel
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


/// Adds pattern-matching-related methods to [BarangRusakExpiredModel].
extension BarangRusakExpiredModelPatterns on BarangRusakExpiredModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BarangRusakExpiredModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BarangRusakExpiredModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BarangRusakExpiredModel value)  $default,){
final _that = this;
switch (_that) {
case _BarangRusakExpiredModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BarangRusakExpiredModel value)?  $default,){
final _that = this;
switch (_that) {
case _BarangRusakExpiredModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'kode_transaksi')  String? kodeTransaksi, @JsonKey(name: 'produk_id', fromJson: parseInt)  int produkId, @JsonKey(fromJson: parseDouble)  double jumlah,  String tipe,  String? tanggal, @JsonKey(name: 'kerugian_rp', fromJson: parseDouble)  double kerugianRp,  String? keterangan,  ProdukModel? produk,  LocationRefModel? cabang,  LocationRefModel? gudang)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BarangRusakExpiredModel() when $default != null:
return $default(_that.id,_that.kodeTransaksi,_that.produkId,_that.jumlah,_that.tipe,_that.tanggal,_that.kerugianRp,_that.keterangan,_that.produk,_that.cabang,_that.gudang);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'kode_transaksi')  String? kodeTransaksi, @JsonKey(name: 'produk_id', fromJson: parseInt)  int produkId, @JsonKey(fromJson: parseDouble)  double jumlah,  String tipe,  String? tanggal, @JsonKey(name: 'kerugian_rp', fromJson: parseDouble)  double kerugianRp,  String? keterangan,  ProdukModel? produk,  LocationRefModel? cabang,  LocationRefModel? gudang)  $default,) {final _that = this;
switch (_that) {
case _BarangRusakExpiredModel():
return $default(_that.id,_that.kodeTransaksi,_that.produkId,_that.jumlah,_that.tipe,_that.tanggal,_that.kerugianRp,_that.keterangan,_that.produk,_that.cabang,_that.gudang);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'kode_transaksi')  String? kodeTransaksi, @JsonKey(name: 'produk_id', fromJson: parseInt)  int produkId, @JsonKey(fromJson: parseDouble)  double jumlah,  String tipe,  String? tanggal, @JsonKey(name: 'kerugian_rp', fromJson: parseDouble)  double kerugianRp,  String? keterangan,  ProdukModel? produk,  LocationRefModel? cabang,  LocationRefModel? gudang)?  $default,) {final _that = this;
switch (_that) {
case _BarangRusakExpiredModel() when $default != null:
return $default(_that.id,_that.kodeTransaksi,_that.produkId,_that.jumlah,_that.tipe,_that.tanggal,_that.kerugianRp,_that.keterangan,_that.produk,_that.cabang,_that.gudang);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BarangRusakExpiredModel implements BarangRusakExpiredModel {
  const _BarangRusakExpiredModel({@JsonKey(fromJson: parseInt) required this.id, @JsonKey(name: 'kode_transaksi') this.kodeTransaksi, @JsonKey(name: 'produk_id', fromJson: parseInt) this.produkId = 0, @JsonKey(fromJson: parseDouble) this.jumlah = 0, this.tipe = 'rusak', this.tanggal, @JsonKey(name: 'kerugian_rp', fromJson: parseDouble) this.kerugianRp = 0, this.keterangan, this.produk, this.cabang, this.gudang});
  factory _BarangRusakExpiredModel.fromJson(Map<String, dynamic> json) => _$BarangRusakExpiredModelFromJson(json);

@override@JsonKey(fromJson: parseInt) final  int id;
@override@JsonKey(name: 'kode_transaksi') final  String? kodeTransaksi;
@override@JsonKey(name: 'produk_id', fromJson: parseInt) final  int produkId;
@override@JsonKey(fromJson: parseDouble) final  double jumlah;
@override@JsonKey() final  String tipe;
@override final  String? tanggal;
@override@JsonKey(name: 'kerugian_rp', fromJson: parseDouble) final  double kerugianRp;
@override final  String? keterangan;
@override final  ProdukModel? produk;
@override final  LocationRefModel? cabang;
@override final  LocationRefModel? gudang;

/// Create a copy of BarangRusakExpiredModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BarangRusakExpiredModelCopyWith<_BarangRusakExpiredModel> get copyWith => __$BarangRusakExpiredModelCopyWithImpl<_BarangRusakExpiredModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BarangRusakExpiredModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BarangRusakExpiredModel&&(identical(other.id, id) || other.id == id)&&(identical(other.kodeTransaksi, kodeTransaksi) || other.kodeTransaksi == kodeTransaksi)&&(identical(other.produkId, produkId) || other.produkId == produkId)&&(identical(other.jumlah, jumlah) || other.jumlah == jumlah)&&(identical(other.tipe, tipe) || other.tipe == tipe)&&(identical(other.tanggal, tanggal) || other.tanggal == tanggal)&&(identical(other.kerugianRp, kerugianRp) || other.kerugianRp == kerugianRp)&&(identical(other.keterangan, keterangan) || other.keterangan == keterangan)&&(identical(other.produk, produk) || other.produk == produk)&&(identical(other.cabang, cabang) || other.cabang == cabang)&&(identical(other.gudang, gudang) || other.gudang == gudang));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kodeTransaksi,produkId,jumlah,tipe,tanggal,kerugianRp,keterangan,produk,cabang,gudang);
}

@override
String toString() {
    return 'BarangRusakExpiredModel(id: $id, kodeTransaksi: $kodeTransaksi, produkId: $produkId, jumlah: $jumlah, tipe: $tipe, tanggal: $tanggal, kerugianRp: $kerugianRp, keterangan: $keterangan, produk: $produk, cabang: $cabang, gudang: $gudang)';
}


}

/// @nodoc
abstract mixin class _$BarangRusakExpiredModelCopyWith<$Res> implements $BarangRusakExpiredModelCopyWith<$Res> {
  factory _$BarangRusakExpiredModelCopyWith(_BarangRusakExpiredModel value, $Res Function(_BarangRusakExpiredModel) _then) = __$BarangRusakExpiredModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: parseInt) int id,@JsonKey(name: 'kode_transaksi') String? kodeTransaksi,@JsonKey(name: 'produk_id', fromJson: parseInt) int produkId,@JsonKey(fromJson: parseDouble) double jumlah, String tipe, String? tanggal,@JsonKey(name: 'kerugian_rp', fromJson: parseDouble) double kerugianRp, String? keterangan, ProdukModel? produk, LocationRefModel? cabang, LocationRefModel? gudang
});


@override $ProdukModelCopyWith<$Res>? get produk;@override $LocationRefModelCopyWith<$Res>? get cabang;@override $LocationRefModelCopyWith<$Res>? get gudang;

}
/// @nodoc
class __$BarangRusakExpiredModelCopyWithImpl<$Res>
    implements _$BarangRusakExpiredModelCopyWith<$Res> {
  __$BarangRusakExpiredModelCopyWithImpl(this._self, this._then);

  final _BarangRusakExpiredModel _self;
  final $Res Function(_BarangRusakExpiredModel) _then;

/// Create a copy of BarangRusakExpiredModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kodeTransaksi = freezed,Object? produkId = null,Object? jumlah = null,Object? tipe = null,Object? tanggal = freezed,Object? kerugianRp = null,Object? keterangan = freezed,Object? produk = freezed,Object? cabang = freezed,Object? gudang = freezed,}) {
  return _then(_BarangRusakExpiredModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,kodeTransaksi: freezed == kodeTransaksi ? _self.kodeTransaksi : kodeTransaksi // ignore: cast_nullable_to_non_nullable
as String?,produkId: null == produkId ? _self.produkId : produkId // ignore: cast_nullable_to_non_nullable
as int,jumlah: null == jumlah ? _self.jumlah : jumlah // ignore: cast_nullable_to_non_nullable
as double,tipe: null == tipe ? _self.tipe : tipe // ignore: cast_nullable_to_non_nullable
as String,tanggal: freezed == tanggal ? _self.tanggal : tanggal // ignore: cast_nullable_to_non_nullable
as String?,kerugianRp: null == kerugianRp ? _self.kerugianRp : kerugianRp // ignore: cast_nullable_to_non_nullable
as double,keterangan: freezed == keterangan ? _self.keterangan : keterangan // ignore: cast_nullable_to_non_nullable
as String?,produk: freezed == produk ? _self.produk : produk // ignore: cast_nullable_to_non_nullable
as ProdukModel?,cabang: freezed == cabang ? _self.cabang : cabang // ignore: cast_nullable_to_non_nullable
as LocationRefModel?,gudang: freezed == gudang ? _self.gudang : gudang // ignore: cast_nullable_to_non_nullable
as LocationRefModel?,
  ));
}

/// Create a copy of BarangRusakExpiredModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProdukModelCopyWith<$Res>? get produk {
    if (_self.produk == null) {
    return null;
  }

  return $ProdukModelCopyWith<$Res>(_self.produk!, (value) {
    return _then(_self.copyWith(produk: value));
  });
}/// Create a copy of BarangRusakExpiredModel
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
}/// Create a copy of BarangRusakExpiredModel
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
mixin _$DataKirimBarangModel {

 String get id; String? get jenis;@JsonKey(name: 'nomor_dokumen') String? get nomorDokumen;@JsonKey(name: 'driver_nama') String? get driverNama;@JsonKey(name: 'kendaraan_nopol') String? get kendaraanNopol; String? get asal; String? get tujuan;@JsonKey(name: 'alamat_tujuan') String? get alamatTujuan; String? get tanggal; String? get status; String? get catatan;@JsonKey(fromJson: parseStringList) List<String> get items;
/// Create a copy of DataKirimBarangModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DataKirimBarangModelCopyWith<DataKirimBarangModel> get copyWith => _$DataKirimBarangModelCopyWithImpl<DataKirimBarangModel>(this as DataKirimBarangModel, _$identity);

  /// Serializes this DataKirimBarangModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DataKirimBarangModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DataKirimBarangModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.jenis, _this.jenis) || other.jenis == _this.jenis)&&(identical(other.nomorDokumen, _this.nomorDokumen) || other.nomorDokumen == _this.nomorDokumen)&&(identical(other.driverNama, _this.driverNama) || other.driverNama == _this.driverNama)&&(identical(other.kendaraanNopol, _this.kendaraanNopol) || other.kendaraanNopol == _this.kendaraanNopol)&&(identical(other.asal, _this.asal) || other.asal == _this.asal)&&(identical(other.tujuan, _this.tujuan) || other.tujuan == _this.tujuan)&&(identical(other.alamatTujuan, _this.alamatTujuan) || other.alamatTujuan == _this.alamatTujuan)&&(identical(other.tanggal, _this.tanggal) || other.tanggal == _this.tanggal)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.catatan, _this.catatan) || other.catatan == _this.catatan)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DataKirimBarangModel;
  return Object.hash(runtimeType,_this.id,_this.jenis,_this.nomorDokumen,_this.driverNama,_this.kendaraanNopol,_this.asal,_this.tujuan,_this.alamatTujuan,_this.tanggal,_this.status,_this.catatan,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as DataKirimBarangModel;
  return 'DataKirimBarangModel(id: ${_this.id}, jenis: ${_this.jenis}, nomorDokumen: ${_this.nomorDokumen}, driverNama: ${_this.driverNama}, kendaraanNopol: ${_this.kendaraanNopol}, asal: ${_this.asal}, tujuan: ${_this.tujuan}, alamatTujuan: ${_this.alamatTujuan}, tanggal: ${_this.tanggal}, status: ${_this.status}, catatan: ${_this.catatan}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $DataKirimBarangModelCopyWith<$Res>  {
  factory $DataKirimBarangModelCopyWith(DataKirimBarangModel value, $Res Function(DataKirimBarangModel) _then) = _$DataKirimBarangModelCopyWithImpl;
@useResult
$Res call({
 String id, String? jenis,@JsonKey(name: 'nomor_dokumen') String? nomorDokumen,@JsonKey(name: 'driver_nama') String? driverNama,@JsonKey(name: 'kendaraan_nopol') String? kendaraanNopol, String? asal, String? tujuan,@JsonKey(name: 'alamat_tujuan') String? alamatTujuan, String? tanggal, String? status, String? catatan,@JsonKey(fromJson: parseStringList) List<String> items
});




}
/// @nodoc
class _$DataKirimBarangModelCopyWithImpl<$Res>
    implements $DataKirimBarangModelCopyWith<$Res> {
  _$DataKirimBarangModelCopyWithImpl(this._self, this._then);

  final DataKirimBarangModel _self;
  final $Res Function(DataKirimBarangModel) _then;

/// Create a copy of DataKirimBarangModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? jenis = freezed,Object? nomorDokumen = freezed,Object? driverNama = freezed,Object? kendaraanNopol = freezed,Object? asal = freezed,Object? tujuan = freezed,Object? alamatTujuan = freezed,Object? tanggal = freezed,Object? status = freezed,Object? catatan = freezed,Object? items = null,}) {
  return _then(DataKirimBarangModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,jenis: freezed == jenis ? _self.jenis : jenis // ignore: cast_nullable_to_non_nullable
as String?,nomorDokumen: freezed == nomorDokumen ? _self.nomorDokumen : nomorDokumen // ignore: cast_nullable_to_non_nullable
as String?,driverNama: freezed == driverNama ? _self.driverNama : driverNama // ignore: cast_nullable_to_non_nullable
as String?,kendaraanNopol: freezed == kendaraanNopol ? _self.kendaraanNopol : kendaraanNopol // ignore: cast_nullable_to_non_nullable
as String?,asal: freezed == asal ? _self.asal : asal // ignore: cast_nullable_to_non_nullable
as String?,tujuan: freezed == tujuan ? _self.tujuan : tujuan // ignore: cast_nullable_to_non_nullable
as String?,alamatTujuan: freezed == alamatTujuan ? _self.alamatTujuan : alamatTujuan // ignore: cast_nullable_to_non_nullable
as String?,tanggal: freezed == tanggal ? _self.tanggal : tanggal // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,catatan: freezed == catatan ? _self.catatan : catatan // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [DataKirimBarangModel].
extension DataKirimBarangModelPatterns on DataKirimBarangModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DataKirimBarangModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DataKirimBarangModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DataKirimBarangModel value)  $default,){
final _that = this;
switch (_that) {
case _DataKirimBarangModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DataKirimBarangModel value)?  $default,){
final _that = this;
switch (_that) {
case _DataKirimBarangModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? jenis, @JsonKey(name: 'nomor_dokumen')  String? nomorDokumen, @JsonKey(name: 'driver_nama')  String? driverNama, @JsonKey(name: 'kendaraan_nopol')  String? kendaraanNopol,  String? asal,  String? tujuan, @JsonKey(name: 'alamat_tujuan')  String? alamatTujuan,  String? tanggal,  String? status,  String? catatan, @JsonKey(fromJson: parseStringList)  List<String> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DataKirimBarangModel() when $default != null:
return $default(_that.id,_that.jenis,_that.nomorDokumen,_that.driverNama,_that.kendaraanNopol,_that.asal,_that.tujuan,_that.alamatTujuan,_that.tanggal,_that.status,_that.catatan,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? jenis, @JsonKey(name: 'nomor_dokumen')  String? nomorDokumen, @JsonKey(name: 'driver_nama')  String? driverNama, @JsonKey(name: 'kendaraan_nopol')  String? kendaraanNopol,  String? asal,  String? tujuan, @JsonKey(name: 'alamat_tujuan')  String? alamatTujuan,  String? tanggal,  String? status,  String? catatan, @JsonKey(fromJson: parseStringList)  List<String> items)  $default,) {final _that = this;
switch (_that) {
case _DataKirimBarangModel():
return $default(_that.id,_that.jenis,_that.nomorDokumen,_that.driverNama,_that.kendaraanNopol,_that.asal,_that.tujuan,_that.alamatTujuan,_that.tanggal,_that.status,_that.catatan,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? jenis, @JsonKey(name: 'nomor_dokumen')  String? nomorDokumen, @JsonKey(name: 'driver_nama')  String? driverNama, @JsonKey(name: 'kendaraan_nopol')  String? kendaraanNopol,  String? asal,  String? tujuan, @JsonKey(name: 'alamat_tujuan')  String? alamatTujuan,  String? tanggal,  String? status,  String? catatan, @JsonKey(fromJson: parseStringList)  List<String> items)?  $default,) {final _that = this;
switch (_that) {
case _DataKirimBarangModel() when $default != null:
return $default(_that.id,_that.jenis,_that.nomorDokumen,_that.driverNama,_that.kendaraanNopol,_that.asal,_that.tujuan,_that.alamatTujuan,_that.tanggal,_that.status,_that.catatan,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DataKirimBarangModel implements DataKirimBarangModel {
  const _DataKirimBarangModel({required this.id, this.jenis, @JsonKey(name: 'nomor_dokumen') this.nomorDokumen, @JsonKey(name: 'driver_nama') this.driverNama, @JsonKey(name: 'kendaraan_nopol') this.kendaraanNopol, this.asal, this.tujuan, @JsonKey(name: 'alamat_tujuan') this.alamatTujuan, this.tanggal, this.status, this.catatan, @JsonKey(fromJson: parseStringList)  List<String> items = const []}): _items = items;
  factory _DataKirimBarangModel.fromJson(Map<String, dynamic> json) => _$DataKirimBarangModelFromJson(json);

@override final  String id;
@override final  String? jenis;
@override@JsonKey(name: 'nomor_dokumen') final  String? nomorDokumen;
@override@JsonKey(name: 'driver_nama') final  String? driverNama;
@override@JsonKey(name: 'kendaraan_nopol') final  String? kendaraanNopol;
@override final  String? asal;
@override final  String? tujuan;
@override@JsonKey(name: 'alamat_tujuan') final  String? alamatTujuan;
@override final  String? tanggal;
@override final  String? status;
@override final  String? catatan;
 final  List<String> _items;
@override@JsonKey(fromJson: parseStringList) List<String> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of DataKirimBarangModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DataKirimBarangModelCopyWith<_DataKirimBarangModel> get copyWith => __$DataKirimBarangModelCopyWithImpl<_DataKirimBarangModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DataKirimBarangModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DataKirimBarangModel&&(identical(other.id, id) || other.id == id)&&(identical(other.jenis, jenis) || other.jenis == jenis)&&(identical(other.nomorDokumen, nomorDokumen) || other.nomorDokumen == nomorDokumen)&&(identical(other.driverNama, driverNama) || other.driverNama == driverNama)&&(identical(other.kendaraanNopol, kendaraanNopol) || other.kendaraanNopol == kendaraanNopol)&&(identical(other.asal, asal) || other.asal == asal)&&(identical(other.tujuan, tujuan) || other.tujuan == tujuan)&&(identical(other.alamatTujuan, alamatTujuan) || other.alamatTujuan == alamatTujuan)&&(identical(other.tanggal, tanggal) || other.tanggal == tanggal)&&(identical(other.status, status) || other.status == status)&&(identical(other.catatan, catatan) || other.catatan == catatan)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,jenis,nomorDokumen,driverNama,kendaraanNopol,asal,tujuan,alamatTujuan,tanggal,status,catatan,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'DataKirimBarangModel(id: $id, jenis: $jenis, nomorDokumen: $nomorDokumen, driverNama: $driverNama, kendaraanNopol: $kendaraanNopol, asal: $asal, tujuan: $tujuan, alamatTujuan: $alamatTujuan, tanggal: $tanggal, status: $status, catatan: $catatan, items: $items)';
}


}

/// @nodoc
abstract mixin class _$DataKirimBarangModelCopyWith<$Res> implements $DataKirimBarangModelCopyWith<$Res> {
  factory _$DataKirimBarangModelCopyWith(_DataKirimBarangModel value, $Res Function(_DataKirimBarangModel) _then) = __$DataKirimBarangModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String? jenis,@JsonKey(name: 'nomor_dokumen') String? nomorDokumen,@JsonKey(name: 'driver_nama') String? driverNama,@JsonKey(name: 'kendaraan_nopol') String? kendaraanNopol, String? asal, String? tujuan,@JsonKey(name: 'alamat_tujuan') String? alamatTujuan, String? tanggal, String? status, String? catatan,@JsonKey(fromJson: parseStringList) List<String> items
});




}
/// @nodoc
class __$DataKirimBarangModelCopyWithImpl<$Res>
    implements _$DataKirimBarangModelCopyWith<$Res> {
  __$DataKirimBarangModelCopyWithImpl(this._self, this._then);

  final _DataKirimBarangModel _self;
  final $Res Function(_DataKirimBarangModel) _then;

/// Create a copy of DataKirimBarangModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? jenis = freezed,Object? nomorDokumen = freezed,Object? driverNama = freezed,Object? kendaraanNopol = freezed,Object? asal = freezed,Object? tujuan = freezed,Object? alamatTujuan = freezed,Object? tanggal = freezed,Object? status = freezed,Object? catatan = freezed,Object? items = null,}) {
  return _then(_DataKirimBarangModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,jenis: freezed == jenis ? _self.jenis : jenis // ignore: cast_nullable_to_non_nullable
as String?,nomorDokumen: freezed == nomorDokumen ? _self.nomorDokumen : nomorDokumen // ignore: cast_nullable_to_non_nullable
as String?,driverNama: freezed == driverNama ? _self.driverNama : driverNama // ignore: cast_nullable_to_non_nullable
as String?,kendaraanNopol: freezed == kendaraanNopol ? _self.kendaraanNopol : kendaraanNopol // ignore: cast_nullable_to_non_nullable
as String?,asal: freezed == asal ? _self.asal : asal // ignore: cast_nullable_to_non_nullable
as String?,tujuan: freezed == tujuan ? _self.tujuan : tujuan // ignore: cast_nullable_to_non_nullable
as String?,alamatTujuan: freezed == alamatTujuan ? _self.alamatTujuan : alamatTujuan // ignore: cast_nullable_to_non_nullable
as String?,tanggal: freezed == tanggal ? _self.tanggal : tanggal // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,catatan: freezed == catatan ? _self.catatan : catatan // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$RekapanItemModel {

@JsonKey(fromJson: parseInt) int get id; String? get nama; String? get name;@JsonKey(name: 'jumlah_transaksi', fromJson: parseInt) int get jumlahTransaksi;@JsonKey(name: 'total_omzet', fromJson: parseDouble) double get totalOmzet;@JsonKey(name: 'total_profit', fromJson: parseDouble) double get totalProfit;
/// Create a copy of RekapanItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RekapanItemModelCopyWith<RekapanItemModel> get copyWith => _$RekapanItemModelCopyWithImpl<RekapanItemModel>(this as RekapanItemModel, _$identity);

  /// Serializes this RekapanItemModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RekapanItemModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RekapanItemModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nama, _this.nama) || other.nama == _this.nama)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.jumlahTransaksi, _this.jumlahTransaksi) || other.jumlahTransaksi == _this.jumlahTransaksi)&&(identical(other.totalOmzet, _this.totalOmzet) || other.totalOmzet == _this.totalOmzet)&&(identical(other.totalProfit, _this.totalProfit) || other.totalProfit == _this.totalProfit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RekapanItemModel;
  return Object.hash(runtimeType,_this.id,_this.nama,_this.name,_this.jumlahTransaksi,_this.totalOmzet,_this.totalProfit);
}

@override
String toString() {
  final _this = this as RekapanItemModel;
  return 'RekapanItemModel(id: ${_this.id}, nama: ${_this.nama}, name: ${_this.name}, jumlahTransaksi: ${_this.jumlahTransaksi}, totalOmzet: ${_this.totalOmzet}, totalProfit: ${_this.totalProfit})';
}


}

/// @nodoc
abstract mixin class $RekapanItemModelCopyWith<$Res>  {
  factory $RekapanItemModelCopyWith(RekapanItemModel value, $Res Function(RekapanItemModel) _then) = _$RekapanItemModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: parseInt) int id, String? nama, String? name,@JsonKey(name: 'jumlah_transaksi', fromJson: parseInt) int jumlahTransaksi,@JsonKey(name: 'total_omzet', fromJson: parseDouble) double totalOmzet,@JsonKey(name: 'total_profit', fromJson: parseDouble) double totalProfit
});




}
/// @nodoc
class _$RekapanItemModelCopyWithImpl<$Res>
    implements $RekapanItemModelCopyWith<$Res> {
  _$RekapanItemModelCopyWithImpl(this._self, this._then);

  final RekapanItemModel _self;
  final $Res Function(RekapanItemModel) _then;

/// Create a copy of RekapanItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nama = freezed,Object? name = freezed,Object? jumlahTransaksi = null,Object? totalOmzet = null,Object? totalProfit = null,}) {
  return _then(RekapanItemModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nama: freezed == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,jumlahTransaksi: null == jumlahTransaksi ? _self.jumlahTransaksi : jumlahTransaksi // ignore: cast_nullable_to_non_nullable
as int,totalOmzet: null == totalOmzet ? _self.totalOmzet : totalOmzet // ignore: cast_nullable_to_non_nullable
as double,totalProfit: null == totalProfit ? _self.totalProfit : totalProfit // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [RekapanItemModel].
extension RekapanItemModelPatterns on RekapanItemModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RekapanItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RekapanItemModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RekapanItemModel value)  $default,){
final _that = this;
switch (_that) {
case _RekapanItemModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RekapanItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _RekapanItemModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id,  String? nama,  String? name, @JsonKey(name: 'jumlah_transaksi', fromJson: parseInt)  int jumlahTransaksi, @JsonKey(name: 'total_omzet', fromJson: parseDouble)  double totalOmzet, @JsonKey(name: 'total_profit', fromJson: parseDouble)  double totalProfit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RekapanItemModel() when $default != null:
return $default(_that.id,_that.nama,_that.name,_that.jumlahTransaksi,_that.totalOmzet,_that.totalProfit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id,  String? nama,  String? name, @JsonKey(name: 'jumlah_transaksi', fromJson: parseInt)  int jumlahTransaksi, @JsonKey(name: 'total_omzet', fromJson: parseDouble)  double totalOmzet, @JsonKey(name: 'total_profit', fromJson: parseDouble)  double totalProfit)  $default,) {final _that = this;
switch (_that) {
case _RekapanItemModel():
return $default(_that.id,_that.nama,_that.name,_that.jumlahTransaksi,_that.totalOmzet,_that.totalProfit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: parseInt)  int id,  String? nama,  String? name, @JsonKey(name: 'jumlah_transaksi', fromJson: parseInt)  int jumlahTransaksi, @JsonKey(name: 'total_omzet', fromJson: parseDouble)  double totalOmzet, @JsonKey(name: 'total_profit', fromJson: parseDouble)  double totalProfit)?  $default,) {final _that = this;
switch (_that) {
case _RekapanItemModel() when $default != null:
return $default(_that.id,_that.nama,_that.name,_that.jumlahTransaksi,_that.totalOmzet,_that.totalProfit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RekapanItemModel implements RekapanItemModel {
  const _RekapanItemModel({@JsonKey(fromJson: parseInt) required this.id, this.nama, this.name, @JsonKey(name: 'jumlah_transaksi', fromJson: parseInt) this.jumlahTransaksi = 0, @JsonKey(name: 'total_omzet', fromJson: parseDouble) this.totalOmzet = 0, @JsonKey(name: 'total_profit', fromJson: parseDouble) this.totalProfit = 0});
  factory _RekapanItemModel.fromJson(Map<String, dynamic> json) => _$RekapanItemModelFromJson(json);

@override@JsonKey(fromJson: parseInt) final  int id;
@override final  String? nama;
@override final  String? name;
@override@JsonKey(name: 'jumlah_transaksi', fromJson: parseInt) final  int jumlahTransaksi;
@override@JsonKey(name: 'total_omzet', fromJson: parseDouble) final  double totalOmzet;
@override@JsonKey(name: 'total_profit', fromJson: parseDouble) final  double totalProfit;

/// Create a copy of RekapanItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RekapanItemModelCopyWith<_RekapanItemModel> get copyWith => __$RekapanItemModelCopyWithImpl<_RekapanItemModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RekapanItemModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RekapanItemModel&&(identical(other.id, id) || other.id == id)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.name, name) || other.name == name)&&(identical(other.jumlahTransaksi, jumlahTransaksi) || other.jumlahTransaksi == jumlahTransaksi)&&(identical(other.totalOmzet, totalOmzet) || other.totalOmzet == totalOmzet)&&(identical(other.totalProfit, totalProfit) || other.totalProfit == totalProfit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nama,name,jumlahTransaksi,totalOmzet,totalProfit);
}

@override
String toString() {
    return 'RekapanItemModel(id: $id, nama: $nama, name: $name, jumlahTransaksi: $jumlahTransaksi, totalOmzet: $totalOmzet, totalProfit: $totalProfit)';
}


}

/// @nodoc
abstract mixin class _$RekapanItemModelCopyWith<$Res> implements $RekapanItemModelCopyWith<$Res> {
  factory _$RekapanItemModelCopyWith(_RekapanItemModel value, $Res Function(_RekapanItemModel) _then) = __$RekapanItemModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: parseInt) int id, String? nama, String? name,@JsonKey(name: 'jumlah_transaksi', fromJson: parseInt) int jumlahTransaksi,@JsonKey(name: 'total_omzet', fromJson: parseDouble) double totalOmzet,@JsonKey(name: 'total_profit', fromJson: parseDouble) double totalProfit
});




}
/// @nodoc
class __$RekapanItemModelCopyWithImpl<$Res>
    implements _$RekapanItemModelCopyWith<$Res> {
  __$RekapanItemModelCopyWithImpl(this._self, this._then);

  final _RekapanItemModel _self;
  final $Res Function(_RekapanItemModel) _then;

/// Create a copy of RekapanItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nama = freezed,Object? name = freezed,Object? jumlahTransaksi = null,Object? totalOmzet = null,Object? totalProfit = null,}) {
  return _then(_RekapanItemModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nama: freezed == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,jumlahTransaksi: null == jumlahTransaksi ? _self.jumlahTransaksi : jumlahTransaksi // ignore: cast_nullable_to_non_nullable
as int,totalOmzet: null == totalOmzet ? _self.totalOmzet : totalOmzet // ignore: cast_nullable_to_non_nullable
as double,totalProfit: null == totalProfit ? _self.totalProfit : totalProfit // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$LaporanRingkasanModel {

@JsonKey(name: 'total_transaksi', fromJson: parseInt) int get totalTransaksi;@JsonKey(name: 'total_omzet', fromJson: parseDouble) double get totalOmzet;@JsonKey(name: 'total_diskon', fromJson: parseDouble) double get totalDiskon;@JsonKey(name: 'total_profit_kotor', fromJson: parseDouble) double get totalProfitKotor;@JsonKey(name: 'total_restock', fromJson: parseDouble) double get totalRestock;@JsonKey(name: 'total_kerugian_rusak', fromJson: parseDouble) double get totalKerugianRusak;@JsonKey(name: 'laba_bersih_estimasi', fromJson: parseDouble) double get labaBersihEstimasi; List<RekapanItemModel> get rekapanCabang; List<RekapanItemModel> get rekapanGudang; List<RekapanItemModel> get rekapanSales;
/// Create a copy of LaporanRingkasanModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LaporanRingkasanModelCopyWith<LaporanRingkasanModel> get copyWith => _$LaporanRingkasanModelCopyWithImpl<LaporanRingkasanModel>(this as LaporanRingkasanModel, _$identity);

  /// Serializes this LaporanRingkasanModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LaporanRingkasanModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LaporanRingkasanModel&&(identical(other.totalTransaksi, _this.totalTransaksi) || other.totalTransaksi == _this.totalTransaksi)&&(identical(other.totalOmzet, _this.totalOmzet) || other.totalOmzet == _this.totalOmzet)&&(identical(other.totalDiskon, _this.totalDiskon) || other.totalDiskon == _this.totalDiskon)&&(identical(other.totalProfitKotor, _this.totalProfitKotor) || other.totalProfitKotor == _this.totalProfitKotor)&&(identical(other.totalRestock, _this.totalRestock) || other.totalRestock == _this.totalRestock)&&(identical(other.totalKerugianRusak, _this.totalKerugianRusak) || other.totalKerugianRusak == _this.totalKerugianRusak)&&(identical(other.labaBersihEstimasi, _this.labaBersihEstimasi) || other.labaBersihEstimasi == _this.labaBersihEstimasi)&&const DeepCollectionEquality().equals(other.rekapanCabang, _this.rekapanCabang)&&const DeepCollectionEquality().equals(other.rekapanGudang, _this.rekapanGudang)&&const DeepCollectionEquality().equals(other.rekapanSales, _this.rekapanSales));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LaporanRingkasanModel;
  return Object.hash(runtimeType,_this.totalTransaksi,_this.totalOmzet,_this.totalDiskon,_this.totalProfitKotor,_this.totalRestock,_this.totalKerugianRusak,_this.labaBersihEstimasi,const DeepCollectionEquality().hash(_this.rekapanCabang),const DeepCollectionEquality().hash(_this.rekapanGudang),const DeepCollectionEquality().hash(_this.rekapanSales));
}

@override
String toString() {
  final _this = this as LaporanRingkasanModel;
  return 'LaporanRingkasanModel(totalTransaksi: ${_this.totalTransaksi}, totalOmzet: ${_this.totalOmzet}, totalDiskon: ${_this.totalDiskon}, totalProfitKotor: ${_this.totalProfitKotor}, totalRestock: ${_this.totalRestock}, totalKerugianRusak: ${_this.totalKerugianRusak}, labaBersihEstimasi: ${_this.labaBersihEstimasi}, rekapanCabang: ${_this.rekapanCabang}, rekapanGudang: ${_this.rekapanGudang}, rekapanSales: ${_this.rekapanSales})';
}


}

/// @nodoc
abstract mixin class $LaporanRingkasanModelCopyWith<$Res>  {
  factory $LaporanRingkasanModelCopyWith(LaporanRingkasanModel value, $Res Function(LaporanRingkasanModel) _then) = _$LaporanRingkasanModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'total_transaksi', fromJson: parseInt) int totalTransaksi,@JsonKey(name: 'total_omzet', fromJson: parseDouble) double totalOmzet,@JsonKey(name: 'total_diskon', fromJson: parseDouble) double totalDiskon,@JsonKey(name: 'total_profit_kotor', fromJson: parseDouble) double totalProfitKotor,@JsonKey(name: 'total_restock', fromJson: parseDouble) double totalRestock,@JsonKey(name: 'total_kerugian_rusak', fromJson: parseDouble) double totalKerugianRusak,@JsonKey(name: 'laba_bersih_estimasi', fromJson: parseDouble) double labaBersihEstimasi, List<RekapanItemModel> rekapanCabang, List<RekapanItemModel> rekapanGudang, List<RekapanItemModel> rekapanSales
});




}
/// @nodoc
class _$LaporanRingkasanModelCopyWithImpl<$Res>
    implements $LaporanRingkasanModelCopyWith<$Res> {
  _$LaporanRingkasanModelCopyWithImpl(this._self, this._then);

  final LaporanRingkasanModel _self;
  final $Res Function(LaporanRingkasanModel) _then;

/// Create a copy of LaporanRingkasanModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalTransaksi = null,Object? totalOmzet = null,Object? totalDiskon = null,Object? totalProfitKotor = null,Object? totalRestock = null,Object? totalKerugianRusak = null,Object? labaBersihEstimasi = null,Object? rekapanCabang = null,Object? rekapanGudang = null,Object? rekapanSales = null,}) {
  return _then(LaporanRingkasanModel(
totalTransaksi: null == totalTransaksi ? _self.totalTransaksi : totalTransaksi // ignore: cast_nullable_to_non_nullable
as int,totalOmzet: null == totalOmzet ? _self.totalOmzet : totalOmzet // ignore: cast_nullable_to_non_nullable
as double,totalDiskon: null == totalDiskon ? _self.totalDiskon : totalDiskon // ignore: cast_nullable_to_non_nullable
as double,totalProfitKotor: null == totalProfitKotor ? _self.totalProfitKotor : totalProfitKotor // ignore: cast_nullable_to_non_nullable
as double,totalRestock: null == totalRestock ? _self.totalRestock : totalRestock // ignore: cast_nullable_to_non_nullable
as double,totalKerugianRusak: null == totalKerugianRusak ? _self.totalKerugianRusak : totalKerugianRusak // ignore: cast_nullable_to_non_nullable
as double,labaBersihEstimasi: null == labaBersihEstimasi ? _self.labaBersihEstimasi : labaBersihEstimasi // ignore: cast_nullable_to_non_nullable
as double,rekapanCabang: null == rekapanCabang ? _self.rekapanCabang : rekapanCabang // ignore: cast_nullable_to_non_nullable
as List<RekapanItemModel>,rekapanGudang: null == rekapanGudang ? _self.rekapanGudang : rekapanGudang // ignore: cast_nullable_to_non_nullable
as List<RekapanItemModel>,rekapanSales: null == rekapanSales ? _self.rekapanSales : rekapanSales // ignore: cast_nullable_to_non_nullable
as List<RekapanItemModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [LaporanRingkasanModel].
extension LaporanRingkasanModelPatterns on LaporanRingkasanModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LaporanRingkasanModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LaporanRingkasanModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LaporanRingkasanModel value)  $default,){
final _that = this;
switch (_that) {
case _LaporanRingkasanModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LaporanRingkasanModel value)?  $default,){
final _that = this;
switch (_that) {
case _LaporanRingkasanModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_transaksi', fromJson: parseInt)  int totalTransaksi, @JsonKey(name: 'total_omzet', fromJson: parseDouble)  double totalOmzet, @JsonKey(name: 'total_diskon', fromJson: parseDouble)  double totalDiskon, @JsonKey(name: 'total_profit_kotor', fromJson: parseDouble)  double totalProfitKotor, @JsonKey(name: 'total_restock', fromJson: parseDouble)  double totalRestock, @JsonKey(name: 'total_kerugian_rusak', fromJson: parseDouble)  double totalKerugianRusak, @JsonKey(name: 'laba_bersih_estimasi', fromJson: parseDouble)  double labaBersihEstimasi,  List<RekapanItemModel> rekapanCabang,  List<RekapanItemModel> rekapanGudang,  List<RekapanItemModel> rekapanSales)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LaporanRingkasanModel() when $default != null:
return $default(_that.totalTransaksi,_that.totalOmzet,_that.totalDiskon,_that.totalProfitKotor,_that.totalRestock,_that.totalKerugianRusak,_that.labaBersihEstimasi,_that.rekapanCabang,_that.rekapanGudang,_that.rekapanSales);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_transaksi', fromJson: parseInt)  int totalTransaksi, @JsonKey(name: 'total_omzet', fromJson: parseDouble)  double totalOmzet, @JsonKey(name: 'total_diskon', fromJson: parseDouble)  double totalDiskon, @JsonKey(name: 'total_profit_kotor', fromJson: parseDouble)  double totalProfitKotor, @JsonKey(name: 'total_restock', fromJson: parseDouble)  double totalRestock, @JsonKey(name: 'total_kerugian_rusak', fromJson: parseDouble)  double totalKerugianRusak, @JsonKey(name: 'laba_bersih_estimasi', fromJson: parseDouble)  double labaBersihEstimasi,  List<RekapanItemModel> rekapanCabang,  List<RekapanItemModel> rekapanGudang,  List<RekapanItemModel> rekapanSales)  $default,) {final _that = this;
switch (_that) {
case _LaporanRingkasanModel():
return $default(_that.totalTransaksi,_that.totalOmzet,_that.totalDiskon,_that.totalProfitKotor,_that.totalRestock,_that.totalKerugianRusak,_that.labaBersihEstimasi,_that.rekapanCabang,_that.rekapanGudang,_that.rekapanSales);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'total_transaksi', fromJson: parseInt)  int totalTransaksi, @JsonKey(name: 'total_omzet', fromJson: parseDouble)  double totalOmzet, @JsonKey(name: 'total_diskon', fromJson: parseDouble)  double totalDiskon, @JsonKey(name: 'total_profit_kotor', fromJson: parseDouble)  double totalProfitKotor, @JsonKey(name: 'total_restock', fromJson: parseDouble)  double totalRestock, @JsonKey(name: 'total_kerugian_rusak', fromJson: parseDouble)  double totalKerugianRusak, @JsonKey(name: 'laba_bersih_estimasi', fromJson: parseDouble)  double labaBersihEstimasi,  List<RekapanItemModel> rekapanCabang,  List<RekapanItemModel> rekapanGudang,  List<RekapanItemModel> rekapanSales)?  $default,) {final _that = this;
switch (_that) {
case _LaporanRingkasanModel() when $default != null:
return $default(_that.totalTransaksi,_that.totalOmzet,_that.totalDiskon,_that.totalProfitKotor,_that.totalRestock,_that.totalKerugianRusak,_that.labaBersihEstimasi,_that.rekapanCabang,_that.rekapanGudang,_that.rekapanSales);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LaporanRingkasanModel implements LaporanRingkasanModel {
  const _LaporanRingkasanModel({@JsonKey(name: 'total_transaksi', fromJson: parseInt) this.totalTransaksi = 0, @JsonKey(name: 'total_omzet', fromJson: parseDouble) this.totalOmzet = 0, @JsonKey(name: 'total_diskon', fromJson: parseDouble) this.totalDiskon = 0, @JsonKey(name: 'total_profit_kotor', fromJson: parseDouble) this.totalProfitKotor = 0, @JsonKey(name: 'total_restock', fromJson: parseDouble) this.totalRestock = 0, @JsonKey(name: 'total_kerugian_rusak', fromJson: parseDouble) this.totalKerugianRusak = 0, @JsonKey(name: 'laba_bersih_estimasi', fromJson: parseDouble) this.labaBersihEstimasi = 0,  List<RekapanItemModel> rekapanCabang = const [],  List<RekapanItemModel> rekapanGudang = const [],  List<RekapanItemModel> rekapanSales = const []}): _rekapanCabang = rekapanCabang,_rekapanGudang = rekapanGudang,_rekapanSales = rekapanSales;
  factory _LaporanRingkasanModel.fromJson(Map<String, dynamic> json) => _$LaporanRingkasanModelFromJson(json);

@override@JsonKey(name: 'total_transaksi', fromJson: parseInt) final  int totalTransaksi;
@override@JsonKey(name: 'total_omzet', fromJson: parseDouble) final  double totalOmzet;
@override@JsonKey(name: 'total_diskon', fromJson: parseDouble) final  double totalDiskon;
@override@JsonKey(name: 'total_profit_kotor', fromJson: parseDouble) final  double totalProfitKotor;
@override@JsonKey(name: 'total_restock', fromJson: parseDouble) final  double totalRestock;
@override@JsonKey(name: 'total_kerugian_rusak', fromJson: parseDouble) final  double totalKerugianRusak;
@override@JsonKey(name: 'laba_bersih_estimasi', fromJson: parseDouble) final  double labaBersihEstimasi;
 final  List<RekapanItemModel> _rekapanCabang;
@override@JsonKey() List<RekapanItemModel> get rekapanCabang {
  if (_rekapanCabang is EqualUnmodifiableListView) return _rekapanCabang;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rekapanCabang);
}

 final  List<RekapanItemModel> _rekapanGudang;
@override@JsonKey() List<RekapanItemModel> get rekapanGudang {
  if (_rekapanGudang is EqualUnmodifiableListView) return _rekapanGudang;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rekapanGudang);
}

 final  List<RekapanItemModel> _rekapanSales;
@override@JsonKey() List<RekapanItemModel> get rekapanSales {
  if (_rekapanSales is EqualUnmodifiableListView) return _rekapanSales;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rekapanSales);
}


/// Create a copy of LaporanRingkasanModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LaporanRingkasanModelCopyWith<_LaporanRingkasanModel> get copyWith => __$LaporanRingkasanModelCopyWithImpl<_LaporanRingkasanModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LaporanRingkasanModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LaporanRingkasanModel&&(identical(other.totalTransaksi, totalTransaksi) || other.totalTransaksi == totalTransaksi)&&(identical(other.totalOmzet, totalOmzet) || other.totalOmzet == totalOmzet)&&(identical(other.totalDiskon, totalDiskon) || other.totalDiskon == totalDiskon)&&(identical(other.totalProfitKotor, totalProfitKotor) || other.totalProfitKotor == totalProfitKotor)&&(identical(other.totalRestock, totalRestock) || other.totalRestock == totalRestock)&&(identical(other.totalKerugianRusak, totalKerugianRusak) || other.totalKerugianRusak == totalKerugianRusak)&&(identical(other.labaBersihEstimasi, labaBersihEstimasi) || other.labaBersihEstimasi == labaBersihEstimasi)&&const DeepCollectionEquality().equals(other.rekapanCabang, _rekapanCabang)&&const DeepCollectionEquality().equals(other.rekapanGudang, _rekapanGudang)&&const DeepCollectionEquality().equals(other.rekapanSales, _rekapanSales));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalTransaksi,totalOmzet,totalDiskon,totalProfitKotor,totalRestock,totalKerugianRusak,labaBersihEstimasi,const DeepCollectionEquality().hash(_rekapanCabang),const DeepCollectionEquality().hash(_rekapanGudang),const DeepCollectionEquality().hash(_rekapanSales));
}

@override
String toString() {
    return 'LaporanRingkasanModel(totalTransaksi: $totalTransaksi, totalOmzet: $totalOmzet, totalDiskon: $totalDiskon, totalProfitKotor: $totalProfitKotor, totalRestock: $totalRestock, totalKerugianRusak: $totalKerugianRusak, labaBersihEstimasi: $labaBersihEstimasi, rekapanCabang: $rekapanCabang, rekapanGudang: $rekapanGudang, rekapanSales: $rekapanSales)';
}


}

/// @nodoc
abstract mixin class _$LaporanRingkasanModelCopyWith<$Res> implements $LaporanRingkasanModelCopyWith<$Res> {
  factory _$LaporanRingkasanModelCopyWith(_LaporanRingkasanModel value, $Res Function(_LaporanRingkasanModel) _then) = __$LaporanRingkasanModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'total_transaksi', fromJson: parseInt) int totalTransaksi,@JsonKey(name: 'total_omzet', fromJson: parseDouble) double totalOmzet,@JsonKey(name: 'total_diskon', fromJson: parseDouble) double totalDiskon,@JsonKey(name: 'total_profit_kotor', fromJson: parseDouble) double totalProfitKotor,@JsonKey(name: 'total_restock', fromJson: parseDouble) double totalRestock,@JsonKey(name: 'total_kerugian_rusak', fromJson: parseDouble) double totalKerugianRusak,@JsonKey(name: 'laba_bersih_estimasi', fromJson: parseDouble) double labaBersihEstimasi, List<RekapanItemModel> rekapanCabang, List<RekapanItemModel> rekapanGudang, List<RekapanItemModel> rekapanSales
});




}
/// @nodoc
class __$LaporanRingkasanModelCopyWithImpl<$Res>
    implements _$LaporanRingkasanModelCopyWith<$Res> {
  __$LaporanRingkasanModelCopyWithImpl(this._self, this._then);

  final _LaporanRingkasanModel _self;
  final $Res Function(_LaporanRingkasanModel) _then;

/// Create a copy of LaporanRingkasanModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalTransaksi = null,Object? totalOmzet = null,Object? totalDiskon = null,Object? totalProfitKotor = null,Object? totalRestock = null,Object? totalKerugianRusak = null,Object? labaBersihEstimasi = null,Object? rekapanCabang = null,Object? rekapanGudang = null,Object? rekapanSales = null,}) {
  return _then(_LaporanRingkasanModel(
totalTransaksi: null == totalTransaksi ? _self.totalTransaksi : totalTransaksi // ignore: cast_nullable_to_non_nullable
as int,totalOmzet: null == totalOmzet ? _self.totalOmzet : totalOmzet // ignore: cast_nullable_to_non_nullable
as double,totalDiskon: null == totalDiskon ? _self.totalDiskon : totalDiskon // ignore: cast_nullable_to_non_nullable
as double,totalProfitKotor: null == totalProfitKotor ? _self.totalProfitKotor : totalProfitKotor // ignore: cast_nullable_to_non_nullable
as double,totalRestock: null == totalRestock ? _self.totalRestock : totalRestock // ignore: cast_nullable_to_non_nullable
as double,totalKerugianRusak: null == totalKerugianRusak ? _self.totalKerugianRusak : totalKerugianRusak // ignore: cast_nullable_to_non_nullable
as double,labaBersihEstimasi: null == labaBersihEstimasi ? _self.labaBersihEstimasi : labaBersihEstimasi // ignore: cast_nullable_to_non_nullable
as double,rekapanCabang: null == rekapanCabang ? _self._rekapanCabang : rekapanCabang // ignore: cast_nullable_to_non_nullable
as List<RekapanItemModel>,rekapanGudang: null == rekapanGudang ? _self._rekapanGudang : rekapanGudang // ignore: cast_nullable_to_non_nullable
as List<RekapanItemModel>,rekapanSales: null == rekapanSales ? _self._rekapanSales : rekapanSales // ignore: cast_nullable_to_non_nullable
as List<RekapanItemModel>,
  ));
}


}

// dart format on
