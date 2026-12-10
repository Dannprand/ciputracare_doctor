import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../repositories/auth_repository.dart';
import '../repositories/repository_exception.dart';
import 'api_config.dart';

/// Token kedaluwarsa / ditolak server (HTTP 401). UI sebaiknya mengarahkan ke login.
class SesiKedaluwarsa implements Exception {
  const SesiKedaluwarsa();

  @override
  String toString() => 'SesiKedaluwarsa';
}

/// Klien HTTP ke server perantara. Hanya GET untuk data; satu-satunya POST adalah [masuk].
/// Galat dari server menjadi [SesiKedaluwarsa] (401), [AksesDitolak] (403), [DataTidakDitemukan] (404), atau
/// [GalatServer] (400, 5xx) dengan pesan `{"pesan": ...}` dari server. Galat jaringan (tanpa respons) dibiarkan
/// naik apa adanya → `AsyncBody` menampilkan data terakhir + banner offline.
class ApiClient {
  ApiClient({required String baseUrl, required String? Function() token, Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: baseUrl,
              connectTimeout: ApiConfig.timeout,
              receiveTimeout: ApiConfig.timeout,
              headers: {'Accept': 'application/json'},
            ),
          ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final t = token();
          if (t != null) options.headers['Authorization'] = 'Bearer $t';
          handler.next(options);
        },
      ),
    );
  }

  final Dio _dio;

  Future<Map<String, dynamic>> getJson(String path, {Map<String, dynamic>? query}) =>
      _kirim(() => _dio.get<Map<String, dynamic>>(path, queryParameters: query));

  Future<List<dynamic>> getList(String path, {Map<String, dynamic>? query}) =>
      _kirim(() => _dio.get<List<dynamic>>(path, queryParameters: query));

  Future<Uint8List> getBytes(String path) async {
    final data = await _kirim(() => _dio.get<List<int>>(path, options: Options(responseType: ResponseType.bytes)));
    return Uint8List.fromList(data);
  }

  /// Login ke server perantara (bukan menulis ke Medinfras).
  Future<Map<String, dynamic>> masuk(Map<String, dynamic> body) async {
    try {
      final res = await _dio.post<Map<String, dynamic>>(ApiPath.masuk, data: body);
      return res.data!;
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      if (status == 401 || status == 403) {
        throw LoginGagal(_pesan(e) ?? 'Kode dokter atau kata sandi salah.');
      }
      if (status == 429) {
        throw LoginGagal(_pesan(e) ?? 'Terlalu banyak percobaan masuk. Coba lagi dalam 1 menit.');
      }
      if (status != null && status >= 500) {
        throw LoginGagal(_pesan(e) ?? 'Server sedang bermasalah. Coba lagi nanti.');
      }
      rethrow;
    }
  }

  Future<T> _kirim<T>(Future<Response<T>> Function() panggil) async {
    try {
      final res = await panggil();
      return res.data as T;
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      switch (status) {
        case 401:
          throw const SesiKedaluwarsa();
        case 403:
          throw AksesDitolak(_pesan(e) ?? 'Anda tidak tercatat sebagai dokter penanggung jawab pasien ini.');
        case 404:
          throw DataTidakDitemukan(_pesan(e) ?? 'Data tidak ditemukan.');
        case 400:
          throw GalatServer(_pesan(e) ?? 'Permintaan tidak valid.');
      }
      if (status != null && status >= 500) {
        throw GalatServer(_pesan(e) ?? 'Server sedang bermasalah. Coba lagi nanti.');
      }
      // Tanpa respons (timeout, tidak ada jaringan): galat koneksi.
      rethrow;
    }
  }

  /// Pesan dari body galat `{"pesan": "..."}` bila ada.
  static String? _pesan(DioException e) {
    final data = e.response?.data;
    return data is Map && data['pesan'] is String ? data['pesan'] as String : null;
  }
}
