// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'penjualan_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DetailPenjualanModel {

@JsonKey(fromJson: parseInt) int get id;@JsonKey(name: 'penjualan_id', fromJson: parseInt) int get penjualanId;@JsonKey(name: 'produk_id', fromJson: parseInt) int get produkId; String get satuan;@JsonKey(name: 'nama_satuan') String? get namaSatuan;@JsonKey(name: 'qty_satuan', fromJson: parseInt) int get qtySatuan;@JsonKey(fromJson: parseDouble) double get jumlah;@JsonKey(name: 'harga_unit', fromJson: parseDouble) double get hargaUnit;@JsonKey(name: 'harga_satuan', fromJson: parseDouble) double get hargaSatuan;@JsonKey(fromJson: parseDouble) double get diskon;@JsonKey(fromJson: parseDouble) double get subtotal;@JsonKey(fromJson: parseDouble) double get profit; ProdukModel? get produk;
/// Create a copy of DetailPenjualanModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetailPenjualanModelCopyWith<DetailPenjualanModel> get copyWith => _$DetailPenjualanModelCopyWithImpl<DetailPenjualanModel>(this as DetailPenjualanModel, _$identity);

  /// Serializes this DetailPenjualanModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DetailPenjualanModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailPenjualanModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.penjualanId, _this.penjualanId) || other.penjualanId == _this.penjualanId)&&(identical(other.produkId, _this.produkId) || other.produkId == _this.produkId)&&(identical(other.satuan, _this.satuan) || other.satuan == _this.satuan)&&(identical(other.namaSatuan, _this.namaSatuan) || other.namaSatuan == _this.namaSatuan)&&(identical(other.qtySatuan, _this.qtySatuan) || other.qtySatuan == _this.qtySatuan)&&(identical(other.jumlah, _this.jumlah) || other.jumlah == _this.jumlah)&&(identical(other.hargaUnit, _this.hargaUnit) || other.hargaUnit == _this.hargaUnit)&&(identical(other.hargaSatuan, _this.hargaSatuan) || other.hargaSatuan == _this.hargaSatuan)&&(identical(other.diskon, _this.diskon) || other.diskon == _this.diskon)&&(identical(other.subtotal, _this.subtotal) || other.subtotal == _this.subtotal)&&(identical(other.profit, _this.profit) || other.profit == _this.profit)&&(identical(other.produk, _this.produk) || other.produk == _this.produk));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DetailPenjualanModel;
  return Object.hash(runtimeType,_this.id,_this.penjualanId,_this.produkId,_this.satuan,_this.namaSatuan,_this.qtySatuan,_this.jumlah,_this.hargaUnit,_this.hargaSatuan,_this.diskon,_this.subtotal,_this.profit,_this.produk);
}

@override
String toString() {
  final _this = this as DetailPenjualanModel;
  return 'DetailPenjualanModel(id: ${_this.id}, penjualanId: ${_this.penjualanId}, produkId: ${_this.produkId}, satuan: ${_this.satuan}, namaSatuan: ${_this.namaSatuan}, qtySatuan: ${_this.qtySatuan}, jumlah: ${_this.jumlah}, hargaUnit: ${_this.hargaUnit}, hargaSatuan: ${_this.hargaSatuan}, diskon: ${_this.diskon}, subtotal: ${_this.subtotal}, profit: ${_this.profit}, produk: ${_this.produk})';
}


}

/// @nodoc
abstract mixin class $DetailPenjualanModelCopyWith<$Res>  {
  factory $DetailPenjualanModelCopyWith(DetailPenjualanModel value, $Res Function(DetailPenjualanModel) _then) = _$DetailPenjualanModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: parseInt) int id,@JsonKey(name: 'penjualan_id', fromJson: parseInt) int penjualanId,@JsonKey(name: 'produk_id', fromJson: parseInt) int produkId, String satuan,@JsonKey(name: 'nama_satuan') String? namaSatuan,@JsonKey(name: 'qty_satuan', fromJson: parseInt) int qtySatuan,@JsonKey(fromJson: parseDouble) double jumlah,@JsonKey(name: 'harga_unit', fromJson: parseDouble) double hargaUnit,@JsonKey(name: 'harga_satuan', fromJson: parseDouble) double hargaSatuan,@JsonKey(fromJson: parseDouble) double diskon,@JsonKey(fromJson: parseDouble) double subtotal,@JsonKey(fromJson: parseDouble) double profit, ProdukModel? produk
});


$ProdukModelCopyWith<$Res>? get produk;

}
/// @nodoc
class _$DetailPenjualanModelCopyWithImpl<$Res>
    implements $DetailPenjualanModelCopyWith<$Res> {
  _$DetailPenjualanModelCopyWithImpl(this._self, this._then);

  final DetailPenjualanModel _self;
  final $Res Function(DetailPenjualanModel) _then;

/// Create a copy of DetailPenjualanModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? penjualanId = null,Object? produkId = null,Object? satuan = null,Object? namaSatuan = freezed,Object? qtySatuan = null,Object? jumlah = null,Object? hargaUnit = null,Object? hargaSatuan = null,Object? diskon = null,Object? subtotal = null,Object? profit = null,Object? produk = freezed,}) {
  return _then(DetailPenjualanModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,penjualanId: null == penjualanId ? _self.penjualanId : penjualanId // ignore: cast_nullable_to_non_nullable
as int,produkId: null == produkId ? _self.produkId : produkId // ignore: cast_nullable_to_non_nullable
as int,satuan: null == satuan ? _self.satuan : satuan // ignore: cast_nullable_to_non_nullable
as String,namaSatuan: freezed == namaSatuan ? _self.namaSatuan : namaSatuan // ignore: cast_nullable_to_non_nullable
as String?,qtySatuan: null == qtySatuan ? _self.qtySatuan : qtySatuan // ignore: cast_nullable_to_non_nullable
as int,jumlah: null == jumlah ? _self.jumlah : jumlah // ignore: cast_nullable_to_non_nullable
as double,hargaUnit: null == hargaUnit ? _self.hargaUnit : hargaUnit // ignore: cast_nullable_to_non_nullable
as double,hargaSatuan: null == hargaSatuan ? _self.hargaSatuan : hargaSatuan // ignore: cast_nullable_to_non_nullable
as double,diskon: null == diskon ? _self.diskon : diskon // ignore: cast_nullable_to_non_nullable
as double,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,profit: null == profit ? _self.profit : profit // ignore: cast_nullable_to_non_nullable
as double,produk: freezed == produk ? _self.produk : produk // ignore: cast_nullable_to_non_nullable
as ProdukModel?,
  ));
}
/// Create a copy of DetailPenjualanModel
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


