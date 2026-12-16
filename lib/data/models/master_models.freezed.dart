// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'master_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SupplierModel {

@JsonKey(fromJson: parseInt) int get id; String get nama;@JsonKey(name: 'nomor_hp') String? get nomorHp; String? get alamat;
/// Create a copy of SupplierModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupplierModelCopyWith<SupplierModel> get copyWith => _$SupplierModelCopyWithImpl<SupplierModel>(this as SupplierModel, _$identity);

  /// Serializes this SupplierModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SupplierModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupplierModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nama, _this.nama) || other.nama == _this.nama)&&(identical(other.nomorHp, _this.nomorHp) || other.nomorHp == _this.nomorHp)&&(identical(other.alamat, _this.alamat) || other.alamat == _this.alamat));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupplierModel;
  return Object.hash(runtimeType,_this.id,_this.nama,_this.nomorHp,_this.alamat);
}

@override
String toString() {
  final _this = this as SupplierModel;
  return 'SupplierModel(id: ${_this.id}, nama: ${_this.nama}, nomorHp: ${_this.nomorHp}, alamat: ${_this.alamat})';
}


}

/// @nodoc
abstract mixin class $SupplierModelCopyWith<$Res>  {
  factory $SupplierModelCopyWith(SupplierModel value, $Res Function(SupplierModel) _then) = _$SupplierModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: parseInt) int id, String nama,@JsonKey(name: 'nomor_hp') String? nomorHp, String? alamat
});




}
/// @nodoc
class _$SupplierModelCopyWithImpl<$Res>
    implements $SupplierModelCopyWith<$Res> {
  _$SupplierModelCopyWithImpl(this._self, this._then);

  final SupplierModel _self;
  final $Res Function(SupplierModel) _then;

/// Create a copy of SupplierModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nama = null,Object? nomorHp = freezed,Object? alamat = freezed,}) {
  return _then(SupplierModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,nomorHp: freezed == nomorHp ? _self.nomorHp : nomorHp // ignore: cast_nullable_to_non_nullable
as String?,alamat: freezed == alamat ? _self.alamat : alamat // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SupplierModel].
extension SupplierModelPatterns on SupplierModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupplierModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupplierModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupplierModel value)  $default,){
final _that = this;
switch (_that) {
case _SupplierModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupplierModel value)?  $default,){
final _that = this;
switch (_that) {
case _SupplierModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id,  String nama, @JsonKey(name: 'nomor_hp')  String? nomorHp,  String? alamat)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupplierModel() when $default != null:
return $default(_that.id,_that.nama,_that.nomorHp,_that.alamat);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id,  String nama, @JsonKey(name: 'nomor_hp')  String? nomorHp,  String? alamat)  $default,) {final _that = this;
switch (_that) {
case _SupplierModel():
return $default(_that.id,_that.nama,_that.nomorHp,_that.alamat);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: parseInt)  int id,  String nama, @JsonKey(name: 'nomor_hp')  String? nomorHp,  String? alamat)?  $default,) {final _that = this;
switch (_that) {
case _SupplierModel() when $default != null:
return $default(_that.id,_that.nama,_that.nomorHp,_that.alamat);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SupplierModel implements SupplierModel {
  const _SupplierModel({@JsonKey(fromJson: parseInt) required this.id, required this.nama, @JsonKey(name: 'nomor_hp') this.nomorHp, this.alamat});
  factory _SupplierModel.fromJson(Map<String, dynamic> json) => _$SupplierModelFromJson(json);

@override@JsonKey(fromJson: parseInt) final  int id;
@override final  String nama;
@override@JsonKey(name: 'nomor_hp') final  String? nomorHp;
@override final  String? alamat;

/// Create a copy of SupplierModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupplierModelCopyWith<_SupplierModel> get copyWith => __$SupplierModelCopyWithImpl<_SupplierModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupplierModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupplierModel&&(identical(other.id, id) || other.id == id)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.nomorHp, nomorHp) || other.nomorHp == nomorHp)&&(identical(other.alamat, alamat) || other.alamat == alamat));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nama,nomorHp,alamat);
}

@override
String toString() {
    return 'SupplierModel(id: $id, nama: $nama, nomorHp: $nomorHp, alamat: $alamat)';
}


}

/// @nodoc
abstract mixin class _$SupplierModelCopyWith<$Res> implements $SupplierModelCopyWith<$Res> {
  factory _$SupplierModelCopyWith(_SupplierModel value, $Res Function(_SupplierModel) _then) = __$SupplierModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: parseInt) int id, String nama,@JsonKey(name: 'nomor_hp') String? nomorHp, String? alamat
});




}
/// @nodoc
class __$SupplierModelCopyWithImpl<$Res>
    implements _$SupplierModelCopyWith<$Res> {
  __$SupplierModelCopyWithImpl(this._self, this._then);

  final _SupplierModel _self;
  final $Res Function(_SupplierModel) _then;

/// Create a copy of SupplierModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nama = null,Object? nomorHp = freezed,Object? alamat = freezed,}) {
  return _then(_SupplierModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,nomorHp: freezed == nomorHp ? _self.nomorHp : nomorHp // ignore: cast_nullable_to_non_nullable
as String?,alamat: freezed == alamat ? _self.alamat : alamat // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DetailRestockModel {

@JsonKey(fromJson: parseInt) int get id;@JsonKey(name: 'produk_id', fromJson: parseInt) int get produkId;@JsonKey(fromJson: parseDouble) double get jumlah;@JsonKey(name: 'harga_beli', fromJson: parseDouble) double get hargaBeli;@JsonKey(fromJson: parseDouble) double get subtotal; String get satuan; ProdukModel? get produk;
/// Create a copy of DetailRestockModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetailRestockModelCopyWith<DetailRestockModel> get copyWith => _$DetailRestockModelCopyWithImpl<DetailRestockModel>(this as DetailRestockModel, _$identity);

  /// Serializes this DetailRestockModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DetailRestockModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailRestockModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.produkId, _this.produkId) || other.produkId == _this.produkId)&&(identical(other.jumlah, _this.jumlah) || other.jumlah == _this.jumlah)&&(identical(other.hargaBeli, _this.hargaBeli) || other.hargaBeli == _this.hargaBeli)&&(identical(other.subtotal, _this.subtotal) || other.subtotal == _this.subtotal)&&(identical(other.satuan, _this.satuan) || other.satuan == _this.satuan)&&(identical(other.produk, _this.produk) || other.produk == _this.produk));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DetailRestockModel;
  return Object.hash(runtimeType,_this.id,_this.produkId,_this.jumlah,_this.hargaBeli,_this.subtotal,_this.satuan,_this.produk);
}

@override
String toString() {
  final _this = this as DetailRestockModel;
  return 'DetailRestockModel(id: ${_this.id}, produkId: ${_this.produkId}, jumlah: ${_this.jumlah}, hargaBeli: ${_this.hargaBeli}, subtotal: ${_this.subtotal}, satuan: ${_this.satuan}, produk: ${_this.produk})';
}


}

