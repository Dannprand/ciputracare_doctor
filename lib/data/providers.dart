import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/auth/auth_controller.dart';
import 'api/api_client.dart';
import 'api/api_config.dart';
import 'api/api_repositories.dart';
import 'local/biometrik_service.dart';
import 'local/key_value_store.dart';
import 'local/layar_aman.dart';
import 'local/notifikasi_lokal.dart';
import 'mock/mock_auth_repository.dart';
import 'mock/mock_chat_repository.dart';
import 'mock/mock_beranda_repository.dart';
import 'mock/mock_igd_repository.dart';
import 'mock/mock_json_source.dart';
import 'mock/mock_lab_repository.dart';
import 'mock/mock_notifikasi_repository.dart';
import 'mock/mock_operasi_repository.dart';
import 'mock/mock_profil_repository.dart';
import 'models/models.dart';
import 'repositories/auth_repository.dart';
import 'repositories/beranda_repository.dart';
import 'repositories/chat_repository.dart';
import 'repositories/igd_repository.dart';
import 'repositories/lab_repository.dart';
import 'repositories/notifikasi_repository.dart';
import 'repositories/operasi_repository.dart';
import 'repositories/profil_repository.dart';

// Repository: Mock* (bawaan) atau Api* lewat --dart-define=USE_MOCK=false (lihat ApiConfig).

final useMockProvider = Provider<bool>((ref) => ApiConfig.useMock);

final assetBundleProvider = Provider<AssetBundle>((ref) => rootBundle);

final mockJsonSourceProvider = Provider<MockJsonSource>((ref) => MockJsonSource(ref.watch(assetBundleProvider)));

final apiClientProvider = Provider<ApiClient>(
  (ref) => ApiClient(baseUrl: ApiConfig.baseUrl, token: () => ref.read(authControllerProvider.notifier).token),
);

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => ref.watch(useMockProvider)
      ? MockAuthRepository(ref.watch(mockJsonSourceProvider))
      : ApiAuthRepository(ref.watch(apiClientProvider)),
);

final profilRepositoryProvider = Provider<ProfilRepository>(
  (ref) => ref.watch(useMockProvider)
      ? MockProfilRepository(ref.watch(mockJsonSourceProvider))
      : ApiProfilRepository(ref.watch(apiClientProvider)),
);

final igdRepositoryProvider = Provider<IgdRepository>(
  (ref) => ref.watch(useMockProvider)
      ? MockIgdRepository(ref.watch(mockJsonSourceProvider))
      : ApiIgdRepository(ref.watch(apiClientProvider)),
);

final berandaRepositoryProvider = Provider<BerandaRepository>(
  (ref) => ref.watch(useMockProvider)
      ? MockBerandaRepository(ref.watch(mockJsonSourceProvider), ref.watch(igdRepositoryProvider))
      : ApiBerandaRepository(ref.watch(apiClientProvider)),
);

final labRepositoryProvider = Provider<LabRepository>(
  (ref) => ref.watch(useMockProvider)
      ? MockLabRepository(ref.watch(mockJsonSourceProvider))
      : ApiLabRepository(ref.watch(apiClientProvider)),
);

final notifikasiRepositoryProvider = Provider<NotifikasiRepository>(
  (ref) => ref.watch(useMockProvider)
      ? MockNotifikasiRepository(ref.watch(mockJsonSourceProvider))
      : ApiNotifikasiRepository(ref.watch(apiClientProvider)),
);

final operasiRepositoryProvider = Provider<OperasiRepository>(
  (ref) => ref.watch(useMockProvider)
      ? MockOperasiRepository(ref.watch(mockJsonSourceProvider))
      : ApiOperasiRepository(ref.watch(apiClientProvider)),
);

// Chatbot CipCare: masih mock sampai API tersedia. Hanya mengembalikan jawaban, tidak menulis ke Medinfras.
final chatRepositoryProvider = Provider<ChatRepository>((ref) => MockChatRepository());

// Lokal: token & preferensi (bukan data pasien).

final keyValueStoreProvider = Provider<KeyValueStore>((ref) => SecureKeyValueStore());

