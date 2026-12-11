import 'package:ciputracare_doctor/app/routes.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../../helpers.dart';

void main() {
  setUpAll(() => initializeDateFormatting('id_ID'));
  setUp(rootBundle.clear);

  void layarPonsel(WidgetTester tester) {
    tester.view.physicalSize = const Size(400, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
  }

  testWidgets('jadwal operasi: dikelompokkan per tanggal, cito ditandai', (tester) async {
    layarPonsel(tester);
    await pumpApp(tester, auth: sesiMasuk, initial: Routes.operasi);

    expect(find.text('Jadwal operasi'), findsOneWidget);
    expect(find.text('1 cito · hari ini sampai 60 hari ke depan'), findsOneWidget);
    expect(find.text('28 Okt 2026'), findsOneWidget);
    expect(find.text('30 Okt 2026'), findsOneWidget);
    expect(find.text('13:00–14:30'), findsOneWidget);
    expect(find.text('CITO'), findsOneWidget);
    expect(find.text('Kolesistektomi laparoskopi'), findsOneWidget);
  });

  testWidgets('rincian operasi: tim, diagnosa pra-operasi, catatan; tombol ke halaman pasien', (tester) async {
    layarPonsel(tester);
    await pumpApp(tester, auth: sesiMasuk, initial: Routes.operasi);
    await tester.tap(find.text('Pasien Dummy 4'));
    await settle(tester);

    expect(find.text('Rincian operasi'), findsOneWidget);
    expect(find.text('Luka robek telapak tangan kanan dengan cedera tendon'), findsOneWidget);
    expect(find.text('Puasa sejak 08:00'), findsOneWidget);
    expect(find.text('Dokter Dummy IT 4, Sp.OT'), findsOneWidget);
    expect(find.text('Dokter anestesi'), findsOneWidget);
    expect(find.text('Buka halaman pasien'), findsOneWidget);
  });

  testWidgets('Profil → Jadwal operasi saya', (tester) async {
    layarPonsel(tester);
    await pumpApp(tester, auth: sesiMasuk, initial: Routes.profil);
    await tester.tap(find.text('Jadwal operasi saya'));
    await settle(tester);
    expect(find.text('Operasi terjadwal'), findsOneWidget);
  });

  testWidgets('jadwal tidak dikenal → pesan tidak ditemukan', (tester) async {
    layarPonsel(tester);
    await pumpApp(tester, auth: sesiMasuk, initial: Routes.detailOperasi(1));
    expect(find.text('Jadwal operasi tidak ditemukan.'), findsOneWidget);
    expect(find.text('Buka halaman pasien'), findsNothing);
  });
}
