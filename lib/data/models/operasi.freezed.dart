// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'operasi.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JadwalOperasi {

 int get id;/// "YYYY-MM-DD".
 String? get tanggal; String get jamMulai; String? get jamSelesai; String? get kamar; String get noReg; String? get noRm; String get namaPasien; String? get umur; String? get rencanaTindakan;/// "cito" atau "elektif".
 String get jenis;/// Terjadwal, Berlangsung, Selesai.
 String? get status; bool get bisaDibuka;
/// Create a copy of JadwalOperasi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JadwalOperasiCopyWith<JadwalOperasi> get copyWith => _$JadwalOperasiCopyWithImpl<JadwalOperasi>(this as JadwalOperasi, _$identity);

  /// Serializes this JadwalOperasi to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JadwalOperasi&&(identical(other.id, id) || other.id == id)&&(identical(other.tanggal, tanggal) || other.tanggal == tanggal)&&(identical(other.jamMulai, jamMulai) || other.jamMulai == jamMulai)&&(identical(other.jamSelesai, jamSelesai) || other.jamSelesai == jamSelesai)&&(identical(other.kamar, kamar) || other.kamar == kamar)&&(identical(other.noReg, noReg) || other.noReg == noReg)&&(identical(other.noRm, noRm) || other.noRm == noRm)&&(identical(other.namaPasien, namaPasien) || other.namaPasien == namaPasien)&&(identical(other.umur, umur) || other.umur == umur)&&(identical(other.rencanaTindakan, rencanaTindakan) || other.rencanaTindakan == rencanaTindakan)&&(identical(other.jenis, jenis) || other.jenis == jenis)&&(identical(other.status, status) || other.status == status)&&(identical(other.bisaDibuka, bisaDibuka) || other.bisaDibuka == bisaDibuka));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tanggal,jamMulai,jamSelesai,kamar,noReg,noRm,namaPasien,umur,rencanaTindakan,jenis,status,bisaDibuka);

@override
String toString() {
  return 'JadwalOperasi(id: $id, tanggal: $tanggal, jamMulai: $jamMulai, jamSelesai: $jamSelesai, kamar: $kamar, noReg: $noReg, noRm: $noRm, namaPasien: $namaPasien, umur: $umur, rencanaTindakan: $rencanaTindakan, jenis: $jenis, status: $status, bisaDibuka: $bisaDibuka)';
}


}

