// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pulang.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DataPulang _$DataPulangFromJson(Map<String, dynamic> json) => _DataPulang(
  rencanaPulang: json['rencanaPulang'] == null
      ? null
      : RencanaPulang.fromJson(json['rencanaPulang'] as Map<String, dynamic>),
  transfer:
      (json['transfer'] as List<dynamic>?)
          ?.map((e) => Perpindahan.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <Perpindahan>[],
  resume: json['resume'] == null
      ? null
      : ResumeMedis.fromJson(json['resume'] as Map<String, dynamic>),
  episode: EpisodeRawat.fromJson(json['episode'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DataPulangToJson(_DataPulang instance) =>
    <String, dynamic>{
      'rencanaPulang': instance.rencanaPulang?.toJson(),
      'transfer': instance.transfer.map((e) => e.toJson()).toList(),
      'resume': instance.resume?.toJson(),
      'episode': instance.episode.toJson(),
    };

_RencanaPulang _$RencanaPulangFromJson(Map<String, dynamic> json) =>
    _RencanaPulang(
      tanggal: json['tanggal'] as String,
      catatan: json['catatan'] as String?,
    );

Map<String, dynamic> _$RencanaPulangToJson(_RencanaPulang instance) =>
    <String, dynamic>{'tanggal': instance.tanggal, 'catatan': instance.catatan};

_Perpindahan _$PerpindahanFromJson(Map<String, dynamic> json) => _Perpindahan(
  waktu: json['waktu'] as String,
  jenis: json['jenis'] as String,
  dari: json['dari'] as String?,
  ke: json['ke'] as String,
  dokter: json['dokter'] as String?,
  keterangan: json['keterangan'] as String?,
);

Map<String, dynamic> _$PerpindahanToJson(_Perpindahan instance) =>
    <String, dynamic>{
      'waktu': instance.waktu,
      'jenis': instance.jenis,
      'dari': instance.dari,
      'ke': instance.ke,
      'dokter': instance.dokter,
      'keterangan': instance.keterangan,
    };

_ResumeMedis _$ResumeMedisFromJson(Map<String, dynamic> json) => _ResumeMedis(
  tanggal: json['tanggal'] as String?,
  oleh: json['oleh'] as String?,
  status: json['status'] as String?,
  isi:
      (json['isi'] as List<dynamic>?)
          ?.map((e) => IsiResume.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <IsiResume>[],
);

Map<String, dynamic> _$ResumeMedisToJson(_ResumeMedis instance) =>
    <String, dynamic>{
      'tanggal': instance.tanggal,
      'oleh': instance.oleh,
      'status': instance.status,
      'isi': instance.isi.map((e) => e.toJson()).toList(),
    };

_IsiResume _$IsiResumeFromJson(Map<String, dynamic> json) =>
    _IsiResume(judul: json['judul'] as String, teks: json['teks'] as String);

Map<String, dynamic> _$IsiResumeToJson(_IsiResume instance) =>
    <String, dynamic>{'judul': instance.judul, 'teks': instance.teks};

_EpisodeRawat _$EpisodeRawatFromJson(Map<String, dynamic> json) =>
    _EpisodeRawat(
      masuk: json['masuk'] as String?,
      keluar: json['keluar'] as String?,
      lama: json['lama'] as String?,
      keluhan: json['keluhan'] as String?,
      obat:
          (json['obat'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
      order:
          (json['order'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
      vital:
          (json['vital'] as List<dynamic>?)
              ?.map((e) => VitalEpisode.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <VitalEpisode>[],
    );

Map<String, dynamic> _$EpisodeRawatToJson(_EpisodeRawat instance) =>
    <String, dynamic>{
      'masuk': instance.masuk,
      'keluar': instance.keluar,
      'lama': instance.lama,
      'keluhan': instance.keluhan,
      'obat': instance.obat,
      'order': instance.order,
      'vital': instance.vital.map((e) => e.toJson()).toList(),
    };

_VitalEpisode _$VitalEpisodeFromJson(Map<String, dynamic> json) =>
    _VitalEpisode(
      label: json['label'] as String,
      min: json['min'] as String,
      maks: json['maks'] as String,
      rata: json['rata'] as String,
      jumlah: (json['jumlah'] as num).toInt(),
    );

Map<String, dynamic> _$VitalEpisodeToJson(_VitalEpisode instance) =>
    <String, dynamic>{
      'label': instance.label,
      'min': instance.min,
      'maks': instance.maks,
      'rata': instance.rata,
      'jumlah': instance.jumlah,
    };
