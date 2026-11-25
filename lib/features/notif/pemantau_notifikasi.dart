import 'dart:async';

import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/router.dart';
import '../../app/routes.dart';
import '../../data/local/notifikasi_lokal.dart';
import '../../data/models/notifikasi.dart';
import '../../data/providers.dart';
import '../auth/auth_controller.dart';
import '../profile/preferensi.dart';

/// Selang memuat ulang notifikasi selama dokter masuk (bisa diganti di test).
final selangPantauNotifikasiProvider = Provider<Duration>((ref) => const Duration(minutes: 2));

/// Notifikasi mana yang memunculkan notifikasi sistem; `null` = hanya tampil di daftar Notifikasi.
/// Pasien baru hanya untuk triage 1–2 (sesuai saklar di Profil).
PeringatanLokal? peringatanDari(Notifikasi n) => switch (n.peristiwa) {
  NotifikasiPeristiwa.nilaiKritis => PeringatanLokal.labKritis,
  NotifikasiPeristiwa.labDiLuarRujukan => PeringatanLokal.labDiLuarRujukan,
  NotifikasiPeristiwa.pasienBaru when n.triage != null && n.triage! <= 2 => PeringatanLokal.pasienBaru,
  _ => null,
};

/// Selama dokter masuk: muat ulang notifikasi berkala, dan munculkan notifikasi sistem untuk
/// hasil lab kritis / di luar rujukan dan pasien IGD baru triage 1–2 yang **baru muncul**
/// (yang sudah ada saat masuk tidak diulang), sesuai preferensi di Profil.
/// Ketuk notifikasi sistem → halaman Notifikasi (PIN tetap di atasnya bila sesi terkunci).
/// Keluar → notifikasi sistem dihapus.
final pemantauNotifikasiProvider = Provider<void>((ref) {
  final masuk = ref.watch(authControllerProvider.select((a) => a.status == AuthStatus.masuk));
  if (!masuk) return;

  final lokal = ref.watch(notifikasiLokalProvider);
  unawaited(lokal.siapkan());
  ref.onDispose(() => unawaited(lokal.hapusSemua()));

  void bukaNotifikasi() {
    final router = ref.read(routerProvider);
    // Halaman teratas (uri tetap lokasi dasar setelah push).
    final atas = router.routerDelegate.currentConfiguration.last.matchedLocation;
    if (atas != Routes.notifikasi) unawaited(router.push(Routes.notifikasi));
  }

  final ketuk = lokal.diketuk.listen((_) => bukaNotifikasi());
  ref.onDispose(ketuk.cancel);
  // Aplikasi dibuka dari notifikasi (sebelum masuk): arahkan setelah masuk.
  // Tunggu frame berikutnya agar halaman awal router sudah terpasang dan tidak menimpa push ini.
  unawaited(() async {
    if (!await lokal.dibukaDariNotifikasi()) return;
    await SchedulerBinding.instance.endOfFrame;
    bukaNotifikasi();
  }());

  Set<String>? dikenal; // null = belum ada data pertama
  ref.listen(notifikasiProvider, (_, next) {
    final daftar = next.valueOrNull;
    if (daftar == null) return;
    if (dikenal == null) {
      dikenal = {for (final n in daftar) n.id};
      return;
    }
    final baru = daftar.where((n) => n.belumDibaca && !dikenal!.contains(n.id)).toList();
    dikenal!.addAll(daftar.map((n) => n.id));

    final pref = ref.read(preferensiProvider);
    for (final p in {for (final n in baru) ?peringatanDari(n)}) {
      final aktif = switch (p) {
        PeringatanLokal.labKritis || PeringatanLokal.labDiLuarRujukan => pref.notifLab,
        PeringatanLokal.pasienBaru => pref.notifPasienBaru,
      };
      if (aktif) unawaited(lokal.tampilkan(p));
    }
  }, fireImmediately: true);

  final timer = Timer.periodic(ref.watch(selangPantauNotifikasiProvider), (_) => ref.invalidate(notifikasiProvider));
  ref.onDispose(timer.cancel);
});