/// @nodoc
abstract mixin class $DetailRestockModelCopyWith<$Res>  {
  factory $DetailRestockModelCopyWith(DetailRestockModel value, $Res Function(DetailRestockModel) _then) = _$DetailRestockModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: parseInt) int id,@JsonKey(name: 'produk_id', fromJson: parseInt) int produkId,@JsonKey(fromJson: parseDouble) double jumlah,@JsonKey(name: 'harga_beli', fromJson: parseDouble) double hargaBeli,@JsonKey(fromJson: parseDouble) double subtotal, String satuan, ProdukModel? produk
});


$ProdukModelCopyWith<$Res>? get produk;

}
/// @nodoc
class _$DetailRestockModelCopyWithImpl<$Res>
    implements $DetailRestockModelCopyWith<$Res> {
  _$DetailRestockModelCopyWithImpl(this._self, this._then);

  final DetailRestockModel _self;
  final $Res Function(DetailRestockModel) _then;

/// Create a copy of DetailRestockModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? produkId = null,Object? jumlah = null,Object? hargaBeli = null,Object? subtotal = null,Object? satuan = null,Object? produk = freezed,}) {
  return _then(DetailRestockModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,produkId: null == produkId ? _self.produkId : produkId // ignore: cast_nullable_to_non_nullable
as int,jumlah: null == jumlah ? _self.jumlah : jumlah // ignore: cast_nullable_to_non_nullable
as double,hargaBeli: null == hargaBeli ? _self.hargaBeli : hargaBeli // ignore: cast_nullable_to_non_nullable
as double,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,satuan: null == satuan ? _self.satuan : satuan // ignore: cast_nullable_to_non_nullable
as String,produk: freezed == produk ? _self.produk : produk // ignore: cast_nullable_to_non_nullable
as ProdukModel?,
  ));
}
/// Create a copy of DetailRestockModel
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


