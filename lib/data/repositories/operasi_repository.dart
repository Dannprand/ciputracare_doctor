import '../models/operasi.dart';

/// Jadwal operasi dokter dari Medinfras. Hanya baca (GET).
abstract interface class OperasiRepository {
  /// Hari ini sampai 60 hari ke depan, urut tanggal lalu jam.
  Future<List<JadwalOperasi>> getJadwal();

  /// Melempar `DataTidakDitemukan` bila jadwal tidak ada atau bukan jadwal dokter ini.
  Future<DetailOperasi> getDetail(int id);
}
