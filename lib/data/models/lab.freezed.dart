// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lab.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LabPasien {

/// Semua nilai kritis kunjungan ini (backend: array `kritis`), terbaru dulu.
 List<NilaiKritis> get kritis; List<OrderLab> get order; List<HasilLab> get hasil; TrenLab? get tren; List<Penunjang> get radiologi; List<Penunjang> get lainnya;
/// Create a copy of LabPasien
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LabPasienCopyWith<LabPasien> get copyWith => _$LabPasienCopyWithImpl<LabPasien>(this as LabPasien, _$identity);

  /// Serializes this LabPasien to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LabPasien&&const DeepCollectionEquality().equals(other.kritis, kritis)&&const DeepCollectionEquality().equals(other.order, order)&&const DeepCollectionEquality().equals(other.hasil, hasil)&&(identical(other.tren, tren) || other.tren == tren)&&const DeepCollectionEquality().equals(other.radiologi, radiologi)&&const DeepCollectionEquality().equals(other.lainnya, lainnya));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(kritis),const DeepCollectionEquality().hash(order),const DeepCollectionEquality().hash(hasil),tren,const DeepCollectionEquality().hash(radiologi),const DeepCollectionEquality().hash(lainnya));

@override
String toString() {
  return 'LabPasien(kritis: $kritis, order: $order, hasil: $hasil, tren: $tren, radiologi: $radiologi, lainnya: $lainnya)';
}


}

/// @nodoc
abstract mixin class $LabPasienCopyWith<$Res>  {
  factory $LabPasienCopyWith(LabPasien value, $Res Function(LabPasien) _then) = _$LabPasienCopyWithImpl;
@useResult
$Res call({
 List<NilaiKritis> kritis, List<OrderLab> order, List<HasilLab> hasil, TrenLab? tren, List<Penunjang> radiologi, List<Penunjang> lainnya
});


$TrenLabCopyWith<$Res>? get tren;

}
/// @nodoc
class _$LabPasienCopyWithImpl<$Res>
    implements $LabPasienCopyWith<$Res> {
  _$LabPasienCopyWithImpl(this._self, this._then);

  final LabPasien _self;
  final $Res Function(LabPasien) _then;

/// Create a copy of LabPasien
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kritis = null,Object? order = null,Object? hasil = null,Object? tren = freezed,Object? radiologi = null,Object? lainnya = null,}) {
  return _then(_self.copyWith(
kritis: null == kritis ? _self.kritis : kritis // ignore: cast_nullable_to_non_nullable
as List<NilaiKritis>,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as List<OrderLab>,hasil: null == hasil ? _self.hasil : hasil // ignore: cast_nullable_to_non_nullable
as List<HasilLab>,tren: freezed == tren ? _self.tren : tren // ignore: cast_nullable_to_non_nullable
as TrenLab?,radiologi: null == radiologi ? _self.radiologi : radiologi // ignore: cast_nullable_to_non_nullable
as List<Penunjang>,lainnya: null == lainnya ? _self.lainnya : lainnya // ignore: cast_nullable_to_non_nullable
as List<Penunjang>,
  ));
}
/// Create a copy of LabPasien
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrenLabCopyWith<$Res>? get tren {
    if (_self.tren == null) {
    return null;
  }

  return $TrenLabCopyWith<$Res>(_self.tren!, (value) {
    return _then(_self.copyWith(tren: value));
  });
}
}


/// Adds pattern-matching-related methods to [LabPasien].
extension LabPasienPatterns on LabPasien {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LabPasien value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LabPasien() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LabPasien value)  $default,){
final _that = this;
switch (_that) {
case _LabPasien():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LabPasien value)?  $default,){
final _that = this;
switch (_that) {
case _LabPasien() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<NilaiKritis> kritis,  List<OrderLab> order,  List<HasilLab> hasil,  TrenLab? tren,  List<Penunjang> radiologi,  List<Penunjang> lainnya)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LabPasien() when $default != null:
return $default(_that.kritis,_that.order,_that.hasil,_that.tren,_that.radiologi,_that.lainnya);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<NilaiKritis> kritis,  List<OrderLab> order,  List<HasilLab> hasil,  TrenLab? tren,  List<Penunjang> radiologi,  List<Penunjang> lainnya)  $default,) {final _that = this;
switch (_that) {
case _LabPasien():
return $default(_that.kritis,_that.order,_that.hasil,_that.tren,_that.radiologi,_that.lainnya);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<NilaiKritis> kritis,  List<OrderLab> order,  List<HasilLab> hasil,  TrenLab? tren,  List<Penunjang> radiologi,  List<Penunjang> lainnya)?  $default,) {final _that = this;
switch (_that) {
case _LabPasien() when $default != null:
return $default(_that.kritis,_that.order,_that.hasil,_that.tren,_that.radiologi,_that.lainnya);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LabPasien implements LabPasien {
  const _LabPasien({final  List<NilaiKritis> kritis = const <NilaiKritis>[], final  List<OrderLab> order = const <OrderLab>[], final  List<HasilLab> hasil = const <HasilLab>[], this.tren, final  List<Penunjang> radiologi = const <Penunjang>[], final  List<Penunjang> lainnya = const <Penunjang>[]}): _kritis = kritis,_order = order,_hasil = hasil,_radiologi = radiologi,_lainnya = lainnya;
  factory _LabPasien.fromJson(Map<String, dynamic> json) => _$LabPasienFromJson(json);

/// Semua nilai kritis kunjungan ini (backend: array `kritis`), terbaru dulu.
 final  List<NilaiKritis> _kritis;
/// Semua nilai kritis kunjungan ini (backend: array `kritis`), terbaru dulu.
@override@JsonKey() List<NilaiKritis> get kritis {
  if (_kritis is EqualUnmodifiableListView) return _kritis;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_kritis);
}

 final  List<OrderLab> _order;
@override@JsonKey() List<OrderLab> get order {
  if (_order is EqualUnmodifiableListView) return _order;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_order);
}

 final  List<HasilLab> _hasil;
@override@JsonKey() List<HasilLab> get hasil {
  if (_hasil is EqualUnmodifiableListView) return _hasil;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hasil);
}

@override final  TrenLab? tren;
 final  List<Penunjang> _radiologi;
@override@JsonKey() List<Penunjang> get radiologi {
  if (_radiologi is EqualUnmodifiableListView) return _radiologi;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_radiologi);
}

 final  List<Penunjang> _lainnya;
@override@JsonKey() List<Penunjang> get lainnya {
  if (_lainnya is EqualUnmodifiableListView) return _lainnya;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lainnya);
}


/// Create a copy of LabPasien
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LabPasienCopyWith<_LabPasien> get copyWith => __$LabPasienCopyWithImpl<_LabPasien>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LabPasienToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LabPasien&&const DeepCollectionEquality().equals(other._kritis, _kritis)&&const DeepCollectionEquality().equals(other._order, _order)&&const DeepCollectionEquality().equals(other._hasil, _hasil)&&(identical(other.tren, tren) || other.tren == tren)&&const DeepCollectionEquality().equals(other._radiologi, _radiologi)&&const DeepCollectionEquality().equals(other._lainnya, _lainnya));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_kritis),const DeepCollectionEquality().hash(_order),const DeepCollectionEquality().hash(_hasil),tren,const DeepCollectionEquality().hash(_radiologi),const DeepCollectionEquality().hash(_lainnya));

@override
String toString() {
  return 'LabPasien(kritis: $kritis, order: $order, hasil: $hasil, tren: $tren, radiologi: $radiologi, lainnya: $lainnya)';
}


}

/// @nodoc
abstract mixin class _$LabPasienCopyWith<$Res> implements $LabPasienCopyWith<$Res> {
  factory _$LabPasienCopyWith(_LabPasien value, $Res Function(_LabPasien) _then) = __$LabPasienCopyWithImpl;
@override @useResult
$Res call({
 List<NilaiKritis> kritis, List<OrderLab> order, List<HasilLab> hasil, TrenLab? tren, List<Penunjang> radiologi, List<Penunjang> lainnya
});


@override $TrenLabCopyWith<$Res>? get tren;

}
/// @nodoc
class __$LabPasienCopyWithImpl<$Res>
    implements _$LabPasienCopyWith<$Res> {
  __$LabPasienCopyWithImpl(this._self, this._then);

  final _LabPasien _self;
  final $Res Function(_LabPasien) _then;

/// Create a copy of LabPasien
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kritis = null,Object? order = null,Object? hasil = null,Object? tren = freezed,Object? radiologi = null,Object? lainnya = null,}) {
  return _then(_LabPasien(
kritis: null == kritis ? _self._kritis : kritis // ignore: cast_nullable_to_non_nullable
as List<NilaiKritis>,order: null == order ? _self._order : order // ignore: cast_nullable_to_non_nullable
as List<OrderLab>,hasil: null == hasil ? _self._hasil : hasil // ignore: cast_nullable_to_non_nullable
as List<HasilLab>,tren: freezed == tren ? _self.tren : tren // ignore: cast_nullable_to_non_nullable
as TrenLab?,radiologi: null == radiologi ? _self._radiologi : radiologi // ignore: cast_nullable_to_non_nullable
as List<Penunjang>,lainnya: null == lainnya ? _self._lainnya : lainnya // ignore: cast_nullable_to_non_nullable
as List<Penunjang>,
  ));
}

/// Create a copy of LabPasien
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrenLabCopyWith<$Res>? get tren {
    if (_self.tren == null) {
    return null;
  }

  return $TrenLabCopyWith<$Res>(_self.tren!, (value) {
    return _then(_self.copyWith(tren: value));
  });
}
}


/// @nodoc
mixin _$NilaiKritis {

 String get item; String get nilai; String? get waktu; LabFlag? get flag; String? get noTrx;
/// Create a copy of NilaiKritis
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NilaiKritisCopyWith<NilaiKritis> get copyWith => _$NilaiKritisCopyWithImpl<NilaiKritis>(this as NilaiKritis, _$identity);

  /// Serializes this NilaiKritis to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NilaiKritis&&(identical(other.item, item) || other.item == item)&&(identical(other.nilai, nilai) || other.nilai == nilai)&&(identical(other.waktu, waktu) || other.waktu == waktu)&&(identical(other.flag, flag) || other.flag == flag)&&(identical(other.noTrx, noTrx) || other.noTrx == noTrx));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,item,nilai,waktu,flag,noTrx);

@override
String toString() {
  return 'NilaiKritis(item: $item, nilai: $nilai, waktu: $waktu, flag: $flag, noTrx: $noTrx)';
}


}

