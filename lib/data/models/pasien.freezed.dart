// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pasien.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Pasien {

 String get noReg; String get noRm; String get nama; String get umur; String get jk;@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) AsalPasien? get asalPasien; String? get unitPelayanan;/// "YYYY-MM-DD".
 String? get tanggal; String get datang; String? get bed; String? get ruang; String? get kelas; String? get penjamin; String? get dokter;/// IGD saja: level triage 1–5, 0 = belum ditriage.
 int? get triage; String? get keluhan; String? get status;@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) StatusTone? get statusTone; bool get sudahPulang;
/// Create a copy of Pasien
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PasienCopyWith<Pasien> get copyWith => _$PasienCopyWithImpl<Pasien>(this as Pasien, _$identity);

  /// Serializes this Pasien to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Pasien&&(identical(other.noReg, noReg) || other.noReg == noReg)&&(identical(other.noRm, noRm) || other.noRm == noRm)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.umur, umur) || other.umur == umur)&&(identical(other.jk, jk) || other.jk == jk)&&(identical(other.asalPasien, asalPasien) || other.asalPasien == asalPasien)&&(identical(other.unitPelayanan, unitPelayanan) || other.unitPelayanan == unitPelayanan)&&(identical(other.tanggal, tanggal) || other.tanggal == tanggal)&&(identical(other.datang, datang) || other.datang == datang)&&(identical(other.bed, bed) || other.bed == bed)&&(identical(other.ruang, ruang) || other.ruang == ruang)&&(identical(other.kelas, kelas) || other.kelas == kelas)&&(identical(other.penjamin, penjamin) || other.penjamin == penjamin)&&(identical(other.dokter, dokter) || other.dokter == dokter)&&(identical(other.triage, triage) || other.triage == triage)&&(identical(other.keluhan, keluhan) || other.keluhan == keluhan)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusTone, statusTone) || other.statusTone == statusTone)&&(identical(other.sudahPulang, sudahPulang) || other.sudahPulang == sudahPulang));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,noReg,noRm,nama,umur,jk,asalPasien,unitPelayanan,tanggal,datang,bed,ruang,kelas,penjamin,dokter,triage,keluhan,status,statusTone,sudahPulang]);

@override
String toString() {
  return 'Pasien(noReg: $noReg, noRm: $noRm, nama: $nama, umur: $umur, jk: $jk, asalPasien: $asalPasien, unitPelayanan: $unitPelayanan, tanggal: $tanggal, datang: $datang, bed: $bed, ruang: $ruang, kelas: $kelas, penjamin: $penjamin, dokter: $dokter, triage: $triage, keluhan: $keluhan, status: $status, statusTone: $statusTone, sudahPulang: $sudahPulang)';
}


}