/// Adds pattern-matching-related methods to [DetailPenjualanModel].
extension DetailPenjualanModelPatterns on DetailPenjualanModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DetailPenjualanModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DetailPenjualanModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DetailPenjualanModel value)  $default,){
final _that = this;
switch (_that) {
case _DetailPenjualanModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DetailPenjualanModel value)?  $default,){
final _that = this;
switch (_that) {
case _DetailPenjualanModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'penjualan_id', fromJson: parseInt)  int penjualanId, @JsonKey(name: 'produk_id', fromJson: parseInt)  int produkId,  String satuan, @JsonKey(name: 'nama_satuan')  String? namaSatuan, @JsonKey(name: 'qty_satuan', fromJson: parseInt)  int qtySatuan, @JsonKey(fromJson: parseDouble)  double jumlah, @JsonKey(name: 'harga_unit', fromJson: parseDouble)  double hargaUnit, @JsonKey(name: 'harga_satuan', fromJson: parseDouble)  double hargaSatuan, @JsonKey(fromJson: parseDouble)  double diskon, @JsonKey(fromJson: parseDouble)  double subtotal, @JsonKey(fromJson: parseDouble)  double profit,  ProdukModel? produk)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DetailPenjualanModel() when $default != null:
return $default(_that.id,_that.penjualanId,_that.produkId,_that.satuan,_that.namaSatuan,_that.qtySatuan,_that.jumlah,_that.hargaUnit,_that.hargaSatuan,_that.diskon,_that.subtotal,_that.profit,_that.produk);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'penjualan_id', fromJson: parseInt)  int penjualanId, @JsonKey(name: 'produk_id', fromJson: parseInt)  int produkId,  String satuan, @JsonKey(name: 'nama_satuan')  String? namaSatuan, @JsonKey(name: 'qty_satuan', fromJson: parseInt)  int qtySatuan, @JsonKey(fromJson: parseDouble)  double jumlah, @JsonKey(name: 'harga_unit', fromJson: parseDouble)  double hargaUnit, @JsonKey(name: 'harga_satuan', fromJson: parseDouble)  double hargaSatuan, @JsonKey(fromJson: parseDouble)  double diskon, @JsonKey(fromJson: parseDouble)  double subtotal, @JsonKey(fromJson: parseDouble)  double profit,  ProdukModel? produk)  $default,) {final _that = this;
switch (_that) {
case _DetailPenjualanModel():
return $default(_that.id,_that.penjualanId,_that.produkId,_that.satuan,_that.namaSatuan,_that.qtySatuan,_that.jumlah,_that.hargaUnit,_that.hargaSatuan,_that.diskon,_that.subtotal,_that.profit,_that.produk);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: parseInt)  int id, @JsonKey(name: 'penjualan_id', fromJson: parseInt)  int penjualanId, @JsonKey(name: 'produk_id', fromJson: parseInt)  int produkId,  String satuan, @JsonKey(name: 'nama_satuan')  String? namaSatuan, @JsonKey(name: 'qty_satuan', fromJson: parseInt)  int qtySatuan, @JsonKey(fromJson: parseDouble)  double jumlah, @JsonKey(name: 'harga_unit', fromJson: parseDouble)  double hargaUnit, @JsonKey(name: 'harga_satuan', fromJson: parseDouble)  double hargaSatuan, @JsonKey(fromJson: parseDouble)  double diskon, @JsonKey(fromJson: parseDouble)  double subtotal, @JsonKey(fromJson: parseDouble)  double profit,  ProdukModel? produk)?  $default,) {final _that = this;
switch (_that) {
case _DetailPenjualanModel() when $default != null:
return $default(_that.id,_that.penjualanId,_that.produkId,_that.satuan,_that.namaSatuan,_that.qtySatuan,_that.jumlah,_that.hargaUnit,_that.hargaSatuan,_that.diskon,_that.subtotal,_that.profit,_that.produk);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DetailPenjualanModel implements DetailPenjualanModel {
  const _DetailPenjualanModel({@JsonKey(fromJson: parseInt) required this.id, @JsonKey(name: 'penjualan_id', fromJson: parseInt) this.penjualanId = 0, @JsonKey(name: 'produk_id', fromJson: parseInt) this.produkId = 0, this.satuan = 'kecil', @JsonKey(name: 'nama_satuan') this.namaSatuan, @JsonKey(name: 'qty_satuan', fromJson: parseInt) this.qtySatuan = 1, @JsonKey(fromJson: parseDouble) this.jumlah = 0, @JsonKey(name: 'harga_unit', fromJson: parseDouble) this.hargaUnit = 0, @JsonKey(name: 'harga_satuan', fromJson: parseDouble) this.hargaSatuan = 0, @JsonKey(fromJson: parseDouble) this.diskon = 0, @JsonKey(fromJson: parseDouble) this.subtotal = 0, @JsonKey(fromJson: parseDouble) this.profit = 0, this.produk});
  factory _DetailPenjualanModel.fromJson(Map<String, dynamic> json) => _$DetailPenjualanModelFromJson(json);

@override@JsonKey(fromJson: parseInt) final  int id;
@override@JsonKey(name: 'penjualan_id', fromJson: parseInt) final  int penjualanId;
@override@JsonKey(name: 'produk_id', fromJson: parseInt) final  int produkId;
@override@JsonKey() final  String satuan;
@override@JsonKey(name: 'nama_satuan') final  String? namaSatuan;
@override@JsonKey(name: 'qty_satuan', fromJson: parseInt) final  int qtySatuan;
@override@JsonKey(fromJson: parseDouble) final  double jumlah;
@override@JsonKey(name: 'harga_unit', fromJson: parseDouble) final  double hargaUnit;
@override@JsonKey(name: 'harga_satuan', fromJson: parseDouble) final  double hargaSatuan;
@override@JsonKey(fromJson: parseDouble) final  double diskon;
@override@JsonKey(fromJson: parseDouble) final  double subtotal;
@override@JsonKey(fromJson: parseDouble) final  double profit;
@override final  ProdukModel? produk;

/// Create a copy of DetailPenjualanModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DetailPenjualanModelCopyWith<_DetailPenjualanModel> get copyWith => __$DetailPenjualanModelCopyWithImpl<_DetailPenjualanModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DetailPenjualanModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DetailPenjualanModel&&(identical(other.id, id) || other.id == id)&&(identical(other.penjualanId, penjualanId) || other.penjualanId == penjualanId)&&(identical(other.produkId, produkId) || other.produkId == produkId)&&(identical(other.satuan, satuan) || other.satuan == satuan)&&(identical(other.namaSatuan, namaSatuan) || other.namaSatuan == namaSatuan)&&(identical(other.qtySatuan, qtySatuan) || other.qtySatuan == qtySatuan)&&(identical(other.jumlah, jumlah) || other.jumlah == jumlah)&&(identical(other.hargaUnit, hargaUnit) || other.hargaUnit == hargaUnit)&&(identical(other.hargaSatuan, hargaSatuan) || other.hargaSatuan == hargaSatuan)&&(identical(other.diskon, diskon) || other.diskon == diskon)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.profit, profit) || other.profit == profit)&&(identical(other.produk, produk) || other.produk == produk));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,penjualanId,produkId,satuan,namaSatuan,qtySatuan,jumlah,hargaUnit,hargaSatuan,diskon,subtotal,profit,produk);
}

@override
String toString() {
    return 'DetailPenjualanModel(id: $id, penjualanId: $penjualanId, produkId: $produkId, satuan: $satuan, namaSatuan: $namaSatuan, qtySatuan: $qtySatuan, jumlah: $jumlah, hargaUnit: $hargaUnit, hargaSatuan: $hargaSatuan, diskon: $diskon, subtotal: $subtotal, profit: $profit, produk: $produk)';
}


}

/// @nodoc
abstract mixin class _$DetailPenjualanModelCopyWith<$Res> implements $DetailPenjualanModelCopyWith<$Res> {
  factory _$DetailPenjualanModelCopyWith(_DetailPenjualanModel value, $Res Function(_DetailPenjualanModel) _then) = __$DetailPenjualanModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: parseInt) int id,@JsonKey(name: 'penjualan_id', fromJson: parseInt) int penjualanId,@JsonKey(name: 'produk_id', fromJson: parseInt) int produkId, String satuan,@JsonKey(name: 'nama_satuan') String? namaSatuan,@JsonKey(name: 'qty_satuan', fromJson: parseInt) int qtySatuan,@JsonKey(fromJson: parseDouble) double jumlah,@JsonKey(name: 'harga_unit', fromJson: parseDouble) double hargaUnit,@JsonKey(name: 'harga_satuan', fromJson: parseDouble) double hargaSatuan,@JsonKey(fromJson: parseDouble) double diskon,@JsonKey(fromJson: parseDouble) double subtotal,@JsonKey(fromJson: parseDouble) double profit, ProdukModel? produk
});