/// @nodoc
abstract mixin class $JadwalOperasiCopyWith<$Res>  {
  factory $JadwalOperasiCopyWith(JadwalOperasi value, $Res Function(JadwalOperasi) _then) = _$JadwalOperasiCopyWithImpl;
@useResult
$Res call({
 int id, String? tanggal, String jamMulai, String? jamSelesai, String? kamar, String noReg, String? noRm, String namaPasien, String? umur, String? rencanaTindakan, String jenis, String? status, bool bisaDibuka
});




}
/// @nodoc
class _$JadwalOperasiCopyWithImpl<$Res>
    implements $JadwalOperasiCopyWith<$Res> {
  _$JadwalOperasiCopyWithImpl(this._self, this._then);

  final JadwalOperasi _self;
  final $Res Function(JadwalOperasi) _then;

/// Create a copy of JadwalOperasi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tanggal = freezed,Object? jamMulai = null,Object? jamSelesai = freezed,Object? kamar = freezed,Object? noReg = null,Object? noRm = freezed,Object? namaPasien = null,Object? umur = freezed,Object? rencanaTindakan = freezed,Object? jenis = null,Object? status = freezed,Object? bisaDibuka = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tanggal: freezed == tanggal ? _self.tanggal : tanggal // ignore: cast_nullable_to_non_nullable
as String?,jamMulai: null == jamMulai ? _self.jamMulai : jamMulai // ignore: cast_nullable_to_non_nullable
as String,jamSelesai: freezed == jamSelesai ? _self.jamSelesai : jamSelesai // ignore: cast_nullable_to_non_nullable
as String?,kamar: freezed == kamar ? _self.kamar : kamar // ignore: cast_nullable_to_non_nullable
as String?,noReg: null == noReg ? _self.noReg : noReg // ignore: cast_nullable_to_non_nullable
as String,noRm: freezed == noRm ? _self.noRm : noRm // ignore: cast_nullable_to_non_nullable
as String?,namaPasien: null == namaPasien ? _self.namaPasien : namaPasien // ignore: cast_nullable_to_non_nullable
as String,umur: freezed == umur ? _self.umur : umur // ignore: cast_nullable_to_non_nullable
as String?,rencanaTindakan: freezed == rencanaTindakan ? _self.rencanaTindakan : rencanaTindakan // ignore: cast_nullable_to_non_nullable
as String?,jenis: null == jenis ? _self.jenis : jenis // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,bisaDibuka: null == bisaDibuka ? _self.bisaDibuka : bisaDibuka // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [JadwalOperasi].
extension JadwalOperasiPatterns on JadwalOperasi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JadwalOperasi value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JadwalOperasi() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JadwalOperasi value)  $default,){
final _that = this;
switch (_that) {
case _JadwalOperasi():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JadwalOperasi value)?  $default,){
final _that = this;
switch (_that) {
case _JadwalOperasi() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String? tanggal,  String jamMulai,  String? jamSelesai,  String? kamar,  String noReg,  String? noRm,  String namaPasien,  String? umur,  String? rencanaTindakan,  String jenis,  String? status,  bool bisaDibuka)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JadwalOperasi() when $default != null:
return $default(_that.id,_that.tanggal,_that.jamMulai,_that.jamSelesai,_that.kamar,_that.noReg,_that.noRm,_that.namaPasien,_that.umur,_that.rencanaTindakan,_that.jenis,_that.status,_that.bisaDibuka);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String? tanggal,  String jamMulai,  String? jamSelesai,  String? kamar,  String noReg,  String? noRm,  String namaPasien,  String? umur,  String? rencanaTindakan,  String jenis,  String? status,  bool bisaDibuka)  $default,) {final _that = this;
switch (_that) {
case _JadwalOperasi():
return $default(_that.id,_that.tanggal,_that.jamMulai,_that.jamSelesai,_that.kamar,_that.noReg,_that.noRm,_that.namaPasien,_that.umur,_that.rencanaTindakan,_that.jenis,_that.status,_that.bisaDibuka);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String? tanggal,  String jamMulai,  String? jamSelesai,  String? kamar,  String noReg,  String? noRm,  String namaPasien,  String? umur,  String? rencanaTindakan,  String jenis,  String? status,  bool bisaDibuka)?  $default,) {final _that = this;
switch (_that) {
case _JadwalOperasi() when $default != null:
return $default(_that.id,_that.tanggal,_that.jamMulai,_that.jamSelesai,_that.kamar,_that.noReg,_that.noRm,_that.namaPasien,_that.umur,_that.rencanaTindakan,_that.jenis,_that.status,_that.bisaDibuka);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JadwalOperasi extends JadwalOperasi {
  const _JadwalOperasi({required this.id, this.tanggal, required this.jamMulai, this.jamSelesai, this.kamar, required this.noReg, this.noRm, required this.namaPasien, this.umur, this.rencanaTindakan, required this.jenis, this.status, this.bisaDibuka = false}): super._();
  factory _JadwalOperasi.fromJson(Map<String, dynamic> json) => _$JadwalOperasiFromJson(json);

@override final  int id;
/// "YYYY-MM-DD".
@override final  String? tanggal;
@override final  String jamMulai;
@override final  String? jamSelesai;
@override final  String? kamar;
@override final  String noReg;
@override final  String? noRm;
@override final  String namaPasien;
@override final  String? umur;
@override final  String? rencanaTindakan;
/// "cito" atau "elektif".
@override final  String jenis;
/// Terjadwal, Berlangsung, Selesai.
@override final  String? status;
@override@JsonKey() final  bool bisaDibuka;

/// Create a copy of JadwalOperasi
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JadwalOperasiCopyWith<_JadwalOperasi> get copyWith => __$JadwalOperasiCopyWithImpl<_JadwalOperasi>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JadwalOperasiToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JadwalOperasi&&(identical(other.id, id) || other.id == id)&&(identical(other.tanggal, tanggal) || other.tanggal == tanggal)&&(identical(other.jamMulai, jamMulai) || other.jamMulai == jamMulai)&&(identical(other.jamSelesai, jamSelesai) || other.jamSelesai == jamSelesai)&&(identical(other.kamar, kamar) || other.kamar == kamar)&&(identical(other.noReg, noReg) || other.noReg == noReg)&&(identical(other.noRm, noRm) || other.noRm == noRm)&&(identical(other.namaPasien, namaPasien) || other.namaPasien == namaPasien)&&(identical(other.umur, umur) || other.umur == umur)&&(identical(other.rencanaTindakan, rencanaTindakan) || other.rencanaTindakan == rencanaTindakan)&&(identical(other.jenis, jenis) || other.jenis == jenis)&&(identical(other.status, status) || other.status == status)&&(identical(other.bisaDibuka, bisaDibuka) || other.bisaDibuka == bisaDibuka));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tanggal,jamMulai,jamSelesai,kamar,noReg,noRm,namaPasien,umur,rencanaTindakan,jenis,status,bisaDibuka);

@override
String toString() {
  return 'JadwalOperasi(id: $id, tanggal: $tanggal, jamMulai: $jamMulai, jamSelesai: $jamSelesai, kamar: $kamar, noReg: $noReg, noRm: $noRm, namaPasien: $namaPasien, umur: $umur, rencanaTindakan: $rencanaTindakan, jenis: $jenis, status: $status, bisaDibuka: $bisaDibuka)';
}


}