/// @nodoc
abstract mixin class $NilaiKritisCopyWith<$Res>  {
  factory $NilaiKritisCopyWith(NilaiKritis value, $Res Function(NilaiKritis) _then) = _$NilaiKritisCopyWithImpl;
@useResult
$Res call({
 String item, String nilai, String? waktu, LabFlag? flag, String? noTrx
});




}
/// @nodoc
class _$NilaiKritisCopyWithImpl<$Res>
    implements $NilaiKritisCopyWith<$Res> {
  _$NilaiKritisCopyWithImpl(this._self, this._then);

  final NilaiKritis _self;
  final $Res Function(NilaiKritis) _then;

/// Create a copy of NilaiKritis
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? item = null,Object? nilai = null,Object? waktu = freezed,Object? flag = freezed,Object? noTrx = freezed,}) {
  return _then(_self.copyWith(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as String,nilai: null == nilai ? _self.nilai : nilai // ignore: cast_nullable_to_non_nullable
as String,waktu: freezed == waktu ? _self.waktu : waktu // ignore: cast_nullable_to_non_nullable
as String?,flag: freezed == flag ? _self.flag : flag // ignore: cast_nullable_to_non_nullable
as LabFlag?,noTrx: freezed == noTrx ? _self.noTrx : noTrx // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NilaiKritis].
extension NilaiKritisPatterns on NilaiKritis {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NilaiKritis value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NilaiKritis() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NilaiKritis value)  $default,){
final _that = this;
switch (_that) {
case _NilaiKritis():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NilaiKritis value)?  $default,){
final _that = this;
switch (_that) {
case _NilaiKritis() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String item,  String nilai,  String? waktu,  LabFlag? flag,  String? noTrx)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NilaiKritis() when $default != null:
return $default(_that.item,_that.nilai,_that.waktu,_that.flag,_that.noTrx);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String item,  String nilai,  String? waktu,  LabFlag? flag,  String? noTrx)  $default,) {final _that = this;
switch (_that) {
case _NilaiKritis():
return $default(_that.item,_that.nilai,_that.waktu,_that.flag,_that.noTrx);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String item,  String nilai,  String? waktu,  LabFlag? flag,  String? noTrx)?  $default,) {final _that = this;
switch (_that) {
case _NilaiKritis() when $default != null:
return $default(_that.item,_that.nilai,_that.waktu,_that.flag,_that.noTrx);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NilaiKritis implements NilaiKritis {
  const _NilaiKritis({required this.item, required this.nilai, this.waktu, this.flag, this.noTrx});
  factory _NilaiKritis.fromJson(Map<String, dynamic> json) => _$NilaiKritisFromJson(json);

@override final  String item;
@override final  String nilai;
@override final  String? waktu;
@override final  LabFlag? flag;
@override final  String? noTrx;

/// Create a copy of NilaiKritis
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NilaiKritisCopyWith<_NilaiKritis> get copyWith => __$NilaiKritisCopyWithImpl<_NilaiKritis>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NilaiKritisToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NilaiKritis&&(identical(other.item, item) || other.item == item)&&(identical(other.nilai, nilai) || other.nilai == nilai)&&(identical(other.waktu, waktu) || other.waktu == waktu)&&(identical(other.flag, flag) || other.flag == flag)&&(identical(other.noTrx, noTrx) || other.noTrx == noTrx));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,item,nilai,waktu,flag,noTrx);

@override
String toString() {
  return 'NilaiKritis(item: $item, nilai: $nilai, waktu: $waktu, flag: $flag, noTrx: $noTrx)';
}


}

/// @nodoc
abstract mixin class _$NilaiKritisCopyWith<$Res> implements $NilaiKritisCopyWith<$Res> {
  factory _$NilaiKritisCopyWith(_NilaiKritis value, $Res Function(_NilaiKritis) _then) = __$NilaiKritisCopyWithImpl;
@override @useResult
$Res call({
 String item, String nilai, String? waktu, LabFlag? flag, String? noTrx
});




}
/// @nodoc
class __$NilaiKritisCopyWithImpl<$Res>
    implements _$NilaiKritisCopyWith<$Res> {
  __$NilaiKritisCopyWithImpl(this._self, this._then);

  final _NilaiKritis _self;
  final $Res Function(_NilaiKritis) _then;

/// Create a copy of NilaiKritis
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? item = null,Object? nilai = null,Object? waktu = freezed,Object? flag = freezed,Object? noTrx = freezed,}) {
  return _then(_NilaiKritis(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as String,nilai: null == nilai ? _self.nilai : nilai // ignore: cast_nullable_to_non_nullable
as String,waktu: freezed == waktu ? _self.waktu : waktu // ignore: cast_nullable_to_non_nullable
as String?,flag: freezed == flag ? _self.flag : flag // ignore: cast_nullable_to_non_nullable
as LabFlag?,noTrx: freezed == noTrx ? _self.noTrx : noTrx // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$OrderLab {

 String get noTrx; String get judul; bool get cito;/// Tahap terakhir yang sudah dilalui, 1–4.
 int get tahap;/// Jam tiap tahap (4 elemen), `null` bila belum.
 List<String?> get waktu; String get status;/// Nama item di [LabPasien.hasil] yang termasuk order ini.
 List<String> get item; String? get pengirim; String? get pemeriksa; String? get sampel;
/// Create a copy of OrderLab
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderLabCopyWith<OrderLab> get copyWith => _$OrderLabCopyWithImpl<OrderLab>(this as OrderLab, _$identity);

  /// Serializes this OrderLab to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderLab&&(identical(other.noTrx, noTrx) || other.noTrx == noTrx)&&(identical(other.judul, judul) || other.judul == judul)&&(identical(other.cito, cito) || other.cito == cito)&&(identical(other.tahap, tahap) || other.tahap == tahap)&&const DeepCollectionEquality().equals(other.waktu, waktu)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.item, item)&&(identical(other.pengirim, pengirim) || other.pengirim == pengirim)&&(identical(other.pemeriksa, pemeriksa) || other.pemeriksa == pemeriksa)&&(identical(other.sampel, sampel) || other.sampel == sampel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,noTrx,judul,cito,tahap,const DeepCollectionEquality().hash(waktu),status,const DeepCollectionEquality().hash(item),pengirim,pemeriksa,sampel);

@override
String toString() {
  return 'OrderLab(noTrx: $noTrx, judul: $judul, cito: $cito, tahap: $tahap, waktu: $waktu, status: $status, item: $item, pengirim: $pengirim, pemeriksa: $pemeriksa, sampel: $sampel)';
}


}

/// @nodoc
abstract mixin class $OrderLabCopyWith<$Res>  {
  factory $OrderLabCopyWith(OrderLab value, $Res Function(OrderLab) _then) = _$OrderLabCopyWithImpl;
@useResult
$Res call({
 String noTrx, String judul, bool cito, int tahap, List<String?> waktu, String status, List<String> item, String? pengirim, String? pemeriksa, String? sampel
});




}
/// @nodoc
class _$OrderLabCopyWithImpl<$Res>
    implements $OrderLabCopyWith<$Res> {
  _$OrderLabCopyWithImpl(this._self, this._then);

  final OrderLab _self;
  final $Res Function(OrderLab) _then;

/// Create a copy of OrderLab
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? noTrx = null,Object? judul = null,Object? cito = null,Object? tahap = null,Object? waktu = null,Object? status = null,Object? item = null,Object? pengirim = freezed,Object? pemeriksa = freezed,Object? sampel = freezed,}) {
  return _then(_self.copyWith(
noTrx: null == noTrx ? _self.noTrx : noTrx // ignore: cast_nullable_to_non_nullable
as String,judul: null == judul ? _self.judul : judul // ignore: cast_nullable_to_non_nullable
as String,cito: null == cito ? _self.cito : cito // ignore: cast_nullable_to_non_nullable
as bool,tahap: null == tahap ? _self.tahap : tahap // ignore: cast_nullable_to_non_nullable
as int,waktu: null == waktu ? _self.waktu : waktu // ignore: cast_nullable_to_non_nullable
as List<String?>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as List<String>,pengirim: freezed == pengirim ? _self.pengirim : pengirim // ignore: cast_nullable_to_non_nullable
as String?,pemeriksa: freezed == pemeriksa ? _self.pemeriksa : pemeriksa // ignore: cast_nullable_to_non_nullable
as String?,sampel: freezed == sampel ? _self.sampel : sampel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderLab].
extension OrderLabPatterns on OrderLab {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderLab value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderLab() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderLab value)  $default,){
final _that = this;
switch (_that) {
case _OrderLab():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderLab value)?  $default,){
final _that = this;
switch (_that) {
case _OrderLab() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String noTrx,  String judul,  bool cito,  int tahap,  List<String?> waktu,  String status,  List<String> item,  String? pengirim,  String? pemeriksa,  String? sampel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderLab() when $default != null:
return $default(_that.noTrx,_that.judul,_that.cito,_that.tahap,_that.waktu,_that.status,_that.item,_that.pengirim,_that.pemeriksa,_that.sampel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String noTrx,  String judul,  bool cito,  int tahap,  List<String?> waktu,  String status,  List<String> item,  String? pengirim,  String? pemeriksa,  String? sampel)  $default,) {final _that = this;
switch (_that) {
case _OrderLab():
return $default(_that.noTrx,_that.judul,_that.cito,_that.tahap,_that.waktu,_that.status,_that.item,_that.pengirim,_that.pemeriksa,_that.sampel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String noTrx,  String judul,  bool cito,  int tahap,  List<String?> waktu,  String status,  List<String> item,  String? pengirim,  String? pemeriksa,  String? sampel)?  $default,) {final _that = this;
switch (_that) {
case _OrderLab() when $default != null:
return $default(_that.noTrx,_that.judul,_that.cito,_that.tahap,_that.waktu,_that.status,_that.item,_that.pengirim,_that.pemeriksa,_that.sampel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderLab extends OrderLab {
  const _OrderLab({required this.noTrx, required this.judul, this.cito = false, required this.tahap, required final  List<String?> waktu, required this.status, final  List<String> item = const <String>[], this.pengirim, this.pemeriksa, this.sampel}): _waktu = waktu,_item = item,super._();
  factory _OrderLab.fromJson(Map<String, dynamic> json) => _$OrderLabFromJson(json);

@override final  String noTrx;
@override final  String judul;
@override@JsonKey() final  bool cito;
/// Tahap terakhir yang sudah dilalui, 1–4.
@override final  int tahap;
/// Jam tiap tahap (4 elemen), `null` bila belum.
 final  List<String?> _waktu;
/// Jam tiap tahap (4 elemen), `null` bila belum.
@override List<String?> get waktu {
  if (_waktu is EqualUnmodifiableListView) return _waktu;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_waktu);
}

@override final  String status;
/// Nama item di [LabPasien.hasil] yang termasuk order ini.
 final  List<String> _item;
/// Nama item di [LabPasien.hasil] yang termasuk order ini.
@override@JsonKey() List<String> get item {
  if (_item is EqualUnmodifiableListView) return _item;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_item);
}

@override final  String? pengirim;
@override final  String? pemeriksa;
@override final  String? sampel;

/// Create a copy of OrderLab
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderLabCopyWith<_OrderLab> get copyWith => __$OrderLabCopyWithImpl<_OrderLab>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderLabToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderLab&&(identical(other.noTrx, noTrx) || other.noTrx == noTrx)&&(identical(other.judul, judul) || other.judul == judul)&&(identical(other.cito, cito) || other.cito == cito)&&(identical(other.tahap, tahap) || other.tahap == tahap)&&const DeepCollectionEquality().equals(other._waktu, _waktu)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._item, _item)&&(identical(other.pengirim, pengirim) || other.pengirim == pengirim)&&(identical(other.pemeriksa, pemeriksa) || other.pemeriksa == pemeriksa)&&(identical(other.sampel, sampel) || other.sampel == sampel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,noTrx,judul,cito,tahap,const DeepCollectionEquality().hash(_waktu),status,const DeepCollectionEquality().hash(_item),pengirim,pemeriksa,sampel);

@override
String toString() {
  return 'OrderLab(noTrx: $noTrx, judul: $judul, cito: $cito, tahap: $tahap, waktu: $waktu, status: $status, item: $item, pengirim: $pengirim, pemeriksa: $pemeriksa, sampel: $sampel)';
}


}

/// @nodoc
abstract mixin class _$OrderLabCopyWith<$Res> implements $OrderLabCopyWith<$Res> {
  factory _$OrderLabCopyWith(_OrderLab value, $Res Function(_OrderLab) _then) = __$OrderLabCopyWithImpl;
@override @useResult
$Res call({
 String noTrx, String judul, bool cito, int tahap, List<String?> waktu, String status, List<String> item, String? pengirim, String? pemeriksa, String? sampel
});




}
/// @nodoc
class __$OrderLabCopyWithImpl<$Res>
    implements _$OrderLabCopyWith<$Res> {
  __$OrderLabCopyWithImpl(this._self, this._then);

  final _OrderLab _self;
  final $Res Function(_OrderLab) _then;

/// Create a copy of OrderLab
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? noTrx = null,Object? judul = null,Object? cito = null,Object? tahap = null,Object? waktu = null,Object? status = null,Object? item = null,Object? pengirim = freezed,Object? pemeriksa = freezed,Object? sampel = freezed,}) {
  return _then(_OrderLab(
noTrx: null == noTrx ? _self.noTrx : noTrx // ignore: cast_nullable_to_non_nullable
as String,judul: null == judul ? _self.judul : judul // ignore: cast_nullable_to_non_nullable
as String,cito: null == cito ? _self.cito : cito // ignore: cast_nullable_to_non_nullable
as bool,tahap: null == tahap ? _self.tahap : tahap // ignore: cast_nullable_to_non_nullable
as int,waktu: null == waktu ? _self._waktu : waktu // ignore: cast_nullable_to_non_nullable
as List<String?>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,item: null == item ? _self._item : item // ignore: cast_nullable_to_non_nullable
as List<String>,pengirim: freezed == pengirim ? _self.pengirim : pengirim // ignore: cast_nullable_to_non_nullable
as String?,pemeriksa: freezed == pemeriksa ? _self.pemeriksa : pemeriksa // ignore: cast_nullable_to_non_nullable
as String?,sampel: freezed == sampel ? _self.sampel : sampel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$HasilLab {

 String get item;/// Nilai apa adanya dari sumber (desimal koma).
 String get nilai; String get satuan; String get rujukan; String? get sebelumnya; LabFlag? get flag;
/// Create a copy of HasilLab
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HasilLabCopyWith<HasilLab> get copyWith => _$HasilLabCopyWithImpl<HasilLab>(this as HasilLab, _$identity);

  /// Serializes this HasilLab to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HasilLab&&(identical(other.item, item) || other.item == item)&&(identical(other.nilai, nilai) || other.nilai == nilai)&&(identical(other.satuan, satuan) || other.satuan == satuan)&&(identical(other.rujukan, rujukan) || other.rujukan == rujukan)&&(identical(other.sebelumnya, sebelumnya) || other.sebelumnya == sebelumnya)&&(identical(other.flag, flag) || other.flag == flag));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,item,nilai,satuan,rujukan,sebelumnya,flag);

@override
String toString() {
  return 'HasilLab(item: $item, nilai: $nilai, satuan: $satuan, rujukan: $rujukan, sebelumnya: $sebelumnya, flag: $flag)';
}


}

/// @nodoc
abstract mixin class $HasilLabCopyWith<$Res>  {
  factory $HasilLabCopyWith(HasilLab value, $Res Function(HasilLab) _then) = _$HasilLabCopyWithImpl;
@useResult
$Res call({
 String item, String nilai, String satuan, String rujukan, String? sebelumnya, LabFlag? flag
});




}
/// @nodoc
class _$HasilLabCopyWithImpl<$Res>
    implements $HasilLabCopyWith<$Res> {
  _$HasilLabCopyWithImpl(this._self, this._then);

  final HasilLab _self;
  final $Res Function(HasilLab) _then;

/// Create a copy of HasilLab
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? item = null,Object? nilai = null,Object? satuan = null,Object? rujukan = null,Object? sebelumnya = freezed,Object? flag = freezed,}) {
  return _then(_self.copyWith(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as String,nilai: null == nilai ? _self.nilai : nilai // ignore: cast_nullable_to_non_nullable
as String,satuan: null == satuan ? _self.satuan : satuan // ignore: cast_nullable_to_non_nullable
as String,rujukan: null == rujukan ? _self.rujukan : rujukan // ignore: cast_nullable_to_non_nullable
as String,sebelumnya: freezed == sebelumnya ? _self.sebelumnya : sebelumnya // ignore: cast_nullable_to_non_nullable
as String?,flag: freezed == flag ? _self.flag : flag // ignore: cast_nullable_to_non_nullable
as LabFlag?,
  ));
}

}


/// Adds pattern-matching-related methods to [HasilLab].
extension HasilLabPatterns on HasilLab {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HasilLab value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HasilLab() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HasilLab value)  $default,){
final _that = this;
switch (_that) {
case _HasilLab():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HasilLab value)?  $default,){
final _that = this;
switch (_that) {
case _HasilLab() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String item,  String nilai,  String satuan,  String rujukan,  String? sebelumnya,  LabFlag? flag)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HasilLab() when $default != null:
return $default(_that.item,_that.nilai,_that.satuan,_that.rujukan,_that.sebelumnya,_that.flag);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String item,  String nilai,  String satuan,  String rujukan,  String? sebelumnya,  LabFlag? flag)  $default,) {final _that = this;
switch (_that) {
case _HasilLab():
return $default(_that.item,_that.nilai,_that.satuan,_that.rujukan,_that.sebelumnya,_that.flag);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String item,  String nilai,  String satuan,  String rujukan,  String? sebelumnya,  LabFlag? flag)?  $default,) {final _that = this;
switch (_that) {
case _HasilLab() when $default != null:
return $default(_that.item,_that.nilai,_that.satuan,_that.rujukan,_that.sebelumnya,_that.flag);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HasilLab extends HasilLab {
  const _HasilLab({required this.item, required this.nilai, required this.satuan, required this.rujukan, this.sebelumnya, this.flag}): super._();
  factory _HasilLab.fromJson(Map<String, dynamic> json) => _$HasilLabFromJson(json);

@override final  String item;
/// Nilai apa adanya dari sumber (desimal koma).
@override final  String nilai;
@override final  String satuan;
@override final  String rujukan;
@override final  String? sebelumnya;
@override final  LabFlag? flag;

/// Create a copy of HasilLab
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HasilLabCopyWith<_HasilLab> get copyWith => __$HasilLabCopyWithImpl<_HasilLab>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HasilLabToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HasilLab&&(identical(other.item, item) || other.item == item)&&(identical(other.nilai, nilai) || other.nilai == nilai)&&(identical(other.satuan, satuan) || other.satuan == satuan)&&(identical(other.rujukan, rujukan) || other.rujukan == rujukan)&&(identical(other.sebelumnya, sebelumnya) || other.sebelumnya == sebelumnya)&&(identical(other.flag, flag) || other.flag == flag));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,item,nilai,satuan,rujukan,sebelumnya,flag);

@override
String toString() {
  return 'HasilLab(item: $item, nilai: $nilai, satuan: $satuan, rujukan: $rujukan, sebelumnya: $sebelumnya, flag: $flag)';
}


}

/// @nodoc
abstract mixin class _$HasilLabCopyWith<$Res> implements $HasilLabCopyWith<$Res> {
  factory _$HasilLabCopyWith(_HasilLab value, $Res Function(_HasilLab) _then) = __$HasilLabCopyWithImpl;
@override @useResult
$Res call({
 String item, String nilai, String satuan, String rujukan, String? sebelumnya, LabFlag? flag
});




}
/// @nodoc
class __$HasilLabCopyWithImpl<$Res>
    implements _$HasilLabCopyWith<$Res> {
  __$HasilLabCopyWithImpl(this._self, this._then);

  final _HasilLab _self;
  final $Res Function(_HasilLab) _then;

/// Create a copy of HasilLab
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? item = null,Object? nilai = null,Object? satuan = null,Object? rujukan = null,Object? sebelumnya = freezed,Object? flag = freezed,}) {
  return _then(_HasilLab(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as String,nilai: null == nilai ? _self.nilai : nilai // ignore: cast_nullable_to_non_nullable
as String,satuan: null == satuan ? _self.satuan : satuan // ignore: cast_nullable_to_non_nullable
as String,rujukan: null == rujukan ? _self.rujukan : rujukan // ignore: cast_nullable_to_non_nullable
as String,sebelumnya: freezed == sebelumnya ? _self.sebelumnya : sebelumnya // ignore: cast_nullable_to_non_nullable
as String?,flag: freezed == flag ? _self.flag : flag // ignore: cast_nullable_to_non_nullable
as LabFlag?,
  ));
}


}