@override $ProdukModelCopyWith<$Res>? get produk;

}
/// @nodoc
class __$DetailPenjualanModelCopyWithImpl<$Res>
    implements _$DetailPenjualanModelCopyWith<$Res> {
  __$DetailPenjualanModelCopyWithImpl(this._self, this._then);

  final _DetailPenjualanModel _self;
  final $Res Function(_DetailPenjualanModel) _then;

/// Create a copy of DetailPenjualanModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? penjualanId = null,Object? produkId = null,Object? satuan = null,Object? namaSatuan = freezed,Object? qtySatuan = null,Object? jumlah = null,Object? hargaUnit = null,Object? hargaSatuan = null,Object? diskon = null,Object? subtotal = null,Object? profit = null,Object? produk = freezed,}) {
  return _then(_DetailPenjualanModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,penjualanId: null == penjualanId ? _self.penjualanId : penjualanId // ignore: cast_nullable_to_non_nullable
as int,produkId: null == produkId ? _self.produkId : produkId // ignore: cast_nullable_to_non_nullable
as int,satuan: null == satuan ? _self.satuan : satuan // ignore: cast_nullable_to_non_nullable
as String,namaSatuan: freezed == namaSatuan ? _self.namaSatuan : namaSatuan // ignore: cast_nullable_to_non_nullable
as String?,qtySatuan: null == qtySatuan ? _self.qtySatuan : qtySatuan // ignore: cast_nullable_to_non_nullable
as int,jumlah: null == jumlah ? _self.jumlah : jumlah // ignore: cast_nullable_to_non_nullable
as double,hargaUnit: null == hargaUnit ? _self.hargaUnit : hargaUnit // ignore: cast_nullable_to_non_nullable
as double,hargaSatuan: null == hargaSatuan ? _self.hargaSatuan : hargaSatuan // ignore: cast_nullable_to_non_nullable
as double,diskon: null == diskon ? _self.diskon : diskon // ignore: cast_nullable_to_non_nullable
as double,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,profit: null == profit ? _self.profit : profit // ignore: cast_nullable_to_non_nullable
as double,produk: freezed == produk ? _self.produk : produk // ignore: cast_nullable_to_non_nullable
as ProdukModel?,
  ));
}

