// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pulang.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DataPulang {

 RencanaPulang? get rencanaPulang; List<Perpindahan> get transfer; ResumeMedis? get resume; EpisodeRawat get episode;
/// Create a copy of DataPulang
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DataPulangCopyWith<DataPulang> get copyWith => _$DataPulangCopyWithImpl<DataPulang>(this as DataPulang, _$identity);

  /// Serializes this DataPulang to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DataPulang&&(identical(other.rencanaPulang, rencanaPulang) || other.rencanaPulang == rencanaPulang)&&const DeepCollectionEquality().equals(other.transfer, transfer)&&(identical(other.resume, resume) || other.resume == resume)&&(identical(other.episode, episode) || other.episode == episode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rencanaPulang,const DeepCollectionEquality().hash(transfer),resume,episode);

@override
String toString() {
  return 'DataPulang(rencanaPulang: $rencanaPulang, transfer: $transfer, resume: $resume, episode: $episode)';
}


}

/// @nodoc
abstract mixin class $DataPulangCopyWith<$Res>  {
  factory $DataPulangCopyWith(DataPulang value, $Res Function(DataPulang) _then) = _$DataPulangCopyWithImpl;
@useResult
$Res call({
 RencanaPulang? rencanaPulang, List<Perpindahan> transfer, ResumeMedis? resume, EpisodeRawat episode
});


$RencanaPulangCopyWith<$Res>? get rencanaPulang;$ResumeMedisCopyWith<$Res>? get resume;$EpisodeRawatCopyWith<$Res> get episode;

}
/// @nodoc
class _$DataPulangCopyWithImpl<$Res>
    implements $DataPulangCopyWith<$Res> {
  _$DataPulangCopyWithImpl(this._self, this._then);

  final DataPulang _self;
  final $Res Function(DataPulang) _then;

/// Create a copy of DataPulang
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rencanaPulang = freezed,Object? transfer = null,Object? resume = freezed,Object? episode = null,}) {
  return _then(_self.copyWith(
rencanaPulang: freezed == rencanaPulang ? _self.rencanaPulang : rencanaPulang // ignore: cast_nullable_to_non_nullable
as RencanaPulang?,transfer: null == transfer ? _self.transfer : transfer // ignore: cast_nullable_to_non_nullable
as List<Perpindahan>,resume: freezed == resume ? _self.resume : resume // ignore: cast_nullable_to_non_nullable
as ResumeMedis?,episode: null == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as EpisodeRawat,
  ));
}
/// Create a copy of DataPulang
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RencanaPulangCopyWith<$Res>? get rencanaPulang {
    if (_self.rencanaPulang == null) {
    return null;
  }

  return $RencanaPulangCopyWith<$Res>(_self.rencanaPulang!, (value) {
    return _then(_self.copyWith(rencanaPulang: value));
  });
}/// Create a copy of DataPulang
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResumeMedisCopyWith<$Res>? get resume {
    if (_self.resume == null) {
    return null;
  }

  return $ResumeMedisCopyWith<$Res>(_self.resume!, (value) {
    return _then(_self.copyWith(resume: value));
  });
}/// Create a copy of DataPulang
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EpisodeRawatCopyWith<$Res> get episode {
  
  return $EpisodeRawatCopyWith<$Res>(_self.episode, (value) {
    return _then(_self.copyWith(episode: value));
  });
}
}