/// Adds pattern-matching-related methods to [DetailRestockModel].
extension DetailRestockModelPatterns on DetailRestockModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DetailRestockModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DetailRestockModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DetailRestockModel value)  $default,){
final _that = this;
switch (_that) {
case _DetailRestockModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DetailRestockModel value)?  $default,){
final _that = this;
switch (_that) {
case _DetailRestockModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'produk_id', fromJson: parseInt)  int produkId, @JsonKey(fromJson: parseDouble)  double jumlah, @JsonKey(name: 'harga_beli', fromJson: parseDouble)  double hargaBeli, @JsonKey(fromJson: parseDouble)  double subtotal,  String satuan,  ProdukModel? produk)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DetailRestockModel() when $default != null:
return $default(_that.id,_that.produkId,_that.jumlah,_that.hargaBeli,_that.subtotal,_that.satuan,_that.produk);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'produk_id', fromJson: parseInt)  int produkId, @JsonKey(fromJson: parseDouble)  double jumlah, @JsonKey(name: 'harga_beli', fromJson: parseDouble)  double hargaBeli, @JsonKey(fromJson: parseDouble)  double subtotal,  String satuan,  ProdukModel? produk)  $default,) {final _that = this;
switch (_that) {
case _DetailRestockModel():
return $default(_that.id,_that.produkId,_that.jumlah,_that.hargaBeli,_that.subtotal,_that.satuan,_that.produk);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'produk_id', fromJson: parseInt)  int produkId, @JsonKey(fromJson: parseDouble)  double jumlah, @JsonKey(name: 'harga_beli', fromJson: parseDouble)  double hargaBeli, @JsonKey(fromJson: parseDouble)  double subtotal,  String satuan,  ProdukModel? produk)?  $default,) {final _that = this;
switch (_that) {
case _DetailRestockModel() when $default != null:
return $default(_that.id,_that.produkId,_that.jumlah,_that.hargaBeli,_that.subtotal,_that.satuan,_that.produk);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DetailRestockModel implements DetailRestockModel {
  const _DetailRestockModel({@JsonKey(fromJson: parseInt) required this.id, @JsonKey(name: 'produk_id', fromJson: parseInt) this.produkId = 0, @JsonKey(fromJson: parseDouble) this.jumlah = 0, @JsonKey(name: 'harga_beli', fromJson: parseDouble) this.hargaBeli = 0, @JsonKey(fromJson: parseDouble) this.subtotal = 0, this.satuan = 'kecil', this.produk});
  factory _DetailRestockModel.fromJson(Map<String, dynamic> json) => _$DetailRestockModelFromJson(json);

@override@JsonKey(fromJson: parseInt) final  int id;
@override@JsonKey(name: 'produk_id', fromJson: parseInt) final  int produkId;
@override@JsonKey(fromJson: parseDouble) final  double jumlah;
@override@JsonKey(name: 'harga_beli', fromJson: parseDouble) final  double hargaBeli;
@override@JsonKey(fromJson: parseDouble) final  double subtotal;
@override@JsonKey() final  String satuan;
@override final  ProdukModel? produk;

/// Create a copy of DetailRestockModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DetailRestockModelCopyWith<_DetailRestockModel> get copyWith => __$DetailRestockModelCopyWithImpl<_DetailRestockModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DetailRestockModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DetailRestockModel&&(identical(other.id, id) || other.id == id)&&(identical(other.produkId, produkId) || other.produkId == produkId)&&(identical(other.jumlah, jumlah) || other.jumlah == jumlah)&&(identical(other.hargaBeli, hargaBeli) || other.hargaBeli == hargaBeli)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.satuan, satuan) || other.satuan == satuan)&&(identical(other.produk, produk) || other.produk == produk));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,produkId,jumlah,hargaBeli,subtotal,satuan,produk);
}

@override
String toString() {
    return 'DetailRestockModel(id: $id, produkId: $produkId, jumlah: $jumlah, hargaBeli: $hargaBeli, subtotal: $subtotal, satuan: $satuan, produk: $produk)';
}


}

/// @nodoc
abstract mixin class _$DetailRestockModelCopyWith<$Res> implements $DetailRestockModelCopyWith<$Res> {
  factory _$DetailRestockModelCopyWith(_DetailRestockModel value, $Res Function(_DetailRestockModel) _then) = __$DetailRestockModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: parseInt) int id,@JsonKey(name: 'produk_id', fromJson: parseInt) int produkId,@JsonKey(fromJson: parseDouble) double jumlah,@JsonKey(name: 'harga_beli', fromJson: parseDouble) double hargaBeli,@JsonKey(fromJson: parseDouble) double subtotal, String satuan, ProdukModel? produk
});


@override $ProdukModelCopyWith<$Res>? get produk;

}
/// @nodoc
class __$DetailRestockModelCopyWithImpl<$Res>
    implements _$DetailRestockModelCopyWith<$Res> {
  __$DetailRestockModelCopyWithImpl(this._self, this._then);

  final _DetailRestockModel _self;
  final $Res Function(_DetailRestockModel) _then;

/// Create a copy of DetailRestockModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? produkId = null,Object? jumlah = null,Object? hargaBeli = null,Object? subtotal = null,Object? satuan = null,Object? produk = freezed,}) {
  return _then(_DetailRestockModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,produkId: null == produkId ? _self.produkId : produkId // ignore: cast_nullable_to_non_nullable
as int,jumlah: null == jumlah ? _self.jumlah : jumlah // ignore: cast_nullable_to_non_nullable
as double,hargaBeli: null == hargaBeli ? _self.hargaBeli : hargaBeli // ignore: cast_nullable_to_non_nullable
as double,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,satuan: null == satuan ? _self.satuan : satuan // ignore: cast_nullable_to_non_nullable
as String,produk: freezed == produk ? _self.produk : produk // ignore: cast_nullable_to_non_nullable
as ProdukModel?,
  ));
}