/// Create a copy of DetailPenjualanModel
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
mixin _$PenjualanModel {

@JsonKey(fromJson: parseInt) int get id; String get tipe;@JsonKey(name: 'nomor_transaksi') String get nomorTransaksi;@JsonKey(name: 'nomor_faktur_jalan') String? get nomorFakturJalan;@JsonKey(name: 'pelanggan_id', fromJson: parseNullableInt) int? get pelangganId;@JsonKey(name: 'cabang_id', fromJson: parseNullableInt) int? get cabangId;@JsonKey(name: 'gudang_id', fromJson: parseNullableInt) int? get gudangId;@JsonKey(name: 'user_id', fromJson: parseNullableInt) int? get userId; String? get tanggal;@JsonKey(name: 'total_harga', fromJson: parseDouble) double get totalHarga;@JsonKey(name: 'total_diskon', fromJson: parseDouble) double get totalDiskon;@JsonKey(name: 'total_profit', fromJson: parseDouble) double get totalProfit;@JsonKey(fromJson: parseDouble) double get pembayaran;@JsonKey(fromJson: parseDouble) double get kembalian;@JsonKey(name: 'status_pembayaran') String get statusPembayaran;@JsonKey(name: 'metode_pembayaran') String get metodePembayaran;@JsonKey(name: 'status_verifikasi') String get statusVerifikasi;@JsonKey(name: 'nopol_mobil') String? get nopolMobil;@JsonKey(name: 'nama_driver') String? get namaDriver; String? get catatan; PelangganModel? get pelanggan; LocationRefModel? get cabang; LocationRefModel? get gudang; List<DetailPenjualanModel> get details;
/// Create a copy of PenjualanModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PenjualanModelCopyWith<PenjualanModel> get copyWith => _$PenjualanModelCopyWithImpl<PenjualanModel>(this as PenjualanModel, _$identity);

  /// Serializes this PenjualanModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PenjualanModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PenjualanModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.tipe, _this.tipe) || other.tipe == _this.tipe)&&(identical(other.nomorTransaksi, _this.nomorTransaksi) || other.nomorTransaksi == _this.nomorTransaksi)&&(identical(other.nomorFakturJalan, _this.nomorFakturJalan) || other.nomorFakturJalan == _this.nomorFakturJalan)&&(identical(other.pelangganId, _this.pelangganId) || other.pelangganId == _this.pelangganId)&&(identical(other.cabangId, _this.cabangId) || other.cabangId == _this.cabangId)&&(identical(other.gudangId, _this.gudangId) || other.gudangId == _this.gudangId)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.tanggal, _this.tanggal) || other.tanggal == _this.tanggal)&&(identical(other.totalHarga, _this.totalHarga) || other.totalHarga == _this.totalHarga)&&(identical(other.totalDiskon, _this.totalDiskon) || other.totalDiskon == _this.totalDiskon)&&(identical(other.totalProfit, _this.totalProfit) || other.totalProfit == _this.totalProfit)&&(identical(other.pembayaran, _this.pembayaran) || other.pembayaran == _this.pembayaran)&&(identical(other.kembalian, _this.kembalian) || other.kembalian == _this.kembalian)&&(identical(other.statusPembayaran, _this.statusPembayaran) || other.statusPembayaran == _this.statusPembayaran)&&(identical(other.metodePembayaran, _this.metodePembayaran) || other.metodePembayaran == _this.metodePembayaran)&&(identical(other.statusVerifikasi, _this.statusVerifikasi) || other.statusVerifikasi == _this.statusVerifikasi)&&(identical(other.nopolMobil, _this.nopolMobil) || other.nopolMobil == _this.nopolMobil)&&(identical(other.namaDriver, _this.namaDriver) || other.namaDriver == _this.namaDriver)&&(identical(other.catatan, _this.catatan) || other.catatan == _this.catatan)&&(identical(other.pelanggan, _this.pelanggan) || other.pelanggan == _this.pelanggan)&&(identical(other.cabang, _this.cabang) || other.cabang == _this.cabang)&&(identical(other.gudang, _this.gudang) || other.gudang == _this.gudang)&&const DeepCollectionEquality().equals(other.details, _this.details));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PenjualanModel;
  return Object.hashAll([runtimeType,_this.id,_this.tipe,_this.nomorTransaksi,_this.nomorFakturJalan,_this.pelangganId,_this.cabangId,_this.gudangId,_this.userId,_this.tanggal,_this.totalHarga,_this.totalDiskon,_this.totalProfit,_this.pembayaran,_this.kembalian,_this.statusPembayaran,_this.metodePembayaran,_this.statusVerifikasi,_this.nopolMobil,_this.namaDriver,_this.catatan,_this.pelanggan,_this.cabang,_this.gudang,const DeepCollectionEquality().hash(_this.details)]);
}

@override
String toString() {
  final _this = this as PenjualanModel;
  return 'PenjualanModel(id: ${_this.id}, tipe: ${_this.tipe}, nomorTransaksi: ${_this.nomorTransaksi}, nomorFakturJalan: ${_this.nomorFakturJalan}, pelangganId: ${_this.pelangganId}, cabangId: ${_this.cabangId}, gudangId: ${_this.gudangId}, userId: ${_this.userId}, tanggal: ${_this.tanggal}, totalHarga: ${_this.totalHarga}, totalDiskon: ${_this.totalDiskon}, totalProfit: ${_this.totalProfit}, pembayaran: ${_this.pembayaran}, kembalian: ${_this.kembalian}, statusPembayaran: ${_this.statusPembayaran}, metodePembayaran: ${_this.metodePembayaran}, statusVerifikasi: ${_this.statusVerifikasi}, nopolMobil: ${_this.nopolMobil}, namaDriver: ${_this.namaDriver}, catatan: ${_this.catatan}, pelanggan: ${_this.pelanggan}, cabang: ${_this.cabang}, gudang: ${_this.gudang}, details: ${_this.details})';
}


}

/// @nodoc
abstract mixin class $PenjualanModelCopyWith<$Res>  {
  factory $PenjualanModelCopyWith(PenjualanModel value, $Res Function(PenjualanModel) _then) = _$PenjualanModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: parseInt) int id, String tipe,@JsonKey(name: 'nomor_transaksi') String nomorTransaksi,@JsonKey(name: 'nomor_faktur_jalan') String? nomorFakturJalan,@JsonKey(name: 'pelanggan_id', fromJson: parseNullableInt) int? pelangganId,@JsonKey(name: 'cabang_id', fromJson: parseNullableInt) int? cabangId,@JsonKey(name: 'gudang_id', fromJson: parseNullableInt) int? gudangId,@JsonKey(name: 'user_id', fromJson: parseNullableInt) int? userId, String? tanggal,@JsonKey(name: 'total_harga', fromJson: parseDouble) double totalHarga,@JsonKey(name: 'total_diskon', fromJson: parseDouble) double totalDiskon,@JsonKey(name: 'total_profit', fromJson: parseDouble) double totalProfit,@JsonKey(fromJson: parseDouble) double pembayaran,@JsonKey(fromJson: parseDouble) double kembalian,@JsonKey(name: 'status_pembayaran') String statusPembayaran,@JsonKey(name: 'metode_pembayaran') String metodePembayaran,@JsonKey(name: 'status_verifikasi') String statusVerifikasi,@JsonKey(name: 'nopol_mobil') String? nopolMobil,@JsonKey(name: 'nama_driver') String? namaDriver, String? catatan, PelangganModel? pelanggan, LocationRefModel? cabang, LocationRefModel? gudang, List<DetailPenjualanModel> details
});


