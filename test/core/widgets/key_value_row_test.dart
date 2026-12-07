import 'package:ciputracare_doctor/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers.dart';

void main() {
  testWidgets('label dan isi tampil; isi kosong → "–"', (tester) async {
    await pumpThemed(
      tester,
      const Column(
        children: [
          KeyValueRow(label: 'Ruang', value: '6 West · kelas 1'),
          KeyValueRow(label: 'DPJP', value: ''),
        ],
      ),
    );
    expect(find.text('Ruang'), findsOneWidget);
    expect(find.text('6 West · kelas 1'), findsOneWidget);
    expect(find.text('–'), findsOneWidget);
  });

  testWidgets('isi panjang turun baris utuh tanpa overflow di layar sempit', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await pumpThemed(
      tester,
      const KeyValueRow(
        label: 'Indikasi rawat',
        value: 'Dehidrasi berat, hipokalemia, gangguan ginjal akut dan observasi',
      ),
    );
    expect(tester.takeException(), isNull);
  });
}