/// @nodoc
mixin _$TrenLab {

 String get item; String get satuan;/// [bawah, atas].
 List<num> get rujukan; List<TitikTren> get titik;
/// Create a copy of TrenLab
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrenLabCopyWith<TrenLab> get copyWith => _$TrenLabCopyWithImpl<TrenLab>(this as TrenLab, _$identity);

  /// Serializes this TrenLab to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrenLab&&(identical(other.item, item) || other.item == item)&&(identical(other.satuan, satuan) || other.satuan == satuan)&&const DeepCollectionEquality().equals(other.rujukan, rujukan)&&const DeepCollectionEquality().equals(other.titik, titik));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,item,satuan,const DeepCollectionEquality().hash(rujukan),const DeepCollectionEquality().hash(titik));

@override
String toString() {
  return 'TrenLab(item: $item, satuan: $satuan, rujukan: $rujukan, titik: $titik)';
}


}

/// @nodoc
abstract mixin class $TrenLabCopyWith<$Res>  {
  factory $TrenLabCopyWith(TrenLab value, $Res Function(TrenLab) _then) = _$TrenLabCopyWithImpl;
@useResult
$Res call({
 String item, String satuan, List<num> rujukan, List<TitikTren> titik
});




}
/// @nodoc
class _$TrenLabCopyWithImpl<$Res>
    implements $TrenLabCopyWith<$Res> {
  _$TrenLabCopyWithImpl(this._self, this._then);

  final TrenLab _self;
  final $Res Function(TrenLab) _then;

/// Create a copy of TrenLab
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? item = null,Object? satuan = null,Object? rujukan = null,Object? titik = null,}) {
  return _then(_self.copyWith(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as String,satuan: null == satuan ? _self.satuan : satuan // ignore: cast_nullable_to_non_nullable
as String,rujukan: null == rujukan ? _self.rujukan : rujukan // ignore: cast_nullable_to_non_nullable
as List<num>,titik: null == titik ? _self.titik : titik // ignore: cast_nullable_to_non_nullable
as List<TitikTren>,
  ));
}

}


/// Adds pattern-matching-related methods to [TrenLab].
extension TrenLabPatterns on TrenLab {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrenLab value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrenLab() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrenLab value)  $default,){
final _that = this;
switch (_that) {
case _TrenLab():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrenLab value)?  $default,){
final _that = this;
switch (_that) {
case _TrenLab() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String item,  String satuan,  List<num> rujukan,  List<TitikTren> titik)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrenLab() when $default != null:
return $default(_that.item,_that.satuan,_that.rujukan,_that.titik);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String item,  String satuan,  List<num> rujukan,  List<TitikTren> titik)  $default,) {final _that = this;
switch (_that) {
case _TrenLab():
return $default(_that.item,_that.satuan,_that.rujukan,_that.titik);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String item,  String satuan,  List<num> rujukan,  List<TitikTren> titik)?  $default,) {final _that = this;
switch (_that) {
case _TrenLab() when $default != null:
return $default(_that.item,_that.satuan,_that.rujukan,_that.titik);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrenLab implements TrenLab {
  const _TrenLab({required this.item, required this.satuan, required final  List<num> rujukan, final  List<TitikTren> titik = const <TitikTren>[]}): _rujukan = rujukan,_titik = titik;
  factory _TrenLab.fromJson(Map<String, dynamic> json) => _$TrenLabFromJson(json);

@override final  String item;
@override final  String satuan;
/// [bawah, atas].
 final  List<num> _rujukan;
/// [bawah, atas].
@override List<num> get rujukan {
  if (_rujukan is EqualUnmodifiableListView) return _rujukan;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rujukan);
}

 final  List<TitikTren> _titik;
@override@JsonKey() List<TitikTren> get titik {
  if (_titik is EqualUnmodifiableListView) return _titik;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_titik);
}


/// Create a copy of TrenLab
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrenLabCopyWith<_TrenLab> get copyWith => __$TrenLabCopyWithImpl<_TrenLab>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrenLabToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrenLab&&(identical(other.item, item) || other.item == item)&&(identical(other.satuan, satuan) || other.satuan == satuan)&&const DeepCollectionEquality().equals(other._rujukan, _rujukan)&&const DeepCollectionEquality().equals(other._titik, _titik));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,item,satuan,const DeepCollectionEquality().hash(_rujukan),const DeepCollectionEquality().hash(_titik));

