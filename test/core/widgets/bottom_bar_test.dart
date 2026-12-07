import 'package:ciputracare_doctor/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers.dart';

void main() {
  testWidgets('dua tombol memanggil aksinya masing-masing', (tester) async {
    var sekunder = 0, utama = 0;
    await pumpThemed(
      tester,
      BottomBar(
        secondaryLabel: 'Sebelumnya',
        onSecondary: () => sekunder++,
        primaryLabel: 'Berikutnya',
        onPrimary: () => utama++,
      ),
    );
    await tester.tap(find.text('Sebelumnya'));
    await tester.tap(find.text('Berikutnya'));
    expect((sekunder, utama), (1, 1));
  });

  testWidgets('onSecondary null → tombol sekunder nonaktif', (tester) async {
    var utama = 0;
    await pumpThemed(
      tester,
      BottomBar(secondaryLabel: 'PDF', onSecondary: null, primaryLabel: 'Lihat semua nilai', onPrimary: () => utama++),
    );
    final tonal = tester.widget<FilledButton>(find.widgetWithText(FilledButton, 'PDF'));
    expect(tonal.onPressed, isNull);
    await tester.tap(find.text('Lihat semua nilai'));
    expect(utama, 1);
  });

  testWidgets('tombol utama memakai lebar relatif primaryFlex', (tester) async {
    await pumpThemed(
      tester,
      BottomBar(secondaryLabel: 'A', onSecondary: () {}, primaryLabel: 'B', onPrimary: () {}, primaryFlex: 2),
    );
    final a = tester.getSize(find.widgetWithText(FilledButton, 'A')).width;
    final b = tester.getSize(find.widgetWithText(FilledButton, 'B')).width;
    expect(b, greaterThan(a * 1.5));
  });
}
