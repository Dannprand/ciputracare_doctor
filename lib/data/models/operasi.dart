import 'package:freezed_annotation/freezed_annotation.dart';

part 'operasi.freezed.dart';
part 'operasi.g.dart';

/// Satu jadwal operasi dokter (`GET /operasi/saya`, bawaan hari ini sampai 60 hari ke depan).
@freezed
abstract class JadwalOperasi with _$JadwalOperasi {
  const JadwalOperasi._();

  const factory JadwalOperasi({
    required int id,

    /// "YYYY-MM-DD".
    String? tanggal,
    required String jamMulai,
    String? jamSelesai,
    String? kamar,
    required String noReg,
    String? noRm,
    required String namaPasien,
    String? umur,
    String? rencanaTindakan,

    /// "cito" atau "elektif".
    required String jenis,

    /// Terjadwal, Berlangsung, Selesai.
    String? status,
    @Default(false) bool bisaDibuka,
  }) = _JadwalOperasi;

  factory JadwalOperasi.fromJson(Map<String, dynamic> json) => _$JadwalOperasiFromJson(json);

  bool get cito => jenis == 'cito';

  /// "13:00–14:30" atau "13:00".
  String get jam => [jamMulai, ?jamSelesai].join('–');
}

/// `GET /operasi/{id}`.
@freezed
abstract class DetailOperasi with _$DetailOperasi {
  const factory DetailOperasi({
    required JadwalOperasi jadwal,
    @Default(<TimOperasi>[]) List<TimOperasi> tim,
    String? diagnosaPraOperasi,
    String? catatan,
  }) = _DetailOperasi;

  factory DetailOperasi.fromJson(Map<String, dynamic> json) => _$DetailOperasiFromJson(json);
}

@freezed
abstract class TimOperasi with _$TimOperasi {
  const factory TimOperasi({required String peran, required String nama}) = _TimOperasi;

  factory TimOperasi.fromJson(Map<String, dynamic> json) => _$TimOperasiFromJson(json);
}