@override
String toString() {
  return 'TrenLab(item: $item, satuan: $satuan, rujukan: $rujukan, titik: $titik)';
}


}

/// @nodoc
abstract mixin class _$TrenLabCopyWith<$Res> implements $TrenLabCopyWith<$Res> {
  factory _$TrenLabCopyWith(_TrenLab value, $Res Function(_TrenLab) _then) = __$TrenLabCopyWithImpl;
@override @useResult
$Res call({
 String item, String satuan, List<num> rujukan, List<TitikTren> titik
});




}
/// @nodoc
class __$TrenLabCopyWithImpl<$Res>
    implements _$TrenLabCopyWith<$Res> {
  __$TrenLabCopyWithImpl(this._self, this._then);

  final _TrenLab _self;
  final $Res Function(_TrenLab) _then;

/// Create a copy of TrenLab
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? item = null,Object? satuan = null,Object? rujukan = null,Object? titik = null,}) {
  return _then(_TrenLab(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as String,satuan: null == satuan ? _self.satuan : satuan // ignore: cast_nullable_to_non_nullable
as String,rujukan: null == rujukan ? _self._rujukan : rujukan // ignore: cast_nullable_to_non_nullable
as List<num>,titik: null == titik ? _self._titik : titik // ignore: cast_nullable_to_non_nullable
as List<TitikTren>,
  ));
}


}


/// @nodoc
mixin _$TitikTren {

 String get waktu; num get nilai; String? get kunjungan;
/// Create a copy of TitikTren
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TitikTrenCopyWith<TitikTren> get copyWith => _$TitikTrenCopyWithImpl<TitikTren>(this as TitikTren, _$identity);

  /// Serializes this TitikTren to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TitikTren&&(identical(other.waktu, waktu) || other.waktu == waktu)&&(identical(other.nilai, nilai) || other.nilai == nilai)&&(identical(other.kunjungan, kunjungan) || other.kunjungan == kunjungan));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,waktu,nilai,kunjungan);

@override
String toString() {
  return 'TitikTren(waktu: $waktu, nilai: $nilai, kunjungan: $kunjungan)';
}


}

/// @nodoc
abstract mixin class $TitikTrenCopyWith<$Res>  {
  factory $TitikTrenCopyWith(TitikTren value, $Res Function(TitikTren) _then) = _$TitikTrenCopyWithImpl;
@useResult
$Res call({
 String waktu, num nilai, String? kunjungan
});




}
/// @nodoc
class _$TitikTrenCopyWithImpl<$Res>
    implements $TitikTrenCopyWith<$Res> {
  _$TitikTrenCopyWithImpl(this._self, this._then);

  final TitikTren _self;
  final $Res Function(TitikTren) _then;

/// Create a copy of TitikTren
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? waktu = null,Object? nilai = null,Object? kunjungan = freezed,}) {
  return _then(_self.copyWith(
waktu: null == waktu ? _self.waktu : waktu // ignore: cast_nullable_to_non_nullable
as String,nilai: null == nilai ? _self.nilai : nilai // ignore: cast_nullable_to_non_nullable
as num,kunjungan: freezed == kunjungan ? _self.kunjungan : kunjungan // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TitikTren].
extension TitikTrenPatterns on TitikTren {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TitikTren value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TitikTren() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TitikTren value)  $default,){
final _that = this;
switch (_that) {
case _TitikTren():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TitikTren value)?  $default,){
final _that = this;
switch (_that) {
case _TitikTren() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String waktu,  num nilai,  String? kunjungan)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TitikTren() when $default != null:
return $default(_that.waktu,_that.nilai,_that.kunjungan);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String waktu,  num nilai,  String? kunjungan)  $default,) {final _that = this;
switch (_that) {
case _TitikTren():
return $default(_that.waktu,_that.nilai,_that.kunjungan);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String waktu,  num nilai,  String? kunjungan)?  $default,) {final _that = this;
switch (_that) {
case _TitikTren() when $default != null:
return $default(_that.waktu,_that.nilai,_that.kunjungan);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TitikTren implements TitikTren {
  const _TitikTren({required this.waktu, required this.nilai, this.kunjungan});
  factory _TitikTren.fromJson(Map<String, dynamic> json) => _$TitikTrenFromJson(json);

@override final  String waktu;
@override final  num nilai;
@override final  String? kunjungan;

/// Create a copy of TitikTren
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TitikTrenCopyWith<_TitikTren> get copyWith => __$TitikTrenCopyWithImpl<_TitikTren>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TitikTrenToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TitikTren&&(identical(other.waktu, waktu) || other.waktu == waktu)&&(identical(other.nilai, nilai) || other.nilai == nilai)&&(identical(other.kunjungan, kunjungan) || other.kunjungan == kunjungan));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,waktu,nilai,kunjungan);

@override
String toString() {
  return 'TitikTren(waktu: $waktu, nilai: $nilai, kunjungan: $kunjungan)';
}


}

/// @nodoc
abstract mixin class _$TitikTrenCopyWith<$Res> implements $TitikTrenCopyWith<$Res> {
  factory _$TitikTrenCopyWith(_TitikTren value, $Res Function(_TitikTren) _then) = __$TitikTrenCopyWithImpl;
@override @useResult
$Res call({
 String waktu, num nilai, String? kunjungan
});




}
/// @nodoc
class __$TitikTrenCopyWithImpl<$Res>
    implements _$TitikTrenCopyWith<$Res> {
  __$TitikTrenCopyWithImpl(this._self, this._then);

  final _TitikTren _self;
  final $Res Function(_TitikTren) _then;

/// Create a copy of TitikTren
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? waktu = null,Object? nilai = null,Object? kunjungan = freezed,}) {
  return _then(_TitikTren(
waktu: null == waktu ? _self.waktu : waktu // ignore: cast_nullable_to_non_nullable
as String,nilai: null == nilai ? _self.nilai : nilai // ignore: cast_nullable_to_non_nullable
as num,kunjungan: freezed == kunjungan ? _self.kunjungan : kunjungan // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Penunjang {

 String get pemeriksaan; String get status; String? get dipesan; String? get hasil;
/// Create a copy of Penunjang
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PenunjangCopyWith<Penunjang> get copyWith => _$PenunjangCopyWithImpl<Penunjang>(this as Penunjang, _$identity);

  /// Serializes this Penunjang to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Penunjang&&(identical(other.pemeriksaan, pemeriksaan) || other.pemeriksaan == pemeriksaan)&&(identical(other.status, status) || other.status == status)&&(identical(other.dipesan, dipesan) || other.dipesan == dipesan)&&(identical(other.hasil, hasil) || other.hasil == hasil));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pemeriksaan,status,dipesan,hasil);

@override
String toString() {
  return 'Penunjang(pemeriksaan: $pemeriksaan, status: $status, dipesan: $dipesan, hasil: $hasil)';
}


}

/// @nodoc
abstract mixin class $PenunjangCopyWith<$Res>  {
  factory $PenunjangCopyWith(Penunjang value, $Res Function(Penunjang) _then) = _$PenunjangCopyWithImpl;
@useResult
$Res call({
 String pemeriksaan, String status, String? dipesan, String? hasil
});




}
/// @nodoc
class _$PenunjangCopyWithImpl<$Res>
    implements $PenunjangCopyWith<$Res> {
  _$PenunjangCopyWithImpl(this._self, this._then);

  final Penunjang _self;
  final $Res Function(Penunjang) _then;

/// Create a copy of Penunjang
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pemeriksaan = null,Object? status = null,Object? dipesan = freezed,Object? hasil = freezed,}) {
  return _then(_self.copyWith(
pemeriksaan: null == pemeriksaan ? _self.pemeriksaan : pemeriksaan // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,dipesan: freezed == dipesan ? _self.dipesan : dipesan // ignore: cast_nullable_to_non_nullable
as String?,hasil: freezed == hasil ? _self.hasil : hasil // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Penunjang].
extension PenunjangPatterns on Penunjang {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Penunjang value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Penunjang() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Penunjang value)  $default,){
final _that = this;
switch (_that) {
case _Penunjang():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Penunjang value)?  $default,){
final _that = this;
switch (_that) {
case _Penunjang() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String pemeriksaan,  String status,  String? dipesan,  String? hasil)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Penunjang() when $default != null:
return $default(_that.pemeriksaan,_that.status,_that.dipesan,_that.hasil);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String pemeriksaan,  String status,  String? dipesan,  String? hasil)  $default,) {final _that = this;
switch (_that) {
case _Penunjang():
return $default(_that.pemeriksaan,_that.status,_that.dipesan,_that.hasil);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String pemeriksaan,  String status,  String? dipesan,  String? hasil)?  $default,) {final _that = this;
switch (_that) {
case _Penunjang() when $default != null:
return $default(_that.pemeriksaan,_that.status,_that.dipesan,_that.hasil);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Penunjang implements Penunjang {
  const _Penunjang({required this.pemeriksaan, required this.status, this.dipesan, this.hasil});
  factory _Penunjang.fromJson(Map<String, dynamic> json) => _$PenunjangFromJson(json);

@override final  String pemeriksaan;
@override final  String status;
@override final  String? dipesan;
@override final  String? hasil;

/// Create a copy of Penunjang
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PenunjangCopyWith<_Penunjang> get copyWith => __$PenunjangCopyWithImpl<_Penunjang>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PenunjangToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Penunjang&&(identical(other.pemeriksaan, pemeriksaan) || other.pemeriksaan == pemeriksaan)&&(identical(other.status, status) || other.status == status)&&(identical(other.dipesan, dipesan) || other.dipesan == dipesan)&&(identical(other.hasil, hasil) || other.hasil == hasil));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pemeriksaan,status,dipesan,hasil);

@override
String toString() {
  return 'Penunjang(pemeriksaan: $pemeriksaan, status: $status, dipesan: $dipesan, hasil: $hasil)';
}


}

/// @nodoc
abstract mixin class _$PenunjangCopyWith<$Res> implements $PenunjangCopyWith<$Res> {
  factory _$PenunjangCopyWith(_Penunjang value, $Res Function(_Penunjang) _then) = __$PenunjangCopyWithImpl;
@override @useResult
$Res call({
 String pemeriksaan, String status, String? dipesan, String? hasil
});




}
/// @nodoc
class __$PenunjangCopyWithImpl<$Res>
    implements _$PenunjangCopyWith<$Res> {
  __$PenunjangCopyWithImpl(this._self, this._then);

  final _Penunjang _self;
  final $Res Function(_Penunjang) _then;

/// Create a copy of Penunjang
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pemeriksaan = null,Object? status = null,Object? dipesan = freezed,Object? hasil = freezed,}) {
  return _then(_Penunjang(
pemeriksaan: null == pemeriksaan ? _self.pemeriksaan : pemeriksaan // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,dipesan: freezed == dipesan ? _self.dipesan : dipesan // ignore: cast_nullable_to_non_nullable
as String?,hasil: freezed == hasil ? _self.hasil : hasil // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$LabMasuk {

 String get noReg; String get nama; String get bed; String get jam;/// Daftar pemeriksaan singkat, mis. "GDS, HbA1c, Na/K/Cl, +4".
 String get pemeriksaan; String get ringkasan; StatusLabMasuk get status;
/// Create a copy of LabMasuk
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LabMasukCopyWith<LabMasuk> get copyWith => _$LabMasukCopyWithImpl<LabMasuk>(this as LabMasuk, _$identity);

  /// Serializes this LabMasuk to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LabMasuk&&(identical(other.noReg, noReg) || other.noReg == noReg)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.bed, bed) || other.bed == bed)&&(identical(other.jam, jam) || other.jam == jam)&&(identical(other.pemeriksaan, pemeriksaan) || other.pemeriksaan == pemeriksaan)&&(identical(other.ringkasan, ringkasan) || other.ringkasan == ringkasan)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,noReg,nama,bed,jam,pemeriksaan,ringkasan,status);

@override
String toString() {
  return 'LabMasuk(noReg: $noReg, nama: $nama, bed: $bed, jam: $jam, pemeriksaan: $pemeriksaan, ringkasan: $ringkasan, status: $status)';
}


}

/// @nodoc
abstract mixin class $LabMasukCopyWith<$Res>  {
  factory $LabMasukCopyWith(LabMasuk value, $Res Function(LabMasuk) _then) = _$LabMasukCopyWithImpl;
@useResult
$Res call({
 String noReg, String nama, String bed, String jam, String pemeriksaan, String ringkasan, StatusLabMasuk status
});




}
/// @nodoc
class _$LabMasukCopyWithImpl<$Res>
    implements $LabMasukCopyWith<$Res> {
  _$LabMasukCopyWithImpl(this._self, this._then);

  final LabMasuk _self;
  final $Res Function(LabMasuk) _then;

/// Create a copy of LabMasuk
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? noReg = null,Object? nama = null,Object? bed = null,Object? jam = null,Object? pemeriksaan = null,Object? ringkasan = null,Object? status = null,}) {
  return _then(_self.copyWith(
noReg: null == noReg ? _self.noReg : noReg // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,bed: null == bed ? _self.bed : bed // ignore: cast_nullable_to_non_nullable
as String,jam: null == jam ? _self.jam : jam // ignore: cast_nullable_to_non_nullable
as String,pemeriksaan: null == pemeriksaan ? _self.pemeriksaan : pemeriksaan // ignore: cast_nullable_to_non_nullable
as String,ringkasan: null == ringkasan ? _self.ringkasan : ringkasan // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StatusLabMasuk,
  ));
}

}


/// Adds pattern-matching-related methods to [LabMasuk].
extension LabMasukPatterns on LabMasuk {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LabMasuk value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LabMasuk() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LabMasuk value)  $default,){
final _that = this;
switch (_that) {
case _LabMasuk():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LabMasuk value)?  $default,){
final _that = this;
switch (_that) {
case _LabMasuk() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String noReg,  String nama,  String bed,  String jam,  String pemeriksaan,  String ringkasan,  StatusLabMasuk status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LabMasuk() when $default != null:
return $default(_that.noReg,_that.nama,_that.bed,_that.jam,_that.pemeriksaan,_that.ringkasan,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String noReg,  String nama,  String bed,  String jam,  String pemeriksaan,  String ringkasan,  StatusLabMasuk status)  $default,) {final _that = this;
switch (_that) {
case _LabMasuk():
return $default(_that.noReg,_that.nama,_that.bed,_that.jam,_that.pemeriksaan,_that.ringkasan,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String noReg,  String nama,  String bed,  String jam,  String pemeriksaan,  String ringkasan,  StatusLabMasuk status)?  $default,) {final _that = this;
switch (_that) {
case _LabMasuk() when $default != null:
return $default(_that.noReg,_that.nama,_that.bed,_that.jam,_that.pemeriksaan,_that.ringkasan,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LabMasuk extends LabMasuk {
  const _LabMasuk({required this.noReg, required this.nama, required this.bed, required this.jam, required this.pemeriksaan, required this.ringkasan, required this.status}): super._();
  factory _LabMasuk.fromJson(Map<String, dynamic> json) => _$LabMasukFromJson(json);

@override final  String noReg;
@override final  String nama;
@override final  String bed;
@override final  String jam;
/// Daftar pemeriksaan singkat, mis. "GDS, HbA1c, Na/K/Cl, +4".
@override final  String pemeriksaan;
@override final  String ringkasan;
@override final  StatusLabMasuk status;

/// Create a copy of LabMasuk
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LabMasukCopyWith<_LabMasuk> get copyWith => __$LabMasukCopyWithImpl<_LabMasuk>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LabMasukToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LabMasuk&&(identical(other.noReg, noReg) || other.noReg == noReg)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.bed, bed) || other.bed == bed)&&(identical(other.jam, jam) || other.jam == jam)&&(identical(other.pemeriksaan, pemeriksaan) || other.pemeriksaan == pemeriksaan)&&(identical(other.ringkasan, ringkasan) || other.ringkasan == ringkasan)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,noReg,nama,bed,jam,pemeriksaan,ringkasan,status);

@override
String toString() {
  return 'LabMasuk(noReg: $noReg, nama: $nama, bed: $bed, jam: $jam, pemeriksaan: $pemeriksaan, ringkasan: $ringkasan, status: $status)';
}


}

/// @nodoc
abstract mixin class _$LabMasukCopyWith<$Res> implements $LabMasukCopyWith<$Res> {
  factory _$LabMasukCopyWith(_LabMasuk value, $Res Function(_LabMasuk) _then) = __$LabMasukCopyWithImpl;
@override @useResult
$Res call({
 String noReg, String nama, String bed, String jam, String pemeriksaan, String ringkasan, StatusLabMasuk status
});




}
/// @nodoc
class __$LabMasukCopyWithImpl<$Res>
    implements _$LabMasukCopyWith<$Res> {
  __$LabMasukCopyWithImpl(this._self, this._then);

  final _LabMasuk _self;
  final $Res Function(_LabMasuk) _then;

/// Create a copy of LabMasuk
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? noReg = null,Object? nama = null,Object? bed = null,Object? jam = null,Object? pemeriksaan = null,Object? ringkasan = null,Object? status = null,}) {
  return _then(_LabMasuk(
noReg: null == noReg ? _self.noReg : noReg // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,bed: null == bed ? _self.bed : bed // ignore: cast_nullable_to_non_nullable
as String,jam: null == jam ? _self.jam : jam // ignore: cast_nullable_to_non_nullable
as String,pemeriksaan: null == pemeriksaan ? _self.pemeriksaan : pemeriksaan // ignore: cast_nullable_to_non_nullable
as String,ringkasan: null == ringkasan ? _self.ringkasan : ringkasan // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StatusLabMasuk,
  ));
}


}


