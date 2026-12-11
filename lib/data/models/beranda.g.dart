// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'beranda.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RingkasanBeranda _$RingkasanBerandaFromJson(Map<String, dynamic> json) =>
    _RingkasanBeranda(
      pasienSaya: (json['pasienSaya'] as num).toInt(),
      pasienIgd: (json['pasienIgd'] as num).toInt(),
      labSelesai: (json['labSelesai'] as num).toInt(),
      labDiproses: (json['labDiproses'] as num).toInt(),
      perhatian:
          (json['perhatian'] as List<dynamic>?)
              ?.map((e) => ItemPerhatian.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ItemPerhatian>[],
    );

Map<String, dynamic> _$RingkasanBerandaToJson(_RingkasanBeranda instance) =>
    <String, dynamic>{
      'pasienSaya': instance.pasienSaya,
      'pasienIgd': instance.pasienIgd,
      'labSelesai': instance.labSelesai,
      'labDiproses': instance.labDiproses,
      'perhatian': instance.perhatian.map((e) => e.toJson()).toList(),
    };

_ItemPerhatian _$ItemPerhatianFromJson(Map<String, dynamic> json) =>
    _ItemPerhatian(
      jenis: $enumDecode(_$JenisPerhatianEnumMap, json['jenis']),
      noReg: json['noReg'] as String,
      judul: json['judul'] as String,
      keterangan: json['keterangan'] as String,
    );

Map<String, dynamic> _$ItemPerhatianToJson(_ItemPerhatian instance) =>
    <String, dynamic>{
      'jenis': _$JenisPerhatianEnumMap[instance.jenis]!,
      'noReg': instance.noReg,
      'judul': instance.judul,
      'keterangan': instance.keterangan,
    };

const _$JenisPerhatianEnumMap = {
  JenisPerhatian.nilaiKritis: 'nilaiKritis',
  JenisPerhatian.kajianBelumDiisi: 'kajianBelumDiisi',
  JenisPerhatian.cpptBelumDiverifikasi: 'cpptBelumDiverifikasi',
};