/// @nodoc
abstract mixin class _$JadwalOperasiCopyWith<$Res> implements $JadwalOperasiCopyWith<$Res> {
  factory _$JadwalOperasiCopyWith(_JadwalOperasi value, $Res Function(_JadwalOperasi) _then) = __$JadwalOperasiCopyWithImpl;
@override @useResult
$Res call({
 int id, String? tanggal, String jamMulai, String? jamSelesai, String? kamar, String noReg, String? noRm, String namaPasien, String? umur, String? rencanaTindakan, String jenis, String? status, bool bisaDibuka
});




}
/// @nodoc
class __$JadwalOperasiCopyWithImpl<$Res>
    implements _$JadwalOperasiCopyWith<$Res> {
  __$JadwalOperasiCopyWithImpl(this._self, this._then);

  final _JadwalOperasi _self;
  final $Res Function(_JadwalOperasi) _then;

/// Create a copy of JadwalOperasi
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tanggal = freezed,Object? jamMulai = null,Object? jamSelesai = freezed,Object? kamar = freezed,Object? noReg = null,Object? noRm = freezed,Object? namaPasien = null,Object? umur = freezed,Object? rencanaTindakan = freezed,Object? jenis = null,Object? status = freezed,Object? bisaDibuka = null,}) {
  return _then(_JadwalOperasi(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tanggal: freezed == tanggal ? _self.tanggal : tanggal // ignore: cast_nullable_to_non_nullable
as String?,jamMulai: null == jamMulai ? _self.jamMulai : jamMulai // ignore: cast_nullable_to_non_nullable
as String,jamSelesai: freezed == jamSelesai ? _self.jamSelesai : jamSelesai // ignore: cast_nullable_to_non_nullable
as String?,kamar: freezed == kamar ? _self.kamar : kamar // ignore: cast_nullable_to_non_nullable
as String?,noReg: null == noReg ? _self.noReg : noReg // ignore: cast_nullable_to_non_nullable
as String,noRm: freezed == noRm ? _self.noRm : noRm // ignore: cast_nullable_to_non_nullable
as String?,namaPasien: null == namaPasien ? _self.namaPasien : namaPasien // ignore: cast_nullable_to_non_nullable
as String,umur: freezed == umur ? _self.umur : umur // ignore: cast_nullable_to_non_nullable
as String?,rencanaTindakan: freezed == rencanaTindakan ? _self.rencanaTindakan : rencanaTindakan // ignore: cast_nullable_to_non_nullable
as String?,jenis: null == jenis ? _self.jenis : jenis // ignore: cast_nullable_to_non_nullable
as String,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,bisaDibuka: null == bisaDibuka ? _self.bisaDibuka : bisaDibuka // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$DetailOperasi {

 JadwalOperasi get jadwal; List<TimOperasi> get tim; String? get diagnosaPraOperasi; String? get catatan;
/// Create a copy of DetailOperasi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetailOperasiCopyWith<DetailOperasi> get copyWith => _$DetailOperasiCopyWithImpl<DetailOperasi>(this as DetailOperasi, _$identity);

  /// Serializes this DetailOperasi to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailOperasi&&(identical(other.jadwal, jadwal) || other.jadwal == jadwal)&&const DeepCollectionEquality().equals(other.tim, tim)&&(identical(other.diagnosaPraOperasi, diagnosaPraOperasi) || other.diagnosaPraOperasi == diagnosaPraOperasi)&&(identical(other.catatan, catatan) || other.catatan == catatan));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,jadwal,const DeepCollectionEquality().hash(tim),diagnosaPraOperasi,catatan);

@override
String toString() {
  return 'DetailOperasi(jadwal: $jadwal, tim: $tim, diagnosaPraOperasi: $diagnosaPraOperasi, catatan: $catatan)';
}


}

/// @nodoc
abstract mixin class $DetailOperasiCopyWith<$Res>  {
  factory $DetailOperasiCopyWith(DetailOperasi value, $Res Function(DetailOperasi) _then) = _$DetailOperasiCopyWithImpl;
@useResult
$Res call({
 JadwalOperasi jadwal, List<TimOperasi> tim, String? diagnosaPraOperasi, String? catatan
});


$JadwalOperasiCopyWith<$Res> get jadwal;

}
/// @nodoc
class _$DetailOperasiCopyWithImpl<$Res>
    implements $DetailOperasiCopyWith<$Res> {
  _$DetailOperasiCopyWithImpl(this._self, this._then);

  final DetailOperasi _self;
  final $Res Function(DetailOperasi) _then;

/// Create a copy of DetailOperasi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? jadwal = null,Object? tim = null,Object? diagnosaPraOperasi = freezed,Object? catatan = freezed,}) {
  return _then(_self.copyWith(
jadwal: null == jadwal ? _self.jadwal : jadwal // ignore: cast_nullable_to_non_nullable
as JadwalOperasi,tim: null == tim ? _self.tim : tim // ignore: cast_nullable_to_non_nullable
as List<TimOperasi>,diagnosaPraOperasi: freezed == diagnosaPraOperasi ? _self.diagnosaPraOperasi : diagnosaPraOperasi // ignore: cast_nullable_to_non_nullable
as String?,catatan: freezed == catatan ? _self.catatan : catatan // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of DetailOperasi
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JadwalOperasiCopyWith<$Res> get jadwal {
  
  return $JadwalOperasiCopyWith<$Res>(_self.jadwal, (value) {
    return _then(_self.copyWith(jadwal: value));
  });
}
}


/// Adds pattern-matching-related methods to [DetailOperasi].
extension DetailOperasiPatterns on DetailOperasi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DetailOperasi value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DetailOperasi() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DetailOperasi value)  $default,){
final _that = this;
switch (_that) {
case _DetailOperasi():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DetailOperasi value)?  $default,){
final _that = this;
switch (_that) {
case _DetailOperasi() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( JadwalOperasi jadwal,  List<TimOperasi> tim,  String? diagnosaPraOperasi,  String? catatan)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DetailOperasi() when $default != null:
return $default(_that.jadwal,_that.tim,_that.diagnosaPraOperasi,_that.catatan);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( JadwalOperasi jadwal,  List<TimOperasi> tim,  String? diagnosaPraOperasi,  String? catatan)  $default,) {final _that = this;
switch (_that) {
case _DetailOperasi():
return $default(_that.jadwal,_that.tim,_that.diagnosaPraOperasi,_that.catatan);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( JadwalOperasi jadwal,  List<TimOperasi> tim,  String? diagnosaPraOperasi,  String? catatan)?  $default,) {final _that = this;
switch (_that) {
case _DetailOperasi() when $default != null:
return $default(_that.jadwal,_that.tim,_that.diagnosaPraOperasi,_that.catatan);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DetailOperasi implements DetailOperasi {
  const _DetailOperasi({required this.jadwal, final  List<TimOperasi> tim = const <TimOperasi>[], this.diagnosaPraOperasi, this.catatan}): _tim = tim;
  factory _DetailOperasi.fromJson(Map<String, dynamic> json) => _$DetailOperasiFromJson(json);

@override final  JadwalOperasi jadwal;
 final  List<TimOperasi> _tim;
@override@JsonKey() List<TimOperasi> get tim {
  if (_tim is EqualUnmodifiableListView) return _tim;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tim);
}

@override final  String? diagnosaPraOperasi;
@override final  String? catatan;

/// Create a copy of DetailOperasi
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DetailOperasiCopyWith<_DetailOperasi> get copyWith => __$DetailOperasiCopyWithImpl<_DetailOperasi>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DetailOperasiToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DetailOperasi&&(identical(other.jadwal, jadwal) || other.jadwal == jadwal)&&const DeepCollectionEquality().equals(other._tim, _tim)&&(identical(other.diagnosaPraOperasi, diagnosaPraOperasi) || other.diagnosaPraOperasi == diagnosaPraOperasi)&&(identical(other.catatan, catatan) || other.catatan == catatan));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,jadwal,const DeepCollectionEquality().hash(_tim),diagnosaPraOperasi,catatan);

@override
String toString() {
  return 'DetailOperasi(jadwal: $jadwal, tim: $tim, diagnosaPraOperasi: $diagnosaPraOperasi, catatan: $catatan)';
}


}

/// @nodoc
abstract mixin class _$DetailOperasiCopyWith<$Res> implements $DetailOperasiCopyWith<$Res> {
  factory _$DetailOperasiCopyWith(_DetailOperasi value, $Res Function(_DetailOperasi) _then) = __$DetailOperasiCopyWithImpl;
@override @useResult
$Res call({
 JadwalOperasi jadwal, List<TimOperasi> tim, String? diagnosaPraOperasi, String? catatan
});


@override $JadwalOperasiCopyWith<$Res> get jadwal;

}
/// @nodoc
class __$DetailOperasiCopyWithImpl<$Res>
    implements _$DetailOperasiCopyWith<$Res> {
  __$DetailOperasiCopyWithImpl(this._self, this._then);

  final _DetailOperasi _self;
  final $Res Function(_DetailOperasi) _then;

/// Create a copy of DetailOperasi
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? jadwal = null,Object? tim = null,Object? diagnosaPraOperasi = freezed,Object? catatan = freezed,}) {
  return _then(_DetailOperasi(
jadwal: null == jadwal ? _self.jadwal : jadwal // ignore: cast_nullable_to_non_nullable
as JadwalOperasi,tim: null == tim ? _self._tim : tim // ignore: cast_nullable_to_non_nullable
as List<TimOperasi>,diagnosaPraOperasi: freezed == diagnosaPraOperasi ? _self.diagnosaPraOperasi : diagnosaPraOperasi // ignore: cast_nullable_to_non_nullable
as String?,catatan: freezed == catatan ? _self.catatan : catatan // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of DetailOperasi
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JadwalOperasiCopyWith<$Res> get jadwal {
  
  return $JadwalOperasiCopyWith<$Res>(_self.jadwal, (value) {
    return _then(_self.copyWith(jadwal: value));
  });
}
}


/// @nodoc
mixin _$TimOperasi {

 String get peran; String get nama;
/// Create a copy of TimOperasi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimOperasiCopyWith<TimOperasi> get copyWith => _$TimOperasiCopyWithImpl<TimOperasi>(this as TimOperasi, _$identity);

  /// Serializes this TimOperasi to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimOperasi&&(identical(other.peran, peran) || other.peran == peran)&&(identical(other.nama, nama) || other.nama == nama));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,peran,nama);

@override
String toString() {
  return 'TimOperasi(peran: $peran, nama: $nama)';
}


}

/// @nodoc
abstract mixin class $TimOperasiCopyWith<$Res>  {
  factory $TimOperasiCopyWith(TimOperasi value, $Res Function(TimOperasi) _then) = _$TimOperasiCopyWithImpl;
@useResult
$Res call({
 String peran, String nama
});




}
/// @nodoc
class _$TimOperasiCopyWithImpl<$Res>
    implements $TimOperasiCopyWith<$Res> {
  _$TimOperasiCopyWithImpl(this._self, this._then);

  final TimOperasi _self;
  final $Res Function(TimOperasi) _then;

/// Create a copy of TimOperasi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? peran = null,Object? nama = null,}) {
  return _then(_self.copyWith(
peran: null == peran ? _self.peran : peran // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TimOperasi].
extension TimOperasiPatterns on TimOperasi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimOperasi value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimOperasi() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimOperasi value)  $default,){
final _that = this;
switch (_that) {
case _TimOperasi():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimOperasi value)?  $default,){
final _that = this;
switch (_that) {
case _TimOperasi() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String peran,  String nama)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimOperasi() when $default != null:
return $default(_that.peran,_that.nama);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String peran,  String nama)  $default,) {final _that = this;
switch (_that) {
case _TimOperasi():
return $default(_that.peran,_that.nama);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String peran,  String nama)?  $default,) {final _that = this;
switch (_that) {
case _TimOperasi() when $default != null:
return $default(_that.peran,_that.nama);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TimOperasi implements TimOperasi {
  const _TimOperasi({required this.peran, required this.nama});
  factory _TimOperasi.fromJson(Map<String, dynamic> json) => _$TimOperasiFromJson(json);

@override final  String peran;
@override final  String nama;

/// Create a copy of TimOperasi
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimOperasiCopyWith<_TimOperasi> get copyWith => __$TimOperasiCopyWithImpl<_TimOperasi>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TimOperasiToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimOperasi&&(identical(other.peran, peran) || other.peran == peran)&&(identical(other.nama, nama) || other.nama == nama));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,peran,nama);

@override
String toString() {
  return 'TimOperasi(peran: $peran, nama: $nama)';
}


}

/// @nodoc
abstract mixin class _$TimOperasiCopyWith<$Res> implements $TimOperasiCopyWith<$Res> {
  factory _$TimOperasiCopyWith(_TimOperasi value, $Res Function(_TimOperasi) _then) = __$TimOperasiCopyWithImpl;
@override @useResult
$Res call({
 String peran, String nama
});




}
/// @nodoc
class __$TimOperasiCopyWithImpl<$Res>
    implements _$TimOperasiCopyWith<$Res> {
  __$TimOperasiCopyWithImpl(this._self, this._then);

  final _TimOperasi _self;
  final $Res Function(_TimOperasi) _then;

/// Create a copy of TimOperasi
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? peran = null,Object? nama = null,}) {
  return _then(_TimOperasi(
peran: null == peran ? _self.peran : peran // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