/// @nodoc
mixin _$OrderSaya {

 String get noTrx; String get noReg; String get nama; String? get noRm; String? get umur;/// Bed / ruang / unit.
 String? get lokasi; String get jam;/// "YYYY-MM-DD".
 String? get tanggal; String get pemeriksaan; String get ringkasan; StatusLabMasuk get status;/// Dokter boleh membuka halaman pasien (dokter kunjungan / DPJP). Bila tidak, hanya laporan order ini.
 bool get bisaDibuka;
/// Create a copy of OrderSaya
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderSayaCopyWith<OrderSaya> get copyWith => _$OrderSayaCopyWithImpl<OrderSaya>(this as OrderSaya, _$identity);

  /// Serializes this OrderSaya to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderSaya&&(identical(other.noTrx, noTrx) || other.noTrx == noTrx)&&(identical(other.noReg, noReg) || other.noReg == noReg)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.noRm, noRm) || other.noRm == noRm)&&(identical(other.umur, umur) || other.umur == umur)&&(identical(other.lokasi, lokasi) || other.lokasi == lokasi)&&(identical(other.jam, jam) || other.jam == jam)&&(identical(other.tanggal, tanggal) || other.tanggal == tanggal)&&(identical(other.pemeriksaan, pemeriksaan) || other.pemeriksaan == pemeriksaan)&&(identical(other.ringkasan, ringkasan) || other.ringkasan == ringkasan)&&(identical(other.status, status) || other.status == status)&&(identical(other.bisaDibuka, bisaDibuka) || other.bisaDibuka == bisaDibuka));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,noTrx,noReg,nama,noRm,umur,lokasi,jam,tanggal,pemeriksaan,ringkasan,status,bisaDibuka);

@override
String toString() {
  return 'OrderSaya(noTrx: $noTrx, noReg: $noReg, nama: $nama, noRm: $noRm, umur: $umur, lokasi: $lokasi, jam: $jam, tanggal: $tanggal, pemeriksaan: $pemeriksaan, ringkasan: $ringkasan, status: $status, bisaDibuka: $bisaDibuka)';
}


}

/// @nodoc
abstract mixin class $OrderSayaCopyWith<$Res>  {
  factory $OrderSayaCopyWith(OrderSaya value, $Res Function(OrderSaya) _then) = _$OrderSayaCopyWithImpl;
@useResult
$Res call({
 String noTrx, String noReg, String nama, String? noRm, String? umur, String? lokasi, String jam, String? tanggal, String pemeriksaan, String ringkasan, StatusLabMasuk status, bool bisaDibuka
});




}
/// @nodoc
class _$OrderSayaCopyWithImpl<$Res>
    implements $OrderSayaCopyWith<$Res> {
  _$OrderSayaCopyWithImpl(this._self, this._then);

  final OrderSaya _self;
  final $Res Function(OrderSaya) _then;

/// Create a copy of OrderSaya
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? noTrx = null,Object? noReg = null,Object? nama = null,Object? noRm = freezed,Object? umur = freezed,Object? lokasi = freezed,Object? jam = null,Object? tanggal = freezed,Object? pemeriksaan = null,Object? ringkasan = null,Object? status = null,Object? bisaDibuka = null,}) {
  return _then(_self.copyWith(
noTrx: null == noTrx ? _self.noTrx : noTrx // ignore: cast_nullable_to_non_nullable
as String,noReg: null == noReg ? _self.noReg : noReg // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,noRm: freezed == noRm ? _self.noRm : noRm // ignore: cast_nullable_to_non_nullable
as String?,umur: freezed == umur ? _self.umur : umur // ignore: cast_nullable_to_non_nullable
as String?,lokasi: freezed == lokasi ? _self.lokasi : lokasi // ignore: cast_nullable_to_non_nullable
as String?,jam: null == jam ? _self.jam : jam // ignore: cast_nullable_to_non_nullable
as String,tanggal: freezed == tanggal ? _self.tanggal : tanggal // ignore: cast_nullable_to_non_nullable
as String?,pemeriksaan: null == pemeriksaan ? _self.pemeriksaan : pemeriksaan // ignore: cast_nullable_to_non_nullable
as String,ringkasan: null == ringkasan ? _self.ringkasan : ringkasan // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StatusLabMasuk,bisaDibuka: null == bisaDibuka ? _self.bisaDibuka : bisaDibuka // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderSaya].
extension OrderSayaPatterns on OrderSaya {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderSaya value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderSaya() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderSaya value)  $default,){
final _that = this;
switch (_that) {
case _OrderSaya():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderSaya value)?  $default,){
final _that = this;
switch (_that) {
case _OrderSaya() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String noTrx,  String noReg,  String nama,  String? noRm,  String? umur,  String? lokasi,  String jam,  String? tanggal,  String pemeriksaan,  String ringkasan,  StatusLabMasuk status,  bool bisaDibuka)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderSaya() when $default != null:
return $default(_that.noTrx,_that.noReg,_that.nama,_that.noRm,_that.umur,_that.lokasi,_that.jam,_that.tanggal,_that.pemeriksaan,_that.ringkasan,_that.status,_that.bisaDibuka);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String noTrx,  String noReg,  String nama,  String? noRm,  String? umur,  String? lokasi,  String jam,  String? tanggal,  String pemeriksaan,  String ringkasan,  StatusLabMasuk status,  bool bisaDibuka)  $default,) {final _that = this;
switch (_that) {
case _OrderSaya():
return $default(_that.noTrx,_that.noReg,_that.nama,_that.noRm,_that.umur,_that.lokasi,_that.jam,_that.tanggal,_that.pemeriksaan,_that.ringkasan,_that.status,_that.bisaDibuka);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String noTrx,  String noReg,  String nama,  String? noRm,  String? umur,  String? lokasi,  String jam,  String? tanggal,  String pemeriksaan,  String ringkasan,  StatusLabMasuk status,  bool bisaDibuka)?  $default,) {final _that = this;
switch (_that) {
case _OrderSaya() when $default != null:
return $default(_that.noTrx,_that.noReg,_that.nama,_that.noRm,_that.umur,_that.lokasi,_that.jam,_that.tanggal,_that.pemeriksaan,_that.ringkasan,_that.status,_that.bisaDibuka);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderSaya implements OrderSaya {
  const _OrderSaya({required this.noTrx, required this.noReg, required this.nama, this.noRm, this.umur, this.lokasi, required this.jam, this.tanggal, required this.pemeriksaan, required this.ringkasan, required this.status, this.bisaDibuka = false});
  factory _OrderSaya.fromJson(Map<String, dynamic> json) => _$OrderSayaFromJson(json);

@override final  String noTrx;
@override final  String noReg;
@override final  String nama;
@override final  String? noRm;
@override final  String? umur;
/// Bed / ruang / unit.
@override final  String? lokasi;
@override final  String jam;
/// "YYYY-MM-DD".
@override final  String? tanggal;
@override final  String pemeriksaan;
@override final  String ringkasan;
@override final  StatusLabMasuk status;
/// Dokter boleh membuka halaman pasien (dokter kunjungan / DPJP). Bila tidak, hanya laporan order ini.
@override@JsonKey() final  bool bisaDibuka;

/// Create a copy of OrderSaya
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderSayaCopyWith<_OrderSaya> get copyWith => __$OrderSayaCopyWithImpl<_OrderSaya>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderSayaToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderSaya&&(identical(other.noTrx, noTrx) || other.noTrx == noTrx)&&(identical(other.noReg, noReg) || other.noReg == noReg)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.noRm, noRm) || other.noRm == noRm)&&(identical(other.umur, umur) || other.umur == umur)&&(identical(other.lokasi, lokasi) || other.lokasi == lokasi)&&(identical(other.jam, jam) || other.jam == jam)&&(identical(other.tanggal, tanggal) || other.tanggal == tanggal)&&(identical(other.pemeriksaan, pemeriksaan) || other.pemeriksaan == pemeriksaan)&&(identical(other.ringkasan, ringkasan) || other.ringkasan == ringkasan)&&(identical(other.status, status) || other.status == status)&&(identical(other.bisaDibuka, bisaDibuka) || other.bisaDibuka == bisaDibuka));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,noTrx,noReg,nama,noRm,umur,lokasi,jam,tanggal,pemeriksaan,ringkasan,status,bisaDibuka);