/// Create a copy of DetailRestockModel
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
mixin _$RestockModel {

@JsonKey(fromJson: parseInt) int get id;@JsonKey(name: 'nomor_restock') String? get nomorRestock;@JsonKey(name: 'supplier_id', fromJson: parseNullableInt) int? get supplierId;@JsonKey(name: 'gudang_id', fromJson: parseNullableInt) int? get gudangId;@JsonKey(name: 'tanggal_restock') String? get tanggalRestock;@JsonKey(name: 'total_harga', fromJson: parseDouble) double get totalHarga;@JsonKey(name: 'status_pembayaran') String? get statusPembayaran;@JsonKey(name: 'metode_pembayaran') String? get metodePembayaran; String? get catatan; SupplierModel? get supplier; LocationRefModel? get gudang; List<DetailRestockModel> get detailrestocks;
/// Create a copy of RestockModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RestockModelCopyWith<RestockModel> get copyWith => _$RestockModelCopyWithImpl<RestockModel>(this as RestockModel, _$identity);

  /// Serializes this RestockModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RestockModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RestockModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nomorRestock, _this.nomorRestock) || other.nomorRestock == _this.nomorRestock)&&(identical(other.supplierId, _this.supplierId) || other.supplierId == _this.supplierId)&&(identical(other.gudangId, _this.gudangId) || other.gudangId == _this.gudangId)&&(identical(other.tanggalRestock, _this.tanggalRestock) || other.tanggalRestock == _this.tanggalRestock)&&(identical(other.totalHarga, _this.totalHarga) || other.totalHarga == _this.totalHarga)&&(identical(other.statusPembayaran, _this.statusPembayaran) || other.statusPembayaran == _this.statusPembayaran)&&(identical(other.metodePembayaran, _this.metodePembayaran) || other.metodePembayaran == _this.metodePembayaran)&&(identical(other.catatan, _this.catatan) || other.catatan == _this.catatan)&&(identical(other.supplier, _this.supplier) || other.supplier == _this.supplier)&&(identical(other.gudang, _this.gudang) || other.gudang == _this.gudang)&&const DeepCollectionEquality().equals(other.detailrestocks, _this.detailrestocks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RestockModel;
  return Object.hash(runtimeType,_this.id,_this.nomorRestock,_this.supplierId,_this.gudangId,_this.tanggalRestock,_this.totalHarga,_this.statusPembayaran,_this.metodePembayaran,_this.catatan,_this.supplier,_this.gudang,const DeepCollectionEquality().hash(_this.detailrestocks));
}

@override
String toString() {
  final _this = this as RestockModel;
  return 'RestockModel(id: ${_this.id}, nomorRestock: ${_this.nomorRestock}, supplierId: ${_this.supplierId}, gudangId: ${_this.gudangId}, tanggalRestock: ${_this.tanggalRestock}, totalHarga: ${_this.totalHarga}, statusPembayaran: ${_this.statusPembayaran}, metodePembayaran: ${_this.metodePembayaran}, catatan: ${_this.catatan}, supplier: ${_this.supplier}, gudang: ${_this.gudang}, detailrestocks: ${_this.detailrestocks})';
}


}

/// @nodoc
abstract mixin class $RestockModelCopyWith<$Res>  {
  factory $RestockModelCopyWith(RestockModel value, $Res Function(RestockModel) _then) = _$RestockModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: parseInt) int id,@JsonKey(name: 'nomor_restock') String? nomorRestock,@JsonKey(name: 'supplier_id', fromJson: parseNullableInt) int? supplierId,@JsonKey(name: 'gudang_id', fromJson: parseNullableInt) int? gudangId,@JsonKey(name: 'tanggal_restock') String? tanggalRestock,@JsonKey(name: 'total_harga', fromJson: parseDouble) double totalHarga,@JsonKey(name: 'status_pembayaran') String? statusPembayaran,@JsonKey(name: 'metode_pembayaran') String? metodePembayaran, String? catatan, SupplierModel? supplier, LocationRefModel? gudang, List<DetailRestockModel> detailrestocks
});


$SupplierModelCopyWith<$Res>? get supplier;$LocationRefModelCopyWith<$Res>? get gudang;

}
/// @nodoc
class _$RestockModelCopyWithImpl<$Res>
    implements $RestockModelCopyWith<$Res> {
  _$RestockModelCopyWithImpl(this._self, this._then);

  final RestockModel _self;
  final $Res Function(RestockModel) _then;

/// Create a copy of RestockModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nomorRestock = freezed,Object? supplierId = freezed,Object? gudangId = freezed,Object? tanggalRestock = freezed,Object? totalHarga = null,Object? statusPembayaran = freezed,Object? metodePembayaran = freezed,Object? catatan = freezed,Object? supplier = freezed,Object? gudang = freezed,Object? detailrestocks = null,}) {
  return _then(RestockModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nomorRestock: freezed == nomorRestock ? _self.nomorRestock : nomorRestock // ignore: cast_nullable_to_non_nullable
as String?,supplierId: freezed == supplierId ? _self.supplierId : supplierId // ignore: cast_nullable_to_non_nullable
as int?,gudangId: freezed == gudangId ? _self.gudangId : gudangId // ignore: cast_nullable_to_non_nullable
as int?,tanggalRestock: freezed == tanggalRestock ? _self.tanggalRestock : tanggalRestock // ignore: cast_nullable_to_non_nullable
as String?,totalHarga: null == totalHarga ? _self.totalHarga : totalHarga // ignore: cast_nullable_to_non_nullable
as double,statusPembayaran: freezed == statusPembayaran ? _self.statusPembayaran : statusPembayaran // ignore: cast_nullable_to_non_nullable
as String?,metodePembayaran: freezed == metodePembayaran ? _self.metodePembayaran : metodePembayaran // ignore: cast_nullable_to_non_nullable
as String?,catatan: freezed == catatan ? _self.catatan : catatan // ignore: cast_nullable_to_non_nullable
as String?,supplier: freezed == supplier ? _self.supplier : supplier // ignore: cast_nullable_to_non_nullable
as SupplierModel?,gudang: freezed == gudang ? _self.gudang : gudang // ignore: cast_nullable_to_non_nullable
as LocationRefModel?,detailrestocks: null == detailrestocks ? _self.detailrestocks : detailrestocks // ignore: cast_nullable_to_non_nullable
as List<DetailRestockModel>,
  ));
}
/// Create a copy of RestockModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SupplierModelCopyWith<$Res>? get supplier {
    if (_self.supplier == null) {
    return null;
  }

  return $SupplierModelCopyWith<$Res>(_self.supplier!, (value) {
    return _then(_self.copyWith(supplier: value));
  });
}/// Create a copy of RestockModel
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


