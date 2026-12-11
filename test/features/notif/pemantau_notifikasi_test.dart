import 'dart:async';

import 'package:ciputracare_doctor/data/local/key_value_store.dart';
import 'package:ciputracare_doctor/data/local/notifikasi_lokal.dart';
import 'package:ciputracare_doctor/data/models/notifikasi.dart';
import 'package:ciputracare_doctor/data/providers.dart';
import 'package:ciputracare_doctor/data/repositories/notifikasi_repository.dart';
import 'package:ciputracare_doctor/features/auth/auth_controller.dart';
import 'package:ciputracare_doctor/features/notif/pemantau_notifikasi.dart';
import 'package:ciputracare_doctor/features/profile/preferensi.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../../helpers.dart';

class _RepoPalsu implements NotifikasiRepository {
  List<Notifikasi> isi = [];

  @override
  Future<List<Notifikasi>> getNotifikasi() async => isi;
}

Notifikasi _n(String id, NotifikasiPeristiwa peristiwa, {int? triage}) => Notifikasi(
  id: id,
  jenis: NotifikasiJenis.igd,
  judul: 'Judul · Pasien Dummy 2',
  isi: 'Pasien Dummy 2',
  jam: '08:00',
  belumDibaca: true,
  peristiwa: peristiwa,
  triage: triage,
);

final _kritis = _n('k1', NotifikasiPeristiwa.nilaiKritis);
final _luarRujukan = _n('l1', NotifikasiPeristiwa.labDiLuarRujukan);
final _pasienBaru = _n('p1', NotifikasiPeristiwa.pasienBaru, triage: 2);
final _catatan = _n('c1', NotifikasiPeristiwa.catatanBaru);