@override
String toString() {
  return 'OrderSaya(noTrx: $noTrx, noReg: $noReg, nama: $nama, noRm: $noRm, umur: $umur, lokasi: $lokasi, jam: $jam, tanggal: $tanggal, pemeriksaan: $pemeriksaan, ringkasan: $ringkasan, status: $status, bisaDibuka: $bisaDibuka)';
}


}

/// @nodoc
abstract mixin class _$OrderSayaCopyWith<$Res> implements $OrderSayaCopyWith<$Res> {
  factory _$OrderSayaCopyWith(_OrderSaya value, $Res Function(_OrderSaya) _then) = __$OrderSayaCopyWithImpl;
@override @useResult
$Res call({
 String noTrx, String noReg, String nama, String? noRm, String? umur, String? lokasi, String jam, String? tanggal, String pemeriksaan, String ringkasan, StatusLabMasuk status, bool bisaDibuka
});




}
/// @nodoc
class __$OrderSayaCopyWithImpl<$Res>
    implements _$OrderSayaCopyWith<$Res> {
  __$OrderSayaCopyWithImpl(this._self, this._then);

  final _OrderSaya _self;
  final $Res Function(_OrderSaya) _then;

/// Create a copy of OrderSaya
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? noTrx = null,Object? noReg = null,Object? nama = null,Object? noRm = freezed,Object? umur = freezed,Object? lokasi = freezed,Object? jam = null,Object? tanggal = freezed,Object? pemeriksaan = null,Object? ringkasan = null,Object? status = null,Object? bisaDibuka = null,}) {
  return _then(_OrderSaya(
noTrx: null == noTrx ? _self.noTrx : noTrx // ignore: cast_nullable_to_non_nullable
as String,noReg: null == noReg ? _self.noReg : noReg // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,noRm: freezed == noRm ? _self.noRm : noRm // ignore: cast_nullable_to_non_nullable
as String?,umur: freezed == umur ? _self.umur : umur // ignore: cast_nullable_to_non_nullable
as String?,lokasi: freezed == lokasi ? _self.lokasi : lokasi // ignore: cast_nullable_to_non_nullable
as String?,jam: null == jam ? _self.jam : jam // ignore: cast_nullable_to_non_nullable
as String,tanggal: freezed == tanggal ? _self.tanggal : tanggal // ignore: cast_nullable_to_non_nullable
as String?,pemeriksaan: null == pemeriksaan ? _self.pemeriksaan : pemeriksaan // ignore: cast_nullable_to_non_nullable
as String,ringkasan: null == ringkasan ? _self.ringkasan : ringkasan // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StatusLabMasuk,bisaDibuka: null == bisaDibuka ? _self.bisaDibuka : bisaDibuka // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$LaporanOrder {

 LaporanLab get laporan; PasienLaporan get pasien;
/// Create a copy of LaporanOrder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LaporanOrderCopyWith<LaporanOrder> get copyWith => _$LaporanOrderCopyWithImpl<LaporanOrder>(this as LaporanOrder, _$identity);

  /// Serializes this LaporanOrder to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LaporanOrder&&(identical(other.laporan, laporan) || other.laporan == laporan)&&(identical(other.pasien, pasien) || other.pasien == pasien));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,laporan,pasien);

@override
String toString() {
  return 'LaporanOrder(laporan: $laporan, pasien: $pasien)';
}


}

/// @nodoc
abstract mixin class $LaporanOrderCopyWith<$Res>  {
  factory $LaporanOrderCopyWith(LaporanOrder value, $Res Function(LaporanOrder) _then) = _$LaporanOrderCopyWithImpl;
@useResult
$Res call({
 LaporanLab laporan, PasienLaporan pasien
});


$LaporanLabCopyWith<$Res> get laporan;$PasienLaporanCopyWith<$Res> get pasien;

}
/// @nodoc
class _$LaporanOrderCopyWithImpl<$Res>
    implements $LaporanOrderCopyWith<$Res> {
  _$LaporanOrderCopyWithImpl(this._self, this._then);

  final LaporanOrder _self;
  final $Res Function(LaporanOrder) _then;

/// Create a copy of LaporanOrder
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? laporan = null,Object? pasien = null,}) {
  return _then(_self.copyWith(
laporan: null == laporan ? _self.laporan : laporan // ignore: cast_nullable_to_non_nullable
as LaporanLab,pasien: null == pasien ? _self.pasien : pasien // ignore: cast_nullable_to_non_nullable
as PasienLaporan,
  ));
}
/// Create a copy of LaporanOrder
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LaporanLabCopyWith<$Res> get laporan {
  
  return $LaporanLabCopyWith<$Res>(_self.laporan, (value) {
    return _then(_self.copyWith(laporan: value));
  });
}/// Create a copy of LaporanOrder
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PasienLaporanCopyWith<$Res> get pasien {
  
  return $PasienLaporanCopyWith<$Res>(_self.pasien, (value) {
    return _then(_self.copyWith(pasien: value));
  });
}
}


/// Adds pattern-matching-related methods to [LaporanOrder].
extension LaporanOrderPatterns on LaporanOrder {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LaporanOrder value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LaporanOrder() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LaporanOrder value)  $default,){
final _that = this;
switch (_that) {
case _LaporanOrder():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LaporanOrder value)?  $default,){
final _that = this;
switch (_that) {
case _LaporanOrder() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LaporanLab laporan,  PasienLaporan pasien)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LaporanOrder() when $default != null:
return $default(_that.laporan,_that.pasien);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LaporanLab laporan,  PasienLaporan pasien)  $default,) {final _that = this;
switch (_that) {
case _LaporanOrder():
return $default(_that.laporan,_that.pasien);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LaporanLab laporan,  PasienLaporan pasien)?  $default,) {final _that = this;
switch (_that) {
case _LaporanOrder() when $default != null:
return $default(_that.laporan,_that.pasien);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LaporanOrder implements LaporanOrder {
  const _LaporanOrder({required this.laporan, required this.pasien});
  factory _LaporanOrder.fromJson(Map<String, dynamic> json) => _$LaporanOrderFromJson(json);

@override final  LaporanLab laporan;
@override final  PasienLaporan pasien;

/// Create a copy of LaporanOrder
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LaporanOrderCopyWith<_LaporanOrder> get copyWith => __$LaporanOrderCopyWithImpl<_LaporanOrder>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LaporanOrderToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LaporanOrder&&(identical(other.laporan, laporan) || other.laporan == laporan)&&(identical(other.pasien, pasien) || other.pasien == pasien));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,laporan,pasien);

@override
String toString() {
  return 'LaporanOrder(laporan: $laporan, pasien: $pasien)';
}


}

/// @nodoc
abstract mixin class _$LaporanOrderCopyWith<$Res> implements $LaporanOrderCopyWith<$Res> {
  factory _$LaporanOrderCopyWith(_LaporanOrder value, $Res Function(_LaporanOrder) _then) = __$LaporanOrderCopyWithImpl;
@override @useResult
$Res call({
 LaporanLab laporan, PasienLaporan pasien
});


@override $LaporanLabCopyWith<$Res> get laporan;@override $PasienLaporanCopyWith<$Res> get pasien;

}
/// @nodoc
class __$LaporanOrderCopyWithImpl<$Res>
    implements _$LaporanOrderCopyWith<$Res> {
  __$LaporanOrderCopyWithImpl(this._self, this._then);

  final _LaporanOrder _self;
  final $Res Function(_LaporanOrder) _then;

/// Create a copy of LaporanOrder
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? laporan = null,Object? pasien = null,}) {
  return _then(_LaporanOrder(
laporan: null == laporan ? _self.laporan : laporan // ignore: cast_nullable_to_non_nullable
as LaporanLab,pasien: null == pasien ? _self.pasien : pasien // ignore: cast_nullable_to_non_nullable
as PasienLaporan,
  ));
}

/// Create a copy of LaporanOrder
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LaporanLabCopyWith<$Res> get laporan {
  
  return $LaporanLabCopyWith<$Res>(_self.laporan, (value) {
    return _then(_self.copyWith(laporan: value));
  });
}/// Create a copy of LaporanOrder
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PasienLaporanCopyWith<$Res> get pasien {
  
  return $PasienLaporanCopyWith<$Res>(_self.pasien, (value) {
    return _then(_self.copyWith(pasien: value));
  });
}
}


/// @nodoc
mixin _$PasienLaporan {

 String get noReg; String? get noRm; String get nama; String? get umur; String? get lokasi; bool get bisaDibuka;
/// Create a copy of PasienLaporan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PasienLaporanCopyWith<PasienLaporan> get copyWith => _$PasienLaporanCopyWithImpl<PasienLaporan>(this as PasienLaporan, _$identity);

  /// Serializes this PasienLaporan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PasienLaporan&&(identical(other.noReg, noReg) || other.noReg == noReg)&&(identical(other.noRm, noRm) || other.noRm == noRm)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.umur, umur) || other.umur == umur)&&(identical(other.lokasi, lokasi) || other.lokasi == lokasi)&&(identical(other.bisaDibuka, bisaDibuka) || other.bisaDibuka == bisaDibuka));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,noReg,noRm,nama,umur,lokasi,bisaDibuka);

@override
String toString() {
  return 'PasienLaporan(noReg: $noReg, noRm: $noRm, nama: $nama, umur: $umur, lokasi: $lokasi, bisaDibuka: $bisaDibuka)';
}


}

