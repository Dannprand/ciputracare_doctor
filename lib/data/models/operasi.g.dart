// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'operasi.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_JadwalOperasi _$JadwalOperasiFromJson(Map<String, dynamic> json) =>
    _JadwalOperasi(
      id: (json['id'] as num).toInt(),
      tanggal: json['tanggal'] as String?,
      jamMulai: json['jamMulai'] as String,
      jamSelesai: json['jamSelesai'] as String?,
      kamar: json['kamar'] as String?,
      noReg: json['noReg'] as String,
      noRm: json['noRm'] as String?,
      namaPasien: json['namaPasien'] as String,
      umur: json['umur'] as String?,
      rencanaTindakan: json['rencanaTindakan'] as String?,
      jenis: json['jenis'] as String,
      status: json['status'] as String?,
      bisaDibuka: json['bisaDibuka'] as bool? ?? false,
    );

Map<String, dynamic> _$JadwalOperasiToJson(_JadwalOperasi instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tanggal': instance.tanggal,
      'jamMulai': instance.jamMulai,
      'jamSelesai': instance.jamSelesai,
      'kamar': instance.kamar,
      'noReg': instance.noReg,
      'noRm': instance.noRm,
      'namaPasien': instance.namaPasien,
      'umur': instance.umur,
      'rencanaTindakan': instance.rencanaTindakan,
      'jenis': instance.jenis,
      'status': instance.status,
      'bisaDibuka': instance.bisaDibuka,
    };

_DetailOperasi _$DetailOperasiFromJson(Map<String, dynamic> json) =>
    _DetailOperasi(
      jadwal: JadwalOperasi.fromJson(json['jadwal'] as Map<String, dynamic>),
      tim:
          (json['tim'] as List<dynamic>?)
              ?.map((e) => TimOperasi.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <TimOperasi>[],
      diagnosaPraOperasi: json['diagnosaPraOperasi'] as String?,
      catatan: json['catatan'] as String?,
    );

Map<String, dynamic> _$DetailOperasiToJson(_DetailOperasi instance) =>
    <String, dynamic>{
      'jadwal': instance.jadwal.toJson(),
      'tim': instance.tim.map((e) => e.toJson()).toList(),
      'diagnosaPraOperasi': instance.diagnosaPraOperasi,
      'catatan': instance.catatan,
    };

_TimOperasi _$TimOperasiFromJson(Map<String, dynamic> json) =>
    _TimOperasi(peran: json['peran'] as String, nama: json['nama'] as String);

Map<String, dynamic> _$TimOperasiToJson(_TimOperasi instance) =>
    <String, dynamic>{'peran': instance.peran, 'nama': instance.nama};