void main() {
  test('jenis peringatan dari peristiwa; pasien baru hanya triage 1–2', () {
    expect(peringatanDari(_kritis), PeringatanLokal.labKritis);
    expect(peringatanDari(_luarRujukan), PeringatanLokal.labDiLuarRujukan);
    expect(peringatanDari(_pasienBaru), PeringatanLokal.pasienBaru);
    expect(peringatanDari(_n('p1b', NotifikasiPeristiwa.pasienBaru, triage: 1)), PeringatanLokal.pasienBaru);
    expect(peringatanDari(_n('p3', NotifikasiPeristiwa.pasienBaru, triage: 3)), isNull);
    expect(peringatanDari(_n('px', NotifikasiPeristiwa.pasienBaru)), isNull);
    expect(peringatanDari(_catatan), isNull);
    expect(peringatanDari(_n('s1', NotifikasiPeristiwa.sampelDiterima)), isNull);
  });

  test('peristiwa tak dikenal dari server → lainnya', () {
    final n = Notifikasi.fromJson({
      'id': 'x',
      'jenis': 'lab',
      'judul': 'j',
      'isi': 'i',
      'jam': '08:00',
      'peristiwa': 'jenisBaruDariServer',
    });
    expect(n.peristiwa, NotifikasiPeristiwa.lainnya);
    expect(peringatanDari(n), isNull);
  });

  test('teks notifikasi sistem tanpa nama pasien', () {
    for (final p in PeringatanLokal.values) {
      expect('${p.judul} ${p.isi}', isNot(contains('Hendra')));
    }
  });

  group('pemantau', () {
    late _RepoPalsu repo;
    late FakeNotifikasiLokal lokal;
    late ProviderContainer c;

    Future<void> muatUlang() async {
      c.invalidate(notifikasiProvider);
      await c.read(notifikasiProvider.future);
      await Future<void>.delayed(Duration.zero);
    }

    setUp(() async {
      repo = _RepoPalsu()..isi = [_kritis];
      lokal = FakeNotifikasiLokal();
      c = ProviderContainer(
        overrides: [
          notifikasiRepositoryProvider.overrideWithValue(repo),
          notifikasiLokalProvider.overrideWithValue(lokal),
          keyValueStoreProvider.overrideWithValue(MemoryKeyValueStore()),
          authControllerProvider.overrideWith(() => AuthController(sesiMasuk)),
        ],
      );
      addTearDown(c.dispose);
      c.listen(pemantauNotifikasiProvider, (_, _) {});
      await c.read(notifikasiProvider.future);
      await Future<void>.delayed(Duration.zero);
    });

    test('yang sudah ada saat masuk tidak dimunculkan; yang baru dimunculkan sekali', () async {
      expect(lokal.tampil, isEmpty);

      repo.isi = [_pasienBaru, _catatan, _n('p3', NotifikasiPeristiwa.pasienBaru, triage: 3), _kritis];
      await muatUlang();
      expect(lokal.tampil, [PeringatanLokal.pasienBaru]);

      await muatUlang();
      expect(lokal.tampil, [PeringatanLokal.pasienBaru]);
    });

    test('mengikuti preferensi Profil: saklar lab berlaku untuk kritis & di luar rujukan', () async {
      await c.read(preferensiProvider.notifier).aturNotifPasienBaru(false);
      repo.isi = [_pasienBaru, _luarRujukan, _n('k2', NotifikasiPeristiwa.nilaiKritis)];
      await muatUlang();
      expect(lokal.tampil, unorderedEquals([PeringatanLokal.labDiLuarRujukan, PeringatanLokal.labKritis]));

      await c.read(preferensiProvider.notifier).aturNotifLab(false);
      repo.isi = [_n('k3', NotifikasiPeristiwa.nilaiKritis), _n('l2', NotifikasiPeristiwa.labDiLuarRujukan)];
      await muatUlang();
      expect(lokal.tampil, hasLength(2));
    });

    test('keluar → notifikasi sistem dihapus', () async {
      await c.read(authControllerProvider.notifier).keluar();
      c.read(pemantauNotifikasiProvider);
      expect(lokal.dihapus, 1);
    });
  });

  group('ketuk notifikasi sistem', () {
    setUpAll(() => initializeDateFormatting('id_ID'));
    // Cache asset dari test sebelumnya terikat ke zona waktu palsu lama dan tidak pernah selesai.
    setUp(rootBundle.clear);

    void layarPonsel(WidgetTester tester) {
      tester.view.physicalSize = const Size(400, 1600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
    }

    testWidgets('saat aplikasi berjalan → halaman Notifikasi', (tester) async {
      layarPonsel(tester);
      final lokal = FakeNotifikasiLokal();
      await pumpApp(tester, auth: sesiMasuk, notifLokal: lokal);
      expect(find.byTooltip('Tandai semua dibaca'), findsNothing);

      lokal.ketuk.add(null);
      await settle(tester);
      expect(find.byTooltip('Tandai semua dibaca'), findsOneWidget);

      // Ketuk lagi saat sudah di Notifikasi: tidak menumpuk halaman.
      lokal.ketuk.add(null);
      await settle(tester);
      expect(find.byTooltip('Tandai semua dibaca'), findsOneWidget);
    });

    testWidgets('aplikasi dibuka dari notifikasi → Notifikasi setelah masuk', (tester) async {
      layarPonsel(tester);
      // Jawaban "dibuka dari notifikasi" ditahan sampai aplikasi terpasang, supaya push tidak terjadi
      // di tengah pumpAndSettle (jam palsu bisa melewati batas tidak aktif 5 menit).
      final peluncuran = Completer<bool>();
      final lokal = FakeNotifikasiLokal()..peluncuran = peluncuran;
      await pumpApp(tester, auth: sesiMasuk, notifLokal: lokal);
      expect(find.byTooltip('Tandai semua dibaca'), findsNothing);

      peluncuran.complete(true);
      await settle(tester);
      expect(find.byTooltip('Tandai semua dibaca'), findsOneWidget);
    });
  });
}
