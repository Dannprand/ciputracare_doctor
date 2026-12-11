import 'dart:typed_data';

import '../models/models.dart';
import '../repositories/auth_repository.dart';
import '../repositories/beranda_repository.dart';
import '../repositories/igd_repository.dart';
import '../repositories/lab_repository.dart';
import '../repositories/notifikasi_repository.dart';
import '../repositories/operasi_repository.dart';
import '../repositories/profil_repository.dart';
import '../repositories/repository_exception.dart';
import 'api_client.dart';
import 'api_config.dart';

// Implementasi repository ke server perantara. Bentuk JSON = bentuk assets/mock (model freezed yang sama).

List<T> _daftar<T>(List<dynamic> list, T Function(Map<String, dynamic>) dari) => [
  for (final e in list) dari(e as Map<String, dynamic>),
];

class ApiAuthRepository implements AuthRepository {
  ApiAuthRepository(this._api);

  final ApiClient _api;

  /// Respons: `{"token": "...", "dokter": {...}}`.
  @override
  Future<Sesi> masuk(String kodeAtauEmail, String sandi) async {
    final json = await _api.masuk({'kode': kodeAtauEmail.trim(), 'sandi': sandi});
    return Sesi(token: json['token'] as String, dokter: Dokter.fromJson(json['dokter'] as Map<String, dynamic>));
  }
}

class ApiProfilRepository implements ProfilRepository {
  ApiProfilRepository(this._api);

  final ApiClient _api;

  @override
  Future<Dokter> getDokter() async => Dokter.fromJson(await _api.getJson(ApiPath.dokterSaya));
}

class ApiBerandaRepository implements BerandaRepository {
  ApiBerandaRepository(this._api);

  final ApiClient _api;

  @override
  Future<RingkasanBeranda> getRingkasan() async => RingkasanBeranda.fromJson(await _api.getJson(ApiPath.beranda));
}

class ApiIgdRepository implements IgdRepository {
  ApiIgdRepository(this._api);

  final ApiClient _api;

  @override
  Future<List<PasienIgd>> getDaftarPasien() async => _daftar(await _api.getList(ApiPath.pasienIgd), PasienIgd.fromJson);

  @override
  Future<HeaderPasien> getHeader(String noReg) async =>
      HeaderPasien.fromJson(await _api.getJson(ApiPath.header(noReg)));

  @override
  Future<KajianAwal> getKajianAwal(String noReg) async =>
      KajianAwal.fromJson(await _api.getJson(ApiPath.kajianAwal(noReg)));

  @override
  Future<List<Cppt>> getCppt(String noReg) async {
    final notes = <Cppt>[];
    while (true) {
      final page = await _api.getJson(ApiPath.cppt(noReg), query: {'lewati': notes.length});
      final items = page['catatan'] as List<dynamic>;
      notes.addAll(_daftar(items, Cppt.fromJson));
      if (page['adaLagi'] != true || items.isEmpty) return notes;
    }
  }

  @override
  Future<Disposisi> getDisposisi(String noReg) async =>
      Disposisi.fromJson(await _api.getJson(ApiPath.disposisi(noReg)));

  @override
  Future<List<Pasien>> getPasienSaya() async => _daftar(await _api.getList(ApiPath.pasienSaya), Pasien.fromJson);

  @override
  Future<DataPulang> getPulang(String noReg) async => DataPulang.fromJson(await _api.getJson(ApiPath.pulang(noReg)));
}

class ApiLabRepository implements LabRepository {
  ApiLabRepository(this._api);

  final ApiClient _api;

  @override
  Future<List<LabMasuk>> getLabMasuk() async => _daftar(await _api.getList(ApiPath.labMasuk), LabMasuk.fromJson);

  @override
  Future<LabPasien> getLabPasien(String noReg) async => LabPasien.fromJson(await _api.getJson(ApiPath.lab(noReg)));

  @override
  Future<TrenLab?> getTren(String noReg, String item) async {
    try {
      return TrenLab.fromJson(await _api.getJson(ApiPath.labTren(noReg), query: {'item': item}));
    } on DataTidakDitemukan {
      return null;
    }
  }

  @override
  Future<List<OrderSaya>> getOrderSaya() async =>
      _daftar(await _api.getList(ApiPath.orderLabSaya), OrderSaya.fromJson);

  @override
  Future<LaporanOrder> getLaporanOrder(String noTrx) async =>
      LaporanOrder.fromJson(await _api.getJson(ApiPath.laporanOrder(noTrx)));

  @override
  Future<Uint8List> getPdfHasil(String noReg, String noTrx) => _api.getBytes(ApiPath.labPdf(noReg, noTrx));
}

class ApiNotifikasiRepository implements NotifikasiRepository {
  ApiNotifikasiRepository(this._api);

  final ApiClient _api;

  @override
  Future<List<Notifikasi>> getNotifikasi() async =>
      _daftar(await _api.getList(ApiPath.notifikasi), Notifikasi.fromJson);
}

class ApiOperasiRepository implements OperasiRepository {
  ApiOperasiRepository(this._api);

  final ApiClient _api;

  @override
  Future<List<JadwalOperasi>> getJadwal() async =>
      _daftar(await _api.getList(ApiPath.operasiSaya), JadwalOperasi.fromJson);

  @override
  Future<DetailOperasi> getDetail(int id) async => DetailOperasi.fromJson(await _api.getJson(ApiPath.operasi(id)));
}