$PelangganModelCopyWith<$Res>? get pelanggan;$LocationRefModelCopyWith<$Res>? get cabang;$LocationRefModelCopyWith<$Res>? get gudang;

}
/// @nodoc
class _$PenjualanModelCopyWithImpl<$Res>
    implements $PenjualanModelCopyWith<$Res> {
  _$PenjualanModelCopyWithImpl(this._self, this._then);

  final PenjualanModel _self;
  final $Res Function(PenjualanModel) _then;

/// Create a copy of PenjualanModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tipe = null,Object? nomorTransaksi = null,Object? nomorFakturJalan = freezed,Object? pelangganId = freezed,Object? cabangId = freezed,Object? gudangId = freezed,Object? userId = freezed,Object? tanggal = freezed,Object? totalHarga = null,Object? totalDiskon = null,Object? totalProfit = null,Object? pembayaran = null,Object? kembalian = null,Object? statusPembayaran = null,Object? metodePembayaran = null,Object? statusVerifikasi = null,Object? nopolMobil = freezed,Object? namaDriver = freezed,Object? catatan = freezed,Object? pelanggan = freezed,Object? cabang = freezed,Object? gudang = freezed,Object? details = null,}) {
  return _then(PenjualanModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tipe: null == tipe ? _self.tipe : tipe // ignore: cast_nullable_to_non_nullable
as String,nomorTransaksi: null == nomorTransaksi ? _self.nomorTransaksi : nomorTransaksi // ignore: cast_nullable_to_non_nullable
as String,nomorFakturJalan: freezed == nomorFakturJalan ? _self.nomorFakturJalan : nomorFakturJalan // ignore: cast_nullable_to_non_nullable
as String?,pelangganId: freezed == pelangganId ? _self.pelangganId : pelangganId // ignore: cast_nullable_to_non_nullable
as int?,cabangId: freezed == cabangId ? _self.cabangId : cabangId // ignore: cast_nullable_to_non_nullable
as int?,gudangId: freezed == gudangId ? _self.gudangId : gudangId // ignore: cast_nullable_to_non_nullable
as int?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int?,tanggal: freezed == tanggal ? _self.tanggal : tanggal // ignore: cast_nullable_to_non_nullable
as String?,totalHarga: null == totalHarga ? _self.totalHarga : totalHarga // ignore: cast_nullable_to_non_nullable
as double,totalDiskon: null == totalDiskon ? _self.totalDiskon : totalDiskon // ignore: cast_nullable_to_non_nullable
as double,totalProfit: null == totalProfit ? _self.totalProfit : totalProfit // ignore: cast_nullable_to_non_nullable
as double,pembayaran: null == pembayaran ? _self.pembayaran : pembayaran // ignore: cast_nullable_to_non_nullable
as double,kembalian: null == kembalian ? _self.kembalian : kembalian // ignore: cast_nullable_to_non_nullable
as double,statusPembayaran: null == statusPembayaran ? _self.statusPembayaran : statusPembayaran // ignore: cast_nullable_to_non_nullable
as String,metodePembayaran: null == metodePembayaran ? _self.metodePembayaran : metodePembayaran // ignore: cast_nullable_to_non_nullable
as String,statusVerifikasi: null == statusVerifikasi ? _self.statusVerifikasi : statusVerifikasi // ignore: cast_nullable_to_non_nullable
as String,nopolMobil: freezed == nopolMobil ? _self.nopolMobil : nopolMobil // ignore: cast_nullable_to_non_nullable
as String?,namaDriver: freezed == namaDriver ? _self.namaDriver : namaDriver // ignore: cast_nullable_to_non_nullable
as String?,catatan: freezed == catatan ? _self.catatan : catatan // ignore: cast_nullable_to_non_nullable
as String?,pelanggan: freezed == pelanggan ? _self.pelanggan : pelanggan // ignore: cast_nullable_to_non_nullable
as PelangganModel?,cabang: freezed == cabang ? _self.cabang : cabang // ignore: cast_nullable_to_non_nullable
as LocationRefModel?,gudang: freezed == gudang ? _self.gudang : gudang // ignore: cast_nullable_to_non_nullable
as LocationRefModel?,details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as List<DetailPenjualanModel>,
  ));
}
/// Create a copy of PenjualanModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PelangganModelCopyWith<$Res>? get pelanggan {
    if (_self.pelanggan == null) {
    return null;
  }

  return $PelangganModelCopyWith<$Res>(_self.pelanggan!, (value) {
    return _then(_self.copyWith(pelanggan: value));
  });
}/// Create a copy of PenjualanModel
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
}/// Create a copy of PenjualanModel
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