/// Adds pattern-matching-related methods to [RestockModel].
extension RestockModelPatterns on RestockModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RestockModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RestockModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RestockModel value)  $default,){
final _that = this;
switch (_that) {
case _RestockModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RestockModel value)?  $default,){
final _that = this;
switch (_that) {
case _RestockModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'nomor_restock')  String? nomorRestock, @JsonKey(name: 'supplier_id', fromJson: parseNullableInt)  int? supplierId, @JsonKey(name: 'gudang_id', fromJson: parseNullableInt)  int? gudangId, @JsonKey(name: 'tanggal_restock')  String? tanggalRestock, @JsonKey(name: 'total_harga', fromJson: parseDouble)  double totalHarga, @JsonKey(name: 'status_pembayaran')  String? statusPembayaran, @JsonKey(name: 'metode_pembayaran')  String? metodePembayaran,  String? catatan,  SupplierModel? supplier,  LocationRefModel? gudang,  List<DetailRestockModel> detailrestocks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RestockModel() when $default != null:
return $default(_that.id,_that.nomorRestock,_that.supplierId,_that.gudangId,_that.tanggalRestock,_that.totalHarga,_that.statusPembayaran,_that.metodePembayaran,_that.catatan,_that.supplier,_that.gudang,_that.detailrestocks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'nomor_restock')  String? nomorRestock, @JsonKey(name: 'supplier_id', fromJson: parseNullableInt)  int? supplierId, @JsonKey(name: 'gudang_id', fromJson: parseNullableInt)  int? gudangId, @JsonKey(name: 'tanggal_restock')  String? tanggalRestock, @JsonKey(name: 'total_harga', fromJson: parseDouble)  double totalHarga, @JsonKey(name: 'status_pembayaran')  String? statusPembayaran, @JsonKey(name: 'metode_pembayaran')  String? metodePembayaran,  String? catatan,  SupplierModel? supplier,  LocationRefModel? gudang,  List<DetailRestockModel> detailrestocks)  $default,) {final _that = this;
switch (_that) {
case _RestockModel():
return $default(_that.id,_that.nomorRestock,_that.supplierId,_that.gudangId,_that.tanggalRestock,_that.totalHarga,_that.statusPembayaran,_that.metodePembayaran,_that.catatan,_that.supplier,_that.gudang,_that.detailrestocks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'nomor_restock')  String? nomorRestock, @JsonKey(name: 'supplier_id', fromJson: parseNullableInt)  int? supplierId, @JsonKey(name: 'gudang_id', fromJson: parseNullableInt)  int? gudangId, @JsonKey(name: 'tanggal_restock')  String? tanggalRestock, @JsonKey(name: 'total_harga', fromJson: parseDouble)  double totalHarga, @JsonKey(name: 'status_pembayaran')  String? statusPembayaran, @JsonKey(name: 'metode_pembayaran')  String? metodePembayaran,  String? catatan,  SupplierModel? supplier,  LocationRefModel? gudang,  List<DetailRestockModel> detailrestocks)?  $default,) {final _that = this;
switch (_that) {
case _RestockModel() when $default != null:
return $default(_that.id,_that.nomorRestock,_that.supplierId,_that.gudangId,_that.tanggalRestock,_that.totalHarga,_that.statusPembayaran,_that.metodePembayaran,_that.catatan,_that.supplier,_that.gudang,_that.detailrestocks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RestockModel implements RestockModel {
  const _RestockModel({@JsonKey(fromJson: parseInt) required this.id, @JsonKey(name: 'nomor_restock') this.nomorRestock, @JsonKey(name: 'supplier_id', fromJson: parseNullableInt) this.supplierId, @JsonKey(name: 'gudang_id', fromJson: parseNullableInt) this.gudangId, @JsonKey(name: 'tanggal_restock') this.tanggalRestock, @JsonKey(name: 'total_harga', fromJson: parseDouble) this.totalHarga = 0, @JsonKey(name: 'status_pembayaran') this.statusPembayaran, @JsonKey(name: 'metode_pembayaran') this.metodePembayaran, this.catatan, this.supplier, this.gudang,  List<DetailRestockModel> detailrestocks = const []}): _detailrestocks = detailrestocks;
  factory _RestockModel.fromJson(Map<String, dynamic> json) => _$RestockModelFromJson(json);

@override@JsonKey(fromJson: parseInt) final  int id;
@override@JsonKey(name: 'nomor_restock') final  String? nomorRestock;
@override@JsonKey(name: 'supplier_id', fromJson: parseNullableInt) final  int? supplierId;
@override@JsonKey(name: 'gudang_id', fromJson: parseNullableInt) final  int? gudangId;
@override@JsonKey(name: 'tanggal_restock') final  String? tanggalRestock;
@override@JsonKey(name: 'total_harga', fromJson: parseDouble) final  double totalHarga;
@override@JsonKey(name: 'status_pembayaran') final  String? statusPembayaran;
@override@JsonKey(name: 'metode_pembayaran') final  String? metodePembayaran;
@override final  String? catatan;
@override final  SupplierModel? supplier;
@override final  LocationRefModel? gudang;
 final  List<DetailRestockModel> _detailrestocks;
@override@JsonKey() List<DetailRestockModel> get detailrestocks {
  if (_detailrestocks is EqualUnmodifiableListView) return _detailrestocks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_detailrestocks);
}


/// Create a copy of RestockModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RestockModelCopyWith<_RestockModel> get copyWith => __$RestockModelCopyWithImpl<_RestockModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RestockModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RestockModel&&(identical(other.id, id) || other.id == id)&&(identical(other.nomorRestock, nomorRestock) || other.nomorRestock == nomorRestock)&&(identical(other.supplierId, supplierId) || other.supplierId == supplierId)&&(identical(other.gudangId, gudangId) || other.gudangId == gudangId)&&(identical(other.tanggalRestock, tanggalRestock) || other.tanggalRestock == tanggalRestock)&&(identical(other.totalHarga, totalHarga) || other.totalHarga == totalHarga)&&(identical(other.statusPembayaran, statusPembayaran) || other.statusPembayaran == statusPembayaran)&&(identical(other.metodePembayaran, metodePembayaran) || other.metodePembayaran == metodePembayaran)&&(identical(other.catatan, catatan) || other.catatan == catatan)&&(identical(other.supplier, supplier) || other.supplier == supplier)&&(identical(other.gudang, gudang) || other.gudang == gudang)&&const DeepCollectionEquality().equals(other.detailrestocks, _detailrestocks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nomorRestock,supplierId,gudangId,tanggalRestock,totalHarga,statusPembayaran,metodePembayaran,catatan,supplier,gudang,const DeepCollectionEquality().hash(_detailrestocks));
}

@override
String toString() {
    return 'RestockModel(id: $id, nomorRestock: $nomorRestock, supplierId: $supplierId, gudangId: $gudangId, tanggalRestock: $tanggalRestock, totalHarga: $totalHarga, statusPembayaran: $statusPembayaran, metodePembayaran: $metodePembayaran, catatan: $catatan, supplier: $supplier, gudang: $gudang, detailrestocks: $detailrestocks)';
}


}

/// @nodoc
abstract mixin class _$RestockModelCopyWith<$Res> implements $RestockModelCopyWith<$Res> {
  factory _$RestockModelCopyWith(_RestockModel value, $Res Function(_RestockModel) _then) = __$RestockModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: parseInt) int id,@JsonKey(name: 'nomor_restock') String? nomorRestock,@JsonKey(name: 'supplier_id', fromJson: parseNullableInt) int? supplierId,@JsonKey(name: 'gudang_id', fromJson: parseNullableInt) int? gudangId,@JsonKey(name: 'tanggal_restock') String? tanggalRestock,@JsonKey(name: 'total_harga', fromJson: parseDouble) double totalHarga,@JsonKey(name: 'status_pembayaran') String? statusPembayaran,@JsonKey(name: 'metode_pembayaran') String? metodePembayaran, String? catatan, SupplierModel? supplier, LocationRefModel? gudang, List<DetailRestockModel> detailrestocks
});


