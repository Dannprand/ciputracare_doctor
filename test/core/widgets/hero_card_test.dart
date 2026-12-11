import 'package:ciputracare_doctor/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers.dart';

void main() {
  group('HeroCard', () {
    testWidgets('dengan progres: label, angka, keterangan, garis proporsi', (tester) async {
      await pumpThemed(
        tester,
        const HeroCard(ikon: Icons.people_alt_outlined, label: 'Pasien saya', angka: '3', keterangan: 'dari 4', progres: 0.75),
      );
      expect(find.text('Pasien saya'), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
      expect(find.text('dari 4'), findsOneWidget);
      expect(tester.widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator)).value, 0.75);
    });

    testWidgets('tanpa progres: tanpa garis, tanpa chevron bila tidak bisa diketuk', (tester) async {
      await pumpThemed(
        tester,
        const HeroCard(ikon: Icons.people_alt_outlined, label: 'Ditangani Anda', angka: '3', keterangan: 'pasien IGD'),
      );
      expect(find.text('3'), findsOneWidget);
      expect(find.byType(LinearProgressIndicator), findsNothing);
      expect(find.byIcon(Icons.chevron_right_rounded), findsNothing);
    });
  });
}