/// Adds pattern-matching-related methods to [PenjualanModel].
extension PenjualanModelPatterns on PenjualanModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PenjualanModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PenjualanModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PenjualanModel value)  $default,){
final _that = this;
switch (_that) {
case _PenjualanModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PenjualanModel value)?  $default,){
final _that = this;
switch (_that) {
case _PenjualanModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id,  String tipe, @JsonKey(name: 'nomor_transaksi')  String nomorTransaksi, @JsonKey(name: 'nomor_faktur_jalan')  String? nomorFakturJalan, @JsonKey(name: 'pelanggan_id', fromJson: parseNullableInt)  int? pelangganId, @JsonKey(name: 'cabang_id', fromJson: parseNullableInt)  int? cabangId, @JsonKey(name: 'gudang_id', fromJson: parseNullableInt)  int? gudangId, @JsonKey(name: 'user_id', fromJson: parseNullableInt)  int? userId,  String? tanggal, @JsonKey(name: 'total_harga', fromJson: parseDouble)  double totalHarga, @JsonKey(name: 'total_diskon', fromJson: parseDouble)  double totalDiskon, @JsonKey(name: 'total_profit', fromJson: parseDouble)  double totalProfit, @JsonKey(fromJson: parseDouble)  double pembayaran, @JsonKey(fromJson: parseDouble)  double kembalian, @JsonKey(name: 'status_pembayaran')  String statusPembayaran, @JsonKey(name: 'metode_pembayaran')  String metodePembayaran, @JsonKey(name: 'status_verifikasi')  String statusVerifikasi, @JsonKey(name: 'nopol_mobil')  String? nopolMobil, @JsonKey(name: 'nama_driver')  String? namaDriver,  String? catatan,  PelangganModel? pelanggan,  LocationRefModel? cabang,  LocationRefModel? gudang,  List<DetailPenjualanModel> details)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PenjualanModel() when $default != null:
return $default(_that.id,_that.tipe,_that.nomorTransaksi,_that.nomorFakturJalan,_that.pelangganId,_that.cabangId,_that.gudangId,_that.userId,_that.tanggal,_that.totalHarga,_that.totalDiskon,_that.totalProfit,_that.pembayaran,_that.kembalian,_that.statusPembayaran,_that.metodePembayaran,_that.statusVerifikasi,_that.nopolMobil,_that.namaDriver,_that.catatan,_that.pelanggan,_that.cabang,_that.gudang,_that.details);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: parseInt)  int id,  String tipe, @JsonKey(name: 'nomor_transaksi')  String nomorTransaksi, @JsonKey(name: 'nomor_faktur_jalan')  String? nomorFakturJalan, @JsonKey(name: 'pelanggan_id', fromJson: parseNullableInt)  int? pelangganId, @JsonKey(name: 'cabang_id', fromJson: parseNullableInt)  int? cabangId, @JsonKey(name: 'gudang_id', fromJson: parseNullableInt)  int? gudangId, @JsonKey(name: 'user_id', fromJson: parseNullableInt)  int? userId,  String? tanggal, @JsonKey(name: 'total_harga', fromJson: parseDouble)  double totalHarga, @JsonKey(name: 'total_diskon', fromJson: parseDouble)  double totalDiskon, @JsonKey(name: 'total_profit', fromJson: parseDouble)  double totalProfit, @JsonKey(fromJson: parseDouble)  double pembayaran, @JsonKey(fromJson: parseDouble)  double kembalian, @JsonKey(name: 'status_pembayaran')  String statusPembayaran, @JsonKey(name: 'metode_pembayaran')  String metodePembayaran, @JsonKey(name: 'status_verifikasi')  String statusVerifikasi, @JsonKey(name: 'nopol_mobil')  String? nopolMobil, @JsonKey(name: 'nama_driver')  String? namaDriver,  String? catatan,  PelangganModel? pelanggan,  LocationRefModel? cabang,  LocationRefModel? gudang,  List<DetailPenjualanModel> details)  $default,) {final _that = this;
switch (_that) {
case _PenjualanModel():
return $default(_that.id,_that.tipe,_that.nomorTransaksi,_that.nomorFakturJalan,_that.pelangganId,_that.cabangId,_that.gudangId,_that.userId,_that.tanggal,_that.totalHarga,_that.totalDiskon,_that.totalProfit,_that.pembayaran,_that.kembalian,_that.statusPembayaran,_that.metodePembayaran,_that.statusVerifikasi,_that.nopolMobil,_that.namaDriver,_that.catatan,_that.pelanggan,_that.cabang,_that.gudang,_that.details);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: parseInt)  int id,  String tipe, @JsonKey(name: 'nomor_transaksi')  String nomorTransaksi, @JsonKey(name: 'nomor_faktur_jalan')  String? nomorFakturJalan, @JsonKey(name: 'pelanggan_id', fromJson: parseNullableInt)  int? pelangganId, @JsonKey(name: 'cabang_id', fromJson: parseNullableInt)  int? cabangId, @JsonKey(name: 'gudang_id', fromJson: parseNullableInt)  int? gudangId, @JsonKey(name: 'user_id', fromJson: parseNullableInt)  int? userId,  String? tanggal, @JsonKey(name: 'total_harga', fromJson: parseDouble)  double totalHarga, @JsonKey(name: 'total_diskon', fromJson: parseDouble)  double totalDiskon, @JsonKey(name: 'total_profit', fromJson: parseDouble)  double totalProfit, @JsonKey(fromJson: parseDouble)  double pembayaran, @JsonKey(fromJson: parseDouble)  double kembalian, @JsonKey(name: 'status_pembayaran')  String statusPembayaran, @JsonKey(name: 'metode_pembayaran')  String metodePembayaran, @JsonKey(name: 'status_verifikasi')  String statusVerifikasi, @JsonKey(name: 'nopol_mobil')  String? nopolMobil, @JsonKey(name: 'nama_driver')  String? namaDriver,  String? catatan,  PelangganModel? pelanggan,  LocationRefModel? cabang,  LocationRefModel? gudang,  List<DetailPenjualanModel> details)?  $default,) {final _that = this;
switch (_that) {
case _PenjualanModel() when $default != null:
return $default(_that.id,_that.tipe,_that.nomorTransaksi,_that.nomorFakturJalan,_that.pelangganId,_that.cabangId,_that.gudangId,_that.userId,_that.tanggal,_that.totalHarga,_that.totalDiskon,_that.totalProfit,_that.pembayaran,_that.kembalian,_that.statusPembayaran,_that.metodePembayaran,_that.statusVerifikasi,_that.nopolMobil,_that.namaDriver,_that.catatan,_that.pelanggan,_that.cabang,_that.gudang,_that.details);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PenjualanModel implements PenjualanModel {
  const _PenjualanModel({@JsonKey(fromJson: parseInt) required this.id, this.tipe = 'kasir', @JsonKey(name: 'nomor_transaksi') required this.nomorTransaksi, @JsonKey(name: 'nomor_faktur_jalan') this.nomorFakturJalan, @JsonKey(name: 'pelanggan_id', fromJson: parseNullableInt) this.pelangganId, @JsonKey(name: 'cabang_id', fromJson: parseNullableInt) this.cabangId, @JsonKey(name: 'gudang_id', fromJson: parseNullableInt) this.gudangId, @JsonKey(name: 'user_id', fromJson: parseNullableInt) this.userId, this.tanggal, @JsonKey(name: 'total_harga', fromJson: parseDouble) this.totalHarga = 0, @JsonKey(name: 'total_diskon', fromJson: parseDouble) this.totalDiskon = 0, @JsonKey(name: 'total_profit', fromJson: parseDouble) this.totalProfit = 0, @JsonKey(fromJson: parseDouble) this.pembayaran = 0, @JsonKey(fromJson: parseDouble) this.kembalian = 0, @JsonKey(name: 'status_pembayaran') this.statusPembayaran = 'lunas', @JsonKey(name: 'metode_pembayaran') this.metodePembayaran = 'tunai', @JsonKey(name: 'status_verifikasi') this.statusVerifikasi = 'diverifikasi', @JsonKey(name: 'nopol_mobil') this.nopolMobil, @JsonKey(name: 'nama_driver') this.namaDriver, this.catatan, this.pelanggan, this.cabang, this.gudang,  List<DetailPenjualanModel> details = const []}): _details = details;
  factory _PenjualanModel.fromJson(Map<String, dynamic> json) => _$PenjualanModelFromJson(json);

@override@JsonKey(fromJson: parseInt) final  int id;
@override@JsonKey() final  String tipe;
@override@JsonKey(name: 'nomor_transaksi') final  String nomorTransaksi;
@override@JsonKey(name: 'nomor_faktur_jalan') final  String? nomorFakturJalan;
@override@JsonKey(name: 'pelanggan_id', fromJson: parseNullableInt) final  int? pelangganId;
@override@JsonKey(name: 'cabang_id', fromJson: parseNullableInt) final  int? cabangId;
@override@JsonKey(name: 'gudang_id', fromJson: parseNullableInt) final  int? gudangId;
@override@JsonKey(name: 'user_id', fromJson: parseNullableInt) final  int? userId;
@override final  String? tanggal;
@override@JsonKey(name: 'total_harga', fromJson: parseDouble) final  double totalHarga;
@override@JsonKey(name: 'total_diskon', fromJson: parseDouble) final  double totalDiskon;
@override@JsonKey(name: 'total_profit', fromJson: parseDouble) final  double totalProfit;
@override@JsonKey(fromJson: parseDouble) final  double pembayaran;
@override@JsonKey(fromJson: parseDouble) final  double kembalian;
@override@JsonKey(name: 'status_pembayaran') final  String statusPembayaran;
@override@JsonKey(name: 'metode_pembayaran') final  String metodePembayaran;
@override@JsonKey(name: 'status_verifikasi') final  String statusVerifikasi;
@override@JsonKey(name: 'nopol_mobil') final  String? nopolMobil;
@override@JsonKey(name: 'nama_driver') final  String? namaDriver;
@override final  String? catatan;
@override final  PelangganModel? pelanggan;
@override final  LocationRefModel? cabang;
@override final  LocationRefModel? gudang;
 final  List<DetailPenjualanModel> _details;
@override@JsonKey() List<DetailPenjualanModel> get details {
  if (_details is EqualUnmodifiableListView) return _details;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_details);
}


/// Create a copy of PenjualanModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PenjualanModelCopyWith<_PenjualanModel> get copyWith => __$PenjualanModelCopyWithImpl<_PenjualanModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PenjualanModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PenjualanModel&&(identical(other.id, id) || other.id == id)&&(identical(other.tipe, tipe) || other.tipe == tipe)&&(identical(other.nomorTransaksi, nomorTransaksi) || other.nomorTransaksi == nomorTransaksi)&&(identical(other.nomorFakturJalan, nomorFakturJalan) || other.nomorFakturJalan == nomorFakturJalan)&&(identical(other.pelangganId, pelangganId) || other.pelangganId == pelangganId)&&(identical(other.cabangId, cabangId) || other.cabangId == cabangId)&&(identical(other.gudangId, gudangId) || other.gudangId == gudangId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.tanggal, tanggal) || other.tanggal == tanggal)&&(identical(other.totalHarga, totalHarga) || other.totalHarga == totalHarga)&&(identical(other.totalDiskon, totalDiskon) || other.totalDiskon == totalDiskon)&&(identical(other.totalProfit, totalProfit) || other.totalProfit == totalProfit)&&(identical(other.pembayaran, pembayaran) || other.pembayaran == pembayaran)&&(identical(other.kembalian, kembalian) || other.kembalian == kembalian)&&(identical(other.statusPembayaran, statusPembayaran) || other.statusPembayaran == statusPembayaran)&&(identical(other.metodePembayaran, metodePembayaran) || other.metodePembayaran == metodePembayaran)&&(identical(other.statusVerifikasi, statusVerifikasi) || other.statusVerifikasi == statusVerifikasi)&&(identical(other.nopolMobil, nopolMobil) || other.nopolMobil == nopolMobil)&&(identical(other.namaDriver, namaDriver) || other.namaDriver == namaDriver)&&(identical(other.catatan, catatan) || other.catatan == catatan)&&(identical(other.pelanggan, pelanggan) || other.pelanggan == pelanggan)&&(identical(other.cabang, cabang) || other.cabang == cabang)&&(identical(other.gudang, gudang) || other.gudang == gudang)&&const DeepCollectionEquality().equals(other.details, _details));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,tipe,nomorTransaksi,nomorFakturJalan,pelangganId,cabangId,gudangId,userId,tanggal,totalHarga,totalDiskon,totalProfit,pembayaran,kembalian,statusPembayaran,metodePembayaran,statusVerifikasi,nopolMobil,namaDriver,catatan,pelanggan,cabang,gudang,const DeepCollectionEquality().hash(_details)]);
}

@override
String toString() {
    return 'PenjualanModel(id: $id, tipe: $tipe, nomorTransaksi: $nomorTransaksi, nomorFakturJalan: $nomorFakturJalan, pelangganId: $pelangganId, cabangId: $cabangId, gudangId: $gudangId, userId: $userId, tanggal: $tanggal, totalHarga: $totalHarga, totalDiskon: $totalDiskon, totalProfit: $totalProfit, pembayaran: $pembayaran, kembalian: $kembalian, statusPembayaran: $statusPembayaran, metodePembayaran: $metodePembayaran, statusVerifikasi: $statusVerifikasi, nopolMobil: $nopolMobil, namaDriver: $namaDriver, catatan: $catatan, pelanggan: $pelanggan, cabang: $cabang, gudang: $gudang, details: $details)';
}


}

