import '../models/operasi.dart';
import '../repositories/operasi_repository.dart';
import '../repositories/repository_exception.dart';
import 'mock_json_source.dart';

class MockOperasiRepository implements OperasiRepository {
  MockOperasiRepository(this._source);

  final MockJsonSource _source;

  Future<List<DetailOperasi>> _semua() async => [
    for (final e in (await _source.pasienIgd())['operasi'] as List<dynamic>)
      DetailOperasi.fromJson(e as Map<String, dynamic>),
  ];

  @override
  Future<List<JadwalOperasi>> getJadwal() async => [for (final d in await _semua()) d.jadwal];

  @override
  Future<DetailOperasi> getDetail(int id) async =>
      (await _semua()).where((d) => d.jadwal.id == id).firstOrNull ??
      (throw DataTidakDitemukan('Jadwal operasi tidak ditemukan.'));
}