/// Adds pattern-matching-related methods to [DataPulang].
extension DataPulangPatterns on DataPulang {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DataPulang value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DataPulang() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DataPulang value)  $default,){
final _that = this;
switch (_that) {
case _DataPulang():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DataPulang value)?  $default,){
final _that = this;
switch (_that) {
case _DataPulang() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RencanaPulang? rencanaPulang,  List<Perpindahan> transfer,  ResumeMedis? resume,  EpisodeRawat episode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DataPulang() when $default != null:
return $default(_that.rencanaPulang,_that.transfer,_that.resume,_that.episode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RencanaPulang? rencanaPulang,  List<Perpindahan> transfer,  ResumeMedis? resume,  EpisodeRawat episode)  $default,) {final _that = this;
switch (_that) {
case _DataPulang():
return $default(_that.rencanaPulang,_that.transfer,_that.resume,_that.episode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RencanaPulang? rencanaPulang,  List<Perpindahan> transfer,  ResumeMedis? resume,  EpisodeRawat episode)?  $default,) {final _that = this;
switch (_that) {
case _DataPulang() when $default != null:
return $default(_that.rencanaPulang,_that.transfer,_that.resume,_that.episode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DataPulang implements DataPulang {
  const _DataPulang({this.rencanaPulang, final  List<Perpindahan> transfer = const <Perpindahan>[], this.resume, required this.episode}): _transfer = transfer;
  factory _DataPulang.fromJson(Map<String, dynamic> json) => _$DataPulangFromJson(json);

@override final  RencanaPulang? rencanaPulang;
 final  List<Perpindahan> _transfer;
@override@JsonKey() List<Perpindahan> get transfer {
  if (_transfer is EqualUnmodifiableListView) return _transfer;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_transfer);
}

@override final  ResumeMedis? resume;
@override final  EpisodeRawat episode;

/// Create a copy of DataPulang
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DataPulangCopyWith<_DataPulang> get copyWith => __$DataPulangCopyWithImpl<_DataPulang>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DataPulangToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DataPulang&&(identical(other.rencanaPulang, rencanaPulang) || other.rencanaPulang == rencanaPulang)&&const DeepCollectionEquality().equals(other._transfer, _transfer)&&(identical(other.resume, resume) || other.resume == resume)&&(identical(other.episode, episode) || other.episode == episode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rencanaPulang,const DeepCollectionEquality().hash(_transfer),resume,episode);

@override
String toString() {
  return 'DataPulang(rencanaPulang: $rencanaPulang, transfer: $transfer, resume: $resume, episode: $episode)';
}


}

/// @nodoc
abstract mixin class _$DataPulangCopyWith<$Res> implements $DataPulangCopyWith<$Res> {
  factory _$DataPulangCopyWith(_DataPulang value, $Res Function(_DataPulang) _then) = __$DataPulangCopyWithImpl;
@override @useResult
$Res call({
 RencanaPulang? rencanaPulang, List<Perpindahan> transfer, ResumeMedis? resume, EpisodeRawat episode
});


@override $RencanaPulangCopyWith<$Res>? get rencanaPulang;@override $ResumeMedisCopyWith<$Res>? get resume;@override $EpisodeRawatCopyWith<$Res> get episode;

}
/// @nodoc
class __$DataPulangCopyWithImpl<$Res>
    implements _$DataPulangCopyWith<$Res> {
  __$DataPulangCopyWithImpl(this._self, this._then);

  final _DataPulang _self;
  final $Res Function(_DataPulang) _then;

/// Create a copy of DataPulang
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rencanaPulang = freezed,Object? transfer = null,Object? resume = freezed,Object? episode = null,}) {
  return _then(_DataPulang(
rencanaPulang: freezed == rencanaPulang ? _self.rencanaPulang : rencanaPulang // ignore: cast_nullable_to_non_nullable
as RencanaPulang?,transfer: null == transfer ? _self._transfer : transfer // ignore: cast_nullable_to_non_nullable
as List<Perpindahan>,resume: freezed == resume ? _self.resume : resume // ignore: cast_nullable_to_non_nullable
as ResumeMedis?,episode: null == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as EpisodeRawat,
  ));
}

/// Create a copy of DataPulang
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RencanaPulangCopyWith<$Res>? get rencanaPulang {
    if (_self.rencanaPulang == null) {
    return null;
  }

  return $RencanaPulangCopyWith<$Res>(_self.rencanaPulang!, (value) {
    return _then(_self.copyWith(rencanaPulang: value));
  });
}/// Create a copy of DataPulang
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResumeMedisCopyWith<$Res>? get resume {
    if (_self.resume == null) {
    return null;
  }

  return $ResumeMedisCopyWith<$Res>(_self.resume!, (value) {
    return _then(_self.copyWith(resume: value));
  });
}/// Create a copy of DataPulang
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EpisodeRawatCopyWith<$Res> get episode {
  
  return $EpisodeRawatCopyWith<$Res>(_self.episode, (value) {
    return _then(_self.copyWith(episode: value));
  });
}
}


/// @nodoc
mixin _$RencanaPulang {

 String get tanggal; String? get catatan;
/// Create a copy of RencanaPulang
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RencanaPulangCopyWith<RencanaPulang> get copyWith => _$RencanaPulangCopyWithImpl<RencanaPulang>(this as RencanaPulang, _$identity);

  /// Serializes this RencanaPulang to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RencanaPulang&&(identical(other.tanggal, tanggal) || other.tanggal == tanggal)&&(identical(other.catatan, catatan) || other.catatan == catatan));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tanggal,catatan);

@override
String toString() {
  return 'RencanaPulang(tanggal: $tanggal, catatan: $catatan)';
}


}

/// @nodoc
abstract mixin class $RencanaPulangCopyWith<$Res>  {
  factory $RencanaPulangCopyWith(RencanaPulang value, $Res Function(RencanaPulang) _then) = _$RencanaPulangCopyWithImpl;
@useResult
$Res call({
 String tanggal, String? catatan
});




}
/// @nodoc
class _$RencanaPulangCopyWithImpl<$Res>
    implements $RencanaPulangCopyWith<$Res> {
  _$RencanaPulangCopyWithImpl(this._self, this._then);

  final RencanaPulang _self;
  final $Res Function(RencanaPulang) _then;

/// Create a copy of RencanaPulang
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tanggal = null,Object? catatan = freezed,}) {
  return _then(_self.copyWith(
tanggal: null == tanggal ? _self.tanggal : tanggal // ignore: cast_nullable_to_non_nullable
as String,catatan: freezed == catatan ? _self.catatan : catatan // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RencanaPulang].
extension RencanaPulangPatterns on RencanaPulang {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RencanaPulang value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RencanaPulang() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RencanaPulang value)  $default,){
final _that = this;
switch (_that) {
case _RencanaPulang():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RencanaPulang value)?  $default,){
final _that = this;
switch (_that) {
case _RencanaPulang() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String tanggal,  String? catatan)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RencanaPulang() when $default != null:
return $default(_that.tanggal,_that.catatan);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String tanggal,  String? catatan)  $default,) {final _that = this;
switch (_that) {
case _RencanaPulang():
return $default(_that.tanggal,_that.catatan);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String tanggal,  String? catatan)?  $default,) {final _that = this;
switch (_that) {
case _RencanaPulang() when $default != null:
return $default(_that.tanggal,_that.catatan);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RencanaPulang implements RencanaPulang {
  const _RencanaPulang({required this.tanggal, this.catatan});
  factory _RencanaPulang.fromJson(Map<String, dynamic> json) => _$RencanaPulangFromJson(json);

@override final  String tanggal;
@override final  String? catatan;

/// Create a copy of RencanaPulang
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RencanaPulangCopyWith<_RencanaPulang> get copyWith => __$RencanaPulangCopyWithImpl<_RencanaPulang>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RencanaPulangToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RencanaPulang&&(identical(other.tanggal, tanggal) || other.tanggal == tanggal)&&(identical(other.catatan, catatan) || other.catatan == catatan));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tanggal,catatan);

@override
String toString() {
  return 'RencanaPulang(tanggal: $tanggal, catatan: $catatan)';
}


}

/// @nodoc
abstract mixin class _$RencanaPulangCopyWith<$Res> implements $RencanaPulangCopyWith<$Res> {
  factory _$RencanaPulangCopyWith(_RencanaPulang value, $Res Function(_RencanaPulang) _then) = __$RencanaPulangCopyWithImpl;
@override @useResult
$Res call({
 String tanggal, String? catatan
});




}
/// @nodoc
class __$RencanaPulangCopyWithImpl<$Res>
    implements _$RencanaPulangCopyWith<$Res> {
  __$RencanaPulangCopyWithImpl(this._self, this._then);

  final _RencanaPulang _self;
  final $Res Function(_RencanaPulang) _then;

/// Create a copy of RencanaPulang
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tanggal = null,Object? catatan = freezed,}) {
  return _then(_RencanaPulang(
tanggal: null == tanggal ? _self.tanggal : tanggal // ignore: cast_nullable_to_non_nullable
as String,catatan: freezed == catatan ? _self.catatan : catatan // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Perpindahan {

 String get waktu; String get jenis; String? get dari; String get ke; String? get dokter; String? get keterangan;
/// Create a copy of Perpindahan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PerpindahanCopyWith<Perpindahan> get copyWith => _$PerpindahanCopyWithImpl<Perpindahan>(this as Perpindahan, _$identity);

  /// Serializes this Perpindahan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Perpindahan&&(identical(other.waktu, waktu) || other.waktu == waktu)&&(identical(other.jenis, jenis) || other.jenis == jenis)&&(identical(other.dari, dari) || other.dari == dari)&&(identical(other.ke, ke) || other.ke == ke)&&(identical(other.dokter, dokter) || other.dokter == dokter)&&(identical(other.keterangan, keterangan) || other.keterangan == keterangan));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,waktu,jenis,dari,ke,dokter,keterangan);

@override
String toString() {
  return 'Perpindahan(waktu: $waktu, jenis: $jenis, dari: $dari, ke: $ke, dokter: $dokter, keterangan: $keterangan)';
}


}

/// @nodoc
abstract mixin class $PerpindahanCopyWith<$Res>  {
  factory $PerpindahanCopyWith(Perpindahan value, $Res Function(Perpindahan) _then) = _$PerpindahanCopyWithImpl;
@useResult
$Res call({
 String waktu, String jenis, String? dari, String ke, String? dokter, String? keterangan
});




}
/// @nodoc
class _$PerpindahanCopyWithImpl<$Res>
    implements $PerpindahanCopyWith<$Res> {
  _$PerpindahanCopyWithImpl(this._self, this._then);

  final Perpindahan _self;
  final $Res Function(Perpindahan) _then;

/// Create a copy of Perpindahan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? waktu = null,Object? jenis = null,Object? dari = freezed,Object? ke = null,Object? dokter = freezed,Object? keterangan = freezed,}) {
  return _then(_self.copyWith(
waktu: null == waktu ? _self.waktu : waktu // ignore: cast_nullable_to_non_nullable
as String,jenis: null == jenis ? _self.jenis : jenis // ignore: cast_nullable_to_non_nullable
as String,dari: freezed == dari ? _self.dari : dari // ignore: cast_nullable_to_non_nullable
as String?,ke: null == ke ? _self.ke : ke // ignore: cast_nullable_to_non_nullable
as String,dokter: freezed == dokter ? _self.dokter : dokter // ignore: cast_nullable_to_non_nullable
as String?,keterangan: freezed == keterangan ? _self.keterangan : keterangan // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Perpindahan].
extension PerpindahanPatterns on Perpindahan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Perpindahan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Perpindahan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Perpindahan value)  $default,){
final _that = this;
switch (_that) {
case _Perpindahan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Perpindahan value)?  $default,){
final _that = this;
switch (_that) {
case _Perpindahan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String waktu,  String jenis,  String? dari,  String ke,  String? dokter,  String? keterangan)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Perpindahan() when $default != null:
return $default(_that.waktu,_that.jenis,_that.dari,_that.ke,_that.dokter,_that.keterangan);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String waktu,  String jenis,  String? dari,  String ke,  String? dokter,  String? keterangan)  $default,) {final _that = this;
switch (_that) {
case _Perpindahan():
return $default(_that.waktu,_that.jenis,_that.dari,_that.ke,_that.dokter,_that.keterangan);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String waktu,  String jenis,  String? dari,  String ke,  String? dokter,  String? keterangan)?  $default,) {final _that = this;
switch (_that) {
case _Perpindahan() when $default != null:
return $default(_that.waktu,_that.jenis,_that.dari,_that.ke,_that.dokter,_that.keterangan);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Perpindahan implements Perpindahan {
  const _Perpindahan({required this.waktu, required this.jenis, this.dari, required this.ke, this.dokter, this.keterangan});
  factory _Perpindahan.fromJson(Map<String, dynamic> json) => _$PerpindahanFromJson(json);

@override final  String waktu;
@override final  String jenis;
@override final  String? dari;
@override final  String ke;
@override final  String? dokter;
@override final  String? keterangan;

/// Create a copy of Perpindahan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PerpindahanCopyWith<_Perpindahan> get copyWith => __$PerpindahanCopyWithImpl<_Perpindahan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PerpindahanToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Perpindahan&&(identical(other.waktu, waktu) || other.waktu == waktu)&&(identical(other.jenis, jenis) || other.jenis == jenis)&&(identical(other.dari, dari) || other.dari == dari)&&(identical(other.ke, ke) || other.ke == ke)&&(identical(other.dokter, dokter) || other.dokter == dokter)&&(identical(other.keterangan, keterangan) || other.keterangan == keterangan));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,waktu,jenis,dari,ke,dokter,keterangan);

@override
String toString() {
  return 'Perpindahan(waktu: $waktu, jenis: $jenis, dari: $dari, ke: $ke, dokter: $dokter, keterangan: $keterangan)';
}


}

/// @nodoc
abstract mixin class _$PerpindahanCopyWith<$Res> implements $PerpindahanCopyWith<$Res> {
  factory _$PerpindahanCopyWith(_Perpindahan value, $Res Function(_Perpindahan) _then) = __$PerpindahanCopyWithImpl;
@override @useResult
$Res call({
 String waktu, String jenis, String? dari, String ke, String? dokter, String? keterangan
});




}
/// @nodoc
class __$PerpindahanCopyWithImpl<$Res>
    implements _$PerpindahanCopyWith<$Res> {
  __$PerpindahanCopyWithImpl(this._self, this._then);

  final _Perpindahan _self;
  final $Res Function(_Perpindahan) _then;

/// Create a copy of Perpindahan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? waktu = null,Object? jenis = null,Object? dari = freezed,Object? ke = null,Object? dokter = freezed,Object? keterangan = freezed,}) {
  return _then(_Perpindahan(
waktu: null == waktu ? _self.waktu : waktu // ignore: cast_nullable_to_non_nullable
as String,jenis: null == jenis ? _self.jenis : jenis // ignore: cast_nullable_to_non_nullable
as String,dari: freezed == dari ? _self.dari : dari // ignore: cast_nullable_to_non_nullable
as String?,ke: null == ke ? _self.ke : ke // ignore: cast_nullable_to_non_nullable
as String,dokter: freezed == dokter ? _self.dokter : dokter // ignore: cast_nullable_to_non_nullable
as String?,keterangan: freezed == keterangan ? _self.keterangan : keterangan // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ResumeMedis {

 String? get tanggal; String? get oleh;/// Draf, Selesai, Direvisi.
 String? get status; List<IsiResume> get isi;
/// Create a copy of ResumeMedis
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResumeMedisCopyWith<ResumeMedis> get copyWith => _$ResumeMedisCopyWithImpl<ResumeMedis>(this as ResumeMedis, _$identity);

  /// Serializes this ResumeMedis to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResumeMedis&&(identical(other.tanggal, tanggal) || other.tanggal == tanggal)&&(identical(other.oleh, oleh) || other.oleh == oleh)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.isi, isi));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tanggal,oleh,status,const DeepCollectionEquality().hash(isi));

@override
String toString() {
  return 'ResumeMedis(tanggal: $tanggal, oleh: $oleh, status: $status, isi: $isi)';
}


}

/// @nodoc
abstract mixin class $ResumeMedisCopyWith<$Res>  {
  factory $ResumeMedisCopyWith(ResumeMedis value, $Res Function(ResumeMedis) _then) = _$ResumeMedisCopyWithImpl;
@useResult
$Res call({
 String? tanggal, String? oleh, String? status, List<IsiResume> isi
});




}
/// @nodoc
class _$ResumeMedisCopyWithImpl<$Res>
    implements $ResumeMedisCopyWith<$Res> {
  _$ResumeMedisCopyWithImpl(this._self, this._then);

  final ResumeMedis _self;
  final $Res Function(ResumeMedis) _then;

/// Create a copy of ResumeMedis
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tanggal = freezed,Object? oleh = freezed,Object? status = freezed,Object? isi = null,}) {
  return _then(_self.copyWith(
tanggal: freezed == tanggal ? _self.tanggal : tanggal // ignore: cast_nullable_to_non_nullable
as String?,oleh: freezed == oleh ? _self.oleh : oleh // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,isi: null == isi ? _self.isi : isi // ignore: cast_nullable_to_non_nullable
as List<IsiResume>,
  ));
}

}


/// Adds pattern-matching-related methods to [ResumeMedis].
extension ResumeMedisPatterns on ResumeMedis {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResumeMedis value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResumeMedis() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResumeMedis value)  $default,){
final _that = this;
switch (_that) {
case _ResumeMedis():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResumeMedis value)?  $default,){
final _that = this;
switch (_that) {
case _ResumeMedis() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? tanggal,  String? oleh,  String? status,  List<IsiResume> isi)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResumeMedis() when $default != null:
return $default(_that.tanggal,_that.oleh,_that.status,_that.isi);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? tanggal,  String? oleh,  String? status,  List<IsiResume> isi)  $default,) {final _that = this;
switch (_that) {
case _ResumeMedis():
return $default(_that.tanggal,_that.oleh,_that.status,_that.isi);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? tanggal,  String? oleh,  String? status,  List<IsiResume> isi)?  $default,) {final _that = this;
switch (_that) {
case _ResumeMedis() when $default != null:
return $default(_that.tanggal,_that.oleh,_that.status,_that.isi);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ResumeMedis implements ResumeMedis {
  const _ResumeMedis({this.tanggal, this.oleh, this.status, final  List<IsiResume> isi = const <IsiResume>[]}): _isi = isi;
  factory _ResumeMedis.fromJson(Map<String, dynamic> json) => _$ResumeMedisFromJson(json);

@override final  String? tanggal;
@override final  String? oleh;
/// Draf, Selesai, Direvisi.
@override final  String? status;
 final  List<IsiResume> _isi;
@override@JsonKey() List<IsiResume> get isi {
  if (_isi is EqualUnmodifiableListView) return _isi;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_isi);
}


/// Create a copy of ResumeMedis
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResumeMedisCopyWith<_ResumeMedis> get copyWith => __$ResumeMedisCopyWithImpl<_ResumeMedis>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ResumeMedisToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResumeMedis&&(identical(other.tanggal, tanggal) || other.tanggal == tanggal)&&(identical(other.oleh, oleh) || other.oleh == oleh)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._isi, _isi));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tanggal,oleh,status,const DeepCollectionEquality().hash(_isi));

@override
String toString() {
  return 'ResumeMedis(tanggal: $tanggal, oleh: $oleh, status: $status, isi: $isi)';
}


}

/// @nodoc
abstract mixin class _$ResumeMedisCopyWith<$Res> implements $ResumeMedisCopyWith<$Res> {
  factory _$ResumeMedisCopyWith(_ResumeMedis value, $Res Function(_ResumeMedis) _then) = __$ResumeMedisCopyWithImpl;
@override @useResult
$Res call({
 String? tanggal, String? oleh, String? status, List<IsiResume> isi
});




}
/// @nodoc
class __$ResumeMedisCopyWithImpl<$Res>
    implements _$ResumeMedisCopyWith<$Res> {
  __$ResumeMedisCopyWithImpl(this._self, this._then);

  final _ResumeMedis _self;
  final $Res Function(_ResumeMedis) _then;

/// Create a copy of ResumeMedis
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tanggal = freezed,Object? oleh = freezed,Object? status = freezed,Object? isi = null,}) {
  return _then(_ResumeMedis(
tanggal: freezed == tanggal ? _self.tanggal : tanggal // ignore: cast_nullable_to_non_nullable
as String?,oleh: freezed == oleh ? _self.oleh : oleh // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,isi: null == isi ? _self._isi : isi // ignore: cast_nullable_to_non_nullable
as List<IsiResume>,
  ));
}


}


