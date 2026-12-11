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

  testWidgets('tab Lab → Order saya: daftar order dokter, kritis dihitung perlu ditinjau', (tester) async {
    layarPonsel(tester);
    await pumpApp(tester, auth: sesiMasuk, initial: Routes.lab);
    await tester.tap(find.text('Order saya'));
    await settle(tester);

    expect(find.text('Order lab saya'), findsOneWidget);
    expect(find.text('dari 3 order Anda'), findsOneWidget);
    expect(find.text('Yohanes Setiadi'), findsOneWidget);
    expect(find.text('28 Okt · 08:31'), findsOneWidget);

    await tester.tap(find.text('Hasil masuk'));
    await settle(tester);
    expect(find.text('Hasil lab masuk'), findsOneWidget);
  });

  testWidgets('laporan order pasien sendiri: hasil + verifikasi, tombol ke hasil lab pasien', (tester) async {
    layarPonsel(tester);
    await pumpApp(tester, auth: sesiMasuk, initial: Routes.lab);
    await tester.tap(find.text('Order saya'));
    await settle(tester);
    await tester.tap(find.text('GDS 452 mg/dL ▲ kritis'));
    await settle(tester);

    expect(find.text('Laporan lab'), findsOneWidget);
    expect(find.text('LAB/20261028/0112'), findsOneWidget);
    expect(find.text('Hasil · 2'), findsOneWidget);
    expect(find.textContaining('Sudah dilaporkan ke IGD 08:34'), findsOneWidget);
    expect(find.textContaining('Diverifikasi dr. Maria Lestari'), findsNWidgets(2));

    await tester.tap(find.text('Buka hasil lab pasien'));
    await settle(tester);
    expect(find.text('Order hari ini'), findsOneWidget);
  });

  testWidgets('laporan order pasien yang bukan pasien DPJP: tanpa tombol ke halaman pasien', (tester) async {
    layarPonsel(tester);
    await pumpApp(tester, auth: sesiMasuk, initial: Routes.laporanLab('LAC/20261027/00102'));

    expect(find.text('Yohanes Setiadi'), findsWidgets);
    expect(find.text('Hasil · 3'), findsOneWidget);
    expect(find.text('semua dalam rujukan'), findsOneWidget);
    expect(find.textContaining('Anda melihat laporan sebagai pemesan'), findsOneWidget);
    expect(find.text('Buka hasil lab pasien'), findsNothing);
  });

  testWidgets('laporan order yang belum keluar → hasil belum keluar', (tester) async {
    layarPonsel(tester);
    await pumpApp(tester, auth: sesiMasuk, initial: Routes.laporanLab('LAC/20261028/00026'));
    expect(find.text('Hasil belum keluar'), findsOneWidget);
    expect(find.text('Sampel urin pagi'), findsOneWidget);
  });
}
