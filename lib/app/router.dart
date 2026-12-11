import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/auth_controller.dart';
import '../features/auth/login_page.dart';
import '../features/auth/pin_page.dart';
import '../features/auth/splash_page.dart';
import '../features/dev/widget_preview_page.dart';
import '../features/home/beranda_page.dart';
import '../features/cipcare/cipcare_page.dart';
import '../features/kajian/igd_list_page.dart';
import '../features/kajian/igd/bagian_kajian.dart';
import '../features/kajian/igd/kajian_detail_page.dart';
import '../features/kajian/pasien_page.dart';
import '../features/lab/hasil_hari_ini_page.dart';
import '../features/lab/lab_page.dart';
import '../features/lab/laporan_order_page.dart';
import '../features/lab/order_detail_page.dart';
import '../features/lab/pdf_hasil_page.dart';
import '../features/lab/tren_page.dart';
import '../features/notif/notifikasi_page.dart';
import '../features/operasi/detail_operasi_page.dart';
import '../features/operasi/jadwal_operasi_page.dart';
import '../features/pasien/pasien_saya_page.dart';
import '../features/profile/profil_page.dart';
import 'app_shell.dart';
import 'transisi.dart';
import 'routes.dart';

final routerProvider = Provider<GoRouter>((ref) => buildRouter(ref));

GoRouter buildRouter(Ref ref, {String initialLocation = Routes.splash}) {
  final refresh = _AuthRefresh(ref);
  final router = GoRouter(
    initialLocation: initialLocation,
    refreshListenable: refresh,
    redirect: (context, state) => authRedirect(ref.read(authControllerProvider), state.matchedLocation),
    routes: [
      // Layar masuk: naik halus dari bawah. Splash memudar sendiri ke tujuan (lihat SplashPage).
      GoRoute(
        path: Routes.splash,
        pageBuilder: (context, state) => CustomTransitionPage<void>(
          key: state.pageKey,
          child: const SplashPage(),
          transitionDuration: Duration.zero,
          transitionsBuilder: (context, animation, secondaryAnimation, child) => child,
          reverseTransitionDuration: const Duration(milliseconds: 320),
        ),
      ),
      GoRoute(
        path: Routes.login,
        pageBuilder: (context, state) => halamanApp(state.pageKey, const LoginPage(), rincian: false),
      ),
      GoRoute(
        path: Routes.pin,
        pageBuilder: (context, state) => halamanApp(state.pageKey, const PinPage(), rincian: false),
      ),
      GoRoute(
        path: Routes.pinBuat,
        pageBuilder: (context, state) => halamanApp(state.pageKey, const PinPage(mode: PinMode.buat), rincian: false),
      ),
      StatefulShellRoute(
        pageBuilder: (context, state, shell) =>
            halamanApp(state.pageKey, AppShell(navigationShell: shell), rincian: false),
        navigatorContainerBuilder: wadahTabMemudar,
        branches: [
          StatefulShellBranch(
            routes: [GoRoute(path: Routes.beranda, builder: (context, state) => const BerandaPage())],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: Routes.igd, builder: (context, state) => const IgdListPage())],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: Routes.cipcare, builder: (context, state) => const CipCarePage())],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: Routes.lab, builder: (context, state) => const LabPage())],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: Routes.profil, builder: (context, state) => const ProfilPage())],
          ),
        ],
      ),
      // Di luar shell: menutupi tab bar.
      GoRoute(
        path: Routes.notifikasi,
        pageBuilder: (context, state) => halamanApp(state.pageKey, const NotifikasiPage()),
      ),
      GoRoute(
        path: Routes.pasienSaya,
        pageBuilder: (context, state) => halamanApp(state.pageKey, const PasienSayaPage()),
      ),
      GoRoute(
        path: Routes.operasi,
        pageBuilder: (context, state) => halamanApp(state.pageKey, const JadwalOperasiPage()),
        routes: [
          GoRoute(
            path: ':id',
            pageBuilder: (context, state) => halamanApp(
              state.pageKey,
              DetailOperasiPage(id: int.tryParse(state.pathParameters['id'] ?? '') ?? 0),
            ),
          ),
        ],
      ),
      GoRoute(
        path: '/lab/laporan/:noTrx',
        pageBuilder: (context, state) =>
            halamanApp(state.pageKey, LaporanOrderPage(noTrx: state.pathParameters['noTrx']!)),
      ),
      GoRoute(
        path: '/pasien/:noReg',
        pageBuilder: (context, state) => halamanApp(
          state.pageKey,
          PasienPage(
            noReg: state.pathParameters['noReg']!,
            initialTab: PasienTab.fromKey(state.uri.queryParameters['tab']),
          ),
        ),
        routes: [
          GoRoute(
            path: 'kajian/:bagian',
            pageBuilder: (context, state) => halamanApp(
              state.pageKey,
              KajianDetailPage(
                noReg: state.pathParameters['noReg']!,
                bagianAwal: BagianKajian.dariNomor(int.tryParse(state.pathParameters['bagian'] ?? '')),
              ),
            ),
          ),
          GoRoute(
            path: 'lab/order/:noTrx',
            pageBuilder: (context, state) => halamanApp(
              state.pageKey,
              OrderDetailPage(noReg: state.pathParameters['noReg']!, noTrx: state.pathParameters['noTrx']!),
            ),
          ),
          GoRoute(
            path: 'lab/order/:noTrx/pdf',
            pageBuilder: (context, state) => halamanApp(
              state.pageKey,
              PdfHasilPage(noReg: state.pathParameters['noReg']!, noTrx: state.pathParameters['noTrx']!),
            ),
          ),
          GoRoute(
            path: 'lab/hari-ini',
            pageBuilder: (context, state) =>
                halamanApp(state.pageKey, HasilHariIniPage(noReg: state.pathParameters['noReg']!)),
          ),
          GoRoute(
            path: 'lab/tren',
            pageBuilder: (context, state) => halamanApp(
              state.pageKey,
              TrenPage(noReg: state.pathParameters['noReg']!, itemAwal: state.uri.queryParameters['item'] ?? 'GDS'),
            ),
          ),
        ],
      ),
      if (kDebugMode) GoRoute(path: Routes.devWidgets, builder: (context, state) => const WidgetPreviewPage()),
    ],
  );
  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });
  return router;
}

/// Penjaga rute berdasarkan status sesi.
@visibleForTesting
String? authRedirect(AuthState auth, String location) {
  if (kDebugMode && location == Routes.devWidgets) return null;
  const layarMasuk = {Routes.splash, Routes.login, Routes.pin, Routes.pinBuat};
  return switch (auth.status) {
    AuthStatus.keluar => location == Routes.login || location == Routes.splash ? null : Routes.login,
    // "Pakai kata sandi" dari layar PIN tetap boleh ke /login.
    AuthStatus.terkunci =>
      location == Routes.pin || location == Routes.login || location == Routes.splash ? null : Routes.pin,
    AuthStatus.masuk when auth.perluBuatPin =>
      location == Routes.pinBuat || location == Routes.splash ? null : Routes.pinBuat,
    AuthStatus.masuk =>
      location == Routes.splash
          ? null
          : layarMasuk.contains(location)
          ? Routes.beranda
          : null,
  };
}

/// Memberi tahu GoRouter agar menjalankan ulang redirect saat status sesi berubah.
class _AuthRefresh extends ChangeNotifier {
  _AuthRefresh(Ref ref) {
    ref.listen(authControllerProvider, (prev, next) {
      if (prev?.status != next.status || prev?.perluBuatPin != next.perluBuatPin) notifyListeners();
    });
  }
}
