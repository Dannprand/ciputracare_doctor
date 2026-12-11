import 'dart:typed_data';

import '../models/lab.dart';
import '../repositories/lab_repository.dart';
import '../repositories/repository_exception.dart';
import 'mock_json_source.dart';

class MockLabRepository implements LabRepository {
  MockLabRepository(this._source);

  final MockJsonSource _source;

  @override
  Future<List<LabMasuk>> getLabMasuk() async {
    final json = await _source.pasienIgd();
    final list = (json['labMasuk'] as List<dynamic>? ?? const [])
        .map((e) => LabMasuk.fromJson(e as Map<String, dynamic>))
        .toList();
    return list..sort((a, b) => b.jam.compareTo(a.jam));
  }

  @override
  Future<LabPasien> getLabPasien(String noReg) async => (await _source.rekam(noReg)).lab;

  @override
  Future<TrenLab?> getTren(String noReg, String item) async {
    final tren = (await _source.rekam(noReg)).lab.tren;
    return tren?.item == item ? tren : null;
  }

  @override
  Future<List<OrderSaya>> getOrderSaya() async {
    final json = await _source.pasienIgd();
    return [
      for (final e in json['orderSaya'] as List<dynamic>) OrderSaya.fromJson(e as Map<String, dynamic>),
    ];
  }

  @override
  Future<LaporanOrder> getLaporanOrder(String noTrx) async {
    final semua = (await _source.pasienIgd())['laporanOrder'] as Map<String, dynamic>;
    final json = semua[noTrx] as Map<String, dynamic>?;
    if (json == null) throw DataTidakDitemukan('Order $noTrx tidak ditemukan.');
    return LaporanOrder.fromJson(json);
  }

  @override
  Future<Uint8List> getPdfHasil(String noReg, String noTrx) async {
    final order = (await _source.rekam(noReg)).lab.order.where((o) => o.noTrx == noTrx).firstOrNull;
    if (order == null || !order.selesai) throw DataTidakDitemukan('PDF hasil $noTrx belum tersedia.');
    return _source.pdfHasilLab();
  }
}
