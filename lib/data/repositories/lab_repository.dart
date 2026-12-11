import 'dart:typed_data';

import '../models/lab.dart';

/// Hasil lab & penunjang dari Medinfras. Hanya baca (GET).
/// Melempar `DataTidakDitemukan` bila [noReg] tidak dikenal.
abstract interface class LabRepository {
  /// Hasil lab terbaru untuk pasien IGD dokter, terbaru di atas.
  Future<List<LabMasuk>> getLabMasuk();

  Future<LabPasien> getLabPasien(String noReg);

  /// Tren satu parameter lintas kunjungan, `null` bila tidak ada data.
  Future<TrenLab?> getTren(String noReg, String item);

  /// Order lab yang dipesan dokter, 7 hari terakhir, terbaru di atas.
  Future<List<OrderSaya>> getOrderSaya();

  /// Laporan satu order beserta pasiennya; juga untuk order pasien yang bukan pasien DPJP dokter.
  Future<LaporanOrder> getLaporanOrder(String noTrx);

  /// PDF hasil resmi satu order (cetakan Medinfras). Hanya untuk dilihat; tidak disimpan ke perangkat.
  /// Melempar `DataTidakDitemukan` bila order belum selesai atau tidak dikenal.
  Future<Uint8List> getPdfHasil(String noReg, String noTrx);
}
