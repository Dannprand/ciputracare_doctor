import '../models/cppt.dart';
import '../models/disposisi.dart';
import '../models/header_pasien.dart';
import '../models/kajian_awal.dart';
import '../models/pasien.dart';
import '../models/pasien_igd.dart';
import '../models/pulang.dart';
import '../repositories/igd_repository.dart';
import '../repositories/repository_exception.dart';
import 'mock_json_source.dart';

class MockIgdRepository implements IgdRepository {
  MockIgdRepository(this._source);

  final MockJsonSource _source;

  /// Seperti backend: hanya pasien IGD milik dokter.
  @override
  Future<List<PasienIgd>> getDaftarPasien() async {
    final json = await _source.pasienIgd();
    return (json['pasien'] as List<dynamic>)
        .map((e) => PasienIgd.fromJson(e as Map<String, dynamic>))
        .where((p) => p.milikSaya)
        .toList();
  }

  @override
  Future<HeaderPasien> getHeader(String noReg) async => (await _source.rekam(noReg)).header;

  @override
  Future<KajianAwal> getKajianAwal(String noReg) async => (await _source.rekam(noReg)).kajianAwal;

  @override
  Future<List<Cppt>> getCppt(String noReg) async => (await _source.rekam(noReg)).cppt;

  @override
  Future<Disposisi> getDisposisi(String noReg) async => (await _source.rekam(noReg)).disposisi;

  @override
  Future<List<Pasien>> getPasienSaya() async => [
    for (final e in (await _source.pasienIgd())['pasienSaya'] as List<dynamic>) Pasien.fromJson(e as Map<String, dynamic>),
  ];

  @override
  Future<DataPulang> getPulang(String noReg) async =>
      (await _source.rekam(noReg)).pulang ?? (throw DataTidakDitemukan('Data pulang $noReg tidak ada di data contoh.'));
}