/// @nodoc
abstract mixin class $PasienLaporanCopyWith<$Res>  {
  factory $PasienLaporanCopyWith(PasienLaporan value, $Res Function(PasienLaporan) _then) = _$PasienLaporanCopyWithImpl;
@useResult
$Res call({
 String noReg, String? noRm, String nama, String? umur, String? lokasi, bool bisaDibuka
});




}
/// @nodoc
class _$PasienLaporanCopyWithImpl<$Res>
    implements $PasienLaporanCopyWith<$Res> {
  _$PasienLaporanCopyWithImpl(this._self, this._then);

  final PasienLaporan _self;
  final $Res Function(PasienLaporan) _then;

/// Create a copy of PasienLaporan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? noReg = null,Object? noRm = freezed,Object? nama = null,Object? umur = freezed,Object? lokasi = freezed,Object? bisaDibuka = null,}) {
  return _then(_self.copyWith(
noReg: null == noReg ? _self.noReg : noReg // ignore: cast_nullable_to_non_nullable
as String,noRm: freezed == noRm ? _self.noRm : noRm // ignore: cast_nullable_to_non_nullable
as String?,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,umur: freezed == umur ? _self.umur : umur // ignore: cast_nullable_to_non_nullable
as String?,lokasi: freezed == lokasi ? _self.lokasi : lokasi // ignore: cast_nullable_to_non_nullable
as String?,bisaDibuka: null == bisaDibuka ? _self.bisaDibuka : bisaDibuka // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PasienLaporan].
extension PasienLaporanPatterns on PasienLaporan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PasienLaporan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PasienLaporan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PasienLaporan value)  $default,){
final _that = this;
switch (_that) {
case _PasienLaporan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PasienLaporan value)?  $default,){
final _that = this;
switch (_that) {
case _PasienLaporan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String noReg,  String? noRm,  String nama,  String? umur,  String? lokasi,  bool bisaDibuka)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PasienLaporan() when $default != null:
return $default(_that.noReg,_that.noRm,_that.nama,_that.umur,_that.lokasi,_that.bisaDibuka);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String noReg,  String? noRm,  String nama,  String? umur,  String? lokasi,  bool bisaDibuka)  $default,) {final _that = this;
switch (_that) {
case _PasienLaporan():
return $default(_that.noReg,_that.noRm,_that.nama,_that.umur,_that.lokasi,_that.bisaDibuka);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String noReg,  String? noRm,  String nama,  String? umur,  String? lokasi,  bool bisaDibuka)?  $default,) {final _that = this;
switch (_that) {
case _PasienLaporan() when $default != null:
return $default(_that.noReg,_that.noRm,_that.nama,_that.umur,_that.lokasi,_that.bisaDibuka);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PasienLaporan implements PasienLaporan {
  const _PasienLaporan({required this.noReg, this.noRm, required this.nama, this.umur, this.lokasi, this.bisaDibuka = false});
  factory _PasienLaporan.fromJson(Map<String, dynamic> json) => _$PasienLaporanFromJson(json);

@override final  String noReg;
@override final  String? noRm;
@override final  String nama;
@override final  String? umur;
@override final  String? lokasi;
@override@JsonKey() final  bool bisaDibuka;

/// Create a copy of PasienLaporan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PasienLaporanCopyWith<_PasienLaporan> get copyWith => __$PasienLaporanCopyWithImpl<_PasienLaporan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PasienLaporanToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PasienLaporan&&(identical(other.noReg, noReg) || other.noReg == noReg)&&(identical(other.noRm, noRm) || other.noRm == noRm)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.umur, umur) || other.umur == umur)&&(identical(other.lokasi, lokasi) || other.lokasi == lokasi)&&(identical(other.bisaDibuka, bisaDibuka) || other.bisaDibuka == bisaDibuka));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,noReg,noRm,nama,umur,lokasi,bisaDibuka);

@override
String toString() {
  return 'PasienLaporan(noReg: $noReg, noRm: $noRm, nama: $nama, umur: $umur, lokasi: $lokasi, bisaDibuka: $bisaDibuka)';
}


}

/// @nodoc
abstract mixin class _$PasienLaporanCopyWith<$Res> implements $PasienLaporanCopyWith<$Res> {
  factory _$PasienLaporanCopyWith(_PasienLaporan value, $Res Function(_PasienLaporan) _then) = __$PasienLaporanCopyWithImpl;
@override @useResult
$Res call({
 String noReg, String? noRm, String nama, String? umur, String? lokasi, bool bisaDibuka
});




}
/// @nodoc
class __$PasienLaporanCopyWithImpl<$Res>
    implements _$PasienLaporanCopyWith<$Res> {
  __$PasienLaporanCopyWithImpl(this._self, this._then);

  final _PasienLaporan _self;
  final $Res Function(_PasienLaporan) _then;

/// Create a copy of PasienLaporan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? noReg = null,Object? noRm = freezed,Object? nama = null,Object? umur = freezed,Object? lokasi = freezed,Object? bisaDibuka = null,}) {
  return _then(_PasienLaporan(
noReg: null == noReg ? _self.noReg : noReg // ignore: cast_nullable_to_non_nullable
as String,noRm: freezed == noRm ? _self.noRm : noRm // ignore: cast_nullable_to_non_nullable
as String?,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,umur: freezed == umur ? _self.umur : umur // ignore: cast_nullable_to_non_nullable
as String?,lokasi: freezed == lokasi ? _self.lokasi : lokasi // ignore: cast_nullable_to_non_nullable
as String?,bisaDibuka: null == bisaDibuka ? _self.bisaDibuka : bisaDibuka // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$LaporanLab {

 String? get noLab; String get noOrder; String? get jamHasil; String? get jamOrder; String? get pemesan;@JsonKey(name: 'comment') String? get catatan; List<BarisLaporan> get baris;
/// Create a copy of LaporanLab
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LaporanLabCopyWith<LaporanLab> get copyWith => _$LaporanLabCopyWithImpl<LaporanLab>(this as LaporanLab, _$identity);

  /// Serializes this LaporanLab to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LaporanLab&&(identical(other.noLab, noLab) || other.noLab == noLab)&&(identical(other.noOrder, noOrder) || other.noOrder == noOrder)&&(identical(other.jamHasil, jamHasil) || other.jamHasil == jamHasil)&&(identical(other.jamOrder, jamOrder) || other.jamOrder == jamOrder)&&(identical(other.pemesan, pemesan) || other.pemesan == pemesan)&&(identical(other.catatan, catatan) || other.catatan == catatan)&&const DeepCollectionEquality().equals(other.baris, baris));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,noLab,noOrder,jamHasil,jamOrder,pemesan,catatan,const DeepCollectionEquality().hash(baris));

@override
String toString() {
  return 'LaporanLab(noLab: $noLab, noOrder: $noOrder, jamHasil: $jamHasil, jamOrder: $jamOrder, pemesan: $pemesan, catatan: $catatan, baris: $baris)';
}


}

/// @nodoc
abstract mixin class $LaporanLabCopyWith<$Res>  {
  factory $LaporanLabCopyWith(LaporanLab value, $Res Function(LaporanLab) _then) = _$LaporanLabCopyWithImpl;
@useResult
$Res call({
 String? noLab, String noOrder, String? jamHasil, String? jamOrder, String? pemesan,@JsonKey(name: 'comment') String? catatan, List<BarisLaporan> baris
});




}
/// @nodoc
class _$LaporanLabCopyWithImpl<$Res>
    implements $LaporanLabCopyWith<$Res> {
  _$LaporanLabCopyWithImpl(this._self, this._then);

  final LaporanLab _self;
  final $Res Function(LaporanLab) _then;

/// Create a copy of LaporanLab
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? noLab = freezed,Object? noOrder = null,Object? jamHasil = freezed,Object? jamOrder = freezed,Object? pemesan = freezed,Object? catatan = freezed,Object? baris = null,}) {
  return _then(_self.copyWith(
noLab: freezed == noLab ? _self.noLab : noLab // ignore: cast_nullable_to_non_nullable
as String?,noOrder: null == noOrder ? _self.noOrder : noOrder // ignore: cast_nullable_to_non_nullable
as String,jamHasil: freezed == jamHasil ? _self.jamHasil : jamHasil // ignore: cast_nullable_to_non_nullable
as String?,jamOrder: freezed == jamOrder ? _self.jamOrder : jamOrder // ignore: cast_nullable_to_non_nullable
as String?,pemesan: freezed == pemesan ? _self.pemesan : pemesan // ignore: cast_nullable_to_non_nullable
as String?,catatan: freezed == catatan ? _self.catatan : catatan // ignore: cast_nullable_to_non_nullable
as String?,baris: null == baris ? _self.baris : baris // ignore: cast_nullable_to_non_nullable
as List<BarisLaporan>,
  ));
}

}


/// Adds pattern-matching-related methods to [LaporanLab].
extension LaporanLabPatterns on LaporanLab {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LaporanLab value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LaporanLab() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LaporanLab value)  $default,){
final _that = this;
switch (_that) {
case _LaporanLab():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LaporanLab value)?  $default,){
final _that = this;
switch (_that) {
case _LaporanLab() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? noLab,  String noOrder,  String? jamHasil,  String? jamOrder,  String? pemesan, @JsonKey(name: 'comment')  String? catatan,  List<BarisLaporan> baris)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LaporanLab() when $default != null:
return $default(_that.noLab,_that.noOrder,_that.jamHasil,_that.jamOrder,_that.pemesan,_that.catatan,_that.baris);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? noLab,  String noOrder,  String? jamHasil,  String? jamOrder,  String? pemesan, @JsonKey(name: 'comment')  String? catatan,  List<BarisLaporan> baris)  $default,) {final _that = this;
switch (_that) {
case _LaporanLab():
return $default(_that.noLab,_that.noOrder,_that.jamHasil,_that.jamOrder,_that.pemesan,_that.catatan,_that.baris);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? noLab,  String noOrder,  String? jamHasil,  String? jamOrder,  String? pemesan, @JsonKey(name: 'comment')  String? catatan,  List<BarisLaporan> baris)?  $default,) {final _that = this;
switch (_that) {
case _LaporanLab() when $default != null:
return $default(_that.noLab,_that.noOrder,_that.jamHasil,_that.jamOrder,_that.pemesan,_that.catatan,_that.baris);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LaporanLab implements LaporanLab {
  const _LaporanLab({this.noLab, required this.noOrder, this.jamHasil, this.jamOrder, this.pemesan, @JsonKey(name: 'comment') this.catatan, final  List<BarisLaporan> baris = const <BarisLaporan>[]}): _baris = baris;
  factory _LaporanLab.fromJson(Map<String, dynamic> json) => _$LaporanLabFromJson(json);

@override final  String? noLab;
@override final  String noOrder;
@override final  String? jamHasil;
@override final  String? jamOrder;
@override final  String? pemesan;
@override@JsonKey(name: 'comment') final  String? catatan;
 final  List<BarisLaporan> _baris;
@override@JsonKey() List<BarisLaporan> get baris {
  if (_baris is EqualUnmodifiableListView) return _baris;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_baris);
}


/// Create a copy of LaporanLab
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LaporanLabCopyWith<_LaporanLab> get copyWith => __$LaporanLabCopyWithImpl<_LaporanLab>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LaporanLabToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LaporanLab&&(identical(other.noLab, noLab) || other.noLab == noLab)&&(identical(other.noOrder, noOrder) || other.noOrder == noOrder)&&(identical(other.jamHasil, jamHasil) || other.jamHasil == jamHasil)&&(identical(other.jamOrder, jamOrder) || other.jamOrder == jamOrder)&&(identical(other.pemesan, pemesan) || other.pemesan == pemesan)&&(identical(other.catatan, catatan) || other.catatan == catatan)&&const DeepCollectionEquality().equals(other._baris, _baris));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,noLab,noOrder,jamHasil,jamOrder,pemesan,catatan,const DeepCollectionEquality().hash(_baris));