@override $SupplierModelCopyWith<$Res>? get supplier;@override $LocationRefModelCopyWith<$Res>? get gudang;

}
/// @nodoc
class __$RestockModelCopyWithImpl<$Res>
    implements _$RestockModelCopyWith<$Res> {
  __$RestockModelCopyWithImpl(this._self, this._then);

  final _RestockModel _self;
  final $Res Function(_RestockModel) _then;

/// Create a copy of RestockModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nomorRestock = freezed,Object? supplierId = freezed,Object? gudangId = freezed,Object? tanggalRestock = freezed,Object? totalHarga = null,Object? statusPembayaran = freezed,Object? metodePembayaran = freezed,Object? catatan = freezed,Object? supplier = freezed,Object? gudang = freezed,Object? detailrestocks = null,}) {
  return _then(_RestockModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nomorRestock: freezed == nomorRestock ? _self.nomorRestock : nomorRestock // ignore: cast_nullable_to_non_nullable
as String?,supplierId: freezed == supplierId ? _self.supplierId : supplierId // ignore: cast_nullable_to_non_nullable
as int?,gudangId: freezed == gudangId ? _self.gudangId : gudangId // ignore: cast_nullable_to_non_nullable
as int?,tanggalRestock: freezed == tanggalRestock ? _self.tanggalRestock : tanggalRestock // ignore: cast_nullable_to_non_nullable
as String?,totalHarga: null == totalHarga ? _self.totalHarga : totalHarga // ignore: cast_nullable_to_non_nullable
as double,statusPembayaran: freezed == statusPembayaran ? _self.statusPembayaran : statusPembayaran // ignore: cast_nullable_to_non_nullable
as String?,metodePembayaran: freezed == metodePembayaran ? _self.metodePembayaran : metodePembayaran // ignore: cast_nullable_to_non_nullable
as String?,catatan: freezed == catatan ? _self.catatan : catatan // ignore: cast_nullable_to_non_nullable
as String?,supplier: freezed == supplier ? _self.supplier : supplier // ignore: cast_nullable_to_non_nullable
as SupplierModel?,gudang: freezed == gudang ? _self.gudang : gudang // ignore: cast_nullable_to_non_nullable
as LocationRefModel?,detailrestocks: null == detailrestocks ? _self._detailrestocks : detailrestocks // ignore: cast_nullable_to_non_nullable
as List<DetailRestockModel>,
  ));
}

