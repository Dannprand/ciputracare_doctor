import 'dart:convert';
import 'dart:typed_data';

import 'package:ciputracare_doctor/data/api/api_client.dart';
import 'package:ciputracare_doctor/data/api/api_config.dart';
import 'package:ciputracare_doctor/data/api/api_repositories.dart';
import 'package:ciputracare_doctor/data/models/lab.dart';
import 'package:ciputracare_doctor/data/repositories/auth_repository.dart';
import 'package:ciputracare_doctor/data/repositories/repository_exception.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

/// Server palsu: path → (status, body JSON). Mencatat permintaan terakhir.
class _ServerPalsu implements HttpClientAdapter {
  _ServerPalsu(this.rute);

  final Map<String, (int, Object?)> rute;
  RequestOptions? terakhir;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    terakhir = options;
    final (status, body) = rute[options.uri.path] ?? (404, {'pesan': 'tidak ada'});
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

/// Server tidak terjangkau: tidak ada respons HTTP sama sekali.
class _Putus implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) =>
      throw DioException.connectionError(requestOptions: options, reason: 'tidak ada jaringan');

  @override
  void close({bool force = false}) {}
}

void main() {
  const noReg = 'EMR/20261028/00002';
  late _ServerPalsu server;
  String? token = 'tkn';

  ApiClient klien(Map<String, (int, Object?)> rute) {
    server = _ServerPalsu(rute);
    final dio = Dio(BaseOptions(baseUrl: 'https://perantara.test'))..httpClientAdapter = server;
    return ApiClient(baseUrl: '', token: () => token, dio: dio);
  }

  setUp(() => token = 'tkn');

  test('No. registrasi di path di-encode', () {
    expect(ApiPath.header(noReg), '/pasien/EMR%2F20261028%2F00002/header');
    expect(ApiPath.labPdf(noReg, 'LAC/1'), '/pasien/EMR%2F20261028%2F00002/lab/order/LAC%2F1/pdf');
  });

  test('GET membawa token Bearer; tanpa token tidak ada header', () async {
    final api = klien({
      ApiPath.dokterSaya: (200, {'nama': 'dr. A', 'kode': 'D1', 'unit': 'IGD'}),
    });
    final dokter = await ApiProfilRepository(api).getDokter();
    expect(dokter.kode, 'D1');
    expect(server.terakhir!.method, 'GET');
    expect(server.terakhir!.headers['Authorization'], 'Bearer tkn');

    token = null;
    await ApiProfilRepository(api).getDokter();
    expect(server.terakhir!.headers.containsKey('Authorization'), isFalse);
  });

  test('404 → DataTidakDitemukan (tren → null), 401 → SesiKedaluwarsa', () async {
    final api = klien({ApiPath.header(noReg): (401, null)});
    expect(ApiIgdRepository(api).getKajianAwal(noReg), throwsA(isA<DataTidakDitemukan>()));
    expect(await ApiLabRepository(api).getTren(noReg, 'GDS'), isNull);
    expect(ApiIgdRepository(api).getHeader(noReg), throwsA(isA<SesiKedaluwarsa>()));
  });

  test('403 → AksesDitolak, 400/5xx → GalatServer, dengan pesan dari server', () async {
    final api = klien({
      ApiPath.header(noReg): (403, {'pesan': 'Anda tidak tercatat sebagai dokter penanggung jawab pasien ini.'}),
      ApiPath.cppt(noReg): (400, {'pesan': 'Filter tidak dikenal.'}),
      ApiPath.lab(noReg): (503, {'pesan': 'Server belum dapat mengakses database. Hubungi IT atau coba lagi nanti.'}),
      ApiPath.disposisi(noReg): (500, null),
    });
    final igd = ApiIgdRepository(api);
    await expectLater(
      igd.getHeader(noReg),
      throwsA(isA<AksesDitolak>().having((e) => e.pesan, 'pesan', contains('penanggung jawab'))),
    );
    await expectLater(igd.getCppt(noReg), throwsA(isA<GalatServer>().having((e) => e.pesan, 'pesan', 'Filter tidak dikenal.')));
    await expectLater(
      ApiLabRepository(api).getLabPasien(noReg),
      throwsA(isA<GalatServer>().having((e) => e.pesan, 'pesan', startsWith('Server belum dapat mengakses database'))),
    );
    await expectLater(igd.getDisposisi(noReg), throwsA(isA<GalatServer>()));
  });

  test('lab pasien: array kritis dari backend terbaca (bentuk dari snapshot backend)', () async {
    final api = klien({
      ApiPath.lab(noReg): (
        200,
        {
          'kritis': [
            {
              'item': 'Kalium',
              'flag': 'kritisTinggi',
              'noTrx': 'TRX/1',
              'nilai': '6,8 mmol/L',
              'waktu': '30 Okt 2026 · 07:30',
              'kunci': 'TRX/1|Kalium',
            },
            {'item': 'Natrium', 'flag': 'kritisRendah', 'noTrx': 'TRX/1', 'nilai': '118 mmol/L', 'waktu': null, 'kunci': 'TRX/1|Natrium'},
          ],
          'order': <Object>[],
          'hasil': <Object>[],
          'radiologi': <Object>[],
          'lainnya': <Object>[],
          'tren': null,
        },
      ),
    });
    final lab = await ApiLabRepository(api).getLabPasien(noReg);
    expect(lab.kritis, hasLength(2));
    expect(lab.kritis.first.item, 'Kalium');
    expect(lab.kritis.first.nilai, '6,8 mmol/L');
    expect(lab.kritis.first.waktu, '30 Okt 2026 · 07:30');
    expect(lab.kritis.first.flag, LabFlag.kritisTinggi);
    expect(lab.kritis.first.statusKonfirmasi, isNull);
    expect(lab.kritis.last.flag, LabFlag.kritisRendah);
  });

  test('tanpa respons (koneksi putus) tetap DioException', () async {
    final dio = Dio(BaseOptions(baseUrl: 'https://perantara.test'))..httpClientAdapter = _Putus();
    final api = ApiClient(baseUrl: '', token: () => token, dio: dio);
    await expectLater(ApiProfilRepository(api).getDokter(), throwsA(isA<DioException>()));
  });

  test('masuk: satu-satunya POST; 401 → LoginGagal dengan pesan server', () async {
    final api = klien({
      ApiPath.masuk: (401, {'pesan': 'Akun dikunci'}),
    });
    await expectLater(
      ApiAuthRepository(api).masuk('D1', 'x'),
      throwsA(isA<LoginGagal>().having((e) => e.pesan, 'pesan', 'Akun dikunci')),
    );
    expect(server.terakhir!.method, 'POST');
  });

  test('masuk: gangguan database ditampilkan sebagai pesan server', () async {
    final api = klien({
      ApiPath.masuk: (503, {'pesan': 'Server belum dapat mengakses database.'}),
    });
    await expectLater(
      ApiAuthRepository(api).masuk('D1', 'x'),
      throwsA(isA<LoginGagal>().having((e) => e.pesan, 'pesan', 'Server belum dapat mengakses database.')),
    );
  });

  test('masuk: rate limit tidak dianggap gangguan koneksi', () async {
    final api = klien({
      ApiPath.masuk: (429, {'pesan': 'Coba lagi dalam 1 menit.'}),
    });
    await expectLater(
      ApiAuthRepository(api).masuk('D1', 'x'),
      throwsA(isA<LoginGagal>().having((e) => e.pesan, 'pesan', 'Coba lagi dalam 1 menit.')),
    );
  });

  test('masuk: respons token dan dokter backend dapat dibaca', () async {
    final api = klien({
      ApiPath.masuk: (
        200,
        {
          'token': 'token-uji',
          'dokter': {'nama': 'dr. Uji', 'kode': 'D1', 'unit': 'IGD', 'shift': null},
        },
      ),
    });
    final sesi = await ApiAuthRepository(api).masuk(' D1 ', 'x');
    expect(sesi.token, 'token-uji');
    expect(sesi.dokter.kode, 'D1');
    expect(server.terakhir!.data, {'kode': 'D1', 'sandi': 'x'});
  });
}