/// @nodoc
mixin _$IsiResume {

 String get judul; String get teks;
/// Create a copy of IsiResume
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IsiResumeCopyWith<IsiResume> get copyWith => _$IsiResumeCopyWithImpl<IsiResume>(this as IsiResume, _$identity);

  /// Serializes this IsiResume to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IsiResume&&(identical(other.judul, judul) || other.judul == judul)&&(identical(other.teks, teks) || other.teks == teks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,judul,teks);

@override
String toString() {
  return 'IsiResume(judul: $judul, teks: $teks)';
}


}

/// @nodoc
abstract mixin class $IsiResumeCopyWith<$Res>  {
  factory $IsiResumeCopyWith(IsiResume value, $Res Function(IsiResume) _then) = _$IsiResumeCopyWithImpl;
@useResult
$Res call({
 String judul, String teks
});




}
/// @nodoc
class _$IsiResumeCopyWithImpl<$Res>
    implements $IsiResumeCopyWith<$Res> {
  _$IsiResumeCopyWithImpl(this._self, this._then);

  final IsiResume _self;
  final $Res Function(IsiResume) _then;

/// Create a copy of IsiResume
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? judul = null,Object? teks = null,}) {
  return _then(_self.copyWith(
judul: null == judul ? _self.judul : judul // ignore: cast_nullable_to_non_nullable
as String,teks: null == teks ? _self.teks : teks // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [IsiResume].
extension IsiResumePatterns on IsiResume {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IsiResume value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IsiResume() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IsiResume value)  $default,){
final _that = this;
switch (_that) {
case _IsiResume():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IsiResume value)?  $default,){
final _that = this;
switch (_that) {
case _IsiResume() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String judul,  String teks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IsiResume() when $default != null:
return $default(_that.judul,_that.teks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String judul,  String teks)  $default,) {final _that = this;
switch (_that) {
case _IsiResume():
return $default(_that.judul,_that.teks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String judul,  String teks)?  $default,) {final _that = this;
switch (_that) {
case _IsiResume() when $default != null:
return $default(_that.judul,_that.teks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IsiResume implements IsiResume {
  const _IsiResume({required this.judul, required this.teks});
  factory _IsiResume.fromJson(Map<String, dynamic> json) => _$IsiResumeFromJson(json);

@override final  String judul;
@override final  String teks;

/// Create a copy of IsiResume
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IsiResumeCopyWith<_IsiResume> get copyWith => __$IsiResumeCopyWithImpl<_IsiResume>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IsiResumeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IsiResume&&(identical(other.judul, judul) || other.judul == judul)&&(identical(other.teks, teks) || other.teks == teks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,judul,teks);

@override
String toString() {
  return 'IsiResume(judul: $judul, teks: $teks)';
}


}

/// @nodoc
abstract mixin class _$IsiResumeCopyWith<$Res> implements $IsiResumeCopyWith<$Res> {
  factory _$IsiResumeCopyWith(_IsiResume value, $Res Function(_IsiResume) _then) = __$IsiResumeCopyWithImpl;
@override @useResult
$Res call({
 String judul, String teks
});




}
/// @nodoc
class __$IsiResumeCopyWithImpl<$Res>
    implements _$IsiResumeCopyWith<$Res> {
  __$IsiResumeCopyWithImpl(this._self, this._then);

  final _IsiResume _self;
  final $Res Function(_IsiResume) _then;

/// Create a copy of IsiResume
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? judul = null,Object? teks = null,}) {
  return _then(_IsiResume(
judul: null == judul ? _self.judul : judul // ignore: cast_nullable_to_non_nullable
as String,teks: null == teks ? _self.teks : teks // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$EpisodeRawat {

 String? get masuk; String? get keluar;/// Rawat inap: "Hari ke-3" atau "5 hari".
 String? get lama; String? get keluhan; List<String> get obat; List<String> get order; List<VitalEpisode> get vital;
/// Create a copy of EpisodeRawat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EpisodeRawatCopyWith<EpisodeRawat> get copyWith => _$EpisodeRawatCopyWithImpl<EpisodeRawat>(this as EpisodeRawat, _$identity);

  /// Serializes this EpisodeRawat to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EpisodeRawat&&(identical(other.masuk, masuk) || other.masuk == masuk)&&(identical(other.keluar, keluar) || other.keluar == keluar)&&(identical(other.lama, lama) || other.lama == lama)&&(identical(other.keluhan, keluhan) || other.keluhan == keluhan)&&const DeepCollectionEquality().equals(other.obat, obat)&&const DeepCollectionEquality().equals(other.order, order)&&const DeepCollectionEquality().equals(other.vital, vital));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,masuk,keluar,lama,keluhan,const DeepCollectionEquality().hash(obat),const DeepCollectionEquality().hash(order),const DeepCollectionEquality().hash(vital));

@override
String toString() {
  return 'EpisodeRawat(masuk: $masuk, keluar: $keluar, lama: $lama, keluhan: $keluhan, obat: $obat, order: $order, vital: $vital)';
}


}

/// @nodoc
abstract mixin class $EpisodeRawatCopyWith<$Res>  {
  factory $EpisodeRawatCopyWith(EpisodeRawat value, $Res Function(EpisodeRawat) _then) = _$EpisodeRawatCopyWithImpl;
@useResult
$Res call({
 String? masuk, String? keluar, String? lama, String? keluhan, List<String> obat, List<String> order, List<VitalEpisode> vital
});




}
/// @nodoc
class _$EpisodeRawatCopyWithImpl<$Res>
    implements $EpisodeRawatCopyWith<$Res> {
  _$EpisodeRawatCopyWithImpl(this._self, this._then);

  final EpisodeRawat _self;
  final $Res Function(EpisodeRawat) _then;

/// Create a copy of EpisodeRawat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? masuk = freezed,Object? keluar = freezed,Object? lama = freezed,Object? keluhan = freezed,Object? obat = null,Object? order = null,Object? vital = null,}) {
  return _then(_self.copyWith(
masuk: freezed == masuk ? _self.masuk : masuk // ignore: cast_nullable_to_non_nullable
as String?,keluar: freezed == keluar ? _self.keluar : keluar // ignore: cast_nullable_to_non_nullable
as String?,lama: freezed == lama ? _self.lama : lama // ignore: cast_nullable_to_non_nullable
as String?,keluhan: freezed == keluhan ? _self.keluhan : keluhan // ignore: cast_nullable_to_non_nullable
as String?,obat: null == obat ? _self.obat : obat // ignore: cast_nullable_to_non_nullable
as List<String>,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as List<String>,vital: null == vital ? _self.vital : vital // ignore: cast_nullable_to_non_nullable
as List<VitalEpisode>,
  ));
}

}


/// Adds pattern-matching-related methods to [EpisodeRawat].
extension EpisodeRawatPatterns on EpisodeRawat {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EpisodeRawat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EpisodeRawat() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EpisodeRawat value)  $default,){
final _that = this;
switch (_that) {
case _EpisodeRawat():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EpisodeRawat value)?  $default,){
final _that = this;
switch (_that) {
case _EpisodeRawat() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? masuk,  String? keluar,  String? lama,  String? keluhan,  List<String> obat,  List<String> order,  List<VitalEpisode> vital)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EpisodeRawat() when $default != null:
return $default(_that.masuk,_that.keluar,_that.lama,_that.keluhan,_that.obat,_that.order,_that.vital);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? masuk,  String? keluar,  String? lama,  String? keluhan,  List<String> obat,  List<String> order,  List<VitalEpisode> vital)  $default,) {final _that = this;
switch (_that) {
case _EpisodeRawat():
return $default(_that.masuk,_that.keluar,_that.lama,_that.keluhan,_that.obat,_that.order,_that.vital);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? masuk,  String? keluar,  String? lama,  String? keluhan,  List<String> obat,  List<String> order,  List<VitalEpisode> vital)?  $default,) {final _that = this;
switch (_that) {
case _EpisodeRawat() when $default != null:
return $default(_that.masuk,_that.keluar,_that.lama,_that.keluhan,_that.obat,_that.order,_that.vital);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EpisodeRawat implements EpisodeRawat {
  const _EpisodeRawat({this.masuk, this.keluar, this.lama, this.keluhan, final  List<String> obat = const <String>[], final  List<String> order = const <String>[], final  List<VitalEpisode> vital = const <VitalEpisode>[]}): _obat = obat,_order = order,_vital = vital;
  factory _EpisodeRawat.fromJson(Map<String, dynamic> json) => _$EpisodeRawatFromJson(json);

@override final  String? masuk;
@override final  String? keluar;
/// Rawat inap: "Hari ke-3" atau "5 hari".
@override final  String? lama;
@override final  String? keluhan;
 final  List<String> _obat;
@override@JsonKey() List<String> get obat {
  if (_obat is EqualUnmodifiableListView) return _obat;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_obat);
}

 final  List<String> _order;
@override@JsonKey() List<String> get order {
  if (_order is EqualUnmodifiableListView) return _order;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_order);
}

 final  List<VitalEpisode> _vital;
@override@JsonKey() List<VitalEpisode> get vital {
  if (_vital is EqualUnmodifiableListView) return _vital;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_vital);
}


/// Create a copy of EpisodeRawat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EpisodeRawatCopyWith<_EpisodeRawat> get copyWith => __$EpisodeRawatCopyWithImpl<_EpisodeRawat>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EpisodeRawatToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EpisodeRawat&&(identical(other.masuk, masuk) || other.masuk == masuk)&&(identical(other.keluar, keluar) || other.keluar == keluar)&&(identical(other.lama, lama) || other.lama == lama)&&(identical(other.keluhan, keluhan) || other.keluhan == keluhan)&&const DeepCollectionEquality().equals(other._obat, _obat)&&const DeepCollectionEquality().equals(other._order, _order)&&const DeepCollectionEquality().equals(other._vital, _vital));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,masuk,keluar,lama,keluhan,const DeepCollectionEquality().hash(_obat),const DeepCollectionEquality().hash(_order),const DeepCollectionEquality().hash(_vital));

@override
String toString() {
  return 'EpisodeRawat(masuk: $masuk, keluar: $keluar, lama: $lama, keluhan: $keluhan, obat: $obat, order: $order, vital: $vital)';
}


}

/// @nodoc
abstract mixin class _$EpisodeRawatCopyWith<$Res> implements $EpisodeRawatCopyWith<$Res> {
  factory _$EpisodeRawatCopyWith(_EpisodeRawat value, $Res Function(_EpisodeRawat) _then) = __$EpisodeRawatCopyWithImpl;
@override @useResult
$Res call({
 String? masuk, String? keluar, String? lama, String? keluhan, List<String> obat, List<String> order, List<VitalEpisode> vital
});




}
/// @nodoc
class __$EpisodeRawatCopyWithImpl<$Res>
    implements _$EpisodeRawatCopyWith<$Res> {
  __$EpisodeRawatCopyWithImpl(this._self, this._then);

  final _EpisodeRawat _self;
  final $Res Function(_EpisodeRawat) _then;

/// Create a copy of EpisodeRawat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? masuk = freezed,Object? keluar = freezed,Object? lama = freezed,Object? keluhan = freezed,Object? obat = null,Object? order = null,Object? vital = null,}) {
  return _then(_EpisodeRawat(
masuk: freezed == masuk ? _self.masuk : masuk // ignore: cast_nullable_to_non_nullable
as String?,keluar: freezed == keluar ? _self.keluar : keluar // ignore: cast_nullable_to_non_nullable
as String?,lama: freezed == lama ? _self.lama : lama // ignore: cast_nullable_to_non_nullable
as String?,keluhan: freezed == keluhan ? _self.keluhan : keluhan // ignore: cast_nullable_to_non_nullable
as String?,obat: null == obat ? _self._obat : obat // ignore: cast_nullable_to_non_nullable
as List<String>,order: null == order ? _self._order : order // ignore: cast_nullable_to_non_nullable
as List<String>,vital: null == vital ? _self._vital : vital // ignore: cast_nullable_to_non_nullable
as List<VitalEpisode>,
  ));
}


}


/// @nodoc
mixin _$VitalEpisode {

 String get label; String get min; String get maks; String get rata; int get jumlah;
/// Create a copy of VitalEpisode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VitalEpisodeCopyWith<VitalEpisode> get copyWith => _$VitalEpisodeCopyWithImpl<VitalEpisode>(this as VitalEpisode, _$identity);

  /// Serializes this VitalEpisode to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VitalEpisode&&(identical(other.label, label) || other.label == label)&&(identical(other.min, min) || other.min == min)&&(identical(other.maks, maks) || other.maks == maks)&&(identical(other.rata, rata) || other.rata == rata)&&(identical(other.jumlah, jumlah) || other.jumlah == jumlah));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,label,min,maks,rata,jumlah);

@override
String toString() {
  return 'VitalEpisode(label: $label, min: $min, maks: $maks, rata: $rata, jumlah: $jumlah)';
}


}

/// @nodoc
abstract mixin class $VitalEpisodeCopyWith<$Res>  {
  factory $VitalEpisodeCopyWith(VitalEpisode value, $Res Function(VitalEpisode) _then) = _$VitalEpisodeCopyWithImpl;
@useResult
$Res call({
 String label, String min, String maks, String rata, int jumlah
});




}
/// @nodoc
class _$VitalEpisodeCopyWithImpl<$Res>
    implements $VitalEpisodeCopyWith<$Res> {
  _$VitalEpisodeCopyWithImpl(this._self, this._then);

  final VitalEpisode _self;
  final $Res Function(VitalEpisode) _then;

/// Create a copy of VitalEpisode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? min = null,Object? maks = null,Object? rata = null,Object? jumlah = null,}) {
  return _then(_self.copyWith(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,min: null == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as String,maks: null == maks ? _self.maks : maks // ignore: cast_nullable_to_non_nullable
as String,rata: null == rata ? _self.rata : rata // ignore: cast_nullable_to_non_nullable
as String,jumlah: null == jumlah ? _self.jumlah : jumlah // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [VitalEpisode].
extension VitalEpisodePatterns on VitalEpisode {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VitalEpisode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VitalEpisode() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VitalEpisode value)  $default,){
final _that = this;
switch (_that) {
case _VitalEpisode():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VitalEpisode value)?  $default,){
final _that = this;
switch (_that) {
case _VitalEpisode() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  String min,  String maks,  String rata,  int jumlah)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VitalEpisode() when $default != null:
return $default(_that.label,_that.min,_that.maks,_that.rata,_that.jumlah);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  String min,  String maks,  String rata,  int jumlah)  $default,) {final _that = this;
switch (_that) {
case _VitalEpisode():
return $default(_that.label,_that.min,_that.maks,_that.rata,_that.jumlah);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  String min,  String maks,  String rata,  int jumlah)?  $default,) {final _that = this;
switch (_that) {
case _VitalEpisode() when $default != null:
return $default(_that.label,_that.min,_that.maks,_that.rata,_that.jumlah);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VitalEpisode implements VitalEpisode {
  const _VitalEpisode({required this.label, required this.min, required this.maks, required this.rata, required this.jumlah});
  factory _VitalEpisode.fromJson(Map<String, dynamic> json) => _$VitalEpisodeFromJson(json);

@override final  String label;
@override final  String min;
@override final  String maks;
@override final  String rata;
@override final  int jumlah;

/// Create a copy of VitalEpisode
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VitalEpisodeCopyWith<_VitalEpisode> get copyWith => __$VitalEpisodeCopyWithImpl<_VitalEpisode>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VitalEpisodeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VitalEpisode&&(identical(other.label, label) || other.label == label)&&(identical(other.min, min) || other.min == min)&&(identical(other.maks, maks) || other.maks == maks)&&(identical(other.rata, rata) || other.rata == rata)&&(identical(other.jumlah, jumlah) || other.jumlah == jumlah));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,label,min,maks,rata,jumlah);

@override
String toString() {
  return 'VitalEpisode(label: $label, min: $min, maks: $maks, rata: $rata, jumlah: $jumlah)';
}


}

/// @nodoc
abstract mixin class _$VitalEpisodeCopyWith<$Res> implements $VitalEpisodeCopyWith<$Res> {
  factory _$VitalEpisodeCopyWith(_VitalEpisode value, $Res Function(_VitalEpisode) _then) = __$VitalEpisodeCopyWithImpl;
@override @useResult
$Res call({
 String label, String min, String maks, String rata, int jumlah
});




}
/// @nodoc
class __$VitalEpisodeCopyWithImpl<$Res>
    implements _$VitalEpisodeCopyWith<$Res> {
  __$VitalEpisodeCopyWithImpl(this._self, this._then);

  final _VitalEpisode _self;
  final $Res Function(_VitalEpisode) _then;

/// Create a copy of VitalEpisode
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? min = null,Object? maks = null,Object? rata = null,Object? jumlah = null,}) {
  return _then(_VitalEpisode(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,min: null == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as String,maks: null == maks ? _self.maks : maks // ignore: cast_nullable_to_non_nullable
as String,rata: null == rata ? _self.rata : rata // ignore: cast_nullable_to_non_nullable
as String,jumlah: null == jumlah ? _self.jumlah : jumlah // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