/// @nodoc
abstract mixin class $PasienCopyWith<$Res>  {
  factory $PasienCopyWith(Pasien value, $Res Function(Pasien) _then) = _$PasienCopyWithImpl;
@useResult
$Res call({
 String noReg, String noRm, String nama, String umur, String jk,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) AsalPasien? asalPasien, String? unitPelayanan, String? tanggal, String datang, String? bed, String? ruang, String? kelas, String? penjamin, String? dokter, int? triage, String? keluhan, String? status,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) StatusTone? statusTone, bool sudahPulang
});




}
/// @nodoc
class _$PasienCopyWithImpl<$Res>
    implements $PasienCopyWith<$Res> {
  _$PasienCopyWithImpl(this._self, this._then);

  final Pasien _self;
  final $Res Function(Pasien) _then;

/// Create a copy of Pasien
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? noReg = null,Object? noRm = null,Object? nama = null,Object? umur = null,Object? jk = null,Object? asalPasien = freezed,Object? unitPelayanan = freezed,Object? tanggal = freezed,Object? datang = null,Object? bed = freezed,Object? ruang = freezed,Object? kelas = freezed,Object? penjamin = freezed,Object? dokter = freezed,Object? triage = freezed,Object? keluhan = freezed,Object? status = freezed,Object? statusTone = freezed,Object? sudahPulang = null,}) {
  return _then(_self.copyWith(
noReg: null == noReg ? _self.noReg : noReg // ignore: cast_nullable_to_non_nullable
as String,noRm: null == noRm ? _self.noRm : noRm // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,umur: null == umur ? _self.umur : umur // ignore: cast_nullable_to_non_nullable
as String,jk: null == jk ? _self.jk : jk // ignore: cast_nullable_to_non_nullable
as String,asalPasien: freezed == asalPasien ? _self.asalPasien : asalPasien // ignore: cast_nullable_to_non_nullable
as AsalPasien?,unitPelayanan: freezed == unitPelayanan ? _self.unitPelayanan : unitPelayanan // ignore: cast_nullable_to_non_nullable
as String?,tanggal: freezed == tanggal ? _self.tanggal : tanggal // ignore: cast_nullable_to_non_nullable
as String?,datang: null == datang ? _self.datang : datang // ignore: cast_nullable_to_non_nullable
as String,bed: freezed == bed ? _self.bed : bed // ignore: cast_nullable_to_non_nullable
as String?,ruang: freezed == ruang ? _self.ruang : ruang // ignore: cast_nullable_to_non_nullable
as String?,kelas: freezed == kelas ? _self.kelas : kelas // ignore: cast_nullable_to_non_nullable
as String?,penjamin: freezed == penjamin ? _self.penjamin : penjamin // ignore: cast_nullable_to_non_nullable
as String?,dokter: freezed == dokter ? _self.dokter : dokter // ignore: cast_nullable_to_non_nullable
as String?,triage: freezed == triage ? _self.triage : triage // ignore: cast_nullable_to_non_nullable
as int?,keluhan: freezed == keluhan ? _self.keluhan : keluhan // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,statusTone: freezed == statusTone ? _self.statusTone : statusTone // ignore: cast_nullable_to_non_nullable
as StatusTone?,sudahPulang: null == sudahPulang ? _self.sudahPulang : sudahPulang // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Pasien].
extension PasienPatterns on Pasien {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Pasien value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Pasien() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Pasien value)  $default,){
final _that = this;
switch (_that) {
case _Pasien():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Pasien value)?  $default,){
final _that = this;
switch (_that) {
case _Pasien() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String noReg,  String noRm,  String nama,  String umur,  String jk, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  AsalPasien? asalPasien,  String? unitPelayanan,  String? tanggal,  String datang,  String? bed,  String? ruang,  String? kelas,  String? penjamin,  String? dokter,  int? triage,  String? keluhan,  String? status, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  StatusTone? statusTone,  bool sudahPulang)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Pasien() when $default != null:
return $default(_that.noReg,_that.noRm,_that.nama,_that.umur,_that.jk,_that.asalPasien,_that.unitPelayanan,_that.tanggal,_that.datang,_that.bed,_that.ruang,_that.kelas,_that.penjamin,_that.dokter,_that.triage,_that.keluhan,_that.status,_that.statusTone,_that.sudahPulang);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String noReg,  String noRm,  String nama,  String umur,  String jk, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  AsalPasien? asalPasien,  String? unitPelayanan,  String? tanggal,  String datang,  String? bed,  String? ruang,  String? kelas,  String? penjamin,  String? dokter,  int? triage,  String? keluhan,  String? status, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  StatusTone? statusTone,  bool sudahPulang)  $default,) {final _that = this;
switch (_that) {
case _Pasien():
return $default(_that.noReg,_that.noRm,_that.nama,_that.umur,_that.jk,_that.asalPasien,_that.unitPelayanan,_that.tanggal,_that.datang,_that.bed,_that.ruang,_that.kelas,_that.penjamin,_that.dokter,_that.triage,_that.keluhan,_that.status,_that.statusTone,_that.sudahPulang);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String noReg,  String noRm,  String nama,  String umur,  String jk, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  AsalPasien? asalPasien,  String? unitPelayanan,  String? tanggal,  String datang,  String? bed,  String? ruang,  String? kelas,  String? penjamin,  String? dokter,  int? triage,  String? keluhan,  String? status, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  StatusTone? statusTone,  bool sudahPulang)?  $default,) {final _that = this;
switch (_that) {
case _Pasien() when $default != null:
return $default(_that.noReg,_that.noRm,_that.nama,_that.umur,_that.jk,_that.asalPasien,_that.unitPelayanan,_that.tanggal,_that.datang,_that.bed,_that.ruang,_that.kelas,_that.penjamin,_that.dokter,_that.triage,_that.keluhan,_that.status,_that.statusTone,_that.sudahPulang);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Pasien implements Pasien {
  const _Pasien({required this.noReg, required this.noRm, required this.nama, required this.umur, required this.jk, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.asalPasien, this.unitPelayanan, this.tanggal, required this.datang, this.bed, this.ruang, this.kelas, this.penjamin, this.dokter, this.triage, this.keluhan, this.status, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.statusTone, this.sudahPulang = false});
  factory _Pasien.fromJson(Map<String, dynamic> json) => _$PasienFromJson(json);

@override final  String noReg;
@override final  String noRm;
@override final  String nama;
@override final  String umur;
@override final  String jk;
@override@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) final  AsalPasien? asalPasien;
@override final  String? unitPelayanan;
/// "YYYY-MM-DD".
@override final  String? tanggal;
@override final  String datang;
@override final  String? bed;
@override final  String? ruang;
@override final  String? kelas;
@override final  String? penjamin;
@override final  String? dokter;
/// IGD saja: level triage 1–5, 0 = belum ditriage.
@override final  int? triage;
@override final  String? keluhan;
@override final  String? status;
@override@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) final  StatusTone? statusTone;
@override@JsonKey() final  bool sudahPulang;

/// Create a copy of Pasien
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PasienCopyWith<_Pasien> get copyWith => __$PasienCopyWithImpl<_Pasien>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PasienToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Pasien&&(identical(other.noReg, noReg) || other.noReg == noReg)&&(identical(other.noRm, noRm) || other.noRm == noRm)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.umur, umur) || other.umur == umur)&&(identical(other.jk, jk) || other.jk == jk)&&(identical(other.asalPasien, asalPasien) || other.asalPasien == asalPasien)&&(identical(other.unitPelayanan, unitPelayanan) || other.unitPelayanan == unitPelayanan)&&(identical(other.tanggal, tanggal) || other.tanggal == tanggal)&&(identical(other.datang, datang) || other.datang == datang)&&(identical(other.bed, bed) || other.bed == bed)&&(identical(other.ruang, ruang) || other.ruang == ruang)&&(identical(other.kelas, kelas) || other.kelas == kelas)&&(identical(other.penjamin, penjamin) || other.penjamin == penjamin)&&(identical(other.dokter, dokter) || other.dokter == dokter)&&(identical(other.triage, triage) || other.triage == triage)&&(identical(other.keluhan, keluhan) || other.keluhan == keluhan)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusTone, statusTone) || other.statusTone == statusTone)&&(identical(other.sudahPulang, sudahPulang) || other.sudahPulang == sudahPulang));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,noReg,noRm,nama,umur,jk,asalPasien,unitPelayanan,tanggal,datang,bed,ruang,kelas,penjamin,dokter,triage,keluhan,status,statusTone,sudahPulang]);