/// @nodoc
abstract mixin class _$PenjualanModelCopyWith<$Res> implements $PenjualanModelCopyWith<$Res> {
  factory _$PenjualanModelCopyWith(_PenjualanModel value, $Res Function(_PenjualanModel) _then) = __$PenjualanModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: parseInt) int id, String tipe,@JsonKey(name: 'nomor_transaksi') String nomorTransaksi,@JsonKey(name: 'nomor_faktur_jalan') String? nomorFakturJalan,@JsonKey(name: 'pelanggan_id', fromJson: parseNullableInt) int? pelangganId,@JsonKey(name: 'cabang_id', fromJson: parseNullableInt) int? cabangId,@JsonKey(name: 'gudang_id', fromJson: parseNullableInt) int? gudangId,@JsonKey(name: 'user_id', fromJson: parseNullableInt) int? userId, String? tanggal,@JsonKey(name: 'total_harga', fromJson: parseDouble) double totalHarga,@JsonKey(name: 'total_diskon', fromJson: parseDouble) double totalDiskon,@JsonKey(name: 'total_profit', fromJson: parseDouble) double totalProfit,@JsonKey(fromJson: parseDouble) double pembayaran,@JsonKey(fromJson: parseDouble) double kembalian,@JsonKey(name: 'status_pembayaran') String statusPembayaran,@JsonKey(name: 'metode_pembayaran') String metodePembayaran,@JsonKey(name: 'status_verifikasi') String statusVerifikasi,@JsonKey(name: 'nopol_mobil') String? nopolMobil,@JsonKey(name: 'nama_driver') String? namaDriver, String? catatan, PelangganModel? pelanggan, LocationRefModel? cabang, LocationRefModel? gudang, List<DetailPenjualanModel> details
});