/// Create a copy of RestockModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SupplierModelCopyWith<$Res>? get supplier {
    if (_self.supplier == null) {
    return null;
  }

  return $SupplierModelCopyWith<$Res>(_self.supplier!, (value) {
    return _then(_self.copyWith(supplier: value));
  });
}/// Create a copy of RestockModel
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
mixin _$CabangModel {

@JsonKey(fromJson: parseInt) int get id; String get nama; String? get alamat;@JsonKey(name: 'no_telepon') String? get noTelepon;
/// Create a copy of CabangModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CabangModelCopyWith<CabangModel> get copyWith => _$CabangModelCopyWithImpl<CabangModel>(this as CabangModel, _$identity);

  /// Serializes this CabangModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CabangModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CabangModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nama, _this.nama) || other.nama == _this.nama)&&(identical(other.alamat, _this.alamat) || other.alamat == _this.alamat)&&(identical(other.noTelepon, _this.noTelepon) || other.noTelepon == _this.noTelepon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CabangModel;
  return Object.hash(runtimeType,_this.id,_this.nama,_this.alamat,_this.noTelepon);
}

@override
String toString() {
  final _this = this as CabangModel;
  return 'CabangModel(id: ${_this.id}, nama: ${_this.nama}, alamat: ${_this.alamat}, noTelepon: ${_this.noTelepon})';
}


}

/// @nodoc
abstract mixin class $CabangModelCopyWith<$Res>  {
  factory $CabangModelCopyWith(CabangModel value, $Res Function(CabangModel) _then) = _$CabangModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: parseInt) int id, String nama, String? alamat,@JsonKey(name: 'no_telepon') String? noTelepon
});




}
/// @nodoc
class _$CabangModelCopyWithImpl<$Res>
    implements $CabangModelCopyWith<$Res> {
  _$CabangModelCopyWithImpl(this._self, this._then);

  final CabangModel _self;
  final $Res Function(CabangModel) _then;

/// Create a copy of CabangModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nama = null,Object? alamat = freezed,Object? noTelepon = freezed,}) {
  return _then(CabangModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,alamat: freezed == alamat ? _self.alamat : alamat // ignore: cast_nullable_to_non_nullable
as String?,noTelepon: freezed == noTelepon ? _self.noTelepon : noTelepon // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CabangModel].
extension CabangModelPatterns on CabangModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CabangModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CabangModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CabangModel value)  $default,){
final _that = this;
switch (_that) {
case _CabangModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CabangModel value)?  $default,){
final _that = this;
switch (_that) {
case _CabangModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id,  String nama,  String? alamat, @JsonKey(name: 'no_telepon')  String? noTelepon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CabangModel() when $default != null:
return $default(_that.id,_that.nama,_that.alamat,_that.noTelepon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id,  String nama,  String? alamat, @JsonKey(name: 'no_telepon')  String? noTelepon)  $default,) {final _that = this;
switch (_that) {
case _CabangModel():
return $default(_that.id,_that.nama,_that.alamat,_that.noTelepon);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: parseInt)  int id,  String nama,  String? alamat, @JsonKey(name: 'no_telepon')  String? noTelepon)?  $default,) {final _that = this;
switch (_that) {
case _CabangModel() when $default != null:
return $default(_that.id,_that.nama,_that.alamat,_that.noTelepon);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CabangModel implements CabangModel {
  const _CabangModel({@JsonKey(fromJson: parseInt) required this.id, required this.nama, this.alamat, @JsonKey(name: 'no_telepon') this.noTelepon});
  factory _CabangModel.fromJson(Map<String, dynamic> json) => _$CabangModelFromJson(json);

@override@JsonKey(fromJson: parseInt) final  int id;
@override final  String nama;
@override final  String? alamat;
@override@JsonKey(name: 'no_telepon') final  String? noTelepon;

/// Create a copy of CabangModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CabangModelCopyWith<_CabangModel> get copyWith => __$CabangModelCopyWithImpl<_CabangModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CabangModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CabangModel&&(identical(other.id, id) || other.id == id)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.alamat, alamat) || other.alamat == alamat)&&(identical(other.noTelepon, noTelepon) || other.noTelepon == noTelepon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nama,alamat,noTelepon);
}

@override
String toString() {
    return 'CabangModel(id: $id, nama: $nama, alamat: $alamat, noTelepon: $noTelepon)';
}


}

/// @nodoc
abstract mixin class _$CabangModelCopyWith<$Res> implements $CabangModelCopyWith<$Res> {
  factory _$CabangModelCopyWith(_CabangModel value, $Res Function(_CabangModel) _then) = __$CabangModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: parseInt) int id, String nama, String? alamat,@JsonKey(name: 'no_telepon') String? noTelepon
});




}
/// @nodoc
class __$CabangModelCopyWithImpl<$Res>
    implements _$CabangModelCopyWith<$Res> {
  __$CabangModelCopyWithImpl(this._self, this._then);

  final _CabangModel _self;
  final $Res Function(_CabangModel) _then;

/// Create a copy of CabangModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nama = null,Object? alamat = freezed,Object? noTelepon = freezed,}) {
  return _then(_CabangModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,alamat: freezed == alamat ? _self.alamat : alamat // ignore: cast_nullable_to_non_nullable
as String?,noTelepon: freezed == noTelepon ? _self.noTelepon : noTelepon // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$GudangModel {

@JsonKey(fromJson: parseInt) int get id; String get nama; String? get alamat;@JsonKey(name: 'no_telepon') String? get noTelepon;
/// Create a copy of GudangModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GudangModelCopyWith<GudangModel> get copyWith => _$GudangModelCopyWithImpl<GudangModel>(this as GudangModel, _$identity);

  /// Serializes this GudangModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GudangModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GudangModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nama, _this.nama) || other.nama == _this.nama)&&(identical(other.alamat, _this.alamat) || other.alamat == _this.alamat)&&(identical(other.noTelepon, _this.noTelepon) || other.noTelepon == _this.noTelepon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GudangModel;
  return Object.hash(runtimeType,_this.id,_this.nama,_this.alamat,_this.noTelepon);
}

@override
String toString() {
  final _this = this as GudangModel;
  return 'GudangModel(id: ${_this.id}, nama: ${_this.nama}, alamat: ${_this.alamat}, noTelepon: ${_this.noTelepon})';
}


}

