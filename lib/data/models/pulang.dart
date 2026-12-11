import 'package:freezed_annotation/freezed_annotation.dart';

part 'pulang.freezed.dart';
part 'pulang.g.dart';

/// Perpindahan, rencana pulang, resume medis, dan ringkasan episode (`GET /pasien/{noReg}/pulang`).
/// Field `disposisi` di respons sama dengan `GET /pasien/{noReg}/disposisi`, jadi tidak dibaca di sini.
@freezed
abstract class DataPulang with _$DataPulang {
  const factory DataPulang({
    RencanaPulang? rencanaPulang,
    @Default(<Perpindahan>[]) List<Perpindahan> transfer,
    ResumeMedis? resume,
    required EpisodeRawat episode,
  }) = _DataPulang;

  factory DataPulang.fromJson(Map<String, dynamic> json) => _$DataPulangFromJson(json);
}

@freezed
abstract class RencanaPulang with _$RencanaPulang {
  const factory RencanaPulang({required String tanggal, String? catatan}) = _RencanaPulang;

  factory RencanaPulang.fromJson(Map<String, dynamic> json) => _$RencanaPulangFromJson(json);
}

/// Satu perpindahan (masuk, pindah ruang/bed/fasilitas).
@freezed
abstract class Perpindahan with _$Perpindahan {
  const factory Perpindahan({
    required String waktu,
    required String jenis,
    String? dari,
    required String ke,
    String? dokter,
    String? keterangan,
  }) = _Perpindahan;

  factory Perpindahan.fromJson(Map<String, dynamic> json) => _$PerpindahanFromJson(json);
}

@freezed
abstract class ResumeMedis with _$ResumeMedis {
  const factory ResumeMedis({
    String? tanggal,
    String? oleh,

    /// Draf, Selesai, Direvisi.
    String? status,
    @Default(<IsiResume>[]) List<IsiResume> isi,
  }) = _ResumeMedis;

  factory ResumeMedis.fromJson(Map<String, dynamic> json) => _$ResumeMedisFromJson(json);
}

@freezed
abstract class IsiResume with _$IsiResume {
  const factory IsiResume({required String judul, required String teks}) = _IsiResume;

  factory IsiResume.fromJson(Map<String, dynamic> json) => _$IsiResumeFromJson(json);
}

/// Ringkasan satu kunjungan: waktu, obat, order penunjang, tanda vital (min/maks/rata-rata).
@freezed
abstract class EpisodeRawat with _$EpisodeRawat {
  const factory EpisodeRawat({
    String? masuk,
    String? keluar,

    /// Rawat inap: "Hari ke-3" atau "5 hari".
    String? lama,
    String? keluhan,
    @Default(<String>[]) List<String> obat,
    @Default(<String>[]) List<String> order,
    @Default(<VitalEpisode>[]) List<VitalEpisode> vital,
  }) = _EpisodeRawat;

  factory EpisodeRawat.fromJson(Map<String, dynamic> json) => _$EpisodeRawatFromJson(json);
}

@freezed
abstract class VitalEpisode with _$VitalEpisode {
  const factory VitalEpisode({
    required String label,
    required String min,
    required String maks,
    required String rata,
    required int jumlah,
  }) = _VitalEpisode;

  factory VitalEpisode.fromJson(Map<String, dynamic> json) => _$VitalEpisodeFromJson(json);
}
