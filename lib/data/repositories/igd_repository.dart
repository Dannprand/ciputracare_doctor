import '../models/cppt.dart';
import '../models/disposisi.dart';
import '../models/header_pasien.dart';
import '../models/kajian_awal.dart';
import '../models/pasien.dart';
import '../models/pasien_igd.dart';
import '../models/pulang.dart';

/// Data pasien IGD dari Medinfras. Hanya baca (GET).
/// Melempar `DataTidakDitemukan` bila [noReg] tidak dikenal.
abstract interface class IgdRepository {
  /// Pasien IGD dokter (dokter kunjungan atau tim DPJP), kemarin sampai hari ini.
  Future<List<PasienIgd>> getDaftarPasien();

  Future<HeaderPasien> getHeader(String noReg);

  Future<KajianAwal> getKajianAwal(String noReg);

  /// Urut terbaru di atas.
  Future<List<Cppt>> getCppt(String noReg);

  Future<Disposisi> getDisposisi(String noReg);

  /// Kunjungan dokter yang sedang berjalan di semua unit (IGD, rawat inap, rawat jalan, ...).
  Future<List<Pasien>> getPasienSaya();

  /// Perpindahan, rencana pulang, resume medis, ringkasan episode.
  Future<DataPulang> getPulang(String noReg);
}