@override
String toString() {
  return 'Pasien(noReg: $noReg, noRm: $noRm, nama: $nama, umur: $umur, jk: $jk, asalPasien: $asalPasien, unitPelayanan: $unitPelayanan, tanggal: $tanggal, datang: $datang, bed: $bed, ruang: $ruang, kelas: $kelas, penjamin: $penjamin, dokter: $dokter, triage: $triage, keluhan: $keluhan, status: $status, statusTone: $statusTone, sudahPulang: $sudahPulang)';
}


}

/// @nodoc
abstract mixin class _$PasienCopyWith<$Res> implements $PasienCopyWith<$Res> {
  factory _$PasienCopyWith(_Pasien value, $Res Function(_Pasien) _then) = __$PasienCopyWithImpl;
@override @useResult
$Res call({
 String noReg, String noRm, String nama, String umur, String jk,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) AsalPasien? asalPasien, String? unitPelayanan, String? tanggal, String datang, String? bed, String? ruang, String? kelas, String? penjamin, String? dokter, int? triage, String? keluhan, String? status,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) StatusTone? statusTone, bool sudahPulang
});




}
/// @nodoc
class __$PasienCopyWithImpl<$Res>
    implements _$PasienCopyWith<$Res> {
  __$PasienCopyWithImpl(this._self, this._then);

  final _Pasien _self;
  final $Res Function(_Pasien) _then;

/// Create a copy of Pasien
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? noReg = null,Object? noRm = null,Object? nama = null,Object? umur = null,Object? jk = null,Object? asalPasien = freezed,Object? unitPelayanan = freezed,Object? tanggal = freezed,Object? datang = null,Object? bed = freezed,Object? ruang = freezed,Object? kelas = freezed,Object? penjamin = freezed,Object? dokter = freezed,Object? triage = freezed,Object? keluhan = freezed,Object? status = freezed,Object? statusTone = freezed,Object? sudahPulang = null,}) {
  return _then(_Pasien(
noReg: null == noReg ? _self.noReg : noReg // ignore: cast_nullable_to_non_nullable
as String,noRm: null == noRm ? _self.noRm : noRm // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,umur: null == umur ? _self.umur : umur // ignore: cast_nullable_to_non_nullable
as String,jk: null == jk ? _self.jk : jk // ignore: cast_nullable_to_non_nullable
as String,asalPasien: freezed == asalPasien ? _self.asalPasien : asalPasien // ignore: cast_nullable_to_non_nullable
as AsalPasien?,unitPelayanan: freezed == unitPelayanan ? _self.unitPelayanan : unitPelayanan // ignore: cast_nullable_to_non_nullable
as String?,tanggal: freezed == tanggal ? _self.tanggal : tanggal // ignore: cast_nullable_to_non_nullable
as String?,datang: null == datang ? _self.datang : datang // ignore: cast_nullable_to_non_nullable
as String,bed: freezed == bed ? _self.bed : bed // ignore: cast_nullable_to_non_nullable
as String?,ruang: freezed == ruang ? _self.ruang : ruang // ignore: cast_nullable_to_non_nullable
as String?,kelas: freezed == kelas ? _self.kelas : kelas // ignore: cast_nullable_to_non_nullable
as String?,penjamin: freezed == penjamin ? _self.penjamin : penjamin // ignore: cast_nullable_to_non_nullable
as String?,dokter: freezed == dokter ? _self.dokter : dokter // ignore: cast_nullable_to_non_nullable
as String?,triage: freezed == triage ? _self.triage : triage // ignore: cast_nullable_to_non_nullable
as int?,keluhan: freezed == keluhan ? _self.keluhan : keluhan // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,statusTone: freezed == statusTone ? _self.statusTone : statusTone // ignore: cast_nullable_to_non_nullable
as StatusTone?,sudahPulang: null == sudahPulang ? _self.sudahPulang : sudahPulang // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
