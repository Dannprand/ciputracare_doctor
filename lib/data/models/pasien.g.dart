// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pasien.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Pasien _$PasienFromJson(Map<String, dynamic> json) => _Pasien(
  noReg: json['noReg'] as String,
  noRm: json['noRm'] as String,
  nama: json['nama'] as String,
  umur: json['umur'] as String,
  jk: json['jk'] as String,
  asalPasien: $enumDecodeNullable(
    _$AsalPasienEnumMap,
    json['asalPasien'],
    unknownValue: JsonKey.nullForUndefinedEnumValue,
  ),
  unitPelayanan: json['unitPelayanan'] as String?,
  tanggal: json['tanggal'] as String?,
  datang: json['datang'] as String,
  bed: json['bed'] as String?,
  ruang: json['ruang'] as String?,
  kelas: json['kelas'] as String?,
  penjamin: json['penjamin'] as String?,
  dokter: json['dokter'] as String?,
  triage: (json['triage'] as num?)?.toInt(),
  keluhan: json['keluhan'] as String?,
  status: json['status'] as String?,
  statusTone: $enumDecodeNullable(
    _$StatusToneEnumMap,
    json['statusTone'],
    unknownValue: JsonKey.nullForUndefinedEnumValue,
  ),
  sudahPulang: json['sudahPulang'] as bool? ?? false,
);

Map<String, dynamic> _$PasienToJson(_Pasien instance) => <String, dynamic>{
  'noReg': instance.noReg,
  'noRm': instance.noRm,
  'nama': instance.nama,
  'umur': instance.umur,
  'jk': instance.jk,
  'asalPasien': _$AsalPasienEnumMap[instance.asalPasien],
  'unitPelayanan': instance.unitPelayanan,
  'tanggal': instance.tanggal,
  'datang': instance.datang,
  'bed': instance.bed,
  'ruang': instance.ruang,
  'kelas': instance.kelas,
  'penjamin': instance.penjamin,
  'dokter': instance.dokter,
  'triage': instance.triage,
  'keluhan': instance.keluhan,
  'status': instance.status,
  'statusTone': _$StatusToneEnumMap[instance.statusTone],
  'sudahPulang': instance.sudahPulang,
};

const _$AsalPasienEnumMap = {
  AsalPasien.emergency: 'emergency',
  AsalPasien.inpatient: 'inpatient',
  AsalPasien.outpatient: 'outpatient',
  AsalPasien.penunjang: 'penunjang',
  AsalPasien.medicalCheckup: 'medicalCheckup',
};

const _$StatusToneEnumMap = {
  StatusTone.warn: 'warn',
  StatusTone.lab: 'lab',
  StatusTone.todo: 'todo',
  StatusTone.done: 'done',
};