/// @nodoc
abstract mixin class $GudangModelCopyWith<$Res>  {
  factory $GudangModelCopyWith(GudangModel value, $Res Function(GudangModel) _then) = _$GudangModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: parseInt) int id, String nama, String? alamat,@JsonKey(name: 'no_telepon') String? noTelepon
});




}
/// @nodoc
class _$GudangModelCopyWithImpl<$Res>
    implements $GudangModelCopyWith<$Res> {
  _$GudangModelCopyWithImpl(this._self, this._then);

  final GudangModel _self;
  final $Res Function(GudangModel) _then;

/// Create a copy of GudangModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nama = null,Object? alamat = freezed,Object? noTelepon = freezed,}) {
  return _then(GudangModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,alamat: freezed == alamat ? _self.alamat : alamat // ignore: cast_nullable_to_non_nullable
as String?,noTelepon: freezed == noTelepon ? _self.noTelepon : noTelepon // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GudangModel].
extension GudangModelPatterns on GudangModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GudangModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GudangModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GudangModel value)  $default,){
final _that = this;
switch (_that) {
case _GudangModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GudangModel value)?  $default,){
final _that = this;
switch (_that) {
case _GudangModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id,  String nama,  String? alamat, @JsonKey(name: 'no_telepon')  String? noTelepon)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GudangModel() when $default != null:
return $default(_that.id,_that.nama,_that.alamat,_that.noTelepon);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id,  String nama,  String? alamat, @JsonKey(name: 'no_telepon')  String? noTelepon)  $default,) {final _that = this;
switch (_that) {
case _GudangModel():
return $default(_that.id,_that.nama,_that.alamat,_that.noTelepon);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: parseInt)  int id,  String nama,  String? alamat, @JsonKey(name: 'no_telepon')  String? noTelepon)?  $default,) {final _that = this;
switch (_that) {
case _GudangModel() when $default != null:
return $default(_that.id,_that.nama,_that.alamat,_that.noTelepon);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GudangModel implements GudangModel {
  const _GudangModel({@JsonKey(fromJson: parseInt) required this.id, required this.nama, this.alamat, @JsonKey(name: 'no_telepon') this.noTelepon});
  factory _GudangModel.fromJson(Map<String, dynamic> json) => _$GudangModelFromJson(json);

@override@JsonKey(fromJson: parseInt) final  int id;
@override final  String nama;
@override final  String? alamat;
@override@JsonKey(name: 'no_telepon') final  String? noTelepon;

/// Create a copy of GudangModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GudangModelCopyWith<_GudangModel> get copyWith => __$GudangModelCopyWithImpl<_GudangModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GudangModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GudangModel&&(identical(other.id, id) || other.id == id)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.alamat, alamat) || other.alamat == alamat)&&(identical(other.noTelepon, noTelepon) || other.noTelepon == noTelepon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,nama,alamat,noTelepon);
}

@override
String toString() {
    return 'GudangModel(id: $id, nama: $nama, alamat: $alamat, noTelepon: $noTelepon)';
}


}

/// @nodoc
abstract mixin class _$GudangModelCopyWith<$Res> implements $GudangModelCopyWith<$Res> {
  factory _$GudangModelCopyWith(_GudangModel value, $Res Function(_GudangModel) _then) = __$GudangModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: parseInt) int id, String nama, String? alamat,@JsonKey(name: 'no_telepon') String? noTelepon
});




}
/// @nodoc
class __$GudangModelCopyWithImpl<$Res>
    implements _$GudangModelCopyWith<$Res> {
  __$GudangModelCopyWithImpl(this._self, this._then);

  final _GudangModel _self;
  final $Res Function(_GudangModel) _then;

/// Create a copy of GudangModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nama = null,Object? alamat = freezed,Object? noTelepon = freezed,}) {
  return _then(_GudangModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,alamat: freezed == alamat ? _self.alamat : alamat // ignore: cast_nullable_to_non_nullable
as String?,noTelepon: freezed == noTelepon ? _self.noTelepon : noTelepon // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