@override
String toString() {
  return 'LaporanLab(noLab: $noLab, noOrder: $noOrder, jamHasil: $jamHasil, jamOrder: $jamOrder, pemesan: $pemesan, catatan: $catatan, baris: $baris)';
}


}

/// @nodoc
abstract mixin class _$LaporanLabCopyWith<$Res> implements $LaporanLabCopyWith<$Res> {
  factory _$LaporanLabCopyWith(_LaporanLab value, $Res Function(_LaporanLab) _then) = __$LaporanLabCopyWithImpl;
@override @useResult
$Res call({
 String? noLab, String noOrder, String? jamHasil, String? jamOrder, String? pemesan,@JsonKey(name: 'comment') String? catatan, List<BarisLaporan> baris
});




}
/// @nodoc
class __$LaporanLabCopyWithImpl<$Res>
    implements _$LaporanLabCopyWith<$Res> {
  __$LaporanLabCopyWithImpl(this._self, this._then);

  final _LaporanLab _self;
  final $Res Function(_LaporanLab) _then;

/// Create a copy of LaporanLab
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? noLab = freezed,Object? noOrder = null,Object? jamHasil = freezed,Object? jamOrder = freezed,Object? pemesan = freezed,Object? catatan = freezed,Object? baris = null,}) {
  return _then(_LaporanLab(
noLab: freezed == noLab ? _self.noLab : noLab // ignore: cast_nullable_to_non_nullable
as String?,noOrder: null == noOrder ? _self.noOrder : noOrder // ignore: cast_nullable_to_non_nullable
as String,jamHasil: freezed == jamHasil ? _self.jamHasil : jamHasil // ignore: cast_nullable_to_non_nullable
as String?,jamOrder: freezed == jamOrder ? _self.jamOrder : jamOrder // ignore: cast_nullable_to_non_nullable
as String?,pemesan: freezed == pemesan ? _self.pemesan : pemesan // ignore: cast_nullable_to_non_nullable
as String?,catatan: freezed == catatan ? _self.catatan : catatan // ignore: cast_nullable_to_non_nullable
as String?,baris: null == baris ? _self._baris : baris // ignore: cast_nullable_to_non_nullable
as List<BarisLaporan>,
  ));
}


}


/// @nodoc
mixin _$BarisLaporan {

 String? get paket; String get pemeriksaan; String? get hasil; String? get satuan; String? get rujukan; LabFlag? get flag;@JsonKey(name: 'comment') String? get catatan;/// Mis. "Analis A · 30 Okt 07:40".
 String? get verifikasi;
/// Create a copy of BarisLaporan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BarisLaporanCopyWith<BarisLaporan> get copyWith => _$BarisLaporanCopyWithImpl<BarisLaporan>(this as BarisLaporan, _$identity);

  /// Serializes this BarisLaporan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BarisLaporan&&(identical(other.paket, paket) || other.paket == paket)&&(identical(other.pemeriksaan, pemeriksaan) || other.pemeriksaan == pemeriksaan)&&(identical(other.hasil, hasil) || other.hasil == hasil)&&(identical(other.satuan, satuan) || other.satuan == satuan)&&(identical(other.rujukan, rujukan) || other.rujukan == rujukan)&&(identical(other.flag, flag) || other.flag == flag)&&(identical(other.catatan, catatan) || other.catatan == catatan)&&(identical(other.verifikasi, verifikasi) || other.verifikasi == verifikasi));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,paket,pemeriksaan,hasil,satuan,rujukan,flag,catatan,verifikasi);

@override
String toString() {
  return 'BarisLaporan(paket: $paket, pemeriksaan: $pemeriksaan, hasil: $hasil, satuan: $satuan, rujukan: $rujukan, flag: $flag, catatan: $catatan, verifikasi: $verifikasi)';
}


}

/// @nodoc
abstract mixin class $BarisLaporanCopyWith<$Res>  {
  factory $BarisLaporanCopyWith(BarisLaporan value, $Res Function(BarisLaporan) _then) = _$BarisLaporanCopyWithImpl;
@useResult
$Res call({
 String? paket, String pemeriksaan, String? hasil, String? satuan, String? rujukan, LabFlag? flag,@JsonKey(name: 'comment') String? catatan, String? verifikasi
});




}
/// @nodoc
class _$BarisLaporanCopyWithImpl<$Res>
    implements $BarisLaporanCopyWith<$Res> {
  _$BarisLaporanCopyWithImpl(this._self, this._then);

  final BarisLaporan _self;
  final $Res Function(BarisLaporan) _then;

/// Create a copy of BarisLaporan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? paket = freezed,Object? pemeriksaan = null,Object? hasil = freezed,Object? satuan = freezed,Object? rujukan = freezed,Object? flag = freezed,Object? catatan = freezed,Object? verifikasi = freezed,}) {
  return _then(_self.copyWith(
paket: freezed == paket ? _self.paket : paket // ignore: cast_nullable_to_non_nullable
as String?,pemeriksaan: null == pemeriksaan ? _self.pemeriksaan : pemeriksaan // ignore: cast_nullable_to_non_nullable
as String,hasil: freezed == hasil ? _self.hasil : hasil // ignore: cast_nullable_to_non_nullable
as String?,satuan: freezed == satuan ? _self.satuan : satuan // ignore: cast_nullable_to_non_nullable
as String?,rujukan: freezed == rujukan ? _self.rujukan : rujukan // ignore: cast_nullable_to_non_nullable
as String?,flag: freezed == flag ? _self.flag : flag // ignore: cast_nullable_to_non_nullable
as LabFlag?,catatan: freezed == catatan ? _self.catatan : catatan // ignore: cast_nullable_to_non_nullable
as String?,verifikasi: freezed == verifikasi ? _self.verifikasi : verifikasi // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BarisLaporan].
extension BarisLaporanPatterns on BarisLaporan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BarisLaporan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BarisLaporan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BarisLaporan value)  $default,){
final _that = this;
switch (_that) {
case _BarisLaporan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BarisLaporan value)?  $default,){
final _that = this;
switch (_that) {
case _BarisLaporan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? paket,  String pemeriksaan,  String? hasil,  String? satuan,  String? rujukan,  LabFlag? flag, @JsonKey(name: 'comment')  String? catatan,  String? verifikasi)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BarisLaporan() when $default != null:
return $default(_that.paket,_that.pemeriksaan,_that.hasil,_that.satuan,_that.rujukan,_that.flag,_that.catatan,_that.verifikasi);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? paket,  String pemeriksaan,  String? hasil,  String? satuan,  String? rujukan,  LabFlag? flag, @JsonKey(name: 'comment')  String? catatan,  String? verifikasi)  $default,) {final _that = this;
switch (_that) {
case _BarisLaporan():
return $default(_that.paket,_that.pemeriksaan,_that.hasil,_that.satuan,_that.rujukan,_that.flag,_that.catatan,_that.verifikasi);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? paket,  String pemeriksaan,  String? hasil,  String? satuan,  String? rujukan,  LabFlag? flag, @JsonKey(name: 'comment')  String? catatan,  String? verifikasi)?  $default,) {final _that = this;
switch (_that) {
case _BarisLaporan() when $default != null:
return $default(_that.paket,_that.pemeriksaan,_that.hasil,_that.satuan,_that.rujukan,_that.flag,_that.catatan,_that.verifikasi);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BarisLaporan implements BarisLaporan {
  const _BarisLaporan({this.paket, required this.pemeriksaan, this.hasil, this.satuan, this.rujukan, this.flag, @JsonKey(name: 'comment') this.catatan, this.verifikasi});
  factory _BarisLaporan.fromJson(Map<String, dynamic> json) => _$BarisLaporanFromJson(json);

@override final  String? paket;
@override final  String pemeriksaan;
@override final  String? hasil;
@override final  String? satuan;
@override final  String? rujukan;
@override final  LabFlag? flag;
@override@JsonKey(name: 'comment') final  String? catatan;
/// Mis. "Analis A · 30 Okt 07:40".
@override final  String? verifikasi;

/// Create a copy of BarisLaporan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BarisLaporanCopyWith<_BarisLaporan> get copyWith => __$BarisLaporanCopyWithImpl<_BarisLaporan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BarisLaporanToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BarisLaporan&&(identical(other.paket, paket) || other.paket == paket)&&(identical(other.pemeriksaan, pemeriksaan) || other.pemeriksaan == pemeriksaan)&&(identical(other.hasil, hasil) || other.hasil == hasil)&&(identical(other.satuan, satuan) || other.satuan == satuan)&&(identical(other.rujukan, rujukan) || other.rujukan == rujukan)&&(identical(other.flag, flag) || other.flag == flag)&&(identical(other.catatan, catatan) || other.catatan == catatan)&&(identical(other.verifikasi, verifikasi) || other.verifikasi == verifikasi));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,paket,pemeriksaan,hasil,satuan,rujukan,flag,catatan,verifikasi);

@override
String toString() {
  return 'BarisLaporan(paket: $paket, pemeriksaan: $pemeriksaan, hasil: $hasil, satuan: $satuan, rujukan: $rujukan, flag: $flag, catatan: $catatan, verifikasi: $verifikasi)';
}


}

/// @nodoc
abstract mixin class _$BarisLaporanCopyWith<$Res> implements $BarisLaporanCopyWith<$Res> {
  factory _$BarisLaporanCopyWith(_BarisLaporan value, $Res Function(_BarisLaporan) _then) = __$BarisLaporanCopyWithImpl;
@override @useResult
$Res call({
 String? paket, String pemeriksaan, String? hasil, String? satuan, String? rujukan, LabFlag? flag,@JsonKey(name: 'comment') String? catatan, String? verifikasi
});




}
/// @nodoc
class __$BarisLaporanCopyWithImpl<$Res>
    implements _$BarisLaporanCopyWith<$Res> {
  __$BarisLaporanCopyWithImpl(this._self, this._then);

  final _BarisLaporan _self;
  final $Res Function(_BarisLaporan) _then;

/// Create a copy of BarisLaporan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? paket = freezed,Object? pemeriksaan = null,Object? hasil = freezed,Object? satuan = freezed,Object? rujukan = freezed,Object? flag = freezed,Object? catatan = freezed,Object? verifikasi = freezed,}) {
  return _then(_BarisLaporan(
paket: freezed == paket ? _self.paket : paket // ignore: cast_nullable_to_non_nullable
as String?,pemeriksaan: null == pemeriksaan ? _self.pemeriksaan : pemeriksaan // ignore: cast_nullable_to_non_nullable
as String,hasil: freezed == hasil ? _self.hasil : hasil // ignore: cast_nullable_to_non_nullable
as String?,satuan: freezed == satuan ? _self.satuan : satuan // ignore: cast_nullable_to_non_nullable
as String?,rujukan: freezed == rujukan ? _self.rujukan : rujukan // ignore: cast_nullable_to_non_nullable
as String?,flag: freezed == flag ? _self.flag : flag // ignore: cast_nullable_to_non_nullable
as LabFlag?,catatan: freezed == catatan ? _self.catatan : catatan // ignore: cast_nullable_to_non_nullable
as String?,verifikasi: freezed == verifikasi ? _self.verifikasi : verifikasi // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
