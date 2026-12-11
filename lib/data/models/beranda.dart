import 'package:freezed_annotation/freezed_annotation.dart';

part 'beranda.freezed.dart';
part 'beranda.g.dart';

/// Ringkasan untuk Beranda.
@freezed
abstract class RingkasanBeranda with _$RingkasanBeranda {
  const factory RingkasanBeranda({
    /// Semua pasien dokter (dokter kunjungan atau tim DPJP), semua unit.
    required int pasienSaya,

    /// Pasien dokter yang di IGD (bagian dari [pasienSaya]), bukan seluruh IGD.
    required int pasienIgd,

    /// Order lab pasien saya yang sudah selesai hari ini.
    required int labSelesai,

    /// Order lab pasien saya yang belum selesai.
    required int labDiproses,
    @Default(<ItemPerhatian>[]) List<ItemPerhatian> perhatian,
  }) = _RingkasanBeranda;

  factory RingkasanBeranda.fromJson(Map<String, dynamic> json) => _$RingkasanBerandaFromJson(json);
}

enum JenisPerhatian { nilaiKritis, kajianBelumDiisi, cpptBelumDiverifikasi }

/// Informasi yang perlu diperhatikan dokter (bukan tugas yang dikerjakan di aplikasi).
@freezed
abstract class ItemPerhatian with _$ItemPerhatian {
  const factory ItemPerhatian({
    required JenisPerhatian jenis,
    required String noReg,
    required String judul,
    required String keterangan,
  }) = _ItemPerhatian;

  factory ItemPerhatian.fromJson(Map<String, dynamic> json) => _$ItemPerhatianFromJson(json);
}