@override $PelangganModelCopyWith<$Res>? get pelanggan;@override $LocationRefModelCopyWith<$Res>? get cabang;@override $LocationRefModelCopyWith<$Res>? get gudang;

}
/// @nodoc
class __$PenjualanModelCopyWithImpl<$Res>
    implements _$PenjualanModelCopyWith<$Res> {
  __$PenjualanModelCopyWithImpl(this._self, this._then);

  final _PenjualanModel _self;
  final $Res Function(_PenjualanModel) _then;

/// Create a copy of PenjualanModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tipe = null,Object? nomorTransaksi = null,Object? nomorFakturJalan = freezed,Object? pelangganId = freezed,Object? cabangId = freezed,Object? gudangId = freezed,Object? userId = freezed,Object? tanggal = freezed,Object? totalHarga = null,Object? totalDiskon = null,Object? totalProfit = null,Object? pembayaran = null,Object? kembalian = null,Object? statusPembayaran = null,Object? metodePembayaran = null,Object? statusVerifikasi = null,Object? nopolMobil = freezed,Object? namaDriver = freezed,Object? catatan = freezed,Object? pelanggan = freezed,Object? cabang = freezed,Object? gudang = freezed,Object? details = null,}) {
  return _then(_PenjualanModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tipe: null == tipe ? _self.tipe : tipe // ignore: cast_nullable_to_non_nullable
as String,nomorTransaksi: null == nomorTransaksi ? _self.nomorTransaksi : nomorTransaksi // ignore: cast_nullable_to_non_nullable
as String,nomorFakturJalan: freezed == nomorFakturJalan ? _self.nomorFakturJalan : nomorFakturJalan // ignore: cast_nullable_to_non_nullable
as String?,pelangganId: freezed == pelangganId ? _self.pelangganId : pelangganId // ignore: cast_nullable_to_non_nullable
as int?,cabangId: freezed == cabangId ? _self.cabangId : cabangId // ignore: cast_nullable_to_non_nullable
as int?,gudangId: freezed == gudangId ? _self.gudangId : gudangId // ignore: cast_nullable_to_non_nullable
as int?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int?,tanggal: freezed == tanggal ? _self.tanggal : tanggal // ignore: cast_nullable_to_non_nullable
as String?,totalHarga: null == totalHarga ? _self.totalHarga : totalHarga // ignore: cast_nullable_to_non_nullable
as double,totalDiskon: null == totalDiskon ? _self.totalDiskon : totalDiskon // ignore: cast_nullable_to_non_nullable
as double,totalProfit: null == totalProfit ? _self.totalProfit : totalProfit // ignore: cast_nullable_to_non_nullable
as double,pembayaran: null == pembayaran ? _self.pembayaran : pembayaran // ignore: cast_nullable_to_non_nullable
as double,kembalian: null == kembalian ? _self.kembalian : kembalian // ignore: cast_nullable_to_non_nullable
as double,statusPembayaran: null == statusPembayaran ? _self.statusPembayaran : statusPembayaran // ignore: cast_nullable_to_non_nullable
as String,metodePembayaran: null == metodePembayaran ? _self.metodePembayaran : metodePembayaran // ignore: cast_nullable_to_non_nullable
as String,statusVerifikasi: null == statusVerifikasi ? _self.statusVerifikasi : statusVerifikasi // ignore: cast_nullable_to_non_nullable
as String,nopolMobil: freezed == nopolMobil ? _self.nopolMobil : nopolMobil // ignore: cast_nullable_to_non_nullable
as String?,namaDriver: freezed == namaDriver ? _self.namaDriver : namaDriver // ignore: cast_nullable_to_non_nullable
as String?,catatan: freezed == catatan ? _self.catatan : catatan // ignore: cast_nullable_to_non_nullable
as String?,pelanggan: freezed == pelanggan ? _self.pelanggan : pelanggan // ignore: cast_nullable_to_non_nullable
as PelangganModel?,cabang: freezed == cabang ? _self.cabang : cabang // ignore: cast_nullable_to_non_nullable
as LocationRefModel?,gudang: freezed == gudang ? _self.gudang : gudang // ignore: cast_nullable_to_non_nullable
as LocationRefModel?,details: null == details ? _self._details : details // ignore: cast_nullable_to_non_nullable
as List<DetailPenjualanModel>,
  ));
}

/// Create a copy of PenjualanModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PelangganModelCopyWith<$Res>? get pelanggan {
    if (_self.pelanggan == null) {
    return null;
  }

  return $PelangganModelCopyWith<$Res>(_self.pelanggan!, (value) {
    return _then(_self.copyWith(pelanggan: value));
  });
}/// Create a copy of PenjualanModel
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
}/// Create a copy of PenjualanModel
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

// dart format on
