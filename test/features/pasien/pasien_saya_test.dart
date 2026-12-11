import 'package:ciputracare_doctor/app/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../../helpers.dart';

void main() {
  setUpAll(() => initializeDateFormatting('id_ID'));
  setUp(rootBundle.clear);

  void layarPonsel(WidgetTester tester) {
    tester.view.physicalSize = const Size(400, 1800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
  }

  testWidgets('semua pasien dokter: filter asal dan cari', (tester) async {
    layarPonsel(tester);
    await pumpApp(tester, auth: sesiMasuk, initial: Routes.pasienSaya);

    expect(find.text('Semua · 5'), findsOneWidget);
    expect(find.text('IGD · 3'), findsOneWidget);
    expect(find.text('Rawat inap · 1'), findsOneWidget);
    expect(find.text('Rawat jalan · 1'), findsOneWidget);
    expect(find.text('6W-08 · 6 West · Kelas 1'), findsOneWidget);

    await tester.tap(find.text('Rawat inap · 1'));
    await settle(tester);
    expect(find.text('Rina Wulandari'), findsOneWidget);
    expect(find.text('Siti Rahmawati'), findsNothing);
    expect(find.text('Hari ke-3'), findsOneWidget);

    await tester.tap(find.text('Semua · 5'));
    await tester.enterText(find.byType(TextField), '0005');
    await settle(tester);
    expect(find.text('Bambang Santoso'), findsOneWidget);
    expect(find.text('Rina Wulandari'), findsNothing);
  });

  testWidgets('ketuk pasien → halaman pasien', (tester) async {
    layarPonsel(tester);
    await pumpApp(tester, auth: sesiMasuk, initial: Routes.pasienSaya);
    await tester.tap(find.text('Hendra Kusuma'));
    await settle(tester);
    expect(find.text('Kajian awal'), findsWidgets);
  });
}