final biometrikServiceProvider = Provider<BiometrikService>((ref) => LocalAuthBiometrik());

final layarAmanProvider = Provider<LayarAman>(
  (ref) => kDebugMode && !const bool.fromEnvironment('LAYAR_AMAN', defaultValue: true)
      ? LayarTanpaPengaman()
      : LayarAmanAndroid(),
);

final notifikasiLokalProvider = Provider<NotifikasiLokal>((ref) => NotifikasiLokalPlugin());

// Data. UI membaca lewat provider ini; refresh dengan ref.invalidate(...).

final dokterProvider = FutureProvider<Dokter>((ref) => ref.watch(profilRepositoryProvider).getDokter());

final ringkasanBerandaProvider = FutureProvider.autoDispose<RingkasanBeranda>(
  (ref) => ref.watch(berandaRepositoryProvider).getRingkasan(),
);

final daftarPasienIgdProvider = FutureProvider.autoDispose<List<PasienIgd>>(
  (ref) => ref.watch(igdRepositoryProvider).getDaftarPasien(),
);

final pasienSayaProvider = FutureProvider.autoDispose<List<Pasien>>(
  (ref) => ref.watch(igdRepositoryProvider).getPasienSaya(),
);

final headerPasienProvider = FutureProvider.autoDispose.family<HeaderPasien, String>(
  (ref, noReg) => ref.watch(igdRepositoryProvider).getHeader(noReg),
);

final kajianAwalProvider = FutureProvider.autoDispose.family<KajianAwal, String>(
  (ref, noReg) => ref.watch(igdRepositoryProvider).getKajianAwal(noReg),
);

final cpptProvider = FutureProvider.autoDispose.family<List<Cppt>, String>(
  (ref, noReg) => ref.watch(igdRepositoryProvider).getCppt(noReg),
);

final disposisiProvider = FutureProvider.autoDispose.family<Disposisi, String>(
  (ref, noReg) => ref.watch(igdRepositoryProvider).getDisposisi(noReg),
);

final pulangProvider = FutureProvider.autoDispose.family<DataPulang, String>(
  (ref, noReg) => ref.watch(igdRepositoryProvider).getPulang(noReg),
);

final labMasukProvider = FutureProvider.autoDispose<List<LabMasuk>>(
  (ref) => ref.watch(labRepositoryProvider).getLabMasuk(),
);

final orderSayaProvider = FutureProvider.autoDispose<List<OrderSaya>>(
  (ref) => ref.watch(labRepositoryProvider).getOrderSaya(),
);

final laporanOrderProvider = FutureProvider.autoDispose.family<LaporanOrder, String>(
  (ref, noTrx) => ref.watch(labRepositoryProvider).getLaporanOrder(noTrx),
);

final labPasienProvider = FutureProvider.autoDispose.family<LabPasien, String>(
  (ref, noReg) => ref.watch(labRepositoryProvider).getLabPasien(noReg),
);

final trenLabProvider = FutureProvider.autoDispose.family<TrenLab?, ({String noReg, String item})>(
  (ref, arg) => ref.watch(labRepositoryProvider).getTren(arg.noReg, arg.item),
);

/// Byte PDF hanya di memori; dibuang saat layar PDF ditutup.
final pdfHasilLabProvider = FutureProvider.autoDispose.family<Uint8List, ({String noReg, String noTrx})>(
  (ref, arg) => ref.watch(labRepositoryProvider).getPdfHasil(arg.noReg, arg.noTrx),
);

final notifikasiProvider = FutureProvider.autoDispose<List<Notifikasi>>(
  (ref) => ref.watch(notifikasiRepositoryProvider).getNotifikasi(),
);

final jadwalOperasiProvider = FutureProvider.autoDispose<List<JadwalOperasi>>(
  (ref) => ref.watch(operasiRepositoryProvider).getJadwal(),
);

final detailOperasiProvider = FutureProvider.autoDispose.family<DetailOperasi, int>(
  (ref, id) => ref.watch(operasiRepositoryProvider).getDetail(id),
);
