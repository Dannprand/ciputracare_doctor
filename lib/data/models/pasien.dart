import 'package:freezed_annotation/freezed_annotation.dart';

import 'pasien_igd.dart';

part 'pasien.freezed.dart';
part 'pasien.g.dart';

/// Asal kunjungan (backend: `asalPasien`).
enum AsalPasien {
  emergency('IGD'),
  inpatient('Rawat inap'),
  outpatient('Rawat jalan'),
  penunjang('Penunjang'),
  medicalCheckup('MCU');

  const AsalPasien(this.label);

  final String label;
}

/// Satu kunjungan pasien dokter di semua unit (`GET /pasien`, bawaan: kunjungan yang sedang berjalan).
@freezed
abstract class Pasien with _$Pasien {
  const factory Pasien({
    required String noReg,
    required String noRm,
    required String nama,
    required String umur,
    required String jk,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) AsalPasien? asalPasien,
    String? unitPelayanan,

    /// "YYYY-MM-DD".
    String? tanggal,
    required String datang,
    String? bed,
    String? ruang,
    String? kelas,
    String? penjamin,
    String? dokter,

    /// IGD saja: level triage 1–5, 0 = belum ditriage.
    int? triage,
    String? keluhan,
    String? status,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) StatusTone? statusTone,
    @Default(false) bool sudahPulang,
  }) = _Pasien;

  factory Pasien.fromJson(Map<String, dynamic> json) => _$PasienFromJson(json);
}
