import 'package:ciputracare_doctor/app/routes.dart';
import 'package:ciputracare_doctor/features/kajian/pasien_page.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../../helpers.dart';

void main() {
  setUpAll(() => initializeDateFormatting('id_ID'));
  setUp(rootBundle.clear);

  test('umur dan jenis kelamin ditulis lengkap', () {
    expect(umurLengkap('36 th'), '36 tahun');
    expect(umurLengkap('5 bln'), '5 bln');
    expect(jenisKelaminLengkap('L'), 'Laki-laki');
    expect(jenisKelaminLengkap('p'), 'Perempuan');
    expect(jenisKelaminLengkap('-'), '-');
  });

  testWidgets('judul pasien: identitas tanpa singkatan + badge No. RM', (tester) async {
    tester.view.physicalSize = const Size(400, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await pumpApp(tester, auth: sesiMasuk, initial: Routes.pasien('EMR/20261028/00002'));

    expect(find.text('Bed 2'), findsOneWidget);
    expect(find.text('36 tahun'), findsOneWidget);
    expect(find.text('Laki-laki'), findsOneWidget);
    expect(find.text('RM 99-48-91-27', findRichText: true), findsOneWidget);
  });
}
